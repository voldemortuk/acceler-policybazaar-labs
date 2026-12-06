# Starter files

Two schema snapshots of the same PostgreSQL database, for a small insurance policy service. All data and names are synthetic.

| File | What it is |
|---|---|
| [schema_v1.sql](schema_v1.sql) | The schema running in production today. |
| [schema_v2.sql](schema_v2.sql) | The schema the next release expects. |

Your tool reads both files and works out what changed. This folder does not say which changes are risky. Finding that out, and writing it down as rules, is part of your spec.

Both files load cleanly into an empty PostgreSQL 14+ database:

```bash
createdb migration_lab
psql -d migration_lab -v ON_ERROR_STOP=1 -f schema_v1.sql
```
