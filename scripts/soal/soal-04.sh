#!/bin/sh
# Rekap command Soal 4 - Haus Kabar dari Dunia Luar
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 1731 | 4.2.1 - Pembuatan Tabel NAT
# Dijalankan di: umum
# ---------------------------------------------------------------------
nft add table ip nat

# ---------------------------------------------------------------------
# README baris 1739 | 4.2.2 - Pembuatan Chain POSTROUTING
# Dijalankan di: umum
# ---------------------------------------------------------------------
nft 'add chain ip nat postrouting { type nat hook postrouting priority srcnat; policy accept; }'

# ---------------------------------------------------------------------
# README baris 1749 | 4.2.3 - Pembuatan Rule MASQUERADE
# Dijalankan di: umum
# ---------------------------------------------------------------------
nft add rule ip nat postrouting ip saddr 192.214.0.0/21 oifname "eth0" counter masquerade

# ---------------------------------------------------------------------
# README baris 1775 | 4.2.4 - Verifikasi Rule NAT
# Dijalankan di: umum
# ---------------------------------------------------------------------
nft list ruleset

# ---------------------------------------------------------------------
# README baris 1807 | 4.3 - Konfigurasi DNS
# Dijalankan di: umum
# ---------------------------------------------------------------------
printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

# ---------------------------------------------------------------------
# README baris 1813 | 4.3 - Konfigurasi DNS
# Dijalankan di: umum
# ---------------------------------------------------------------------
cat /etc/resolv.conf

# ---------------------------------------------------------------------
# README baris 1846 | 4.4 - Konfigurasi dan Pengujian Node Armisael
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

cat /etc/resolv.conf

echo "===== PING INTERNET ====="
ping -c 4 -W 2 8.8.8.8

echo "===== PING DOMAIN ====="
ping -4 -c 4 -W 2 deb.debian.org

# ---------------------------------------------------------------------
# README baris 1903 | 4.5 - Konfigurasi dan Pengujian Node Lilith
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

cat /etc/resolv.conf

echo "===== PING INTERNET ====="
ping -c 4 -W 2 8.8.8.8

echo "===== PING DOMAIN ====="
ping -4 -c 4 -W 2 deb.debian.org

# ---------------------------------------------------------------------
# README baris 1950 | 4.6 - Verifikasi Counter Rule NAT
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
nft -a list chain ip nat postrouting

# ---------------------------------------------------------------------
# README baris 2011 | 4.7.1 - Pemeriksaan Counter Sebelum Pengujian
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
nft list chain ip nat postrouting

# ---------------------------------------------------------------------
# README baris 2021 | 4.7.2 - Pengujian Komunikasi Antar-LAN
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
echo "===== Armisael ke Lilith ====="
ping -c 4 -W 1 192.214.4.74

echo "===== Armisael ke Sachiel ====="
ping -c 4 -W 1 192.214.3.130

echo "===== Armisael ke Comm-Net ====="
ping -c 4 -W 1 192.214.2.2

# ---------------------------------------------------------------------
# README baris 2038 | 4.7.3 - Pemeriksaan Counter Setelah Pengujian
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
nft list chain ip nat postrouting

