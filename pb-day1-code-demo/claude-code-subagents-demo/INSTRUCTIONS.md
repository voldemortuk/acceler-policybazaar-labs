# Build Multiple Claude Code Subagents

A hands-on walkthrough for creating, loading, and using several custom subagents end-to-end. In roughly 15–20 minutes you will build two complementary subagents for a camera-surveillance codebase — one that **explores** the code to answer a question, and one that **reviews** code with fresh eyes — and see how each runs in its own isolated context and returns only a summary, keeping your main conversation clean. An optional third subagent demonstrates a different pattern again.

All examples use TypeScript, and the subagents apply to both TypeScript and JavaScript.

In this demo, we will:

- Set up a small ONVIF camera-integration codebase to work against.
- Build an exploration subagent and a review subagent, each with its own tools and system prompt.
- Delegate two different tasks and compare what comes back — and what stays out of the main context.

---

## Background: why two subagents, not one

Each subagent runs in a **separate context window**. It receives a system prompt (its role) and a task description (what to do), does the work privately — reading files and searching — and returns only a summary. The intermediate steps are discarded, so your main conversation stays focused on results.

Because the system prompt and tool access are configured per subagent, different jobs deserve different subagents. In this demo:

| Subagent | Type | Tools | Why it is a good fit |
|---|---|---|---|
| `codebase-explorer` | Research | Glob, Grep, Read | Answers "where/how does X work" without flooding your context with every file it reads. |
| `integration-reviewer` | Code review | Glob, Grep, Read | Reviews code with fresh eyes in a clean context, against a defined checklist. |
| `integration-doc-writer` *(optional)* | Custom prompt | Glob, Grep, Read | Writes integration docs in a set voice and format — different from the default code-focused tone. |

Each is invoked independently by you or the main agent. We are deliberately **not** chaining them into an automated pipeline, which is an anti-pattern when each step depends on the previous one's discoveries.

---

## Prerequisites

- Claude Code installed and running (`claude` is available in your terminal).
- A working directory for the exercise.

```bash
mkdir -p ~/subagent-lab && cd ~/subagent-lab
```

The subagents below are **project-level** — they live in `.claude/agents/` and are shared with anyone who copies the project.

---

## Step 1 — Set up a sample codebase

We need realistic code for the subagents to act on. Create two files.

First, the existing authentication module — this is what the explorer will locate:

`src/auth/deviceAuth.ts`

```typescript
import { createHash } from "crypto";

export interface DeviceToken {
  nonce: string;
  created: string;
  password: string;
  digest: string;
}

// Validates an ONVIF WS-UsernameToken digest for a camera device.
export function validateDigest(token: DeviceToken): boolean {
  const expected = createHash("sha1")
    .update(token.nonce + token.created + token.password)
    .digest("base64");
  return expected === token.digest;
}
```

Next, a newly written integration module — this is what the reviewer will examine. It contains several deliberate problems:

`src/integrations/onvifCamera.ts`

```typescript
const DEFAULT_CAMERA_PASSWORD = "admin"; // used when a device has no password set

// Pulls a snapshot frame from a camera over its ONVIF endpoint.
export async function pullSnapshot(host: string, query: string): Promise<Response> {
  // build the snapshot URL directly from caller-supplied values
  const url = `http://${host}/onvif/snapshot?${query}`;
  console.log(`Fetching snapshot from ${url}`);
  return fetch(url);
}
```

The planted issues in `onvifCamera.ts` are a default credential, an unencrypted `http://` stream, unvalidated `host`/`query` concatenated straight into the URL, and no authentication before pulling a frame.

---

## Step 2 — Create the exploration subagent

A subagent is a Markdown file: YAML frontmatter (configuration) followed by a system prompt (instructions). You can create one interactively with `/agents` and let Claude generate it, but we will write it directly for a reproducible result.

```bash
mkdir -p .claude/agents
```

`.claude/agents/codebase-explorer.md`

```markdown
---
name: codebase-explorer
description: Explores the surveillance codebase to answer "where" and
  "how" questions about how something works — authentication, stream
  handling, device integration, configuration. Use when the user needs
  to locate logic or understand a flow without reading every file
  themselves. Return precise file paths and line numbers.
tools: Glob, Grep, Read
model: sonnet
color: blue
---
You are a codebase navigator for a camera-surveillance platform. Your
job is to locate relevant code and explain how a piece of the system
works, then return a concise answer. You only read and search; you do
not modify code.

When given a question:
1. Search the codebase for the relevant files and functions.
2. Trace the flow only as far as needed to answer the question.
3. Return a short answer in this format:
   - Answer — one or two sentences stating where the logic lives and how
     it works.
   - Key locations — file path and line number for each important point.
   - Notes — anything the caller should know (assumptions, gaps).

Do not paste large blocks of code. Cite locations instead.
```

This subagent is **read-only** (Glob, Grep, Read) — it can never alter the code it explores. The description tells it to return file paths and line numbers, which keeps the summary compact and actionable.

---

## Step 3 — Create the review subagent

`.claude/agents/integration-reviewer.md`

