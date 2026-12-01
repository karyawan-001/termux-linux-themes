# Troubleshooting

## `Script ini harus dijalankan di dalam aplikasi Termux`

Kamu menjalankan installer di luar Termux (misal terminal Linux biasa
atau SSH). Script ini khusus Termux Android — jalankan dari aplikasi
Termux di HP.

Mode `--check` boleh jalan di mana saja (hanya memeriksa file + URL).

## Warna berubah, tapi prompt tetap bash biasa

- Prompt zsh + Powerlevel10k hanya tampil kalau shell-nya zsh.
  Cek: `echo $0` — harusnya `zsh`.
- Kalau masih bash, jalankan: `chsh -s zsh`, lalu tutup Termux
  sepenuhnya dan buka lagi.
- Kalau `chsh` tidak ada / gagal, ketik `zsh` manual setiap buka Termux,
  atau tambahkan `exec zsh` di akhir `~/.bashrc`.

## Font tidak berubah setelah install

- Font baru hanya dipakai **sesi Termux yang baru**. Tutup Termux
  sepenuhnya (hapus dari recent apps / paksa berhenti), lalu buka lagi.
- Cek file font ada: `ls -la ~/.termux/font.ttf` — harusnya > 50 KB.
- Kalau file tidak ada, jalankan manual:
  `bash ~/termux-linux-themes/scripts/apply-font.sh meslo`

## Ikon prompt jadi kotak (▯)

Font yang dipakai bukan Nerd Font. Ganti ke MesloLGS NF:

```bash
bash ~/termux-linux-themes/scripts/apply-font.sh meslo
```

Lalu tutup Termux sepenuhnya dan buka lagi.

## `neofetch: command not found` / banner tidak muncul

- Installer meng-install neofetch + figlet. Kalau gagal (misal
  kehabisan ruang / internet putus), install manual:
  `pkg install -y neofetch figlet toilet`
- Banner bisa dimatikan: di menu `theme` pilih `m` (MOTD=off), atau
  edit `~/.termux-linux-themes-current` jadi `MOTD=off`.

## `oh-my-zsh sudah ada` tapi prompt aneh

- Kalau kamu sudah pernah install oh-my-zsh sendiri, installer
  memakai yang sudah ada. Pastikan temanya benar:
  `grep ZSH_THEME ~/.zshrc` — harusnya
  `ZSH_THEME="powerlevel10k/powerlevel10k"`.
- Kalau plugin tidak ketemu, cek folder:
  `ls ~/.oh-my-zsh/custom/plugins/` — harus ada
  `zsh-autosuggestions` dan `zsh-syntax-highlighting`.

## Powerlevel10k bertanya konfigurasi saat pertama buka zsh

- Normal — itu wizard `p10k configure`. Kamu boleh ikuti wizardnya
  (pilih gaya yang kamu suka), atau tekan `q` untuk lewati dan pakai
  konfigurasi dari tema ini (`~/.p10k.zsh`).
- Kalau wizard muncul terus, berarti `~/.p10k.zsh` tidak terbaca —
  cek file ada: `ls -la ~/.p10k.zsh`.

## `termux-reload-settings: command not found`

- Perintah ini bagian dari `termux-tools` (biasanya sudah ter-install).
  Install manual: `pkg install -y termux-tools`
- Kalau tetap tidak ada, tutup Termux sepenuhnya dan buka lagi —
  perubahan warna/font tetap diterapkan.

## Termux dari Play Store

- Build Play Store sudah lama dan banyak package ketinggalan / tidak
  bisa update. Pakai Termux dari **F-Droid** atau GitHub
  (github.com/termux/termux-app) supaya semua paket di script ini
  tersedia.

## Kembalikan ke tampilan default

```bash
bash ~/termux-linux-themes/scripts/restore.sh
```

Restore mengembalikan backup terakhir, atau menghapus file kustom
kalau tidak ada backup. Lalu tutup Termux sepenuhnya dan buka lagi.
