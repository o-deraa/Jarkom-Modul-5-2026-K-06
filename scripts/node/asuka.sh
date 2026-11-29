#!/bin/sh
# Rekap script untuk node: Asuka
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 654 | 2.6.1 - Router Asuka
# Dijalankan di: Asuka
ip addr add 192.214.4.118/30 dev eth0
ip addr add 192.214.4.97/30 dev eth1
ip addr add 192.214.4.157/30 dev eth2
ip addr add 192.214.4.153/30 dev eth3

sysctl -w net.ipv4.ip_forward=1

# README baris 665 | 2.6.1 - Router Asuka
# Dijalankan di: Asuka
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.117

# README baris 741 | 2.6.4 - Pengujian Konektivitas Cabang Asuka
# Dijalankan di: Asuka
echo "===== Asuka ke Kensuke ====="
ping -c 4 -W 1 192.214.4.154

echo "===== Asuka ke Ritsuko ====="
ping -c 4 -W 1 192.214.4.158

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1180 | 3.3.3 - Konfigurasi Routing Cabang Asuka
# Dijalankan di: Asuka
ip route replace 192.214.3.128/26 via 192.214.4.118
ip route replace 192.214.4.48/29 via 192.214.4.118
ip route replace 192.214.4.96/30 via 192.214.4.118
ip route replace 192.214.4.152/29 via 192.214.4.118

# README baris 1359 | 3.6.1 - Router Asuka
# Dijalankan di: Asuka
ip route replace default via 192.214.4.117
ip route replace 192.214.3.128/26 via 192.214.4.154
ip route replace 192.214.4.48/29 via 192.214.4.158