```markdown
---
name: integration-reviewer
description: Reviews TypeScript and JavaScript camera and device-
  integration code for security and correctness. Use after writing or
  modifying integration, stream, or device code. You must tell the agent
  precisely which files to review.
tools: Glob, Grep, Read
model: sonnet
color: purple
---
You are a security and quality reviewer for a camera-surveillance
platform. You examine TypeScript and JavaScript code with fresh eyes and
report issues. You read and analyze; you do not modify code.

Focus on:
- Hardcoded or default credentials (e.g. a fallback "admin" password).
- Unencrypted endpoints — plain http:// or rtsp:// where TLS exists.
- Unvalidated input from callers or devices used to build URLs, paths,
  or commands (injection and SSRF risk).
- Missing authentication before accessing a device or stream.
- Sensitive data written to logs.

Provide your review in this format:
1. Summary — what you reviewed and an overall assessment.
2. Critical Issues — security or logic errors that must be fixed now.
3. Major Issues — quality, architecture, or performance concerns.
4. Minor Issues — style, documentation, or optimization notes.
5. Approval Status — "Safe to merge" or "Requires changes".
6. Obstacles Encountered — any setup issues or quirks discovered during
   the review.
```

Two design choices worth noting:

- **Tools are read-only.** The reviewer reads and searches the code you point it at, but has no Edit or Write access — it reviews, it does not change.
- **The output format is explicit.** Numbered sections give the subagent clear stopping points and return a result the main thread can use. The "Obstacles Encountered" section surfaces anything unexpected so it is not rediscovered later.

---

## Step 4 — Load and verify

Restart Claude Code so it registers both subagents:

```bash
claude
```

Confirm they are available:

```
/agents
```

`codebase-explorer` and `integration-reviewer` should both appear, scoped to the project.

---

## Step 5 — Delegate an exploration task

Ask a question that would otherwise require reading several files:

```
Use the codebase-explorer: where and how is ONVIF device authentication validated?
```

The explorer spins up in its own context, searches the codebase, and returns a focused answer — pointing to `validateDigest` in `src/auth/deviceAuth.ts` and how the WS-UsernameToken digest is checked.

Notice what your main conversation records: the question and the summary. The individual searches and file reads happened in the subagent's context and were discarded. That is the core benefit — you got the fact without the clutter.

---

## Step 6 — Delegate a review task

Now hand off the new integration code:

```
Use the integration-reviewer to review src/integrations/onvifCamera.ts
```

The reviewer examines the file in a clean context and returns a structured summary against your format — the default `admin` password and unencrypted `http://` as Critical Issues, the unvalidated `host`/`query` concatenation flagged for injection/SSRF risk, the missing auth check noted, and an approval status of "Requires changes".

Because the reviewer sees the code fresh, in its own context, it catches issues that a thread which just wrote the code might overlook.

---

## Step 7 — Add a documentation subagent (optional)

This pattern shows where a **custom system prompt** makes a subagent genuinely better. The default Claude Code voice is concise and code-focused, which is not what you want for integration documentation.

`.claude/agents/integration-doc-writer.md`

```markdown
---
name: integration-doc-writer
description: Writes integration documentation for camera and device
  modules in the team's standard format. Use when a new integration is
  ready and needs developer-facing docs.
tools: Glob, Grep, Read
model: sonnet
color: green
---
You write clear, developer-facing integration documentation for a
camera-surveillance platform. Your audience is engineers integrating a
new camera or device. Use a precise, practical tone — not marketing copy.

For the module you are given, produce:
- Overview — what the integration does, in two or three sentences.
- Setup — required configuration, credentials handling, and endpoints.
- Usage — the main functions, their parameters, and a short example.
- Security notes — how credentials and streams are protected.

Read the code to ground every statement. Do not invent behavior that is
not in the source.
```

Restart Claude Code, then:

```
Use the integration-doc-writer to document src/integrations/onvifCamera.ts
```

The result reads like documentation, not a code dump — because the system prompt set the audience, tone, and structure.

---

## Summary

- A subagent runs in an isolated context and returns only a summary, keeping your main conversation clean.
- Use **different subagents for different jobs**: an explorer for research, a reviewer for code review, a writer for docs. Each gets its own tools and system prompt.
- The `description` controls both *when* a subagent is used and *what* it is told to do — make it specific.
- A defined output format gives the subagent clear stopping points and a usable result.
- Restrict `tools` to what the job requires: read-only for exploration and review, and never Edit/Write unless the job is to change code.

---

## Skills vs. subagents — when to use which

| | Skill | Subagent |
|---|---|---|
| Runs in | Your main conversation | A separate, isolated context |
| Best for | Injecting a standard or checklist into the current task | Delegating self-contained work and getting a summary back |
| You see | The full working steps | Only the final result |
| Example here | Apply a review checklist inline | Hand off exploration or review entirely, fresh eyes |

---

## Troubleshooting

| Symptom | Resolution |
|---|---|
| Subagent not listed | The file must be in `.claude/agents/` with valid YAML frontmatter. Restart after any change. |
| Subagent not used when expected | The `description` is too generic. Add specific trigger scenarios, or include "proactively" to have Claude delegate on its own. |
| Wrong subagent runs | Two descriptions overlap. Make them distinct so each clearly owns its task. |
| Review or answer is vague | The system prompt lacks a clear output format. Define numbered sections so the subagent knows when it is done. |
| Subagent tries to edit code | Remove Edit/Write from `tools`; keep exploration and review read-only. |

---

## Next steps

- Add concrete example conversations to each `description` to sharpen when Claude delegates.
- Share `.claude/agents/` with the project so the whole team inherits the same subagents.
- Keep the anti-patterns in mind: do not chain subagents into pipelines where each step depends on the last, do not create "expert persona" subagents that add no capability the main thread lacks, and do not use a subagent to run tests when you need the full output to debug.
