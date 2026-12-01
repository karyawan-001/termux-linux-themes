# Tema — Penjelasan Tiap Tema

Semua tema mengubah: warna terminal (`~/.termux/colors.properties`),
aksen prompt Powerlevel10k, banner saat buka Termux, dan logo neofetch.

## Ubuntu

- **Warna dasar:** aubergine `#300A24` — warna terminal klasik Ubuntu.
- **Aksen prompt:** oranye Ubuntu `#E95420`.
- **Neofetch:** logo Ubuntu (`--ascii_distro ubuntu`).
- **Banner:** figlet `UBUNTU`.
- **Cocok untuk:** yang suka tampilan Ubuntu, hangat dan khas.

## Debian

- **Warna dasar:** hitam `#0D0D0D` dengan aksen merah Debian `#D70A53`.
- **Aksen prompt:** merah Debian `#D70A53`.
- **Neofetch:** logo Debian (`--ascii_distro debian`).
- **Banner:** figlet `DEBIAN`.
- **Cocok untuk:** yang suka tampilan minimal, gelap, tegas.

## Kali NetHunter

- **Warna dasar:** biru gelap `#0B0E14` ala Kali Linux.
- **Aksen prompt:** biru Kali `#367BF0`.
- **Neofetch:** logo Kali (`--ascii_distro kali`).
- **Banner:** figlet `NETHUNTER`.
- **Cocok untuk:** yang suka gaya hacker / penetration testing.

> **Penting:** ini hanya TEMA. NetHunter asli adalah sistem berbasis
> Kali yang butuh HP root + kernel NetHunter + chroot — tema ini tidak
> meng-install tool NetHunter apa pun (nmap, metasploit, dsb tidak ikut
> ter-install). Kalau kamu mau tool-nya, itu urusan berbeda dan butuh
> perangkat yang mendukung.

## Linux (Tux)

- **Warna dasar:** hitam + hijau klasik `#33FF66` — gaya terminal jadul.
- **Aksen prompt:** hijau `#33FF66`.
- **Neofetch:** neofetch tidak punya ascii "tux", jadi motd menampilkan
  penguin kecil buatan sendiri + info sistem neofetch.
- **Banner:** figlet `LINUX`.
- **Cocok untuk:** yang suka gaya retro / hacker klasik.

## Ganti tema

```bash
theme
# atau:
bash ~/termux-linux-themes/scripts/apply-theme.sh ubuntu
bash ~/termux-linux-themes/scripts/apply-theme.sh debian
bash ~/termux-linux-themes/scripts/apply-theme.sh nethunter
bash ~/termux-linux-themes/scripts/apply-theme.sh linux
```

Warna langsung berubah (via `termux-reload-settings`). Prompt baru
tampil di sesi Termux berikutnya.
