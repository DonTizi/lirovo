# Lirovo

**The structured-extraction layer for video.**

Lirovo turns any video into queryable, structured data, defined by any schema you specify, delivered wherever your work already lives. It is to video what Firecrawl is to the web and what Plaid is to banking: a primitive other products are built on top of, exposed at once as an API for developers, an MCP server for agents, and apps for everyone else.

Where other tools output flat transcripts, generic summaries, or closed-loop workflows, Lirovo lets you define exactly what you want (speakers and talk-time, decisions with owners, KPIs mentioned, contradictions between claims and slides, action items, any schema at all) and returns typed JSON with evidence-linked timestamps back to the source moment and modality.

- **Website:** https://lirovo.ai
- **Docs:** https://docs.lirovo.ai
- **API:** https://api.lirovo.ai
- **Status / support:** open an issue in this repo

---

## This repository

This is the **public home for Lirovo**: issue tracking, feature requests, examples, the SDK quickstart, and the changelog. The Lirovo service source code is not hosted here. Use this repo to:

- **Report a bug** you hit against the API, SDK, MCP server, or apps
- **Request a feature** or a new extraction capability
- **Ask "can Lirovo extract X from Y?"** via a schema request (these feed our eval library directly)
- **Suggest a documentation** fix or improvement
- **Browse runnable examples** in [`examples/`](examples/)

Open an issue from the [Issues tab](../../issues/new/choose). For security reports, see [SECURITY.md](SECURITY.md). For what changed and when, see [CHANGELOG.md](CHANGELOG.md).

---

## What you can do with it

You give Lirovo a video and a schema. It runs an evidence-grounded pipeline (audio transcription, scene detection, frame dedup, vision, cross-modal reasoning, a temporal knowledge graph) and hands back typed JSON. Every extracted value points back to a source moment and modality, so you can always trace a claim to the second it was made.

A few of the things people extract:

- Speakers, diarization, and talk-time splits
- Decisions, owners, and action items from meetings
- KPIs and figures mentioned out loud or shown on a slide
- Contradictions between what was said and what was on screen
- Chapter and topic structure for long-form content
- Anything else you can describe as a schema

---

## Quickstart

### 1. Get an API key

Sign up at [lirovo.ai](https://lirovo.ai) and create a key from your dashboard.

### 2. Install the SDK

```bash
npm install @lirovo/sdk
```

### 3. Run an extraction

```ts
import { Lirovo } from "@lirovo/sdk";

const lirovo = new Lirovo({ apiKey: process.env.LIROVO_API_KEY! });

// Define what you want once, reuse the schema across jobs.
const schema = await lirovo.schemas.create({
  name: "meeting-decisions",
  schema: {
    type: "object",
    properties: {
      decisions: {
        type: "array",
        items: {
          type: "object",
          properties: {
            decision: { type: "string" },
            owner: { type: "string" },
          },
        },
      },
    },
  },
});

// Point it at a video.
const job = await lirovo.jobs.create({
  sourceUri: "https://youtube.com/watch?v=...",
  schemaId: schema.id,
});

// Wait for the typed result, evidence-linked back to the source.
const result = await lirovo.jobs.waitForResult(job.id);
console.log(result);
```

Prefer raw HTTP, Python, or an agent integration? See [`examples/`](examples/) for curl, TypeScript, and MCP samples, and [docs.lirovo.ai](https://docs.lirovo.ai) for the full reference.

---

## For agents (MCP)

Lirovo ships an MCP server so your agents can extract from video as a tool. Point your MCP client at the Lirovo MCP endpoint and authenticate over OAuth. The agent gets tools to create schemas, run extractions, and pull transcripts, frames, vision output, and the knowledge graph. See [`examples/mcp/`](examples/mcp/) and [docs.lirovo.ai](https://docs.lirovo.ai) for setup.

---

## Surfaces

| Surface | What it is | Where |
| --- | --- | --- |
| Developer API | The REST API every other surface is built on | https://api.lirovo.ai |
| TypeScript SDK | `@lirovo/sdk` on npm | [`examples/typescript`](examples/typescript) |
| MCP server | Video extraction as agent tools, over OAuth | [`examples/mcp`](examples/mcp) |
| Consumer app | Template-driven extraction, no schemas required | https://lirovo.ai |
| Docs | Full API reference, guides, architecture | https://docs.lirovo.ai |

---

## Reporting issues

Use the [issue templates](../../issues/new/choose):

- **Bug report** for something that does not work the way it should. Include a trace ID from the API response if you have one, it speeds up debugging dramatically.
- **Feature request** for a new capability. Describe the problem first, the solution second.
- **Schema / extraction request** for "can Lirovo extract X from Y?". These feed our eval fixture library, so the more concrete the better.
- **Documentation** for fixes and improvements to the docs.

Security vulnerabilities should never be filed as public issues. See [SECURITY.md](SECURITY.md).

---

## License

The example code and SDK references in this repository are released under the [MIT License](LICENSE). The Lirovo service itself is a commercial product governed by its [Terms of Service](https://lirovo.ai/legal/terms).
