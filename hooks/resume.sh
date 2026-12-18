#!/usr/bin/env bash
# SessionStart: whatever this prints becomes context for Claude.
f="DONEANDNEXT.md"
[ -f "$f" ] || exit 0

echo "== Doneandnext by eureka42 =="
echo "This project has a $f handoff file. Read it below and continue EXACTLY where it stopped:"
echo "start with the first item of 'Next steps' unless the user asks for something else."
echo "Briefly tell the user where the project stands and what you will do next."
echo "Doneandnext saves automatically: after you change the project you will be asked to update $f."
echo

# Show work that happened after the file was last saved, so Claude is not fooled by a stale handoff.
saved=$(sed -n 's/.*<!-- last-commit: \([0-9a-f]\{7,40\}\) -->.*/\1/p' "$f" | head -1)
if [ -n "$saved" ] && git rev-parse --git-dir >/dev/null 2>&1; then
  newer=$(git log --oneline "$saved"..HEAD 2>/dev/null | head -30)
  if [ -n "$newer" ]; then
    echo "WARNING: these commits happened after $f was saved. Account for them and update the file:"
    echo "$newer"
    echo
  fi
fi

cat "$f"
