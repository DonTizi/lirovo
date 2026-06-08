# Changelog

Public, user-facing changes to the Lirovo platform. For the full API reference, see [docs.lirovo.ai](https://docs.lirovo.ai).

## 2026-06

- **Claim web-verification (Fact-check axis).** Opt-in, best-effort verification that grounds extracted claims against the live web and returns a verdict plus citations. Available via `GET /v1/jobs/{id}/verification`.
- **MCP server.** Lirovo is now available as an MCP server so agents can extract from video as a tool, authenticated over OAuth.
- **Billing.** Self-serve checkout and plan management.

## 2026-05

- **v1.0 production launch.** Lirovo is live on `api.lirovo.ai`.
- **Platform hardening.** Per-tenant cost caps, SSRF protection on job sources, per-model circuit breakers, API versioning (`Accept-Version`), webhook signing-secret rotation, idempotency keys on job creation, and automated backups.
- **Knowledge graph (Pass A).** Extractions now build a compact temporal knowledge graph. Retrieve it via `GET /v1/jobs/{id}/graph`, and pull evidence spans via `GET /v1/jobs/{id}/evidence`.
- **Visual stage.** Scene detection, perceptual-hash frame dedup, and vision over deduplicated frames, fused with the transcript for cross-modal reasoning.
- **Real extraction engine.** Audio transcription plus a reasoning step, running on a container-backed pipeline with per-job cost guards.
- **Soft-delete, cancel, and webhooks.** DELETE endpoints across schemas, destinations, and jobs; cooperative job cancel; and HMAC-signed webhook delivery with retry-and-backoff.

## Earlier

- **API foundation.** The Developer API, schema registry, destinations, jobs, the extraction workflow, and the official TypeScript SDK (`@lirovo/sdk`).

---

For a precise, machine-readable view of API versions, use the `Accept-Version` header and the `X-Lirovo-Api-Version` response header. See the [versioning guide](https://docs.lirovo.ai) for details.
