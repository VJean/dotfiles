#!/usr/bin/env bash
# wssh: interactive ssh login that first pushes the current macOS light/dark
# mode to the remote box, so remote nvim (init.lua theme-sync) starts in the
# right catppuccin flavour. Interactive logins only: any remote command given
# as an argument is replaced by the theme push + login shell.
wssh() {
    if [[ $# -eq 0 ]]; then
        echo "usage: wssh [ssh options] [user@]host" >&2
        return 1
    fi
    local mode
    mode=$(cat ~/.cache/theme-mode 2>/dev/null || echo dark)
    command ssh -t "$@" \
        "mkdir -p ~/.cache && printf '%s' '$mode' > ~/.cache/theme-mode && exec \$SHELL -l"
}
