#!/bin/sh
# Rekap script untuk node: Kaworu
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 602 | 2.5.2 - Router Kaworu
# Dijalankan di: Kaworu
ip addr add 192.214.4.150/30 dev eth0
ip addr add 192.214.3.225/27 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 611 | 2.5.2 - Router Kaworu
# Dijalankan di: Kaworu
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.149

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1347 | 3.5.2 - Router Kaworu
# Dijalankan di: Kaworu
ip route replace default via 192.214.4.149

