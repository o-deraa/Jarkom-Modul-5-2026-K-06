#!/bin/sh
# Rekap script untuk node: Lilith
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1513 | 3.11.2 - Node Lilith
# Dijalankan di: Lilith
ip link set eth0 up
ip addr add 192.214.4.74/29 dev eth0
ip route replace default via 192.214.4.73

# README baris 1521 | 3.11.2 - Node Lilith
# Dijalankan di: Lilith
ip -br addr
ip route
ping -c 4 -W 1 192.214.4.73

# =====================================================================
# SOAL 4 - Haus Kabar dari Dunia Luar
# =====================================================================

# README baris 1903 | 4.5 - Konfigurasi dan Pengujian Node Lilith
# Dijalankan di: Lilith
printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

cat /etc/resolv.conf

echo "===== PING INTERNET ====="
ping -c 4 -W 2 8.8.8.8

echo "===== PING DOMAIN ====="
ping -4 -c 4 -W 2 deb.debian.org

# =====================================================================
# SOAL 7 - Membangunkan MAGI
# =====================================================================

# README baris 3986 | 7.5.1 - Persiapan Node Pengirim
# Dijalankan di: Lilith
if ! apk info -e netcat-openbsd >/dev/null 2>&1; then
    apk add --no-cache netcat-openbsd
fi

nc -h 2>&1 | head -n 5

# README baris 4020 | 7.5.2 - Pengujian Konektivitas TCP
# Dijalankan di: Lilith
echo "===== CASPER TCP 5000 ====="
nc -4 -zv -w 3 192.214.4.58 5000

echo "===== BALTHASAR TCP 5000 ====="
nc -4 -zv -w 3 192.214.4.59 5000

echo "===== BALTHASAR TCP 5001 ====="
nc -4 -zv -w 3 192.214.4.59 5001

echo "===== MELCHIOR TCP 5000 ====="
nc -4 -zv -w 3 192.214.4.60 5000

# README baris 4042 | 7.5.3 - Pengiriman Pesan
# Dijalankan di: Lilith
echo "===== SENDING TO CASPER ====="
printf 'Hello Casper, this is Lilith\n' | nc -4 -N -w 3 192.214.4.58 5000

echo "===== SENDING TO BALTHASAR PORT 5000 ====="
printf 'Hello Balthasar, this is Lilith\n' | nc -4 -N -w 3 192.214.4.59 5000

echo "===== SENDING TO BALTHASAR PORT 5001 ====="
printf 'Lilith testing Balthasar port 5001\n' | nc -4 -N -w 3 192.214.4.59 5001

echo "===== SENDING TO MELCHIOR ====="
printf 'Hello Melchior, this is Lilith\n' | nc -4 -N -w 3 192.214.4.60 5000

# README baris 4217 | 7.8.1 - Pengiriman Pesan Setelah Restart
# Dijalankan di: Lilith
printf 'Lilith to Casper - after restart\n' | nc -4 -N -w 3 192.214.4.58 5000

printf 'Lilith to Balthasar 5000 - after restart\n' | nc -4 -N -w 3 192.214.4.59 5000

printf 'Lilith to Balthasar 5001 - after restart\n' | nc -4 -N -w 3 192.214.4.59 5001

printf 'Lilith to Melchior - after restart\n' | nc -4 -N -w 3 192.214.4.60 5000

# =====================================================================
# SOAL 8 - Mengenali Kondisi Normal
# =====================================================================

# README baris 4659 | 8.6.1 - Pengujian Layanan Aktif dan Port Tertutup
# Dijalankan di: Lilith
echo "===== PEN-PEN TCP 80 ====="
/usr/bin/nc -4 -N -w 3 192.214.3.194 80 </dev/null
echo "Exit code: $?"

echo
echo "===== TOKYO3-CORE TCP 80 ====="
/usr/bin/nc -4 -N -w 3 192.214.4.106 80 </dev/null
echo "Exit code: $?"

