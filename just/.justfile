# ========= global config =========
[no-cd]
default:
  @just --list --unsorted

# ========= git worktree workflow =========
# new git worktree: j wt ISSUE_123 [base]
[no-cd]
wt ISSUE BASE='master':
  git worktree add "{{ISSUE}}" "{{BASE}}" -b "{{ISSUE}}"
  cd "{{ISSUE}}" && just i

# remove git worktree: j rwt ISSUE_123
[no-cd]
rwt ISSUE:
  git worktree remove "{{ISSUE}}" --force
  git branch -D "{{ISSUE}}" 2>/dev/null || true

# ========= pnpm commands =========
# install dependencies with pnpm
[no-cd]
i:
  pnpm install

# run server with pnpm
[no-cd]
s:
  pnpm run serve

# run dev with pnpm
[no-cd]
d:
  pnpm run dev

# build project with pnpm
[no-cd]
b:
  pnpm run build

# deploy project with pnpm
[no-cd]
deploy: b
  pnpm run deploy
   
# ========= git utilities =========
# open repo in browser
[no-cd]
web:
  #!/usr/bin/env bash
  set -euo pipefail
  remote="$(git remote get-url origin)"
  case "$remote" in
    git@*:*)
      path="${remote#git@}"
      url="https://${path/:/\/}"
      ;;
    ssh://git@*/*)
      url="https://${remote#ssh://git@}"
      ;;
    *)
      url="$remote"
      ;;
  esac
  url="${url%.git}"
  echo ">> $url"
  xdg-open "$url" >/dev/null 2>&1 &

# ========= editors =========
# open with helix
[no-cd]
helix:
  helix .
