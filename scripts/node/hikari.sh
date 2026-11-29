#!/bin/sh
# Rekap script untuk node: Hikari
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 573 | 2.5.1 - Router Hikari
# Dijalankan di: Hikari
ip addr add 192.214.4.114/30 dev eth0
ip addr add 192.214.4.149/30 dev eth1
ip addr add 192.214.2.1/24 dev eth2

sysctl -w net.ipv4.ip_forward=1

# README baris 583 | 2.5.1 - Router Hikari
# Dijalankan di: Hikari
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.113

# README baris 633 | 2.5.3 - Pengujian Konektivitas Cabang Hikari
# Dijalankan di: Hikari
ping -c 4 -W 1 192.214.4.150

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1170 | 3.3.2 - Konfigurasi Routing Cabang Hikari
# Dijalankan di: Hikari
ip route replace 192.214.2.0/24 via 192.214.4.114
ip route replace 192.214.3.224/27 via 192.214.4.114
ip route replace 192.214.4.148/30 via 192.214.4.114

# README baris 1340 | 3.5.1 - Router Hikari
# Dijalankan di: Hikari
ip route replace default via 192.214.4.113
ip route replace 192.214.3.224/27 via 192.214.4.150

