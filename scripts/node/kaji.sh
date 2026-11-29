#!/bin/sh
# Rekap script untuk node: Kaji
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 762 | 2.7 - Konfigurasi Router Kaji
# Dijalankan di: Kaji
ip addr add 192.214.4.122/30 dev eth0
ip addr add 192.214.4.101/30 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 771 | 2.7 - Konfigurasi Router Kaji
# Dijalankan di: Kaji
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.121

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1191 | 3.3.4 - Konfigurasi Routing Cabang Kaji
# Dijalankan di: Kaji
ip route replace 192.214.4.100/30 via 192.214.4.122

# README baris 1385 | 3.7.1 - Router Kaji
# Dijalankan di: Kaji
ip route replace default via 192.214.4.121

