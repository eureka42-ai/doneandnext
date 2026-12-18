# Doneandnext by eureka42

A Claude Code plugin that never lets a project lose its thread.

- `/doneandnext:save` studies the project (idea, stack, commits, merges, branches, tags, PRs, deploys, TODOs and the current conversation) and writes a detailed `DONEANDNEXT.md` at the project root: **the idea, what is done, what comes next**.
- When you open Claude Code in that folder, the plugin loads `DONEANDNEXT.md` automatically and Claude continues exactly where it stopped. If commits were made after the file was saved, Claude is warned about them.

## Install

```
/plugin marketplace add <github-user>/doneandnext
/plugin install doneandnext@eureka42
```

Test locally without installing:

```
claude --plugin-dir /path/to/doneandnext
```

## Use

1. In any project: `/doneandnext:save` (or just say "save progress").
2. Close Claude. Open it again in the same folder: it resumes from "Next steps".

Commit `DONEANDNEXT.md` if you want the team (or another computer) to share the same handoff.

---

## Português

Plugin para o Claude Code que guarda o fio da meada de cada projeto.

- `/doneandnext:save` estuda o projeto e escreve um `DONEANDNEXT.md` detalhado: a ideia, o que já foi feito (commits, merges, deploys) e o que falta fazer.
- Ao abrir o Claude Code na pasta, o plugin lê o arquivo sozinho e o Claude continua exatamente de onde parou.

License: MIT
