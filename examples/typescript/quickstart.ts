/**
 * Lirovo TypeScript quickstart.
 *
 *   npm install @lirovo/sdk
 *   LIROVO_API_KEY=sk_... npx tsx quickstart.ts
 *
 * Creates a schema, runs an extraction against a video, and prints the
 * typed result. Every value in the result is evidence-linked back to the
 * source moment and modality.
 */
import { Lirovo } from "@lirovo/sdk";

const apiKey = process.env.LIROVO_API_KEY;
if (!apiKey) {
  throw new Error("Set LIROVO_API_KEY in your environment.");
}

const lirovo = new Lirovo({ apiKey });

async function main() {
  // 1. Define what you want. Reuse this schema across many jobs.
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
            required: ["decision"],
          },
        },
      },
      required: ["decisions"],
    },
  });

  // 2. Point it at a video.
  const job = await lirovo.jobs.create({
    sourceUri: "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
    schemaId: schema.id,
  });

  console.log(`Job created: ${job.id}. Waiting for result...`);

  // 3. Wait for the typed, evidence-linked result.
  const result = await lirovo.jobs.waitForResult(job.id);
  console.log(JSON.stringify(result, null, 2));
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
