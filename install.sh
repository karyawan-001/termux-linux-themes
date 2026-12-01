#!/data/data/com.termux/files/usr/bin/bash
# ============================================================================
# install.sh — Installer Termux Linux Themes (tampilan Termux jadi seperti
# Linux / Ubuntu / Kali NetHunter / Debian) + ganti font.
# ----------------------------------------------------------------------------
# YANG DILAKUKAN:
#   1. Cek Termux + install paket: zsh, git, curl, wget, neofetch, figlet,
#      toilet, termux-api.
#   2. Backup tampilan lama ke ~/.termux-linux-themes-backup/<tanggal>/.
#   3. Install zsh + oh-my-zsh + Powerlevel10k + plugin
#      (zsh-autosuggestions, zsh-syntax-highlighting).
#   4. Terapkan tema pilihan (warna terminal + aksen prompt + banner +
#      neofetch) dan font pilihan (download TTF resmi).
#   5. Pasang .zshrc + .p10k.zsh + banner (motd) + jadikan zsh shell default.
#
# PAKAI:
#   bash install.sh                        # interaktif (pilih tema + font)
#   bash install.sh --theme ubuntu --font meslo
#   bash install.sh --theme nethunter --font jetbrains --no-motd
#   bash install.sh --check                # cek saja, tanpa install
#
# CATATAN JUJUR — BACA DULU:
#   - Ini hanya mengubah TAMPILAN Termux (warna, font, prompt, banner).
#     BUKAN install Ubuntu / Debian / Kali NetHunter sebagai OS.
#     NetHunter asli butuh HP root + kernel NetHunter + chroot Kali.
#   - Powerlevel10k butuh font Nerd Font supaya ikon tampil. Font default
#     di sini MesloLGS NF (ikon lengkap). Font lain bisa membuat sebagian
#     ikon jadi kotak — itu normal.
#   - Setelah install, TUTUP Termux sepenuhnya lalu buka lagi.
# ============================================================================

set -euo pipefail
trap 'echo "[ERROR] Gagal di baris $LINENO. Cek pesan error di atas."; exit 1' ERR

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="$HOME/termux-linux-themes"
THEME=""
FONT="meslo"
MOTD="on"
ASSUME_YES="no"
MODE="install"

while [ $# -gt 0 ]; do
    case "$1" in
        --theme) THEME="${2:-}"; shift 2 ;;
        --font) FONT="${2:-}"; shift 2 ;;
        --no-motd) MOTD="off"; shift ;;
        --yes) ASSUME_YES="yes"; shift ;;
        --check) MODE="check"; shift ;;
        *) echo "Opsi tidak dikenal: $1"; echo "Pakai: bash install.sh [--theme ubuntu|debian|nethunter|linux] [--font meslo|jetbrains|hack|firacode] [--no-motd] [--yes] [--check]"; exit 1 ;;
    esac
done

# --- 0. Cek Termux ---------------------------------------------------------------
IS_TERMUX="no"
case "${PREFIX:-}" in
    *com.termux*) IS_TERMUX="yes" ;;
esac

if [ "$MODE" = "check" ]; then
    echo "=== Termux Linux Themes — mode --check (tanpa install) ==="
    echo ""
    echo "[check] Termux terdeteksi: $IS_TERMUX (PREFIX=${PREFIX:-?})"
    echo "[check] File tema:"
    for f in "$SCRIPT_DIR/themes/"*.colors; do
        if grep -q "^background=" "$f" && grep -q "^color15=" "$f"; then
            echo "  OK: $f"
        else
            echo "  RUSAK: $f (tidak ada background/color15)"
        fi
    done
    echo "[check] Template zsh:"
    if command -v zsh >/dev/null 2>&1; then
        zsh -n "$SCRIPT_DIR/zshrc.template" && echo "  OK: zshrc.template (sintaks zsh valid)"
        zsh -n "$SCRIPT_DIR/themes/p10k.zsh.template" && echo "  OK: p10k.zsh.template (sintaks zsh valid)"
    else
        echo "  (zsh tidak ada di mesin ini — lewati cek sintaks zsh)"
    fi
    echo "[check] URL font:"
    while IFS='|' read -r key label url_reg url_bold; do
        [ -z "$key" ] && continue
        case "$key" in \#*) continue;; esac
        code=$(curl -sL -o /dev/null -w "%{http_code}" --max-time 20 "$url_reg" || echo "000")
        echo "  $key ($label): regular HTTP $code"
        if [ -n "$url_bold" ]; then
            code_b=$(curl -sL -o /dev/null -w "%{http_code}" --max-time 20 "$url_bold" || echo "000")
            echo "  $key bold: HTTP $code_b"
        fi
    done < "$SCRIPT_DIR/fonts/fonts.conf"
    echo ""
    echo "=== CHECK SELESAI — tidak ada yang di-install ==="
    exit 0
fi

if [ "$IS_TERMUX" != "yes" ]; then
    echo "[ERROR] Script ini harus dijalankan di dalam aplikasi Termux."
    echo "PREFIX saat ini: ${PREFIX:-?} (bukan Termux)"
    echo "Jalankan mode cek saja: bash install.sh --check"
    exit 1
