#!/bin/sh
# Rekap script untuk node: Fuyutsuki
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 918 | 2.10.1 - Router Fuyutsuki
# Dijalankan di: Fuyutsuki
ip addr add 192.214.4.134/30 dev eth0
ip addr add 192.214.4.57/29 dev eth1
ip addr add 192.214.4.165/30 dev eth2
ip addr add 192.214.4.169/30 dev eth3

sysctl -w net.ipv4.ip_forward=1

# README baris 929 | 2.10.1 - Router Fuyutsuki
# Dijalankan di: Fuyutsuki
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.133

# README baris 1005 | 2.10.4 - Pengujian Konektivitas Cabang Fuyutsuki
# Dijalankan di: Fuyutsuki
echo "===== Fuyutsuki ke Maya ====="
ping -c 4 -W 1 192.214.4.166

echo "===== Fuyutsuki ke Toji ====="
ping -c 4 -W 1 192.214.4.170

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1216 | 3.3.7 - Konfigurasi Routing Cabang Fuyutsuki
# Dijalankan di: Fuyutsuki
ip route replace 192.214.3.192/27 via 192.214.4.134
ip route replace 192.214.4.56/29 via 192.214.4.134
ip route replace 192.214.4.72/29 via 192.214.4.134
ip route replace 192.214.4.164/30 via 192.214.4.134
ip route replace 192.214.4.168/30 via 192.214.4.134

# README baris 1424 | 3.9.1 - Router Fuyutsuki
# Dijalankan di: Fuyutsuki
ip route replace default via 192.214.4.133
ip route replace 192.214.3.192/27 via 192.214.4.166
ip route replace 192.214.4.72/29 via 192.214.4.170

# =====================================================================
# SOAL 17 - Magic Black Route pada Fuyutsuki
# =====================================================================

# README baris 9193 | 17.3 - Mengaktifkan IP Forwarding
# Dijalankan di: Fuyutsuki, Magi-Casper, Pen-Pen
echo 1 > /proc/sys/net/ipv4/ip_forward

# README baris 9219 | 17.4.2 - Rule 2 — Source NAT (SNAT)
# Dijalankan di: Fuyutsuki, Pen-Pen
iptables -t nat -A POSTROUTING -s 192.214.4.58 -d 192.214.3.194 -p tcp --dport 9000 -j SNAT --to-source 192.214.4.57

# README baris 9231 | 17.4.3 - Verifikasi Rule NAT
# Dijalankan di: Fuyutsuki
iptables -t nat -L -n -v --line-numbers

# README baris 9328 | 17.7 - Verifikasi Connection Tracking
# Dijalankan di: Fuyutsuki
apk add conntrack-tools

# README baris 9334 | 17.7 - Verifikasi Connection Tracking
# Dijalankan di: Fuyutsuki
conntrack -L -p tcp

# README baris 9340 | 17.7 - Verifikasi Connection Tracking
# Dijalankan di: Fuyutsuki
conntrack -L -p tcp | grep 9000

# README baris 9384 | 17.9.1 - Pemeriksaan Mekanisme Startup
# Dijalankan di: Fuyutsuki
cat /etc/alpinet-init.sh

# README baris 9392 | 17.9.1 - Pemeriksaan Mekanisme Startup
# Dijalankan di: Fuyutsuki
[ -f /root/init.sh ] && [ -x /root/init.sh ] && /root/init.sh

# README baris 9476 | 17.10 - Pengujian Persistensi Setelah Restart
# Dijalankan di: Fuyutsuki
iptables -t nat -L -n -v

