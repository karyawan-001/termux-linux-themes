#!/data/data/com.termux/files/usr/bin/bash
# apply-font.sh — Download + pasang font ke Termux.
# Pakai: bash apply-font.sh <meslo|jetbrains|hack|firacode>
# Yang diubah: ~/.termux/font.ttf (+ font-bold.ttf), lalu termux-reload-settings.
# Setelah ganti font, TUTUP Termux sepenuhnya lalu buka lagi supaya font baru dipakai.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
FONT="${1:-}"

if [ -z "$FONT" ]; then
    echo "Pakai: bash apply-font.sh <meslo|jetbrains|hack|firacode>"
    echo "Font tersedia:"
    cut -d'|' -f1,2 "$REPO_DIR/fonts/fonts.conf" | sed 's/|/ — /'
    exit 1
fi

BARIS=$(grep -E "^${FONT}\|" "$REPO_DIR/fonts/fonts.conf" 2>/dev/null | head -n 1 || true)
if [ -z "$BARIS" ]; then
    echo "[ERROR] Font tidak dikenal: $FONT"
    echo "Font tersedia: $(cut -d'|' -f1 "$REPO_DIR/fonts/fonts.conf" | tr '\n' ' ')"
    exit 1
fi

IFS='|' read -r KEY LABEL URL_REG URL_BOLD <<< "$BARIS"
mkdir -p "$HOME/.termux"
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Cek file hasil download benar-benar font TTF (bukan halaman error).
cek_ttf() {
    local f="$1"
    [ -s "$f" ] || return 1
    local sz
    sz=$(stat -c%s "$f" 2>/dev/null || echo 0)
    [ "$sz" -gt 50000 ] || return 1
    if command -v file >/dev/null 2>&1; then
        file "$f" | grep -qi "TrueType" || return 1
    fi
    return 0
}

echo "Download font $LABEL ..."
if ! curl -fsSL --max-time 60 -o "$TMP_DIR/font.ttf" "$URL_REG"; then
    echo "[ERROR] Download font gagal. Cek internet kamu."
    exit 1
fi
if ! cek_ttf "$TMP_DIR/font.ttf"; then
    echo "[ERROR] File yang ter-download bukan font TTF yang valid."
    exit 1
fi
cp -f "$TMP_DIR/font.ttf" "$HOME/.termux/font.ttf"
echo "Font regular terpasang: ~/.termux/font.ttf"

if [ -n "$URL_BOLD" ]; then
    echo "Download font bold..."
    if curl -fsSL --max-time 60 -o "$TMP_DIR/font-bold.ttf" "$URL_BOLD" && cek_ttf "$TMP_DIR/font-bold.ttf"; then
        cp -f "$TMP_DIR/font-bold.ttf" "$HOME/.termux/font-bold.ttf"
        echo "Font bold terpasang: ~/.termux/font-bold.ttf"
    else
        echo "[PERINGATAN] Download bold gagal — pakai regular untuk bold."
        cp -f "$TMP_DIR/font.ttf" "$HOME/.termux/font-bold.ttf"
    fi
else
    cp -f "$TMP_DIR/font.ttf" "$HOME/.termux/font-bold.ttf"
    echo "(font ini satu file — dipakai juga untuk bold)"
fi

# Simpan info font aktif.
CURRENT="$HOME/.termux-linux-themes-current"
if [ -f "$CURRENT" ]; then
    sed -i "s|^FONT=.*|FONT=$KEY|" "$CURRENT"
    grep -q "^FONT=" "$CURRENT" || echo "FONT=$KEY" >> "$CURRENT"
else
    echo "FONT=$KEY" > "$CURRENT"
fi

if command -v termux-reload-settings >/dev/null 2>&1; then
    termux-reload-settings
fi

echo ""
echo "Font $LABEL terpasang!"
echo "PENTING: tutup Termux SEPENUHNYA (hapus dari recent apps) lalu buka lagi"
echo "supaya font baru dipakai. Kalau ikon prompt jadi kotak, itu tandanya"
echo "font tidak punya glyph ikon — pakai MesloLGS NF (meslo) untuk ikon lengkap."
