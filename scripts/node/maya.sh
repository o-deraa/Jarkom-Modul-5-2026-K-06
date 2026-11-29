#!/bin/sh
# Rekap script untuk node: Maya
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 948 | 2.10.2 - Router Maya
# Dijalankan di: Maya
ip addr add 192.214.4.166/30 dev eth0
ip addr add 192.214.3.193/27 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 957 | 2.10.2 - Router Maya
# Dijalankan di: Maya
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.165

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1432 | 3.9.2 - Router Maya
# Dijalankan di: Maya
ip route replace default via 192.214.4.165

