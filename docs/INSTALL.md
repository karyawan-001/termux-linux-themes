# Install — Panduan Lengkap

## Syarat

- Aplikasi **Termux dari F-Droid / GitHub** (BUKAN Play Store — build
  Play Store sudah lama dan banyak package ketinggalan).
- Koneksi internet (download zsh, oh-my-zsh, Powerlevel10k, font).
- Ruang kosong ~200 MB (oh-my-zsh + font + paket).
- Tidak butuh root.

## Langkah 1 — Clone repo

```bash
pkg update -y && pkg install -y git
git clone https://github.com/karyawan-001/termux-linux-themes
cd termux-linux-themes
```

## Langkah 2 — Cek dulu tanpa install (opsional, disarankan)

```bash
bash install.sh --check
```

Mode `--check` memeriksa: file tema lengkap, sintaks zsh template,
dan semua URL font bisa dijangkau (HTTP 200). Tidak ada yang di-install.

## Langkah 3 — Jalankan installer

```bash
bash install.sh
```

Yang dilakukan installer:

1. Install paket: zsh, git, curl, wget, neofetch, figlet, toilet,
   termux-api.
2. Backup tampilan lama ke
   `~/.termux-linux-themes-backup/<tanggal>/` (colors, font, .zshrc,
   .bashrc, .p10k.zsh — kalau ada).
3. Salin file tema ke `~/termux-linux-themes`.
4. Install oh-my-zsh (unattended) + Powerlevel10k + plugin
   zsh-autosuggestions + zsh-syntax-highlighting.
5. Terapkan tema + font pilihan (warna, aksen prompt, banner, font).
6. Pasang `.zshrc` baru + jadikan zsh shell default (`chsh -s zsh`).

Atau langsung tanpa menu:

```bash
bash install.sh --theme ubuntu --font meslo
bash install.sh --theme nethunter --font jetbrains --no-motd
bash install.sh --theme debian --font hack --yes
```

Opsi:

| Opsi | Fungsi |
|---|---|
| `--theme X` | ubuntu, debian, nethunter, linux |
| `--font X` | meslo, jetbrains, hack, firacode |
| `--no-motd` | Jangan tampilkan banner saat buka Termux |
| `--yes` | Lewati konfirmasi |
| `--check` | Cek saja, tanpa install |

## Langkah 4 — Restart Termux (WAJIB)

**Tutup Termux sepenuhnya** — hapus dari recent apps / paksa berhenti —
lalu buka lagi. Warna + font + prompt baru tampil di sesi baru.
`termux-reload-settings` yang dijalankan installer menerapkan warna
langsung, tapi font baru hanya dipakai sesi baru.

## Setelah install

```bash
theme                                        # menu ganti tema/font
bash ~/termux-linux-themes/scripts/menu.sh   # sama dengan di atas
bash ~/termux-linux-themes/scripts/motd.sh   # tampilkan banner manual
bash ~/termux-linux-themes/scripts/restore.sh # kembali ke default
```

## Uninstall / kembali ke default

```bash
bash ~/termux-linux-themes/scripts/restore.sh
```

Restore mengembalikan file dari backup terakhir (kalau ada), atau
menghapus file kustom dan mengembalikan shell ke bash. Folder
`~/termux-linux-themes` dan backup tidak dihapus otomatis — hapus
manual kalau tidak mau dipakai lagi:

```bash
rm -rf ~/termux-linux-themes ~/.termux-linux-themes-backup
```
