# Worksheet: Spec-Driven Development

Fill this in during the lab. Keep it open in a split editor or print it. Write in it.

## Exercise 1: Read the PRD

Open [prd-migration-engine.md](prd-migration-engine.md) and the two files in [starter/](starter/).

List three things the PRD does **not** answer:

1.
2.
3.

List the changes you can see between `schema_v1.sql` and `schema_v2.sql`, and mark the ones you think are risky:

| Change | Risky? | Why |
|---|---|---|
| | | |
| | | |
| | | |
| | | |

## Exercise 2: Write the spec

Use [spec-template.md](spec-template.md). Commit it as `spec.md` on your `migration-engine/<initials>` branch.

Check off the spec-quality items in [spec-quality-checklist.md](spec-quality-checklist.md).

## Exercise 3: Implement, then iterate the spec once

Run the agent against the spec. As gaps surface, **patch the spec first, then re-run.** Do not patch the code without patching the spec.

| Spec gap | Defect that surfaced | Fix in spec |
|---|---|---|
| | | |
| | | |
| | | |

For each row above, be able to say out loud in one sentence: *"This defect traces to this spec gap."*

## Exercise 4: Lock the build

- [ ] `spec.md` committed
- [ ] Implementation committed on `migration-engine/<initials>`
- [ ] At least one acceptance test passing
- [ ] `up.sql`, `down.sql` and the risk report generated from the starter files
- [ ] *(Optional)* Sandbox run shows the rollback restores v1
