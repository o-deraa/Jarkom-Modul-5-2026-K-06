#!/bin/sh
# Rekap script untuk node: Mari
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 466 | 2.4.2 - Router Mari
# Dijalankan di: Mari
ip addr add 192.214.4.138/30 dev eth0
ip addr add 192.214.4.33/28 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 475 | 2.4.2 - Router Mari
# Dijalankan di: Mari
ip -br addr
ping -c 4 192.214.4.137

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1316 | 3.4.2 - Router Mari
# Dijalankan di: Mari
ip route replace default via 192.214.4.137

# =====================================================================
# SOAL 6 - Alamat Para Pilot
# =====================================================================

# README baris 3550 | 6.7.1 - Persistensi Konfigurasi Router Cabang
# Dijalankan di: Mari
cat > /etc/network/interfaces <<'EOF'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 192.214.4.138
    netmask 255.255.255.252
    gateway 192.214.4.137
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

auto eth1
iface eth1 inet static
    address 192.214.4.33
    netmask 255.255.255.240
EOF

sync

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

