#!/bin/sh
# Rekap command Soal 3 - Pulau Pulau yang Terpisah
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 1041 | 3.1 - Perancangan Static Routing
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ip route replace <NETWORK>/<PREFIX> via <NEXT_HOP>

# ---------------------------------------------------------------------
# README baris 1047 | 3.1 - Perancangan Static Routing
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ip route replace default via <NEXT_HOP>

# ---------------------------------------------------------------------
# README baris 1157 | 3.3.1 - Konfigurasi Routing Cabang Yui
# Dijalankan di: Yui
# ---------------------------------------------------------------------
ip route replace 192.214.0.0/23 via 192.214.4.110
ip route replace 192.214.3.0/25 via 192.214.4.110
ip route replace 192.214.4.0/27 via 192.214.4.110
ip route replace 192.214.4.32/28 via 192.214.4.110
ip route replace 192.214.4.136/29 via 192.214.4.110
ip route replace 192.214.4.144/30 via 192.214.4.110

# ---------------------------------------------------------------------
# README baris 1170 | 3.3.2 - Konfigurasi Routing Cabang Hikari
# Dijalankan di: Hikari
# ---------------------------------------------------------------------
ip route replace 192.214.2.0/24 via 192.214.4.114
ip route replace 192.214.3.224/27 via 192.214.4.114
ip route replace 192.214.4.148/30 via 192.214.4.114

# ---------------------------------------------------------------------
# README baris 1180 | 3.3.3 - Konfigurasi Routing Cabang Asuka
# Dijalankan di: Asuka
# ---------------------------------------------------------------------
ip route replace 192.214.3.128/26 via 192.214.4.118
ip route replace 192.214.4.48/29 via 192.214.4.118
ip route replace 192.214.4.96/30 via 192.214.4.118
ip route replace 192.214.4.152/29 via 192.214.4.118

# ---------------------------------------------------------------------
# README baris 1191 | 3.3.4 - Konfigurasi Routing Cabang Kaji
# Dijalankan di: Kaji
# ---------------------------------------------------------------------
ip route replace 192.214.4.100/30 via 192.214.4.122

# ---------------------------------------------------------------------
# README baris 1199 | 3.3.5 - Konfigurasi Routing Cabang Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ip route replace 192.214.4.64/29 via 192.214.4.126

# ---------------------------------------------------------------------
# README baris 1207 | 3.3.6 - Konfigurasi Routing Cabang Shigeru
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route replace 192.214.4.80/28 via 192.214.4.130
ip route replace 192.214.4.160/30 via 192.214.4.130

# ---------------------------------------------------------------------
# README baris 1216 | 3.3.7 - Konfigurasi Routing Cabang Fuyutsuki
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
ip route replace 192.214.3.192/27 via 192.214.4.134
ip route replace 192.214.4.56/29 via 192.214.4.134
ip route replace 192.214.4.72/29 via 192.214.4.134
ip route replace 192.214.4.164/30 via 192.214.4.134
ip route replace 192.214.4.168/30 via 192.214.4.134

# ---------------------------------------------------------------------
# README baris 1230 | 3.3.8 - Verifikasi Routing Table Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ip route
ip route | grep ' via ' | wc -l

# ---------------------------------------------------------------------
# README baris 1276 | 3.3.9 - Default Route Menuju NAT1
# Dijalankan di: NAT1
# ---------------------------------------------------------------------
udhcpc -i eth0 -n -q

# ---------------------------------------------------------------------
# README baris 1282 | 3.3.9 - Default Route Menuju NAT1
# Dijalankan di: NAT1
# ---------------------------------------------------------------------
ip route show default

# ---------------------------------------------------------------------
# README baris 1306 | 3.4.1 - Router Yui
# Dijalankan di: Yui
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.109

ip route replace 192.214.4.32/28 via 192.214.4.138
ip route replace 192.214.0.0/23 via 192.214.4.142
ip route replace 192.214.4.0/27 via 192.214.4.146

# ---------------------------------------------------------------------
# README baris 1316 | 3.4.2 - Router Mari
# Dijalankan di: Mari
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.137

# ---------------------------------------------------------------------
# README baris 1322 | 3.4.3 - Router Rei
# Dijalankan di: Rei
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.141

# ---------------------------------------------------------------------
# README baris 1328 | 3.4.4 - Router Shinji
# Dijalankan di: Shinji
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.145

# ---------------------------------------------------------------------
# README baris 1340 | 3.5.1 - Router Hikari
# Dijalankan di: Hikari
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.113
ip route replace 192.214.3.224/27 via 192.214.4.150

