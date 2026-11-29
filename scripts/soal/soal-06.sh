#!/bin/sh
# Rekap command Soal 6 - Alamat Para Pilot
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 3209 | 6.2.1 - Pemeriksaan Dukungan Persistensi
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
ip -br addr
ip route
cat /etc/network/interfaces

command -v ifup
command -v ifdown

mount | grep '/etc/network'

# ---------------------------------------------------------------------
# README baris 3272 | 6.3.1 - Penyimpanan Konfigurasi
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
cat > /etc/network/interfaces <<'EOF'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 192.214.4.66
    netmask 255.255.255.248
    gateway 192.214.4.65
    up printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf
EOF

# ---------------------------------------------------------------------
# README baris 3292 | 6.3.2 - Aktivasi Konfigurasi
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
ifup eth0

# ---------------------------------------------------------------------
# README baris 3298 | 6.3.2 - Aktivasi Konfigurasi
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
ip -br addr
ip route
cat /etc/resolv.conf

# ---------------------------------------------------------------------
# README baris 3316 | 6.4.1 - Template Konfigurasi
# Dijalankan di: umum
# ---------------------------------------------------------------------
cat > /etc/network/interfaces <<'EOF'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address <IP_ADDRESS>
    netmask <SUBNET_MASK>
    gateway <DEFAULT_GATEWAY>
    up printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf
EOF

# ---------------------------------------------------------------------
# README baris 3342 | 6.4.2 - Penerapan Konfigurasi
# Dijalankan di: Unit-02
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3385 | 6.5.1 - Verifikasi Setelah Restart
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
echo "===== IP AFTER RESTART ====="
ip -br addr

echo "===== ROUTING TABLE ====="
ip route

echo "===== PING GATEWAY ====="
ping -c 4 -W 1 192.214.4.65

# ---------------------------------------------------------------------
# README baris 3453 | 6.6.1 - Script Audit Konektivitas
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
check_ping() {
    if ping -c 2 -W 1 "$2" >/dev/null 2>&1; then
        printf "[PASS] %-20s %s\n" "$1" "$2"
        PASS=$((PASS+1))
    else
        printf "[FAIL] %-20s %s\n" "$1" "$2"
        FAIL=$((FAIL+1))
    fi
}

PASS=0
FAIL=0

echo "===== ALL NON-ROUTER NODES ====="

check_ping Quarters       192.214.0.2
check_ping Comm-Net       192.214.2.2
check_ping Hangar-Crew    192.214.3.2
check_ping Sachiel        192.214.3.130
check_ping Pen-Pen        192.214.3.194
check_ping Medic-Bay      192.214.3.195
check_ping Relay-Node     192.214.3.226
check_ping Garden-Staff   192.214.4.2
check_ping Dock-Crew      192.214.4.34
check_ping Entry-Plug     192.214.4.50
check_ping Dummy-Plug     192.214.4.51
check_ping Magi-Casper    192.214.4.58
check_ping Magi-Balthasar 192.214.4.59
check_ping Magi-Melchior  192.214.4.60
check_ping Unit-01        192.214.4.66
check_ping Unit-02        192.214.4.67
check_ping Unit-00        192.214.4.68
check_ping Lilith         192.214.4.74
check_ping Adam           192.214.4.75
check_ping Zeruel         192.214.4.82
check_ping Armisael       192.214.4.83
check_ping Radar-Array    192.214.4.90
check_ping Archive-Vault  192.214.4.98
check_ping Spy            192.214.4.102
check_ping Tokyo3-Core    192.214.4.106

echo "===== AUDIT SUMMARY ====="
echo "PASS  : $PASS"
echo "FAIL  : $FAIL"
echo "TOTAL : $((PASS+FAIL))"

# ---------------------------------------------------------------------
# README baris 3550 | 6.7.1 - Persistensi Konfigurasi Router Cabang
# Dijalankan di: Mari
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3584 | 6.7.2 - Persistensi Static Routing
# Dijalankan di: Mari, Rei, Shinji, Yui
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3634 | 6.7.3 - Pengujian Persistensi Router Cabang
# Dijalankan di: Yui
# ---------------------------------------------------------------------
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

