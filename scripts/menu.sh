#!/data/data/com.termux/files/usr/bin/bash
# menu.sh — Menu ganti tema + font (bisa dijalankan kapan saja setelah install).
# Pakai: bash menu.sh
#        atau ketik: theme   (alias dari .zshrc)
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CURRENT="$HOME/.termux-linux-themes-current"

tema_aktif="?"
font_aktif="?"
if [ -f "$CURRENT" ]; then
    # shellcheck disable=SC1090
    source "$CURRENT" 2>/dev/null || true
    tema_aktif="${LABEL:-$THEME}"
    font_aktif="${FONT:-?}"
fi

echo "=================================================="
echo "  Termux Linux Themes — Ganti Tema & Font"
echo "=================================================="
echo "  Tema aktif : $tema_aktif"
echo "  Font aktif : $font_aktif"
echo ""
echo "  --- TEMA ---"
i=1
declare -a TEMA_KEYS
while IFS='|' read -r key label _rest; do
    [ -z "$key" ] && continue
    case "$key" in \#*) continue;; esac
    echo "  $i) $label"
    TEMA_KEYS[$i]="$key"
    i=$((i+1))
done < "$REPO_DIR/themes/themes.conf"
JUMLAH_TEMA=$((i-1))

echo ""
echo "  --- FONT ---"
j=1
declare -a FONT_KEYS
while IFS='|' read -r key label _rest; do
    [ -z "$key" ] && continue
    case "$key" in \#*) continue;; esac
    echo "  $((JUMLAH_TEMA + j))) $label"
    FONT_KEYS[$j]="$key"
    j=$((j+1))
done < "$REPO_DIR/fonts/fonts.conf"
JUMLAH_FONT=$((j-1))

echo ""
echo "  b) Tampilkan banner (motd)"
echo "  m) Matikan banner saat buka Termux (MOTD=off)"
echo "  n) Nyalakan lagi banner (MOTD=on)"
echo "  r) Kembalikan tampilan Termux ke default"
echo "  q) Keluar"
echo ""
read -r -p "Pilih [1-$((JUMLAH_TEMA + JUMLAH_FONT))/b/m/n/r/q]: " pilih

if [ "$pilih" = "q" ] || [ "$pilih" = "Q" ]; then
    echo "Batal."
    exit 0
elif [ "$pilih" = "b" ] || [ "$pilih" = "B" ]; then
    bash "$SCRIPT_DIR/motd.sh"
    exit 0
elif [ "$pilih" = "m" ] || [ "$pilih" = "M" ]; then
    sed -i "s|^MOTD=.*|MOTD=off|" "$CURRENT" 2>/dev/null || echo "MOTD=off" >> "$CURRENT"
    echo "Banner dimatikan. Buka Termux baru tidak menampilkan banner lagi."
    exit 0
elif [ "$pilih" = "n" ] || [ "$pilih" = "N" ]; then
    sed -i "s|^MOTD=.*|MOTD=on|" "$CURRENT" 2>/dev/null || echo "MOTD=on" >> "$CURRENT"
    echo "Banner dinyalakan lagi."
    exit 0
elif [ "$pilih" = "r" ] || [ "$pilih" = "R" ]; then
    bash "$SCRIPT_DIR/restore.sh"
    exit 0
elif [ "$pilih" -ge 1 ] 2>/dev/null && [ "$pilih" -le "$JUMLAH_TEMA" ]; then
    bash "$SCRIPT_DIR/apply-theme.sh" "${TEMA_KEYS[$pilih]}"
elif [ "$pilih" -ge $((JUMLAH_TEMA + 1)) ] 2>/dev/null && [ "$pilih" -le $((JUMLAH_TEMA + JUMLAH_FONT)) ]; then
    idx=$((pilih - JUMLAH_TEMA))
    bash "$SCRIPT_DIR/apply-font.sh" "${FONT_KEYS[$idx]}"
else
    echo "Pilihan tidak valid."
    exit 1
fi
