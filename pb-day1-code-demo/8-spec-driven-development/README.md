# Spec-Driven Development Lab: Database Migration Engine & Risk Analyzer

You write a spec for the use case below, build against it with Claude Code, and keep the spec and the code in step as gaps appear.

> The [Spec-Driven demo](demo/README.md) shows the same PRD → spec → code chain driven by GitHub's Spec Kit toolkit (`/speckit-constitution → /speckit-specify → /speckit-plan → /speckit-tasks → /speckit-implement`) on a different feature, a Tasks API. Run it before or after this lab to see the tool-driven form next to the manual template used here.

**Output:** A branch `migration-engine/<initials>` in your own project with `spec.md`, an implementation, and at least one passing acceptance test.

## The use case

**01 · Database Migration Engine & Risk Analyzer** (Backend / Infrastructure)

Schemas change across environments, but raw DDL keeps shipping without rollback scripts or any way to tell if it is safe.

**Core deliverable**

- Diff two schema states (`schema_v1.sql` → `schema_v2.sql`) into executable `up.sql` and `down.sql`.
- Score the migration against safety rules and output a formatted Migration Risk Report.
- *(Optional)* Run it in a sandboxed test database and prove the rollback reverts it.

If you want a head start on how to approach it in Claude Code, open [hints.md](hints.md). It is optional and you do not have to follow it.

## Setup

1. Read the PRD: [prd-migration-engine.md](prd-migration-engine.md).
2. Open the two input files in [starter/](starter/).
3. Open the spec template: [spec-template.md](spec-template.md).
4. Look at the worked example for a different feature: [example-spec.md](example-spec.md).
5. Open the spec-quality checklist: [spec-quality-checklist.md](spec-quality-checklist.md).

## Steps

### 1. Note the PRD gaps

In your [worksheet](worksheet.md), write down **three things the PRD does not answer**. These are spec-writing opportunities.

### 2. Write the spec

- Fill in the template. Save it as `spec.md` in the root of a new branch `migration-engine/<initials>`.
- Commit the spec **before** any code.
- Check the spec-quality checklist until every box is ticked.

### 3. Drive the implementation through plan mode

- Point Claude Code at `spec.md`.
- Use plan mode.
- Implement against the spec. As gaps surface, **patch the spec first, then re-run.**
- Aim for one spec iteration. The goal is to practise the loop, so a rough first version is fine.

### 4. Tests

- At minimum, one passing test for one acceptance criterion.
- Run the tool on the two starter files and read the output yourself.

### 5. Defect-to-spec trace

For each defect or rework moment, write the sentence in your [worksheet](worksheet.md):

> *"This defect traces to this spec gap."*

### 6. Lock the build

- `spec.md` committed
- Implementation committed
- Test passing locally
- `up.sql`, `down.sql` and the risk report generated from the starter files
- Confirm with the facilitator

## What "done" looks like

```
migration-engine/<initials>
├── spec.md                     # your spec
├── schema_v1.sql               # copied from starter/
├── schema_v2.sql               # copied from starter/
├── src/                        # parser, differ, generator, risk rules (layout is your call)
├── tests/                      # at least one acceptance test
└── out/
    ├── up.sql
    ├── down.sql
    └── risk-report.md          # or the format your spec chose
```
