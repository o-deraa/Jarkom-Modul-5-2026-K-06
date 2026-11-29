#!/bin/sh
# Rekap script untuk node: Makoto
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 867 | 2.9.2 - Router Makoto
# Dijalankan di: Makoto
ip addr add 192.214.4.162/30 dev eth0
ip addr add 192.214.4.89/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 876 | 2.9.2 - Router Makoto
# Dijalankan di: Makoto
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.161

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1410 | 3.8.2 - Router Makoto
# Dijalankan di: Makoto
ip route replace default via 192.214.4.161

