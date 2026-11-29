#!/bin/sh
# Rekap script untuk node: Dummy-Plug
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 16 - Deteksi dan Pemblokiran Port Sensitif pada Tokyo3-Core
# =====================================================================

# README baris 8952 | 16.2 - Identifikasi Perangkat
# Dijalankan di: Dummy-Plug
ip -br a

# README baris 8999 | 16.4 - Pengujian Port Sensitif
# Dijalankan di: Dummy-Plug, Tokyo3-Core
nc -w 2 192.214.4.106 22
nc -w 2 192.214.4.106 23
nc -w 2 192.214.4.106 3306

# README baris 9019 | 16.5 - Pengujian Port yang Tetap Diizinkan
# Dijalankan di: Dummy-Plug
nc -zvw2 192.214.4.106 80
nc -zvw2 192.214.4.106 8080

