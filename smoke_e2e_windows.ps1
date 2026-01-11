$ErrorActionPreference = "Stop"

function Fail($Message) {
  Write-Host "ERROR: $Message" -ForegroundColor Red
  exit 2
}

$RootDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ServerDir = Join-Path $RootDir "elasticsearch-mcp-server"

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  Fail "docker not found. Install Docker Desktop first."
}

try { docker ps | Out-Null } catch { Fail "docker daemon not accessible. Start Docker Desktop and retry." }

if (-not (Test-Path (Join-Path $ServerDir ".env"))) {
  Copy-Item (Join-Path $ServerDir ".env.example") (Join-Path $ServerDir ".env")
}

if (-not $env:ELASTICSEARCH_PASSWORD) { $env:ELASTICSEARCH_PASSWORD = "test123" }
if (-not $env:STATA_HELP_INDEX) { $env:STATA_HELP_INDEX = "stata_help_smoke" }

Write-Host "[1/4] Starting Elasticsearch (docker compose)…"
Push-Location $ServerDir
docker compose -f docker-compose-elasticsearch.yml up -d
Pop-Location

Write-Host "[2/4] Waiting for Elasticsearch…"
$ok = $false
for ($i = 0; $i -lt 60; $i++) {
  try {
    $null = & curl.exe -k -s -u ("elastic:" + $env:ELASTICSEARCH_PASSWORD) "https://localhost:9200"
    $ok = $true
    break
  } catch {
    Start-Sleep -Seconds 5
  }
}
if (-not $ok) { Fail "Elasticsearch did not become ready on https://localhost:9200" }

Write-Host "[3/4] Creating venv + installing server deps…"
$VenvDir = Join-Path $ServerDir ".venv-smoke"
if (-not (Test-Path $VenvDir)) {
  python -m venv $VenvDir
}
. (Join-Path $VenvDir "Scripts\\Activate.ps1")
python -m pip -q install -U pip
python -m pip -q install -e $ServerDir

$env:ELASTICSEARCH_HOSTS = "https://localhost:9200"
$env:ELASTICSEARCH_USERNAME = "elastic"
$env:VERIFY_CERTS = "false"

Write-Host "[4/4] Indexing a small subset + smoke testing tools…"
stata-help-index --recreate --max-docs 200 --index $env:STATA_HELP_INDEX

$pythonCode = @'
from __future__ import annotations

import os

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

idx = os.environ.get("STATA_HELP_INDEX", "stata_help")

hits = fake_mcp.tools["smart_search"]("xtreg", index=idx)
assert hits, "smart_search returned empty list"
cmd = hits[0]["command_name"]
doc = fake_mcp.tools["fetch_full_doc"](cmd, index=idx)
assert doc.get("found") is True, f"fetch_full_doc not found for {cmd}"
assert len(doc.get("full_content", "")) > 100, "full_content too short"
print("OK: smart_search/fetch_full_doc smoke passed:", cmd)
'@

python -c $pythonCode

Write-Host "DONE. Start MCP server with:"
Write-Host "  $((Join-Path $VenvDir 'Scripts\\elasticsearch-mcp-server.exe'))"

