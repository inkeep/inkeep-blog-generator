#!/bin/bash

# Start Firecrawl MCP proxy server
# This converts the stdio-based firecrawl-mcp to HTTP/SSE transport
# so it can be used with the Inkeep Visual Builder

echo "🔥 Starting Firecrawl MCP Proxy on port 4000..."
echo "📝 Make sure you have mcp-proxy installed: npm install -g mcp-proxy"
echo ""

# Set the Firecrawl API key
: "${FIRECRAWL_API_KEY:?Set FIRECRAWL_API_KEY in your environment}"

# Start the proxy
mcp-proxy --port 4000 --shell "npx -y firecrawl-mcp"


