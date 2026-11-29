#!/bin/sh
# Rekap script untuk node: Kensuke
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 684 | 2.6.2 - Router Kensuke
# Dijalankan di: Kensuke
ip addr add 192.214.4.154/30 dev eth0
ip addr add 192.214.3.129/26 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 693 | 2.6.2 - Router Kensuke
# Dijalankan di: Kensuke
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.153

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1367 | 3.6.2 - Router Kensuke
# Dijalankan di: Kensuke
ip route replace default via 192.214.4.153

