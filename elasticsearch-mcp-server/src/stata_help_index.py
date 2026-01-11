import argparse
import json
import logging
import os
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, Iterable, Iterator, List, Optional, Tuple

DEFAULT_INDEX = os.environ.get("STATA_HELP_INDEX", "stata_help")

@dataclass(frozen=True)
class HelpDoc:
    command_name: str
    abstract: str
    help_files: List[Dict[str, str]]
    full_content: str
    folder_path: str

def _read_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        return path.read_text(encoding="latin-1", errors="replace")

def _load_command_meta(folder: Path) -> Optional[Tuple[str, str]]:
    json_files = sorted(folder.glob("*.json"))
    if not json_files:
        return None
    for json_path in json_files:
        try:
            meta = json.loads(_read_text(json_path))
        except Exception:
            continue
        cmd = (meta.get("command") or meta.get("command_name") or "").strip()
        abstract = (meta.get("abstract") or meta.get("abtract") or "").strip()
        if cmd:
            return cmd, abstract
    return None

def _build_doc(folder: Path) -> Optional[HelpDoc]:
    meta = _load_command_meta(folder)
    help_paths = sorted([*folder.glob("*.sthlp"), *folder.glob("*.hlp")])
    if not meta or not help_paths:
        return None
    cmd, abstract = meta
    cmd = cmd.strip().lower()
    help_files = [{"file_name": p.name, "path": str(p.resolve())} for p in help_paths]

    parts = []
    for p in help_paths:
        parts.append(f"===== {p.name} =====\n{_read_text(p)}")
    full_content = "\n\n".join(parts)

    return HelpDoc(
        command_name=cmd,
        abstract=abstract,
        help_files=help_files,
        full_content=full_content,
        folder_path=str(folder.resolve()),
    )

def iter_help_docs(help_root: Path) -> Iterator[HelpDoc]:
    for root, dirs, files in os.walk(help_root):
        dirs[:] = [d for d in dirs if not d.startswith(".")]
        if not any(name.endswith((".sthlp", ".hlp")) for name in files):
            continue
        doc = _build_doc(Path(root))
        if doc:
            yield doc

def stata_help_index_body() -> Dict:
    return {
        "settings": {
            "index": {
                "number_of_shards": 1,
                "number_of_replicas": 0,
            }
        },
        "mappings": {
            "properties": {
                "command_name": {
                    "type": "keyword",
                    "fields": {
                        "text": {"type": "text"},
                    },
                },
                "abstract": {"type": "text"},
                "help_files": {
                    "type": "nested",
                    "properties": {
                        "file_name": {"type": "keyword"},
                        "path": {"type": "keyword"},
                    },
                },
                "full_content": {"type": "text"},
                "folder_path": {"type": "keyword"},
            }
        },
    }

def bulk_actions(index: str, docs: Iterable[HelpDoc]) -> Iterator[Dict]:
    for doc in docs:
        yield {
            "_op_type": "index",
            "_index": index,
            "_id": doc.command_name,
            "_source": {
                "command_name": doc.command_name,
                "abstract": doc.abstract,
                "help_files": doc.help_files,
                "full_content": doc.full_content,
                "folder_path": doc.folder_path,
            },
        }

def _bulk(engine_type: str, client, actions: Iterable[Dict], chunk_size: int) -> Tuple[int, int]:
    if engine_type == "elasticsearch":
        from elasticsearch import helpers as es_helpers
        return es_helpers.bulk(client, actions, chunk_size=chunk_size, raise_on_error=False)
    from opensearchpy import helpers as os_helpers
    return os_helpers.bulk(client, actions, chunk_size=chunk_size, raise_on_error=False)

def main() -> int:
    parser = argparse.ArgumentParser(description="Index Stata .sthlp/.hlp docs into Elasticsearch/OpenSearch")
    parser.add_argument("--engine-type", choices=["elasticsearch", "opensearch"], default="elasticsearch")
    parser.add_argument("--index", default=DEFAULT_INDEX)
    parser.add_argument("--help-root", default=None, help="Path to helpfile root (defaults to ../helpfile)")
    parser.add_argument("--recreate", action="store_true", help="Delete and recreate the index if it exists")
    parser.add_argument("--max-docs", type=int, default=0, help="Limit documents (0 = no limit)")
    parser.add_argument("--chunk-size", type=int, default=200, help="Bulk chunk size")
    parser.add_argument("--dry-run", action="store_true", help="Scan and parse only; do not write to ES/OS")
    args = parser.parse_args()

    logging.basicConfig(level=logging.INFO, format="%(asctime)s - %(levelname)s - %(message)s")
    logger = logging.getLogger("stata-help-index")

    if args.help_root:
        help_root = Path(args.help_root).expanduser()
    else:
        help_root = Path(__file__).resolve().parents[2] / "helpfile"
    if not help_root.exists():
        logger.error(f"help root not found: {help_root}")
        return 2

    docs_iter: Iterator[HelpDoc] = iter_help_docs(help_root)
    if args.max_docs and args.max_docs > 0:
        def limited(it: Iterator[HelpDoc]) -> Iterator[HelpDoc]:
            n = 0
            for d in it:
                yield d
                n += 1
                if n >= args.max_docs:
                    break
        docs_iter = limited(docs_iter)

    if args.dry_run:
        count = 0
        for _ in docs_iter:
            count += 1
        logger.info(f"dry-run parsed {count} docs from {help_root}")
        return 0
    from src.clients import create_search_client
    search_client = create_search_client(args.engine_type)

    if args.recreate and search_client.client.indices.exists(index=args.index):
        logger.info(f"deleting index: {args.index}")
        search_client.delete_index(args.index)

    if not search_client.client.indices.exists(index=args.index):
        logger.info(f"creating index: {args.index}")
        search_client.create_index(args.index, body=stata_help_index_body())

    actions = bulk_actions(args.index, docs_iter)
    logger.info(f"bulk indexing into {args.index} from {help_root}")
    ok, errors = _bulk(args.engine_type, search_client.client, actions, chunk_size=max(1, args.chunk_size))
    error_count = len(errors) if isinstance(errors, list) else int(errors or 0)
    logger.info(f"bulk done: ok={ok} errors={error_count}")
    return 0 if error_count == 0 else 1

if __name__ == "__main__":
    raise SystemExit(main())
