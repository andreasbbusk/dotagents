# dotagents

My agent setup: skills, hooks and global instructions for every coding agent I use. Install it once per machine. After that, a push here reaches every project on the next session.

## Install

```sh
git clone https://github.com/andreasbbusk/dotagents ~/.dotagents
~/.dotagents/install.sh
```

Needs `git`, `jq` and `npx`. The script only touches agents that are installed (it checks for their config folder), and it is safe to re-run.

## What it does

- **Instructions.** `AGENTS.md` is linked as `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/.gemini/GEMINI.md` and `~/.config/opencode/AGENTS.md`. Any file already there is kept as `<name>.before-dotagents`.
- **Skills.** Every line in `skills.txt` is installed globally with [`npx skills`](https://github.com/vercel-labs/skills), which links each skill into every agent's skills folder. My own skills live in `skills/`. Other people's skills are listed by their source repo, never copied.
- **Hooks.** `hooks/hooks.json` (Claude Code and Codex, which share one format) and `hooks/cursor.json` are merged into each agent's settings. Hooks from other tools are left alone, and the previous file is kept as `<name>.bak-dotagents`.

## Updating

`hooks/update.sh` runs detached at the start of every session. It runs `git pull` on `~/.dotagents`. If anything changed, it re-runs `install.sh`.

Skills are not updated on a schedule. Run `npx skills update -g` by hand and review what changed.

Instructions and hooks are symlinked or point into this repo, so they apply as soon as the pull lands. The log is in `~/.dotagents/.git/dotagents-update.log`.

## Adding things

- **Own skill:** add `skills/<name>/SKILL.md` and push.
- **Someone else's skill:** add or extend a line in `skills.txt` (`owner/repo skill...`) and push.
- **Hook:** put the script in `hooks/` and register it in `hooks/hooks.json` and `hooks/cursor.json`. Make sure its command contains `.dotagents`, which is how a re-install finds and replaces its own entries.

Anything private (work data, client names, secrets) does not belong here. This repo is public.
