#!/bin/sh
# Rekap script untuk node: Armisael
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1495 | 3.11.1 - Node Armisael
# Dijalankan di: Armisael
ip link set eth0 up
ip addr add 192.214.4.83/29 dev eth0
ip route replace default via 192.214.4.81

# README baris 1503 | 3.11.1 - Node Armisael
# Dijalankan di: Armisael
ip -br addr
ip route
ping -c 4 -W 1 192.214.4.81

# README baris 1584 | 3.12 - Pengujian Konektivitas Antar-subnet
# Dijalankan di: Armisael
echo "===== Armisael ke Lilith ====="
ping -c 4 -W 1 192.214.4.74

echo "===== Armisael ke Sachiel ====="
ping -c 4 -W 1 192.214.3.130

echo "===== Armisael ke Comm-Net ====="
ping -c 4 -W 1 192.214.2.2

# README baris 1646 | 3.14 - Verifikasi Pemilihan Rute
# Dijalankan di: Armisael
ip route get 192.214.4.74
ip route get 192.214.3.130
ip route get 192.214.2.2

# =====================================================================
# SOAL 4 - Haus Kabar dari Dunia Luar
# =====================================================================

# README baris 1846 | 4.4 - Konfigurasi dan Pengujian Node Armisael
# Dijalankan di: Armisael
printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

cat /etc/resolv.conf

echo "===== PING INTERNET ====="
ping -c 4 -W 2 8.8.8.8

echo "===== PING DOMAIN ====="
ping -4 -c 4 -W 2 deb.debian.org

# README baris 2021 | 4.7.2 - Pengujian Komunikasi Antar-LAN
# Dijalankan di: Armisael
echo "===== Armisael ke Lilith ====="
ping -c 4 -W 1 192.214.4.74

echo "===== Armisael ke Sachiel ====="
ping -c 4 -W 1 192.214.3.130

echo "===== Armisael ke Comm-Net ====="
ping -c 4 -W 1 192.214.2.2

# =====================================================================
# SOAL 5 - Pintu Depan Dikunci Rapat
# =====================================================================

# README baris 2712 | 5.7 - Hasil Pengujian Konektivitas Armisael
# Dijalankan di: Armisael
echo "===== INTERNET CONNECTIVITY ====="
ping -c 4 -W 2 8.8.8.8

echo "===== DNS CONNECTIVITY ====="
ping -4 -c 4 -W 2 deb.debian.org

echo "===== INTER-LAN CONNECTIVITY ====="
ping -c 4 -W 1 192.214.4.74

echo "===== ACCESS TO GENDOU ====="
ping -c 4 -W 1 192.214.4.129

# =====================================================================
# SOAL 9 - Jalur Belakang Diutak-atik
# =====================================================================

# README baris 4958 | 9.4.2 - Pengujian Armisael Menuju Gateway
# Dijalankan di: Armisael
ping -c 4 -W 1 192.214.4.81

# README baris 4974 | 9.4.3 - Pengujian Armisael Menuju Lilith
# Dijalankan di: Armisael, Lilith
ping -c 4 -W 1 192.214.4.74

# README baris 5670 | 9.10.1 - Pengujian Lilith Menuju Armisael
# Dijalankan di: Armisael, Lilith
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== ROUTE TO ARMISAEL ====="
ip route get 192.214.4.83

echo "===== LILITH TO ARMISAEL - AFTER REPAIR ====="
ping -c 4 -W 1 192.214.4.83

# README baris 5700 | 9.10.2 - Pengujian Armisael Menuju Lilith
# Dijalankan di: Armisael, Lilith
echo "===== ARMISAEL TO LILITH - AFTER REPAIR ====="
ping -c 4 -W 1 192.214.4.74

# README baris 5719 | 9.10.3 - Pengujian Armisael Menuju Gateway
# Dijalankan di: Armisael
ping -c 3 -W 1 192.214.4.81

# =====================================================================
# SOAL 19 - Hukuman untuk Sang Pengkhianat — Isolasi Armisael
# =====================================================================

# README baris 9788 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
nc -l -p 9000 >/tmp/nc9000.log 2>&1 &

# README baris 9796 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
ps

# README baris 9816 | 19.5.1 - Armisael menuju Seele
# Dijalankan di: Armisael
ping -c 4 8.8.8.8

# README baris 9822 | 19.5.1 - Armisael menuju Seele
# Dijalankan di: Armisael
nc -v 8.8.8.8 53

# README baris 9834 | 19.5.2 - Armisael menuju Zeruel
# Dijalankan di: Armisael, Zeruel
ping -c 4 192.214.4.82
nc -v 192.214.4.82 9000

# README baris 9847 | 19.5.3 - Armisael menuju Lilith
# Dijalankan di: Armisael, Lilith
ping -c 4 192.214.4.74
nc -v 192.214.4.74 9000

