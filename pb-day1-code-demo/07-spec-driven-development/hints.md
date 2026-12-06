# Hint: one way to approach this in Claude Code

This is optional. It is a head start, and you are free to ignore it and take your own route.

## Before any code

1. Start Claude Code in an empty project folder and copy in the two files from [starter/](starter/).
2. Ask Claude to read both schema files and list every difference it sees, in plain language, without writing code. Compare that list with your own reading. Any change that one of you missed belongs in the spec.
3. For each difference, ask two questions. Could it fail on real data or lose information? Could it lock a busy table? Your answers become the first draft of your safety rules.

## Writing the spec

4. Fill in [spec-template.md](spec-template.md). Put the safety rules in a table, one row per rule with its trigger and severity, so each row can become one test.
5. Answer every open question in the [PRD](prd-migration-engine.md). Where you cannot decide, pick the stricter option and record it under assumptions.
6. Run the [spec-quality checklist](spec-quality-checklist.md), then commit `spec.md` before any code exists.

## Building against the spec

7. Switch to plan mode and point Claude at `spec.md`. Read the plan before approving it. A reasonable plan has separate steps for parsing, diffing, generating SQL, scoring and reporting.
8. Ask for the tests first. One test per acceptance criterion is enough to start.
9. Build in small steps and run the tests after each one.
10. When the output is wrong, find the line in the spec that allowed it. Patch the spec, then re-run.

## If you take the optional sandbox step

11. Use a throwaway database (a local `createdb` with a random name, or a container). Load v1, apply `up.sql`, apply `down.sql`, then compare the result with a fresh v1.
12. Decide in the spec how you compare two schemas before you ask Claude to write the comparison.
