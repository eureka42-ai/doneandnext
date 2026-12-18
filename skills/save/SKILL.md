---
name: save
description: Create or update DONEANDNEXT.md, a detailed handoff file with the project's idea, everything already done (commits, merges, branches, tags, deploys, decisions) and what still needs to be done, so the next session resumes exactly where this one stopped. Use when the user runs /doneandnext:save, says "save progress", "salvar progresso", "where did we stop", "document what was done", or when a meaningful chunk of work (commit, merge, deploy, important decision) just finished.
---

# Doneandnext: save the project state

Write `DONEANDNEXT.md` at the project root. Another Claude session, with no memory of this conversation, must be able to read it and continue the work with no questions. Be detailed and concrete: names, paths, commands, URLs, versions, dates. Never vague ("improved stuff").

Write the file in the language the user speaks with you. Keep section headings as in the template.

## Quick mode (automatic saves)

When the Doneandnext autosave asks for a save and `DONEANDNEXT.md` already exists, do not redo the full analysis. Run only `git status --short`, `git log --oneline -5` and `git rev-parse --short HEAD`. Then edit the file in place: update "Where we stopped", add what this work did to "Done", fix "Next steps", "Git" and "Deploys" if they changed, refresh the header and the `<!-- last-commit: ... -->` footer. Then end your reply with the line the autosave asked for. If the file does not exist yet, do the full process below.

## 1. Gather facts (run what applies, skip what fails)

- **Existing file**: if `DONEANDNEXT.md` exists, read it first. Update it; never drop history, decisions or open items that are still true.
- **This conversation**: the richest source. What was asked, decided, tried, abandoned, and why. What is half done right now.
- **Idea and stack**: `README*`, `CLAUDE.md`, `AGENTS.md`, `package.json` / `pyproject.toml` / `composer.json` / `go.mod` / `Cargo.toml`, folder structure (`ls`, top two levels).
- **Git**:
  - `git status --short` and `git stash list` (uncommitted work matters most)
  - `git branch -a -vv`, `git remote -v`
  - `git log --all --graph --oneline --decorate -50`
  - `git log --merges --oneline -20` (merges)
  - `git tag --sort=-creatordate | head -20` (releases)
  - `git rev-parse --short HEAD` (goes into the file footer)
- **GitHub** (only if `gh` is installed and logged in): `gh pr list --state all --limit 20`, `gh release list --limit 10`, `gh run list --limit 10`, `gh issue list --limit 20`.
- **Deploys**: look for `wrangler.toml`/`wrangler.jsonc`, `vercel.json`, `netlify.toml`, `fly.toml`, `Dockerfile`, `.github/workflows/*`, `firebase.json`, FTP or deploy scripts, `package.json` scripts named deploy/publish/release. Record where it deploys, how (exact command), the public URL, and the last known deploy (from CI runs, release tags, or this conversation). Never copy secrets, tokens or passwords: name the variable, not its value.
- **Pending work**: `grep -rn "TODO\|FIXME\|HACK" --exclude-dir={node_modules,.git,dist,build,vendor} . | head -40`, failing tests or build if cheap to run, open issues.

## 2. Write DONEANDNEXT.md with this template

```markdown
# DONEANDNEXT — <project name>

> Updated: <YYYY-MM-DD HH:MM> · Branch: <branch> · Last commit: <short hash> "<message>"

## Where we stopped
<2–5 sentences: the exact state right now, what was being done at the end of the last session, anything half done or uncommitted.>

## Next steps
1. **<first concrete action>** — <how: files, commands, acceptance criteria>
2. ...
<Ordered by priority. The first item is what the next session does first.>

## The idea
<What the project is, for whom, the problem it solves, the end goal.>

## Stack and structure
- Languages / frameworks / main dependencies with versions
- Key folders and files and what each does
- How to run locally, test, build (exact commands)

## Done
### <YYYY-MM-DD> — <milestone>
- <what was done, with commit hashes / PR numbers / files>
<Newest first. Group by date or milestone.>

## Git
- Remote(s): ...
- Branches: <name — purpose — merged or not>
- Recent merges and PRs: ...
- Tags / releases: ...
- Uncommitted changes: <list or "none">

## Deploys
| Where | How (command) | URL | Last deploy | Status |
|---|---|---|---|---|

## Decisions and why
- <decision> — <reason>. <alternatives rejected>

## Known problems and risks
- ...

## Notes for the next session
<Traps, accounts to check before publishing, credentials needed (names only), user preferences for this project.>

<!-- last-commit: <full or short hash of HEAD> -->
```

Leave out a section only if it truly does not apply (for example no deploys yet: write "No deploys yet").

The `<!-- last-commit: ... -->` footer is required: on the next start the plugin uses it to warn about commits made after the file was saved. If the folder is not a git repository, omit the footer.

## 3. Finish

- Do not commit the file unless the user asks.
- Tell the user in two or three lines: the file was saved, where the project stands, and the first next step.
