# Test Report — termux-linux-themes

Tanggal: 2026-12-02. Pengujian dilakukan di VM Linux (Ubuntu 24.04, root,
zsh 5.9) — BUKAN di Termux Android, jadi bagian khusus Termux dicatat
apa adanya.

## Fakta yang diverifikasi sebelum membangun

- **Font:** 4 font dites HTTP 200 + ukuran file benar (2 Des 2026):
  MesloLGS NF Regular/Bold/Italic, JetBrains Mono Regular/Bold,
  Hack Regular/Bold, Fira Code variable font. 4 kandidat lain GAGAL
  (404) dan TIDAK dimasukkan: FiraCode via tonsky (path lama),
  Ubuntu Mono via google/fonts, Cascadia Code direct, DejaVu direct.
- **oh-my-zsh / Powerlevel10k / plugin:** URL install + repo clone
  terverifikasi HTTP 200.
- **Neofetch:** source neofetch terverifikasi punya ascii art Ubuntu,
  Debian, Kali, Arch; flag `--ascii_distro` ada. Neofetch TIDAK punya
  ascii "tux" — tema Linux memakai penguin buatan sendiri di motd.sh.
- **Termux:** warna via `~/.termux/colors.properties`, font via
  `~/.termux/font.ttf` (+ `font-bold.ttf`), terapkan dengan
  `termux-reload-settings`, font baru dipakai sesi baru.

## Yang sudah dites (lolos)

| Tes | Hasil |
|---|---|
| `bash -n` install.sh | OK |
| `bash -n` scripts/apply-theme.sh | OK |
| `bash -n` scripts/apply-font.sh | OK |
| `bash -n` scripts/menu.sh | OK |
| `bash -n` scripts/motd.sh | OK |
| `bash -n` scripts/restore.sh | OK |
| `zsh -n` zshrc.template | OK |
| `zsh -n` themes/p10k.zsh.template | OK |
| Format colors.properties (background/foreground/cursor/color0-15) | OK semua 4 tema |
| `bash install.sh --check` di VM | OK (file tema OK, sintaks zsh OK, semua URL font HTTP 200) |
| `apply-theme.sh ubuntu` (HOME sandbox) | OK — colors tersalin, aksen p10k jadi #E95420 |
| `apply-font.sh meslo` (HOME sandbox) | OK — MesloLGS NF Regular+Bold ter-download + terverifikasi TTF |
| `menu.sh` (input `q`) | OK — keluar tanpa error |

## Yang BELUM bisa dites di sini (harus di Termux HP asli)

- `pkg install` zsh/neofetch/figlet di Termux.
- Install oh-my-zsh + clone Powerlevel10k di Termux.
- `termux-reload-settings` + tampilan warna/font yang sebenarnya.
- `chsh -s zsh` di Termux.
- Neofetch + figlet di Termux (figlet/toilet tidak ada di VM ini).
- Tampilan akhir tiap tema di layar HP.

## Catatan

- Tema NetHunter HANYA tampilan — bukan install Kali NetHunter asli
  (butuh HP root + kernel NetHunter + chroot). Sudah dijelaskan di
  README + THEMES.md + file nethunter.colors.
- Font non-Meslo bisa membuat sebagian ikon Powerlevel10k jadi kotak —
  sudah dijelaskan di README + FONTS.md + pesan apply-font.sh.