echo
echo "===== TOKYO3-CORE TCP 8080 ====="
/usr/bin/nc -4 -N -w 3 192.214.4.106 8080 </dev/null
echo "Exit code: $?"

echo
echo "===== PEN-PEN CLOSED TCP 22 ====="
time /usr/bin/nc -4 -zv -w 3 192.214.3.194 22
echo "Exit code: $?"

echo
echo "===== TOKYO3-CORE CLOSED TCP 22 ====="
time /usr/bin/nc -4 -zv -w 3 192.214.4.106 22
echo "Exit code: $?"

# =====================================================================
# SOAL 9 - Jalur Belakang Diutak-atik
# =====================================================================

# README baris 4942 | 9.4.1 - Pengujian Lilith Menuju Armisael
# Dijalankan di: Lilith
ping -c 4 -W 1 192.214.4.83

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

# =====================================================================
# SOAL 10 - Para Pilot Terkunci di Dalam
# =====================================================================

# README baris 6709 | 10.11 - Pengujian Akhir Setelah Seluruh Perbaikan
# Dijalankan di: Gendou, Lilith, Misato, SEELE, Unit-01
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== PING LILITH ====="
ping -c 3 -W 1 192.214.4.74

echo "===== PING SEELE AFTER FULL REPAIR ====="
ping -c 4 -W 1 8.8.8.8

# =====================================================================
# SOAL 11 - Casper Harus Jadi Hantu
# =====================================================================

# README baris 7199 | 11.7.2 - Pengujian dari Lilith
# Dijalankan di: Lilith
echo "===== SOURCE NODE ====="
hostname

echo "===== LILITH TO CASPER ====="
ping -c 4 -W 1 192.214.4.58

echo "===== CASPER TCP 5000 ====="
/usr/bin/nc -4 -zv -w 3 192.214.4.58 5000

# =====================================================================
# SOAL 12 - Teknisi yang Kelewat Semangat
# =====================================================================

# README baris 8198 | 12.11.2 - Pengujian Lilith
# Dijalankan di: Lilith
hostname

ping -c 3 -W 1 192.214.4.58

# =====================================================================
# SOAL 13 - Firewall Magi-Balthasar
# =====================================================================

# README baris 8522 | 13.4.2 - Pengujian dari Lilith
# Dijalankan di: Lilith
nc -zvw2 192.214.4.59 5000
nc -zvw2 192.214.4.59 5001

# =====================================================================
# SOAL 15 - ICMP Rate Limiting pada Tokyo3-Core
# =====================================================================

# README baris 8818 | 15.4 - Pengujian Ping Flood
# Dijalankan di: Lilith, Tokyo3-Core
ping -i 0.1 -c 50 192.214.4.106

# README baris 8860 | 15.6 - Pengujian Ping Normal
# Dijalankan di: Lilith
ping -c 5 -i 3 192.214.4.106

# =====================================================================
# SOAL 18 - Gerbang Monolith dan Radar
# =====================================================================

# README baris 9688 | 18.5.2 - Pengujian Lilith ke Zeruel
# Dijalankan di: Lilith, Zeruel
ping -c 4 192.214.4.82

# README baris 9724 | 18.6.2 - Lilith ke Zeruel Setelah Restart
# Dijalankan di: Lilith, Zeruel
ping -c 4 192.214.4.82

# =====================================================================
# SOAL 19 - Hukuman untuk Sang Pengkhianat — Isolasi Armisael
# =====================================================================

# README baris 9788 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
nc -l -p 9000 >/tmp/nc9000.log 2>&1 &

# README baris 9796 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
ps

# README baris 9847 | 19.5.3 - Armisael menuju Lilith
# Dijalankan di: Armisael, Lilith
ping -c 4 192.214.4.74
nc -v 192.214.4.74 9000

# README baris 9882 | 19.6.2 - Zeruel menuju Lilith
# Dijalankan di: Lilith, Zeruel
ping -c 4 192.214.4.74

# README baris 9888 | 19.6.2 - Zeruel menuju Lilith
# Dijalankan di: Lilith, Zeruel
nc -v 192.214.4.74 9000

