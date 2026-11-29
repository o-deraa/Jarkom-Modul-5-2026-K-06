#!/bin/sh
# Rekap command Soal 2 - Geofront Gelap Gulita
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 347 | 2.2 - Konfigurasi IP Address dan IP Forwarding
# Dijalankan di: umum
# ---------------------------------------------------------------------
ip addr add <IP_ADDRESS>/<PREFIX> dev <INTERFACE>

# ---------------------------------------------------------------------
# README baris 353 | 2.2 - Konfigurasi IP Address dan IP Forwarding
# Dijalankan di: umum
# ---------------------------------------------------------------------
sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 359 | 2.2 - Konfigurasi IP Address dan IP Forwarding
# Dijalankan di: umum
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

# ---------------------------------------------------------------------
# README baris 385 | 2.3.2 - Konfigurasi
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ip addr add 192.214.4.105/30 dev eth1
ip addr add 192.214.4.133/30 dev eth2
ip addr add 192.214.4.129/30 dev eth3
ip addr add 192.214.4.125/30 dev eth4
ip addr add 192.214.4.121/30 dev eth5
ip addr add 192.214.4.117/30 dev eth6
ip addr add 192.214.4.113/30 dev eth7
ip addr add 192.214.4.109/30 dev eth8

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 402 | 2.3.3 - Konfigurasi DHCP
# Dijalankan di: Gendou, NAT1
# ---------------------------------------------------------------------
ip link set eth0 up
udhcpc -i eth0 -n -q

# ---------------------------------------------------------------------
# README baris 411 | 2.3.4 - Verifikasi
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

# ---------------------------------------------------------------------
# README baris 435 | 2.4.1 - Router Yui
# Dijalankan di: Yui
# ---------------------------------------------------------------------
ip addr add 192.214.4.110/30 dev eth0
ip addr add 192.214.3.1/25 dev eth1
ip addr add 192.214.4.137/30 dev eth2
ip addr add 192.214.4.141/30 dev eth3
ip addr add 192.214.4.145/30 dev eth4

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 447 | 2.4.1 - Router Yui
# Dijalankan di: Yui
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 192.214.4.109

# ---------------------------------------------------------------------
# README baris 466 | 2.4.2 - Router Mari
# Dijalankan di: Mari
# ---------------------------------------------------------------------
ip addr add 192.214.4.138/30 dev eth0
ip addr add 192.214.4.33/28 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 475 | 2.4.2 - Router Mari
# Dijalankan di: Mari
# ---------------------------------------------------------------------
ip -br addr
ping -c 4 192.214.4.137

# ---------------------------------------------------------------------
# README baris 491 | 2.4.3 - Router Rei
# Dijalankan di: Rei
# ---------------------------------------------------------------------
ip addr add 192.214.4.142/30 dev eth0
ip addr add 192.214.0.1/23 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 500 | 2.4.3 - Router Rei
# Dijalankan di: Rei
# ---------------------------------------------------------------------
ip -br addr
ping -c 4 192.214.4.141

# ---------------------------------------------------------------------
# README baris 516 | 2.4.4 - Router Shinji
# Dijalankan di: Shinji
# ---------------------------------------------------------------------
ip addr add 192.214.4.146/30 dev eth0
ip addr add 192.214.4.1/27 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 525 | 2.4.4 - Router Shinji
# Dijalankan di: Shinji
# ---------------------------------------------------------------------
ip -br addr
ping -c 4 192.214.4.145

# ---------------------------------------------------------------------
# README baris 538 | 2.4.5 - Pengujian Konektivitas Cabang Yui
# Dijalankan di: Yui
# ---------------------------------------------------------------------
echo "===== Yui ke Mari ====="
ping -c 4 192.214.4.138

echo "===== Yui ke Rei ====="
ping -c 4 192.214.4.142

echo "===== Yui ke Shinji ====="
ping -c 4 192.214.4.146

# ---------------------------------------------------------------------
# README baris 553 | 2.4.5 - Pengujian Konektivitas Cabang Yui
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 192.214.4.110

# ---------------------------------------------------------------------
# README baris 573 | 2.5.1 - Router Hikari
# Dijalankan di: Hikari
# ---------------------------------------------------------------------
ip addr add 192.214.4.114/30 dev eth0
ip addr add 192.214.4.149/30 dev eth1
ip addr add 192.214.2.1/24 dev eth2

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 583 | 2.5.1 - Router Hikari
# Dijalankan di: Hikari
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.113

# ---------------------------------------------------------------------
# README baris 602 | 2.5.2 - Router Kaworu
# Dijalankan di: Kaworu
# ---------------------------------------------------------------------
ip addr add 192.214.4.150/30 dev eth0
ip addr add 192.214.3.225/27 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 611 | 2.5.2 - Router Kaworu
# Dijalankan di: Kaworu
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.149

# ---------------------------------------------------------------------
# README baris 625 | 2.5.3 - Pengujian Konektivitas Cabang Hikari
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.114

# ---------------------------------------------------------------------
# README baris 633 | 2.5.3 - Pengujian Konektivitas Cabang Hikari
# Dijalankan di: Hikari
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.150

