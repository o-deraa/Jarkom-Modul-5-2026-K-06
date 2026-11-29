#!/bin/sh
# Rekap script untuk node: Unit-01
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 6 - Alamat Para Pilot
# =====================================================================

# README baris 3209 | 6.2.1 - Pemeriksaan Dukungan Persistensi
# Dijalankan di: Unit-01
ip -br addr
ip route
cat /etc/network/interfaces

command -v ifup
command -v ifdown

mount | grep '/etc/network'

# README baris 3272 | 6.3.1 - Penyimpanan Konfigurasi
# Dijalankan di: Unit-01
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

# README baris 3292 | 6.3.2 - Aktivasi Konfigurasi
# Dijalankan di: Unit-01
ifup eth0

# README baris 3298 | 6.3.2 - Aktivasi Konfigurasi
# Dijalankan di: Unit-01
ip -br addr
ip route
cat /etc/resolv.conf

# README baris 3385 | 6.5.1 - Verifikasi Setelah Restart
# Dijalankan di: Unit-01
echo "===== IP AFTER RESTART ====="
ip -br addr

echo "===== ROUTING TABLE ====="
ip route

echo "===== PING GATEWAY ====="
ping -c 4 -W 1 192.214.4.65

# =====================================================================
# SOAL 10 - Para Pilot Terkunci di Dalam
# =====================================================================

# README baris 6040 | 10.4.1 - Pengujian Unit-01
# Dijalankan di: Unit-01
hostname

echo "===== PING GATEWAY ====="
ping -c 3 -W 1 192.214.4.65

echo "===== PING LILITH ====="
ping -c 3 -W 1 192.214.4.74

echo "===== PING SEELE ====="
ping -c 3 -W 1 8.8.8.8

# README baris 6709 | 10.11 - Pengujian Akhir Setelah Seluruh Perbaikan
# Dijalankan di: Gendou, Lilith, Misato, SEELE, Unit-01
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== PING LILITH ====="
ping -c 3 -W 1 192.214.4.74

echo "===== PING SEELE AFTER FULL REPAIR ====="
ping -c 4 -W 1 8.8.8.8

# =====================================================================
# SOAL 13 - Firewall Magi-Balthasar
# =====================================================================

# README baris 8505 | 13.4.1 - Pengujian dari Unit-01
# Dijalankan di: Magi-Balthasar, Unit-01
nc -zvw2 192.214.4.59 5000
nc -zvw2 192.214.4.59 5001

# =====================================================================
# SOAL 14 - Jam Kunjungan Sang Pinguin (Pen-Pen)
# =====================================================================

# README baris 8671 | 14.4 - Pengujian Konektivitas
# Dijalankan di: Pen-Pen, Unit-01
nc -zvw2 192.214.3.194 80

# =====================================================================
# SOAL 20 - Uji Kebakaran Geofront
# =====================================================================

# README baris 10497 | 20.8.2 - Pengujian Magi-Casper
# Dijalankan di: Unit-01
ping -c 3 -W 1 192.214.4.58

nc -zv -w 3 192.214.4.58 5000

nc -zv -w 3 192.214.4.58 5001

# README baris 10542 | 20.8.4 - Pengujian Konektivitas Akhir Unit-01
# Dijalankan di: Gendou, Misato, Unit-01
hostname

ping -c 3 -W 1 192.214.4.65

ping -c 3 -W 1 192.214.4.74

ping -c 4 -W 1 8.8.8.8

nc -zv -w 3 192.214.4.58 5000
echo "NC exit code: $?"
