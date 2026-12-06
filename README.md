# Acceler × Policybazaar Labs

Hands-on labs for the Policybazaar Agentic AI Engineering Program.

## Day 1: [pb-day1-code-demo/](pb-day1-code-demo/)

| # | Lab | Folder | Solution |
|---|---|---|---|
| 00 | Prompt engineering interactive tutorial | [00-prompt-engineering/](pb-day1-code-demo/00-prompt-engineering/) | `notebooks_solved/` in the same folder |
| 01 | Claude Code context management | [01-context-management/](pb-day1-code-demo/01-context-management/) | Walkthrough only, no solution files |
| 02 | The CLAUDE.md file | [02-claude-md/](pb-day1-code-demo/02-claude-md/) | [`solutions` branch](https://github.com/voldemortuk/acceler-policybazaar-labs/tree/solutions/pb-day1-code-demo/02-claude-md) |
| 03 | Subagents | [03-subagents/](pb-day1-code-demo/03-subagents/) | [`solutions` branch](https://github.com/voldemortuk/acceler-policybazaar-labs/tree/solutions/pb-day1-code-demo/03-subagents) |
| 04 | Skills | [04-skills/](pb-day1-code-demo/04-skills/) | [`solutions` branch](https://github.com/voldemortuk/acceler-policybazaar-labs/tree/solutions/pb-day1-code-demo/04-skills) |
| 05 | MCP | [05-mcp/](pb-day1-code-demo/05-mcp/), guide in [MCP.docx](pb-day1-code-demo/05-mcp/MCP.docx) | The project in the folder is the completed build |
| 06 | Hooks | [06-hooks/](pb-day1-code-demo/06-hooks/), guide in [Hooks.docx](pb-day1-code-demo/06-hooks/Hooks.docx) | Walkthrough in `Hooks.docx`; `task.md` is the demo prompt |
| 07 | Spec-driven development: Database Migration Engine & Risk Analyzer | [07-spec-driven-development/](pb-day1-code-demo/07-spec-driven-development/) | Open-ended build, no reference solution |

## Starter and solutions

`main` holds the starter state of every lab. The `solutions` branch holds the same tree with the finished work for labs 02, 03 and 04 added in place:

```bash
git clone https://github.com/voldemortuk/acceler-policybazaar-labs.git
cd acceler-policybazaar-labs

# see a solution without leaving main
git diff main origin/solutions --stat

# or switch to the solved tree
git switch solutions
```

Each lab is self-contained. Open the lab's own folder in Claude Code (`cd pb-day1-code-demo/02-claude-md && claude`) so its `CLAUDE.md` and `.claude/` settings apply.
