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
