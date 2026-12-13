# own functions

# ── yts: search YouTube with fzf and play with mpv ────────────────────────────
# Requires: yt-dlp, chafa, fzf, mpv, curl
yts() {
  _yts_api() {
    setopt local_options noglob
    if [[ "$1" =~ "^http" ]]; then
      curl -sL "$1" -o /tmp/yt_thumb && chafa --size=x14 --clear /tmp/yt_thumb
      printf "Title   : %s\nChannel : %s\nViews   : %s\n" "$2" "$3" "$4"
    else
      yt-dlp "https://www.youtube.com/results?search_query=$1" \
        --flat-playlist --playlist-items 1:20 --print \
        $'%(thumbnails.-1.url)s\t%(title)s\t%(channel)s\t%(view_count)s\t%(url)s' \
        | grep -Ev 'playlist|channel'
    fi
  }

  local api="$(typeset -f _yts_api); _yts_api"

  fzf --preview-window down --layout reverse --disabled \
    --with-shell 'zsh -c' \
    --bind "start:reload:$api fzf" \
    --bind "change:reload:sleep 0.3; $api {q}" \
    --delimiter '\t' --with-nth 2 \
    --preview "$api {1} {2} {3} {4}" \
    --bind 'enter:execute-silent(mpv {5})'
}

# ── port: what is listening on a port, optionally kill it ─────────────────────
port() {
  emulate -L zsh

  if [[ -z $1 || $1 == (help|-h|--help) ]]; then
    print -r -- "Usage: port <port> [kill [signal]]"
    print -r -- "  port 8080          what is listening on 8080"
    print -r -- "  port 3000 kill     sends TERM"
    print -r -- "  port 3000 kill 9   sends KILL"
    return 0
  fi

  [[ $1 == <1-65535> ]] || { print -u2 -r -- "invalid port: $1"; return 1 }
  (( $+commands[ss] )) || { print -u2 -r -- "ss is missing (pacman -S iproute2)"; return 1 }

  local -a rows
  rows=(${(f)"$(ss -H -ltnp "sport = :$1" 2>/dev/null)"})
  (( $#rows )) || { print -r -- "nothing listening on :$1"; return 1 }

  print -rl -- $rows

  [[ $2 == kill ]] || return 0

  local -a pids
  pids=(${(u)${(f)"$(print -rl -- $rows | grep -oE 'pid=[0-9]+' | cut -d= -f2)"}})
  (( $#pids )) || {
    print -u2 -r -- "could not read the pid (another user's process? try sudo)"
    return 1
  }

  if kill -"${3:-TERM}" $pids; then
    print -r -- "signal ${3:-TERM} → ${(j:, :)pids}"
  else
    print -u2 -r -- "could not kill ${(j:, :)pids} (sudo?)"
    return 1
  fi
}

# ── myip: local ip, public ip and approximate location ────────────────────────
myip() {
  emulate -L zsh

  if [[ $1 == (help|-h|--help) ]]; then
    print -r -- "Usage: myip"
    return 0
  fi

  local local_ip public_ip city country info

  local_ip=$(ip -4 route get 1.1.1.1 2>/dev/null |
    awk '{for (i = 1; i < NF; i++) if ($i == "src") { print $(i + 1); exit }}')
  : ${local_ip:=127.0.0.1}

  (( $+commands[curl] )) && info=$(curl -fsS -m 5 https://ipinfo.io/json 2>/dev/null)

  if [[ -n $info ]]; then
    [[ $info =~ '"ip": *"([^"]*)"' ]]      && public_ip=$match[1]
    [[ $info =~ '"city": *"([^"]*)"' ]]    && city=$match[1]
    [[ $info =~ '"country": *"([^"]*)"' ]] && country=$match[1]
  fi

  print -r -- "local  : $local_ip"
  print -r -- "public : ${public_ip:-no data}${city:+, $city}${country:+, $country}"
}
