#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SERVER_DIR="$ROOT_DIR/elasticsearch-mcp-server"

if ! docker ps >/dev/null 2>&1; then
  echo "ERROR: docker daemon not accessible (try adding user to docker group, or run with sudo/root)" >&2
  exit 2
fi

if [ ! -f "$SERVER_DIR/.env" ]; then
  cp "$SERVER_DIR/.env.example" "$SERVER_DIR/.env"
fi

ELASTICSEARCH_PASSWORD="${ELASTICSEARCH_PASSWORD:-test123}"

echo "[1/4] Starting Elasticsearch (docker compose)…"
(cd "$SERVER_DIR" && ELASTICSEARCH_PASSWORD="$ELASTICSEARCH_PASSWORD" docker compose -f docker-compose-elasticsearch.yml up -d)

echo "[2/4] Waiting for Elasticsearch…"
for _ in {1..60}; do
  if curl -ks -u "elastic:$ELASTICSEARCH_PASSWORD" "https://localhost:9200" >/dev/null 2>&1; then
    break
  fi
  sleep 5
done
curl -ks -u "elastic:$ELASTICSEARCH_PASSWORD" "https://localhost:9200" >/dev/null

PYTHON="${PYTHON:-python3}"
VENV_DIR="${VENV_DIR:-$SERVER_DIR/.venv-smoke}"
if [ ! -d "$VENV_DIR" ]; then
  echo "[3/4] Creating venv at $VENV_DIR…"
  "$PYTHON" -m venv "$VENV_DIR"
fi
source "$VENV_DIR/bin/activate"
python -m pip -q install -U pip
python -m pip -q install -e "$SERVER_DIR"

export ELASTICSEARCH_HOSTS="${ELASTICSEARCH_HOSTS:-https://localhost:9200}"
export ELASTICSEARCH_USERNAME="${ELASTICSEARCH_USERNAME:-elastic}"
export ELASTICSEARCH_PASSWORD="$ELASTICSEARCH_PASSWORD"
export VERIFY_CERTS="${VERIFY_CERTS:-false}"
export STATA_HELP_INDEX="${STATA_HELP_INDEX:-stata_help_smoke}"

echo "[4/4] Indexing a small subset + smoke testing tools…"
stata-help-index --recreate --max-docs 200 --index "$STATA_HELP_INDEX"

python - <<'PY'
from __future__ import annotations

from src.clients import create_search_client
from src.tools.stata_help import StataHelpTools


class FakeMCP:
    def __init__(self):
        self.tools = {}

    def tool(self, *args, **kwargs):
        def decorator(func):
            self.tools[func.__name__] = func
            return func
        return decorator


client = create_search_client("elasticsearch")
fake_mcp = FakeMCP()
StataHelpTools(client).register_tools(fake_mcp)

smart_search = fake_mcp.tools["smart_search"]
fetch_full_doc = fake_mcp.tools["fetch_full_doc"]

hits = smart_search("xtreg")
assert hits, "smart_search returned empty list"
cmd = hits[0]["command_name"]
doc = fetch_full_doc(cmd)
assert doc.get("found") is True, f"fetch_full_doc not found for {cmd}"
assert len(doc.get("full_content", "")) > 100, "full_content too short"
print("OK: smart_search/fetch_full_doc smoke passed:", cmd)
PY

echo "DONE. MCP server can now be started with: (cd \"$SERVER_DIR\" && source \"$VENV_DIR/bin/activate\" && elasticsearch-mcp-server)"

