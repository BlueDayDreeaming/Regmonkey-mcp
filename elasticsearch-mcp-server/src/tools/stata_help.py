import os

from fastmcp import FastMCP

try:
    from elasticsearch import NotFoundError as ESNotFoundError
except Exception:  # pragma: no cover
    ESNotFoundError = Exception

try:
    from opensearchpy.exceptions import NotFoundError as OSNotFoundError
except Exception:  # pragma: no cover
    OSNotFoundError = Exception

DEFAULT_STATA_HELP_INDEX = os.environ.get("STATA_HELP_INDEX", "stata_help")

class StataHelpTools:
    def __init__(self, search_client):
        self.search_client = search_client
    def register_tools(self, mcp: FastMCP):
        @mcp.tool()
        def smart_search(query: str, size: int = 5, index: str = DEFAULT_STATA_HELP_INDEX):
            """Search Stata help docs indexed in Elasticsearch/OpenSearch.

            Returns a small list (3-5) of the most relevant command names and abstracts.
            """
            q = (query or "").strip()
            if not q:
                return []
            q_lower = q.lower()

            should = [
                {
                    "multi_match": {
                        "query": q,
                        "fields": [
                            "command_name.text^8",
                            "abstract^3",
                            "full_content",
                        ],
                    }
                }
            ]
            if " " not in q and "\t" not in q and "\n" not in q:
                should = [
                    {"term": {"command_name": {"value": q_lower, "boost": 30}}},
                    {"prefix": {"command_name": {"value": q_lower, "boost": 20}}},
                ] + should

            body = {
                "size": max(1, min(int(size), 10)),
                "_source": ["command_name", "abstract"],
                "query": {"bool": {"should": should, "minimum_should_match": 1}},
            }
            res = self.search_client.search_documents(index=index, body=body)
            hits = (res or {}).get("hits", {}).get("hits", []) or []

            out = []
            for hit in hits:
                src = hit.get("_source", {}) or {}
                out.append(
                    {
                        "command_name": src.get("command_name"),
                        "abstract": src.get("abstract"),
                        "relevance_score": hit.get("_score"),
                    }
                )
            return out

        @mcp.tool()
        def fetch_full_doc(command_name: str, index: str = DEFAULT_STATA_HELP_INDEX):
            """Fetch the full SMCL doc content for a Stata command by name.

            Requires documents to be indexed with `_id == command_name`.
            """
            name = (command_name or "").strip().lower()
            if not name:
                return {"found": False, "command_name": command_name}
            try:
                res = self.search_client.get_document(index=index, id=name)
            except (ESNotFoundError, OSNotFoundError):
                return {"found": False, "command_name": name}

            src = (res or {}).get("_source", {}) or {}
            if not src:
                return {"found": False, "command_name": name}
            return {"found": True, **src}
