#!/bin/sh
# shellcheck disable=SC1010 # "do" to podkomenda rex, nie pętla

set -eu

if [ -z "${REX_CLIENT:-}" ]; then
    # shortcut: czyta tabelę z `rex client ls`; gdy Rex opisze JSON tej komendy, przejść na JSON
    live=$(rex client ls | awk '$0 ~ / app / && $0 !~ /connection lost/ {print $NF}')
    [ "$(printf '%s\n' "$live" | grep -c .)" -eq 1 ] && export REX_CLIENT="$live"
fi

rex do client.theme.import path="$HOME/.config/ghostty/themes/better_dracula"
rex do client.setting.interface.appearance.scheme value=dark
rex do client.setting.interface.appearance.tint value=true
rex do client.setting.interface.toolbar.layout value=left
rex do client.setting.interface.app_icon.selection value=spook
rex do client.setting.terminal.typography.font value="MesloLGL Nerd Font"
rex do client.setting.terminal.typography.size value=12
rex do client.setting.terminal.cursor.style value=bar
rex do client.setting.terminal.cursor.shaders value=true
rex do client.setting.terminal.cursor.shader value=comet
rex do client.setting.terminal.scrolling.smooth value=true
rex do client.setting.terminal.colors.contrast value=true
rex do client.setting.terminal.selection.copy_on_select value=true
rex do client.setting.remote_hosts.ssh.agent value=custom
rex do client.setting.remote_hosts.ssh.custom_path value="$HOME/.bitwarden-ssh-agent.sock"

cat <<'EOF'
Gotowe. Ręcznie w Settings (brak akcji w Rex):
- Terminal > Permissions > Clipboard read access: Ask
EOF
