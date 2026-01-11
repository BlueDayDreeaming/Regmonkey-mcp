"""
Search MCP Server package.
"""
def elasticsearch_mcp_server():
    from src.server import elasticsearch_mcp_server as _fn
    return _fn()

def opensearch_mcp_server():
    from src.server import opensearch_mcp_server as _fn
    return _fn()

def run_search_server(*args, **kwargs):
    from src.server import run_search_server as _fn
    return _fn(*args, **kwargs)

__all__ = ["elasticsearch_mcp_server", "opensearch_mcp_server", "run_search_server"]
