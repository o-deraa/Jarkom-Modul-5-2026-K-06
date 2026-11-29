#!/bin/sh
# Rekap script untuk node: Yui
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 435 | 2.4.1 - Router Yui
# Dijalankan di: Yui
ip addr add 192.214.4.110/30 dev eth0
ip addr add 192.214.3.1/25 dev eth1
ip addr add 192.214.4.137/30 dev eth2
ip addr add 192.214.4.141/30 dev eth3
ip addr add 192.214.4.145/30 dev eth4

sysctl -w net.ipv4.ip_forward=1

# README baris 447 | 2.4.1 - Router Yui
# Dijalankan di: Yui
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 192.214.4.109

# README baris 538 | 2.4.5 - Pengujian Konektivitas Cabang Yui
# Dijalankan di: Yui
echo "===== Yui ke Mari ====="
ping -c 4 192.214.4.138

echo "===== Yui ke Rei ====="
ping -c 4 192.214.4.142

echo "===== Yui ke Shinji ====="
ping -c 4 192.214.4.146

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1157 | 3.3.1 - Konfigurasi Routing Cabang Yui
# Dijalankan di: Yui
ip route replace 192.214.0.0/23 via 192.214.4.110
ip route replace 192.214.3.0/25 via 192.214.4.110
ip route replace 192.214.4.0/27 via 192.214.4.110
ip route replace 192.214.4.32/28 via 192.214.4.110
ip route replace 192.214.4.136/29 via 192.214.4.110
ip route replace 192.214.4.144/30 via 192.214.4.110

# README baris 1306 | 3.4.1 - Router Yui
# Dijalankan di: Yui
ip route replace default via 192.214.4.109

ip route replace 192.214.4.32/28 via 192.214.4.138
ip route replace 192.214.0.0/23 via 192.214.4.142
ip route replace 192.214.4.0/27 via 192.214.4.146

# =====================================================================
# SOAL 6 - Alamat Para Pilot
# =====================================================================

# README baris 3584 | 6.7.2 - Persistensi Static Routing
# Dijalankan di: Mari, Rei, Shinji, Yui
cat > /etc/network/interfaces <<'EOF'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 192.214.4.110
    netmask 255.255.255.252
    gateway 192.214.4.109
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

auto eth1
iface eth1 inet static
    address 192.214.3.1
    netmask 255.255.255.128

auto eth2
iface eth2 inet static
    address 192.214.4.137
    netmask 255.255.255.252
    post-up ip route replace 192.214.4.32/28 via 192.214.4.138 dev eth2

auto eth3
iface eth3 inet static
    address 192.214.4.141
    netmask 255.255.255.252
    post-up ip route replace 192.214.0.0/23 via 192.214.4.142 dev eth3

auto eth4
iface eth4 inet static
    address 192.214.4.145
    netmask 255.255.255.252
    post-up ip route replace 192.214.4.0/27 via 192.214.4.146 dev eth4
EOF

sync

# README baris 3634 | 6.7.3 - Pengujian Persistensi Router Cabang
# Dijalankan di: Yui
echo "===== IP ADDRESS ====="
ip -4 -br addr

echo "===== ROUTING TABLE ====="
ip route

echo "===== ROUTE COUNT ====="
ip route | wc -l

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

echo "===== PING GENDOU ====="
ping -c 3 -W 1 192.214.4.109

