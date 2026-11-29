#!/bin/sh
# Rekap script untuk node: SEELE
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 9 - Jalur Belakang Diutak-atik
# =====================================================================

# README baris 5733 | 9.10.4 - Pengujian Armisael Menuju SEELE
# Dijalankan di: SEELE
ping -c 3 -W 1 8.8.8.8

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

