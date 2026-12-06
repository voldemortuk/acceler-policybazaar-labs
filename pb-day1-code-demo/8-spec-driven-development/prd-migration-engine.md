# PRD: Database Migration Engine & Risk Analyzer

**Status:** Draft (on purpose, your spec fills the gaps).
**Track:** Backend / Infrastructure.
**Owner:** Platform team.
**Audience:** Backend engineers who ship schema changes, and the reviewers who approve them.

## Problem

Schemas change across environments, but raw DDL keeps shipping without rollback scripts or any way to tell if it is safe.

Two failure modes come up again and again:

1. **No way back.** A hand-written `ALTER TABLE` goes out with the release. When the release is rolled back, the team has no script that restores the old schema, so the on-call engineer writes one under pressure.
2. **Unsafe by surprise.** A change that looked harmless in review locks a large table or destroys a column that another service still reads.

We need a tool that produces the migration and its rollback from the two schema states, and tells the reviewer how risky the migration is before it runs.

## Users

- **Backend engineers** who change a schema file and need a migration to ship with it.
- **Reviewers and on-call engineers** who decide whether a migration is safe to run, and when.

## Goals

- Given two schema states, produce an executable forward migration and an executable rollback.
- Score the migration against a set of safety rules and explain every finding.
- Give the reviewer one report they can read in a pull request.

## Core deliverable

1. Diff two schema states (`schema_v1.sql` → `schema_v2.sql`) into executable `up.sql` and `down.sql`.
2. Score the migration against safety rules and output a formatted **Migration Risk Report**.
3. *(Optional)* Run it in a sandboxed test database and prove the rollback reverts it.

Sample inputs are in [starter/](starter/).

## Non-goals

- Data migrations and backfills (moving or transforming rows).
- Dialects other than PostgreSQL.
- Running migrations against a shared or production database.
- A web UI. This release is a command-line tool.

## High-level requirements

- The tool reads two `.sql` files containing `CREATE TABLE` and `CREATE INDEX` statements.
- `up.sql` applied to a database at v1 produces a schema equivalent to v2.
- `down.sql` applied after `up.sql` produces a schema equivalent to v1.
- Every statement in `up.sql` is checked against the safety rules.
- Each finding in the Migration Risk Report names the rule and the statement it fired on, with a severity.
- The report ends with one overall verdict a reviewer can act on.

## Open questions (deliberately left)

> The PRD does not answer these on purpose. Your spec must.

- Which safety rules exist, and what severity does each one carry?
- How do individual findings roll up into the overall score or verdict?
- A column disappears from a table and a new one of the same type appears. Is that a rename or a drop plus an add? How does the tool decide, and what does it do when it cannot tell?
- `down.sql` can restore a dropped column or table, but the data in it is gone. How does the tool represent a rollback that restores structure only?
- What does "schema equivalent" mean? Column order and constraint names can differ between two schemas that behave the same.
- In what order are statements emitted when tables depend on each other through foreign keys?
- What format is the report in, and where is it written?
- What does the tool do, and what exit code does it return, when an input file contains a statement it does not understand?

## Constraints

- PostgreSQL 14+ dialect.
- The diff and the risk report must work without a live database. Only the optional sandbox step may connect to one.
- The sandbox step must use a throwaway database or container that the tool creates and removes itself.
- The tool must be deterministic: the same two inputs always produce byte-identical `up.sql`, `down.sql` and report.
- Language is your choice (Python or TypeScript). No ORM migration framework doing the diff for you.

## Acceptance signals (from a reviewer's view)

- Running the tool on the two starter files produces `up.sql`, `down.sql` and a risk report with no manual editing.
- A change that would destroy data is called out in the report by name.
- A change that is purely additive and safe is not flagged.
- Running the tool with the same file as both inputs produces an empty migration and a clean report.
- *(Optional)* The sandbox run shows the schema after `up.sql` then `down.sql` matches v1.
