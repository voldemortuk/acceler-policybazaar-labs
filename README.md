# Acceler × Policybazaar Labs

Hands-on labs for the Policybazaar Agentic AI Engineering Program.

## Day 1: [pb-day1-code-demo/](pb-day1-code-demo/)

| # | Lab | Folder | Solution |
|---|---|---|---|
| 1 | Prompt engineering interactive tutorial | [1-prompt-engineering/](pb-day1-code-demo/1-prompt-engineering/) | `notebooks_solved/` in the same folder |
| 2 | Claude Code context management | [2-context-management/](pb-day1-code-demo/2-context-management/) | Walkthrough only, no solution files |
| 3 | The CLAUDE.md file | [3-claude-md/](pb-day1-code-demo/3-claude-md/) | [`solutions` branch](https://github.com/voldemortuk/acceler-policybazaar-labs/tree/solutions/pb-day1-code-demo/3-claude-md) |
| 4 | Subagents | [4-subagents/](pb-day1-code-demo/4-subagents/) | [`solutions` branch](https://github.com/voldemortuk/acceler-policybazaar-labs/tree/solutions/pb-day1-code-demo/4-subagents) |
| 5 | Skills | [5-skills/](pb-day1-code-demo/5-skills/) | [`solutions` branch](https://github.com/voldemortuk/acceler-policybazaar-labs/tree/solutions/pb-day1-code-demo/5-skills) |
| 6 | MCP | [6-mcp/](pb-day1-code-demo/6-mcp/), guide in [MCP.docx](pb-day1-code-demo/6-mcp/MCP.docx) | The project in the folder is the completed build |
| 7 | Hooks | [7-hooks/](pb-day1-code-demo/7-hooks/), guide in [Hooks.docx](pb-day1-code-demo/7-hooks/Hooks.docx) | Walkthrough in `Hooks.docx`; `task.md` is the demo prompt |
| 8 | Spec-driven development: Database Migration Engine & Risk Analyzer | [8-spec-driven-development/](pb-day1-code-demo/8-spec-driven-development/) | Open-ended build, no reference solution |

## Starter and solutions

`main` holds the starter state of every lab. The `solutions` branch holds the same tree with the finished work for labs 3, 4 and 5 added in place:

```bash
git clone https://github.com/voldemortuk/acceler-policybazaar-labs.git
cd acceler-policybazaar-labs

# see a solution without leaving main
git diff main origin/solutions --stat

# or switch to the solved tree
git switch solutions
```

Each lab is self-contained. Open the lab's own folder in Claude Code (`cd pb-day1-code-demo/3-claude-md && claude`) so its `CLAUDE.md` and `.claude/` settings apply.