# ---------------------------------------------------------------------
# README baris 654 | 2.6.1 - Router Asuka
# Dijalankan di: Asuka
# ---------------------------------------------------------------------
ip addr add 192.214.4.118/30 dev eth0
ip addr add 192.214.4.97/30 dev eth1
ip addr add 192.214.4.157/30 dev eth2
ip addr add 192.214.4.153/30 dev eth3

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 665 | 2.6.1 - Router Asuka
# Dijalankan di: Asuka
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.117

# ---------------------------------------------------------------------
# README baris 684 | 2.6.2 - Router Kensuke
# Dijalankan di: Kensuke
# ---------------------------------------------------------------------
ip addr add 192.214.4.154/30 dev eth0
ip addr add 192.214.3.129/26 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 693 | 2.6.2 - Router Kensuke
# Dijalankan di: Kensuke
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.153

# ---------------------------------------------------------------------
# README baris 711 | 2.6.3 - Router Ritsuko
# Dijalankan di: Ritsuko
# ---------------------------------------------------------------------
ip addr add 192.214.4.158/30 dev eth0
ip addr add 192.214.4.49/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 720 | 2.6.3 - Router Ritsuko
# Dijalankan di: Ritsuko
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.157

# ---------------------------------------------------------------------
# README baris 733 | 2.6.4 - Pengujian Konektivitas Cabang Asuka
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.118

# ---------------------------------------------------------------------
# README baris 741 | 2.6.4 - Pengujian Konektivitas Cabang Asuka
# Dijalankan di: Asuka
# ---------------------------------------------------------------------
echo "===== Asuka ke Kensuke ====="
ping -c 4 -W 1 192.214.4.154

echo "===== Asuka ke Ritsuko ====="
ping -c 4 -W 1 192.214.4.158

# ---------------------------------------------------------------------
# README baris 762 | 2.7 - Konfigurasi Router Kaji
# Dijalankan di: Kaji
# ---------------------------------------------------------------------
ip addr add 192.214.4.122/30 dev eth0
ip addr add 192.214.4.101/30 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 771 | 2.7 - Konfigurasi Router Kaji
# Dijalankan di: Kaji
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.121

# ---------------------------------------------------------------------
# README baris 782 | 2.7 - Konfigurasi Router Kaji
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.122

# ---------------------------------------------------------------------
# README baris 799 | 2.8 - Konfigurasi Router Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ip addr add 192.214.4.126/30 dev eth0
ip addr add 192.214.4.65/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 808 | 2.8 - Konfigurasi Router Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.125

# ---------------------------------------------------------------------
# README baris 819 | 2.8 - Konfigurasi Router Misato
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.126

# ---------------------------------------------------------------------
# README baris 839 | 2.9.1 - Router Shigeru
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip addr add 192.214.4.130/30 dev eth0
ip addr add 192.214.4.81/29 dev eth1
ip addr add 192.214.4.161/30 dev eth2

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 849 | 2.9.1 - Router Shigeru
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.129

# ---------------------------------------------------------------------
# README baris 867 | 2.9.2 - Router Makoto
# Dijalankan di: Makoto
# ---------------------------------------------------------------------
ip addr add 192.214.4.162/30 dev eth0
ip addr add 192.214.4.89/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 876 | 2.9.2 - Router Makoto
# Dijalankan di: Makoto
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.161

# ---------------------------------------------------------------------
# README baris 889 | 2.9.3 - Pengujian Konektivitas Cabang Shigeru
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.130

# ---------------------------------------------------------------------
# README baris 897 | 2.9.3 - Pengujian Konektivitas Cabang Shigeru
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.162

# ---------------------------------------------------------------------
# README baris 918 | 2.10.1 - Router Fuyutsuki
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
ip addr add 192.214.4.134/30 dev eth0
ip addr add 192.214.4.57/29 dev eth1
ip addr add 192.214.4.165/30 dev eth2
ip addr add 192.214.4.169/30 dev eth3

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 929 | 2.10.1 - Router Fuyutsuki
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
ip -br addr
ip route
sysctl net.ipv4.ip_forward

ping -c 4 -W 1 192.214.4.133

# ---------------------------------------------------------------------
# README baris 948 | 2.10.2 - Router Maya
# Dijalankan di: Maya
# ---------------------------------------------------------------------
ip addr add 192.214.4.166/30 dev eth0
ip addr add 192.214.3.193/27 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 957 | 2.10.2 - Router Maya
# Dijalankan di: Maya
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.165

# ---------------------------------------------------------------------
# README baris 975 | 2.10.3 - Router Toji
# Dijalankan di: Toji
# ---------------------------------------------------------------------
ip addr add 192.214.4.170/30 dev eth0
ip addr add 192.214.4.73/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 984 | 2.10.3 - Router Toji
# Dijalankan di: Toji
# ---------------------------------------------------------------------
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.169

# ---------------------------------------------------------------------
# README baris 997 | 2.10.4 - Pengujian Konektivitas Cabang Fuyutsuki
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.134

# ---------------------------------------------------------------------
# README baris 1005 | 2.10.4 - Pengujian Konektivitas Cabang Fuyutsuki
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
echo "===== Fuyutsuki ke Maya ====="
ping -c 4 -W 1 192.214.4.166

echo "===== Fuyutsuki ke Toji ====="
ping -c 4 -W 1 192.214.4.170

