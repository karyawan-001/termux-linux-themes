#!/data/data/com.termux/files/usr/bin/bash
# restore.sh — Kembalikan tampilan Termux ke default.
# Pakai: bash restore.sh
# Mengembalikan file dari backup terakhir (kalau ada). Kalau tidak ada backup,
# menghapus file kustom (colors, font, .p10k.zsh) dan mengembalikan shell ke bash.
set -uo pipefail

BACKUP_ROOT="$HOME/.termux-linux-themes-backup"

echo "=================================================="
echo "  Kembalikan Termux ke tampilan default"
echo "=================================================="

BACKUP=""
if [ -d "$BACKUP_ROOT" ]; then
    BACKUP=$(ls -1d "$BACKUP_ROOT"/*/ 2>/dev/null | sort | tail -n 1 || true)
fi

if [ -n "$BACKUP" ] && [ -d "$BACKUP" ]; then
    echo "Backup ditemukan: $BACKUP"
    read -r -p "Kembalikan dari backup ini? [Y/n] " jawab
    case "$jawab" in
        n|N|tidak|TIDAK)
            echo "Dibatalkan."
            exit 0
            ;;
    esac
    [ -f "$BACKUP/colors.properties" ] && cp -f "$BACKUP/colors.properties" "$HOME/.termux/colors.properties"
    [ -f "$BACKUP/font.ttf" ] && cp -f "$BACKUP/font.ttf" "$HOME/.termux/font.ttf"
    [ -f "$BACKUP/font-bold.ttf" ] && cp -f "$BACKUP/font-bold.ttf" "$HOME/.termux/font-bold.ttf"
    [ -f "$BACKUP/.zshrc" ] && cp -f "$BACKUP/.zshrc" "$HOME/.zshrc"
    [ -f "$BACKUP/.bashrc" ] && cp -f "$BACKUP/.bashrc" "$HOME/.bashrc"
    [ -f "$BACKUP/.p10k.zsh" ] && cp -f "$BACKUP/.p10k.zsh" "$HOME/.p10k.zsh"
    echo "File dikembalikan dari backup."
else
    echo "Tidak ada backup — hapus file kustom saja."
    rm -f "$HOME/.termux/colors.properties" "$HOME/.termux/font.ttf" "$HOME/.termux/font-bold.ttf" "$HOME/.p10k.zsh"
    echo "File kustom dihapus."
fi

rm -f "$HOME/.termux-linux-themes-current"

# Kembalikan shell default ke bash.
if command -v chsh >/dev/null 2>&1; then
    chsh -s bash 2>/dev/null && echo "Shell default dikembalikan ke bash." || echo "(chsh gagal — shell tetap zsh, hapus manual kalau perlu)"
fi

if command -v termux-reload-settings >/dev/null 2>&1; then
    termux-reload-settings
fi

echo ""
echo "Selesai. Tutup Termux sepenuhnya lalu buka lagi untuk melihat tampilan default."
