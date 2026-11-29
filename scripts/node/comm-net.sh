#!/bin/sh
# Rekap script untuk node: Comm-Net
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1549 | 3.11.4 - Node Comm-Net
# Dijalankan di: Comm-Net
ip link set eth0 up
ip addr add 192.214.2.2/24 dev eth0
ip route replace default via 192.214.2.1

# README baris 1557 | 3.11.4 - Node Comm-Net
# Dijalankan di: Comm-Net
ip -br addr
ip route
ping -c 4 -W 1 192.214.2.1

