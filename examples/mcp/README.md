# MCP example

Lirovo ships an MCP server, so an agent can extract structured data from video as a tool. The server speaks Streamable HTTP and authenticates over OAuth.

## Connect

Point your MCP client at the Lirovo MCP endpoint. The exact URL and the current tool list are on [docs.lirovo.ai](https://docs.lirovo.ai). A typical client config looks like this:

```json
{
  "mcpServers": {
    "lirovo": {
      "url": "https://api.lirovo.ai/mcp"
    }
  }
}
```

On first connect, the client walks you through the OAuth flow in a browser. After that, the agent has tools to:

- Create and look up extraction schemas
- Start extractions against a video URL and check job status
- Pull the transcript, frames, vision output, and the knowledge graph for a finished job
- Deliver results to a configured destination

## Try it

Ask your agent something like:

> Using Lirovo, extract every decision and its owner from this meeting recording: https://www.youtube.com/watch?v=...

The agent creates a schema, runs the job, waits for it, and reads back the typed result, with each value traceable to the moment in the video it came from.

See [docs.lirovo.ai](https://docs.lirovo.ai) for the authoritative tool reference and setup steps for specific clients.
