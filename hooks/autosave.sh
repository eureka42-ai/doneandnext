#!/usr/bin/env bash
# Stop hook: if the project changed since the last save, make Claude update DONEANDNEXT.md before it stops.
input=$(cat)
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
# shortcut: only git projects are tracked (change detection uses git); add an mtime scan if non-git folders need it.
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
[ "${DONEANDNEXT_OFF:-}" = "1" ] && exit 0

gitdir=$(git rev-parse --absolute-git-dir)
mark="$gitdir/doneandnext-fingerprint"
# Fingerprint of the work: HEAD + changed files + their diff + untracked names. DONEANDNEXT.md itself is ignored.
fp=$( { git rev-parse HEAD 2>/dev/null
        git status --porcelain -- . ':(exclude)DONEANDNEXT.md'
        git diff HEAD -- . ':(exclude)DONEANDNEXT.md' 2>/dev/null
      } | shasum | cut -d' ' -f1 )

# Second stop of the same turn: Claude already saved (or chose not to). Record and let it stop; avoids loops.
if printf '%s' "$input" | grep -q '"stop_hook_active" *: *true'; then
  echo "$fp" > "$mark"
  exit 0
fi

[ -f "$mark" ] && [ "$(cat "$mark")" = "$fp" ] && exit 0

# First time in a repo without the file and nothing changed: stay quiet.
if [ ! -f "$mark" ] && [ ! -f DONEANDNEXT.md ] && [ -z "$(git status --porcelain)" ]; then
  echo "$fp" > "$mark"
  exit 0
fi

cat <<'EOF'
{"decision":"block","reason":"Doneandnext autosave: the project changed since DONEANDNEXT.md was last saved. Use the doneandnext:save skill in quick mode now (update only what this work changed; create the full file if it does not exist). Then end your reply with this exact line on its own: ✅ Done and Next salvou o progresso"}
EOF
