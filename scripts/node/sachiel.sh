#!/bin/sh
# Rekap script untuk node: Sachiel
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1531 | 3.11.3 - Node Sachiel
# Dijalankan di: Sachiel
ip link set eth0 up
ip addr add 192.214.3.130/26 dev eth0
ip route replace default via 192.214.3.129

# README baris 1539 | 3.11.3 - Node Sachiel
# Dijalankan di: Sachiel
ip -br addr
ip route
ping -c 4 -W 1 192.214.3.129

