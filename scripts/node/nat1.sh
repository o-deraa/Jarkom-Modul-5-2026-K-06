#!/bin/sh
# Rekap script untuk node: NAT1
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 402 | 2.3.3 - Konfigurasi DHCP
# Dijalankan di: Gendou, NAT1
ip link set eth0 up
udhcpc -i eth0 -n -q

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1276 | 3.3.9 - Default Route Menuju NAT1
# Dijalankan di: NAT1
udhcpc -i eth0 -n -q

# README baris 1282 | 3.3.9 - Default Route Menuju NAT1
# Dijalankan di: NAT1
ip route show default

# =====================================================================
# SOAL 5 - Pintu Depan Dikunci Rapat
# =====================================================================

# README baris 2267 | 5.4.2 - Mengizinkan DHCP dari NAT1
# Dijalankan di: NAT1
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT

