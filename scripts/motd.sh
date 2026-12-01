#!/data/data/com.termux/files/usr/bin/bash
# motd.sh — Banner + info sistem setiap buka Termux.
# Dibaca otomatis dari .zshrc (kalau MOTD=on). Bisa juga dijalankan manual:
#   bash motd.sh
# Info tema aktif dibaca dari ~/.termux-linux-themes-current.
CURRENT="$HOME/.termux-linux-themes-current"
THEME="linux"
LABEL="Linux"
NEOFETCH_DISTRO="tux"
FIGLET_TEXT="LINUX"
ACCENT="#33FF66"
MOTD="on"
if [ -f "$CURRENT" ]; then
    # shellcheck disable=SC1090
    source "$CURRENT" 2>/dev/null || true
fi
[ "${MOTD:-on}" = "off" ] && exit 0

# Banner besar (figlet kalau ada, kalau tidak pakai teks biasa).
if command -v figlet >/dev/null 2>&1; then
    figlet -f standard "$FIGLET_TEXT" 2>/dev/null || echo "== $FIGLET_TEXT =="
elif command -v toilet >/dev/null 2>&1; then
    toilet -f mono12 "$FIGLET_TEXT" 2>/dev/null || echo "== $FIGLET_TEXT =="
else
    echo "== $FIGLET_TEXT =="
fi
echo "  Termux gaya $LABEL  •  ketik 'theme' untuk ganti tema/font"
echo ""

# Info sistem.
if [ "$NEOFETCH_DISTRO" = "tux" ]; then
    # Neofetch tidak punya ascii "tux" — pakai penguin kecil buatan sendiri.
    cat << 'EOF'
        .--.
       |o_o |
       |:_/ |
      //   \ \
     (|     | )
    /'\_   _/`\
    \___)=(___/
EOF
    echo ""
    if command -v neofetch >/dev/null 2>&1; then
        neofetch --disable packages 2>/dev/null || true
    fi
elif command -v neofetch >/dev/null 2>&1; then
    neofetch --ascii_distro "$NEOFETCH_DISTRO" 2>/dev/null || neofetch 2>/dev/null || true
fi
