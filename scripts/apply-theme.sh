#!/data/data/com.termux/files/usr/bin/bash
# apply-theme.sh — Terapkan tema distro ke Termux.
# Pakai: bash apply-theme.sh <ubuntu|debian|nethunter|linux>
# Yang diubah: ~/.termux/colors.properties, ~/.p10k.zsh (aksen),
# ~/.termux-linux-themes-current (info tema aktif). Lalu termux-reload-settings.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
THEME="${1:-}"

tema_info() {
    grep -E "^${1}\|" "$REPO_DIR/themes/themes.conf" 2>/dev/null | head -n 1
}

if [ -z "$THEME" ]; then
    echo "Pakai: bash apply-theme.sh <ubuntu|debian|nethunter|linux>"
    echo "Tema tersedia:"
    cut -d'|' -f1,2 "$REPO_DIR/themes/themes.conf" | sed 's/|/ — /'
    exit 1
fi

BARIS=$(tema_info "$THEME")
if [ -z "$BARIS" ]; then
    echo "[ERROR] Tema tidak dikenal: $THEME"
    echo "Tema tersedia: $(cut -d'|' -f1 "$REPO_DIR/themes/themes.conf" | tr '\n' ' ')"
    exit 1
fi

IFS='|' read -r KEY LABEL NEOFETCH FIGLET ACCENT _WARNA <<< "$BARIS"
COLORS_FILE="$REPO_DIR/themes/$KEY.colors"
if [ ! -f "$COLORS_FILE" ]; then
    echo "[ERROR] File warna tidak ditemukan: $COLORS_FILE"
    exit 1
fi

mkdir -p "$HOME/.termux"

# 1. Warna terminal.
cp -f "$COLORS_FILE" "$HOME/.termux/colors.properties"
echo "Warna $LABEL diterapkan ke ~/.termux/colors.properties"

# 2. Aksen prompt Powerlevel10k (ganti semua baris "# ACCENT" di template).
if [ -f "$REPO_DIR/themes/p10k.zsh.template" ]; then
    sed "s|^typeset -g POWERLEVEL9K_OS_ICON_FOREGROUND=.* # ACCENT|typeset -g POWERLEVEL9K_OS_ICON_FOREGROUND=$ACCENT # ACCENT|; s|^typeset -g POWERLEVEL9K_DIR_FOREGROUND=.* # ACCENT|typeset -g POWERLEVEL9K_DIR_FOREGROUND=$ACCENT # ACCENT|; s|^typeset -g POWERLEVEL9K_DIR_SHORTENED_FOREGROUND=.* # ACCENT|typeset -g POWERLEVEL9K_DIR_SHORTENED_FOREGROUND=$ACCENT # ACCENT|; s|^typeset -g POWERLEVEL9K_DIR_ANCHOR_FOREGROUND=.* # ACCENT|typeset -g POWERLEVEL9K_DIR_ANCHOR_FOREGROUND=$ACCENT # ACCENT|" \
        "$REPO_DIR/themes/p10k.zsh.template" > "$HOME/.p10k.zsh"
    echo "Aksen prompt Powerlevel10k: $ACCENT"
else
    echo "[PERINGATAN] Template p10k tidak ditemukan — prompt tidak diubah."
fi

# 3. Simpan info tema aktif (dibaca motd.sh + menu.sh).
CURRENT="$HOME/.termux-linux-themes-current"
FONT_LAMA=""
[ -f "$CURRENT" ] && FONT_LAMA=$(grep -E "^FONT=" "$CURRENT" 2>/dev/null | cut -d= -f2 || true)
{
    echo "THEME=$KEY"
    echo "LABEL=\"$LABEL\""
    echo "NEOFETCH_DISTRO=$NEOFETCH"
    echo "FIGLET_TEXT=$FIGLET"
    echo "ACCENT=$ACCENT"
    echo "FONT=${FONT_LAMA:-meslo}"
    echo "MOTD=on"
} > "$CURRENT"

# 4. Terapkan warna langsung (tanpa restart).
if command -v termux-reload-settings >/dev/null 2>&1; then
    termux-reload-settings
    echo "Pengaturan Termux dimuat ulang."
else
    echo "[INFO] termux-reload-settings tidak ditemukan — tutup Termux sepenuhnya lalu buka lagi."
fi

echo ""
echo "Tema $LABEL aktif! Buka sesi Termux baru untuk melihat prompt barunya."
echo "Ganti tema lain kapan saja: bash $REPO_DIR/scripts/menu.sh"