# ---------------------------------------------------------------------
# README baris 1347 | 3.5.2 - Router Kaworu
# Dijalankan di: Kaworu
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.149

# ---------------------------------------------------------------------
# README baris 1359 | 3.6.1 - Router Asuka
# Dijalankan di: Asuka
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.117
ip route replace 192.214.3.128/26 via 192.214.4.154
ip route replace 192.214.4.48/29 via 192.214.4.158

# ---------------------------------------------------------------------
# README baris 1367 | 3.6.2 - Router Kensuke
# Dijalankan di: Kensuke
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.153

# ---------------------------------------------------------------------
# README baris 1373 | 3.6.3 - Router Ritsuko
# Dijalankan di: Ritsuko
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.157

# ---------------------------------------------------------------------
# README baris 1385 | 3.7.1 - Router Kaji
# Dijalankan di: Kaji
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.121

# ---------------------------------------------------------------------
# README baris 1391 | 3.7.2 - Router Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.125

# ---------------------------------------------------------------------
# README baris 1403 | 3.8.1 - Router Shigeru
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.129
ip route replace 192.214.4.88/29 via 192.214.4.162

# ---------------------------------------------------------------------
# README baris 1410 | 3.8.2 - Router Makoto
# Dijalankan di: Makoto
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.161

# ---------------------------------------------------------------------
# README baris 1424 | 3.9.1 - Router Fuyutsuki
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.133
ip route replace 192.214.3.192/27 via 192.214.4.166
ip route replace 192.214.4.72/29 via 192.214.4.170

# ---------------------------------------------------------------------
# README baris 1432 | 3.9.2 - Router Maya
# Dijalankan di: Maya
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.165

# ---------------------------------------------------------------------
# README baris 1438 | 3.9.3 - Router Toji
# Dijalankan di: Toji
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.169

# ---------------------------------------------------------------------
# README baris 1448 | 3.10 - Verifikasi Routing Router Cabang
# Dijalankan di: umum
# ---------------------------------------------------------------------
ip route

# ---------------------------------------------------------------------
# README baris 1495 | 3.11.1 - Node Armisael
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
ip link set eth0 up
ip addr add 192.214.4.83/29 dev eth0
ip route replace default via 192.214.4.81

# ---------------------------------------------------------------------
# README baris 1503 | 3.11.1 - Node Armisael
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
ip -br addr
ip route
ping -c 4 -W 1 192.214.4.81

# ---------------------------------------------------------------------
# README baris 1513 | 3.11.2 - Node Lilith
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
ip link set eth0 up
ip addr add 192.214.4.74/29 dev eth0
ip route replace default via 192.214.4.73

# ---------------------------------------------------------------------
# README baris 1521 | 3.11.2 - Node Lilith
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
ip -br addr
ip route
ping -c 4 -W 1 192.214.4.73

# ---------------------------------------------------------------------
# README baris 1531 | 3.11.3 - Node Sachiel
# Dijalankan di: Sachiel
# ---------------------------------------------------------------------
ip link set eth0 up
ip addr add 192.214.3.130/26 dev eth0
ip route replace default via 192.214.3.129

# ---------------------------------------------------------------------
# README baris 1539 | 3.11.3 - Node Sachiel
# Dijalankan di: Sachiel
# ---------------------------------------------------------------------
ip -br addr
ip route
ping -c 4 -W 1 192.214.3.129

# ---------------------------------------------------------------------
# README baris 1549 | 3.11.4 - Node Comm-Net
# Dijalankan di: Comm-Net
# ---------------------------------------------------------------------
ip link set eth0 up
ip addr add 192.214.2.2/24 dev eth0
ip route replace default via 192.214.2.1

# ---------------------------------------------------------------------
# README baris 1557 | 3.11.4 - Node Comm-Net
# Dijalankan di: Comm-Net
# ---------------------------------------------------------------------
ip -br addr
ip route
ping -c 4 -W 1 192.214.2.1

# ---------------------------------------------------------------------
# README baris 1584 | 3.12 - Pengujian Konektivitas Antar-subnet
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
echo "===== Armisael ke Lilith ====="
ping -c 4 -W 1 192.214.4.74

echo "===== Armisael ke Sachiel ====="
ping -c 4 -W 1 192.214.3.130

echo "===== Armisael ke Comm-Net ====="
ping -c 4 -W 1 192.214.2.2

# ---------------------------------------------------------------------
# README baris 1646 | 3.14 - Verifikasi Pemilihan Rute
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
ip route get 192.214.4.74
ip route get 192.214.3.130
ip route get 192.214.2.2

