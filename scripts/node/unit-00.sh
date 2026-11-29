#!/bin/sh
# Rekap script untuk node: Unit-00
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 10 - Para Pilot Terkunci di Dalam
# =====================================================================

# README baris 6061 | 10.4.2 - Pengujian Unit-02 dan Unit-00
# Dijalankan di: Unit-00, Unit-02
hostname
ping -c 3 -W 1 8.8.8.8

# =====================================================================
# SOAL 12 - Teknisi yang Kelewat Semangat
# =====================================================================

# README baris 7575 | 12.4.2 - Pengujian Unit-00
# Dijalankan di: Unit-00
hostname

echo "===== PING CASPER ====="
ping -c 3 -W 1 192.214.4.58

echo "===== TCP 5000 CASPER ====="
/usr/bin/nc -4 -zv -w 3 192.214.4.58 5000

echo "===== NC EXIT CODE ====="
echo $?

# README baris 8122 | 12.10.1 - Pengujian Ping dan TCP 5000
# Dijalankan di: Unit-00
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== PING CASPER ====="
ping -c 4 -W 1 192.214.4.58

echo "===== TCP 5000 CASPER ====="
nc -zv -w 3 192.214.4.58 5000

echo "NC exit code: $?"

# README baris 8150 | 12.10.2 - Pengujian Port yang Tidak Diizinkan
# Dijalankan di: Unit-00
echo "===== UNAUTHORIZED TCP PORT 5001 ====="
nc -zv -w 3 192.214.4.58 5001

echo "NC exit code: $?"

