# Font — Penjelasan Tiap Font

Font dipasang ke `~/.termux/font.ttf` (regular) dan
`~/.termux/font-bold.ttf` (bold). Setelah ganti font, **tutup Termux
sepenuhnya** lalu buka lagi supaya font baru dipakai.

Semua URL di bawah sudah dites HTTP 200 pada 2 Des 2026.

## MesloLGS NF (disarankan)

- **Key:** `meslo`
- **Sumber:** powerlevel10k-media (font resmi yang direkomendasikan
  Powerlevel10k).
- **Kelebihan:** ikon prompt Powerlevel10k tampil **lengkap** (Nerd Font).
  Ini font default installer.
- **Kekurangan:** ukuran besar (~2,6 MB per file).

## JetBrains Mono

- **Key:** `jetbrains`
- **Sumber:** JetBrains/JetBrainsMono.
- **Kelebihan:** sangat enak dibaca untuk kode, bentuk huruf jelas.
- **Kekurangan:** bukan Nerd Font — sebagian ikon prompt bisa jadi kotak.

## Hack

- **Key:** `hack`
- **Sumber:** source-foundry/Hack.
- **Kelebihan:** dirancang khusus untuk kode, beda `0`/`O` dan `1`/`l`
  sangat jelas.
- **Kekurangan:** bukan Nerd Font — sebagian ikon prompt bisa jadi kotak.

## Fira Code

- **Key:** `firacode`
- **Sumber:** google/fonts (variable font `FiraCode[wght].ttf`).
- **Kelebihan:** punya ligatur kode (`->`, `!=`, `=>` tampil menyatu).
  Satu file dipakai untuk regular + bold.
- **Kekurangan:** bukan Nerd Font — sebagian ikon prompt bisa jadi kotak.
  Ligatur hanya tampil di aplikasi yang mendukung (Termux menampilkan
  karakter biasa, bukan ligatur menyatu).

## Kalau ikon prompt jadi kotak

Itu tandanya font tidak punya glyph ikon Powerlevel10k. Solusi:

1. Ganti ke MesloLGS NF: `bash ~/termux-linux-themes/scripts/apply-font.sh meslo`
2. Atau biarkan — prompt tetap berfungsi, hanya ikonnya kotak.

## Ganti font

```bash
theme
# atau:
bash ~/termux-linux-themes/scripts/apply-font.sh meslo
bash ~/termux-linux-themes/scripts/apply-font.sh jetbrains
bash ~/termux-linux-themes/scripts/apply-font.sh hack
bash ~/termux-linux-themes/scripts/apply-font.sh firacode
```

## Tambah font sendiri

1. Download file `.ttf` ke HP.
2. Salin manual:
   ```bash
   cp font-kamu.ttf ~/.termux/font.ttf
   termux-reload-settings
   ```
3. Tutup Termux sepenuhnya lalu buka lagi.

Atau tambahkan baris baru ke `fonts/fonts.conf` (format:
`key|label|url_regular|url_bold`) lalu jalankan `apply-font.sh <key>`.
