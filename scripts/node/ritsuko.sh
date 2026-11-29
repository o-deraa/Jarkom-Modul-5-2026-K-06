#!/bin/sh
# Rekap script untuk node: Ritsuko
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 711 | 2.6.3 - Router Ritsuko
# Dijalankan di: Ritsuko
ip addr add 192.214.4.158/30 dev eth0
ip addr add 192.214.4.49/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 720 | 2.6.3 - Router Ritsuko
# Dijalankan di: Ritsuko
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.157

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1373 | 3.6.3 - Router Ritsuko
# Dijalankan di: Ritsuko
ip route replace default via 192.214.4.157

