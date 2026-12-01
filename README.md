# Termux Linux Themes — Tampilan Termux jadi Linux / Ubuntu / NetHunter / Debian + Ganti Font

Ubah tampilan Termux Android kamu jadi seperti terminal Linux: tema warna
Ubuntu, Debian, Kali NetHunter, dan Linux (Tux), plus ganti font — lengkap
dengan zsh + oh-my-zsh + Powerlevel10k, banner, dan neofetch.

> **Baca dulu — jujur:** ini hanya mengubah **TAMPILAN** Termux (warna,
> font, prompt, banner). Ini **BUKAN** install Ubuntu / Debian / Kali
> NetHunter sebagai sistem operasi. NetHunter asli butuh HP root + kernel
> NetHunter + chroot Kali — tidak bisa didapat hanya dengan ganti tema.
> Yang kamu dapat: Termux yang *kelihatan dan terasa* seperti terminal
> distro itu.

## Yang kamu dapatkan

| Fitur | Keterangan |
|---|---|
| 4 tema distro | Ubuntu, Debian, Kali NetHunter, Linux (Tux) — warna terminal + aksen prompt + banner + neofetch |
| 4 font | MesloLGS NF (disarankan), JetBrains Mono, Hack, Fira Code — download resmi, terverifikasi |
| zsh + oh-my-zsh | Shell modern dengan plugin autosuggestions + syntax-highlighting |
| Powerlevel10k | Prompt keren (ikon OS, folder, git, jam) dengan aksen warna per tema |
| Banner (MOTD) | Figlet + neofetch setiap buka Termux (bisa dimatikan) |
| Menu ganti tema | Ketik `theme` kapan saja untuk ganti tema/font tanpa install ulang |
| Restore | Kembalikan tampilan default Termux kapan saja (backup otomatis) |

## File

| File | Fungsi |
|---|---|
| `install.sh` | Installer utama (interaktif atau `--theme X --font Y`, ada mode `--check`) |
| `themes/*.colors` | 4 skema warna terminal (format `~/.termux/colors.properties`) |
| `themes/themes.conf` | Daftar tema + info neofetch/banner/aksen |
| `themes/p10k.zsh.template` | Konfigurasi Powerlevel10k (aksen diganti otomatis per tema) |
| `fonts/fonts.conf` | Daftar font + URL download resmi |
| `scripts/apply-theme.sh` | Terapkan satu tema |
| `scripts/apply-font.sh` | Download + pasang satu font |
| `scripts/menu.sh` | Menu ganti tema/font (alias `theme`) |
| `scripts/motd.sh` | Banner + neofetch saat buka Termux |
| `scripts/restore.sh` | Kembalikan tampilan default |
| `zshrc.template` | Template `.zshrc` (oh-my-zsh + p10k + motd + alias) |
| `docs/INSTALL.md` | Panduan install lengkap |
| `docs/THEMES.md` | Penjelasan tiap tema |
| `docs/FONTS.md` | Penjelasan tiap font |
| `docs/TROUBLESHOOTING.md` | Masalah umum + cara mengatasi |

## Quick start (di Termux HP)

Termux harus dari **F-Droid / GitHub**, bukan Play Store.

```bash
pkg update -y && pkg install -y git
git clone https://github.com/karyawan-001/termux-linux-themes
cd termux-linux-themes
bash install.sh
```

Ikuti pilihannya: pilih tema (1–4), font default MesloLGS NF, lalu
**tutup Termux sepenuhnya** (hapus dari recent apps) dan buka lagi.

Atau langsung tanpa menu:

```bash
bash install.sh --theme ubuntu --font meslo
bash install.sh --theme nethunter --font jetbrains --no-motd
bash install.sh --check   # cek saja, tanpa install
```

## Ganti tema / font setelah install

```bash
theme
# atau:
bash ~/termux-linux-themes/scripts/menu.sh
```

## Kembalikan ke default

```bash
bash ~/termux-linux-themes/scripts/restore.sh
```

## Pratinjau tema

| Tema | Warna dasar | Aksen | Neofetch |
|---|---|---|---|
| Ubuntu | Aubergine `#300A24` | Oranye `#E95420` | ubuntu |
| Debian | Hitam + merah Debian | Merah `#D70A53` | debian |
| Kali NetHunter | Biru gelap | Biru `#367BF0` | kali |
| Linux (Tux) | Hitam + hijau klasik | Hijau `#33FF66` | penguin Tux |

Detail tiap tema: `docs/THEMES.md`. Detail font: `docs/FONTS.md`.

## Catatan font

- Font dipasang ke `~/.termux/font.ttf` (+ `font-bold.ttf`).
- Setelah ganti font, **tutup Termux sepenuhnya** lalu buka lagi —
  font baru tidak langsung tampil di sesi yang sedang jalan.
- Powerlevel10k butuh font Nerd Font supaya ikon tampil. **MesloLGS NF**
  (default) ikonnya lengkap. Font lain bisa membuat sebagian ikon jadi
  kotak — itu normal, bukan error.

## Lisensi

MIT — lihat `LICENSE`.
