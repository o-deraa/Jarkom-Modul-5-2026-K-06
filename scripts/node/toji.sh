#!/bin/sh
# Rekap script untuk node: Toji
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 975 | 2.10.3 - Router Toji
# Dijalankan di: Toji
ip addr add 192.214.4.170/30 dev eth0
ip addr add 192.214.4.73/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 984 | 2.10.3 - Router Toji
# Dijalankan di: Toji
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.169

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1438 | 3.9.3 - Router Toji
# Dijalankan di: Toji
ip route replace default via 192.214.4.169