fi

echo "=================================================="
echo "  Termux Linux Themes — Installer"
echo "=================================================="
echo ""

# --- Pilih tema + font (kalau belum dari argumen) ----------------------------------
if [ -z "$THEME" ]; then
    echo "Pilih tema distro:"
    i=1
    declare -a PILIH_TEMA
    while IFS='|' read -r key label _rest; do
        [ -z "$key" ] && continue
        case "$key" in \#*) continue;; esac
        echo "  $i) $label"
        PILIH_TEMA[$i]="$key"
        i=$((i+1))
    done < "$SCRIPT_DIR/themes/themes.conf"
    read -r -p "Tema [1-$((i-1))]: " no_tema
    THEME="${PILIH_TEMA[$no_tema]:-}"
    [ -z "$THEME" ] && { echo "[ERROR] Pilihan tema tidak valid."; exit 1; }
fi
grep -q -E "^${THEME}\|" "$SCRIPT_DIR/themes/themes.conf" || { echo "[ERROR] Tema tidak dikenal: $THEME"; exit 1; }

echo "Font: $FONT (default MesloLGS NF — ikon Powerlevel10k lengkap)"
if [ "$ASSUME_YES" != "yes" ]; then
    read -r -p "Lanjut install tema '$THEME' + font '$FONT'? [Y/n] " jawab
    case "$jawab" in
        n|N|tidak|TIDAK) echo "Dibatalkan."; exit 0 ;;
    esac
fi

# --- 1. Paket -----------------------------------------------------------------------
echo ""
echo "[1/6] Install paket (zsh, git, neofetch, figlet, toilet, ...)..."
pkg update -y
pkg install -y zsh git curl wget neofetch figlet toilet termux-api

# --- 2. Backup tampilan lama ----------------------------------------------------------
echo "[2/6] Backup tampilan lama..."
BACKUP_DIR="$HOME/.termux-linux-themes-backup/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR" "$HOME/.termux"
for f in "$HOME/.termux/colors.properties" "$HOME/.termux/font.ttf" "$HOME/.termux/font-bold.ttf" "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.p10k.zsh"; do
    [ -f "$f" ] && cp -f "$f" "$BACKUP_DIR/" && echo "  backup: $f"
done
echo "Backup di: $BACKUP_DIR"

# --- 3. Salin repo ke ~/termux-linux-themes ----------------------------------------------
echo "[3/6] Salin file tema ke $INSTALL_DIR..."
if [ "$SCRIPT_DIR" != "$INSTALL_DIR" ]; then
    mkdir -p "$INSTALL_DIR"
    cp -rf "$SCRIPT_DIR/themes" "$SCRIPT_DIR/fonts" "$SCRIPT_DIR/scripts" "$INSTALL_DIR/"
    cp -f "$SCRIPT_DIR/zshrc.template" "$SCRIPT_DIR/install.sh" "$INSTALL_DIR/" 2>/dev/null || true
fi
chmod +x "$INSTALL_DIR/scripts/"*.sh

# --- 4. zsh + oh-my-zsh + powerlevel10k + plugin ------------------------------------------
echo "[4/6] Install zsh + oh-my-zsh + Powerlevel10k..."
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "  oh-my-zsh sudah ada — lewati."
fi
if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
else
    echo "  powerlevel10k sudah ada — lewati."
fi
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# --- 5. Terapkan tema + font --------------------------------------------------------------
echo "[5/6] Terapkan tema '$THEME' + font '$FONT'..."
bash "$INSTALL_DIR/scripts/apply-theme.sh" "$THEME"
bash "$INSTALL_DIR/scripts/apply-font.sh" "$FONT"

# --- 6. .zshrc + motd + shell default -------------------------------------------------------
echo "[6/6] Pasang .zshrc + banner + jadikan zsh default..."
cp -f "$SCRIPT_DIR/zshrc.template" "$HOME/.zshrc"
if [ "$MOTD" = "off" ]; then
    sed -i "s|^MOTD=.*|MOTD=off|" "$HOME/.termux-linux-themes-current" 2>/dev/null || echo "MOTD=off" >> "$HOME/.termux-linux-themes-current"
fi
if command -v chsh >/dev/null 2>&1; then
    chsh -s zsh && echo "  Shell default: zsh" || echo "  [PERINGATAN] chsh gagal — jalankan manual: chsh -s zsh"
fi

echo ""
echo "=================================================="
echo "  INSTALL SELESAI"
echo "=================================================="
echo "  Tema : $THEME"
echo "  Font : $FONT"
echo "  Backup tampilan lama: $BACKUP_DIR"
echo ""
echo "  LANGKAH TERAKHIR — tutup Termux SEPENUHNYA (hapus dari recent apps)"
echo "  lalu buka lagi. Prompt + warna + font baru akan tampil."
echo ""
echo "  Ganti tema/font kapan saja:"
echo "    ketik: theme        (di zsh baru)"
echo "    atau:  bash ~/termux-linux-themes/scripts/menu.sh"
echo ""
echo "  Kembalikan ke default:"
echo "    bash ~/termux-linux-themes/scripts/restore.sh"
echo "=================================================="
