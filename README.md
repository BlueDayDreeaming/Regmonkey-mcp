# ElasticsearchMcp_smoke（Stata 专家 Agent：ES + MCP）

本目录实现了 `ElasticsearchMcp_smoke/研究计划.md` 中前两阶段的可落地部分：

- 将 Stata 帮助文档（SMCL：`.sthlp`/`.hlp`）批量索引到 Elasticsearch/OpenSearch
- 在 MCP Server 中提供 Stata 专用工具：`smart_search` / `fetch_full_doc`

## 目录

- `helpfile/`：已整理的 Stata help 文档目录（`official_help/` 与 `ssc_help/`）
- `elasticsearch-mcp-server/`：MCP Server（已加入 Stata 工具与索引脚本）

## 快速开始（Elasticsearch）

1) 启动 ES（可选：用 docker compose）

`cd ElasticsearchMcp_smoke/elasticsearch-mcp-server && docker-compose -f docker-compose-elasticsearch.yml up -d`

2) 配置连接环境变量（示例）

```bash
export ELASTICSEARCH_HOSTS="https://localhost:9200"
export ELASTICSEARCH_USERNAME="elastic"
export ELASTICSEARCH_PASSWORD="test123"
export VERIFY_CERTS=false
export STATA_HELP_INDEX="stata_help"
```

3) 批量入库（创建 mapping + bulk）

`uv --directory ElasticsearchMcp_smoke/elasticsearch-mcp-server run stata-help-index --recreate`

4) 启动 MCP Server

`uv --directory ElasticsearchMcp_smoke/elasticsearch-mcp-server run elasticsearch-mcp-server`

5) 在 MCP Client/Agent 侧调用

- `smart_search("did")`
- `fetch_full_doc("reghdfe")`

## 一键端到端冒烟（需要 docker 权限）

在有 docker 权限的机器上运行：

- `bash ElasticsearchMcp_smoke/smoke_e2e_local.sh`
- Windows（PowerShell）：`powershell -ExecutionPolicy Bypass -File ElasticsearchMcp_smoke\\smoke_e2e_windows.ps1`

## Cursor 配置

把 `ElasticsearchMcp_smoke/cursor.mcp.json.example` 复制到你的 Cursor 配置文件（例如 `C:\\Users\\18522\\.cursor\\mcp.json`），并把里面的 `C:\\PATH\\TO\\REPO\\...` 改成你实际的仓库路径。
