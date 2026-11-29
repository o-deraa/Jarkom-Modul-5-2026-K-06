#!/bin/sh
# Rekap script untuk node: Unit-02
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 6 - Alamat Para Pilot
# =====================================================================

# README baris 3342 | 6.4.2 - Penerapan Konfigurasi
# Dijalankan di: Unit-02
ifdown eth0 2>/dev/null || true

cat > /etc/network/interfaces <<'EOF'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 192.214.4.67
    netmask 255.255.255.248
    gateway 192.214.4.65
    up printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf
EOF

ip -4 addr flush dev eth0
ip -4 route flush dev eth0 scope global

ifup eth0

ip -br addr
ip route
ping -c 4 -W 1 192.214.4.65

# =====================================================================
# SOAL 10 - Para Pilot Terkunci di Dalam
# =====================================================================

# README baris 6061 | 10.4.2 - Pengujian Unit-02 dan Unit-00
# Dijalankan di: Unit-00, Unit-02
hostname
ping -c 3 -W 1 8.8.8.8

