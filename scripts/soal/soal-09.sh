#!/bin/sh
# Rekap command Soal 9 - Jalur Belakang Diutak-atik
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 4827 | 9.2 - Penyimpanan Baseline Sebelum Sabotase
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
mkdir -p /root/soal9

{
    echo "===== IP ADDRESS ====="
    ip -4 -br addr

    echo "===== ROUTING TABLE ====="
    ip route show table all

    echo "===== POLICY ROUTING ====="
    ip rule show

    echo "===== IP FORWARDING ====="
    sysctl net.ipv4.ip_forward

    echo "===== FIREWALL ====="
    iptables -S

    echo "===== NFTABLES ====="
    nft list ruleset

    echo "===== SAVED NETWORK CONFIG ====="
    cat /etc/network/interfaces

} > /root/soal9/before.txt 2>&1

# ---------------------------------------------------------------------
# README baris 4925 | 9.3 - Pelaksanaan Sabotase
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
chmod +x /root/break_routing.sh
/root/break_routing.sh

# ---------------------------------------------------------------------
# README baris 4942 | 9.4.1 - Pengujian Lilith Menuju Armisael
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.83

# ---------------------------------------------------------------------
# README baris 4958 | 9.4.2 - Pengujian Armisael Menuju Gateway
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.81

# ---------------------------------------------------------------------
# README baris 4974 | 9.4.3 - Pengujian Armisael Menuju Lilith
# Dijalankan di: Armisael, Lilith
# ---------------------------------------------------------------------
ping -c 4 -W 1 192.214.4.74

# ---------------------------------------------------------------------
# README baris 5002 | 9.5 - Reconnaissance Shigeru Setelah Sabotase
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
{
    echo "===== IP ADDRESS ====="
    ip -4 -br addr

    echo "===== INTERFACE STATUS ====="
    ip -br link

    echo "===== ROUTING TABLE ====="
    ip route show table all

    echo "===== POLICY ROUTING ====="
    ip rule show

    echo "===== IP FORWARDING ====="
    sysctl net.ipv4.ip_forward

    echo "===== REVERSE PATH FILTERING ====="
    sysctl -a 2>/dev/null | grep 'rp_filter'

    echo "===== ROUTE TO LILITH ====="
    ip route get 192.214.4.74

    echo "===== ROUTE TO ARMISAEL ====="
    ip route get 192.214.4.83

    echo "===== FIREWALL ====="
    iptables -S

    echo "===== FIREWALL COUNTERS ====="
    iptables -L -n -v

    echo "===== NFTABLES ====="
    nft list ruleset

    echo "===== NEIGHBOR TABLE ====="
    ip neigh

    echo "===== SAVED NETWORK CONFIG ====="
    cat /etc/network/interfaces

    echo "===== PING GENDOU ====="
    ping -c 3 -W 1 192.214.4.129

    echo "===== PING ARMISAEL ====="
    ping -c 3 -W 1 192.214.4.83

    echo "===== PING LILITH ====="
    ping -c 3 -W 1 192.214.4.74

} 2>&1 | tee /root/soal9/after.txt

# ---------------------------------------------------------------------
# README baris 5065 | 9.5.1 - Perbandingan Konfigurasi
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
diff -u /root/soal9/before.txt /root/soal9/after.txt

# ---------------------------------------------------------------------
# README baris 5192 | 9.6.2 - Penyebab Kedua — Penambahan Blackhole Route
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route get 192.214.4.74

# ---------------------------------------------------------------------
# README baris 5445 | 9.8.1 - Memperbaiki Default Route
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.129 dev eth0

# ---------------------------------------------------------------------
# README baris 5451 | 9.8.1 - Memperbaiki Default Route
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route show default

# ---------------------------------------------------------------------
# README baris 5467 | 9.8.2 - Menghapus Blackhole Route
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route del blackhole 192.214.4.72/29

# ---------------------------------------------------------------------
# README baris 5473 | 9.8.2 - Menghapus Blackhole Route
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route get 192.214.4.74

# ---------------------------------------------------------------------
# README baris 5483 | 9.8.3 - Menghapus Policy Routing Sabotase
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip rule del pref 90 iif eth1 lookup 100

# ---------------------------------------------------------------------
# README baris 5489 | 9.8.3 - Menghapus Policy Routing Sabotase
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route del unreachable default table 100

# ---------------------------------------------------------------------
# README baris 5495 | 9.8.3 - Menghapus Policy Routing Sabotase
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip rule show
ip route show table 100

# ---------------------------------------------------------------------
# README baris 5514 | 9.8.4 - Mengaktifkan Kembali IP Forwarding
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 5520 | 9.8.4 - Mengaktifkan Kembali IP Forwarding
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
sysctl net.ipv4.ip_forward

# ---------------------------------------------------------------------
# README baris 5536 | 9.8.5 - Rekapitulasi Command Perbaikan
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip route replace default via 192.214.4.129 dev eth0

ip route del blackhole 192.214.4.72/29

ip rule del pref 90 iif eth1 lookup 100

ip route del unreachable default table 100

sysctl -w net.ipv4.ip_forward=1

# ---------------------------------------------------------------------
# README baris 5564 | 9.9 - Audit Konfigurasi Setelah Perbaikan
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
{
    echo "===== IP ADDRESS ====="
    ip -4 -br addr

    echo "===== ROUTING TABLE ====="
    ip route show table all

    echo "===== POLICY ROUTING ====="
    ip rule show

    echo "===== IP FORWARDING ====="
    sysctl net.ipv4.ip_forward

    echo "===== FIREWALL ====="
    iptables -S

    echo "===== NFTABLES ====="
    nft list ruleset

    echo "===== SAVED NETWORK CONFIG ====="
    cat /etc/network/interfaces

} > /root/soal9/repaired.txt 2>&1

echo "===== COMPARISON WITH BASELINE ====="
diff -u /root/soal9/before.txt /root/soal9/repaired.txt

# ---------------------------------------------------------------------
# README baris 5603 | 9.9.1 - Verifikasi Routing Table dan Policy Routing
# Dijalankan di: umum
# ---------------------------------------------------------------------
echo "===== MAIN ROUTING TABLE ====="
ip route

echo "===== POLICY ROUTING ====="
ip rule show

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

# ---------------------------------------------------------------------
# README baris 5624 | 9.9.2 - Verifikasi Routing Lookup Dua Arah
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
echo "===== FORWARD ROUTE ARMISAEL TO LILITH ====="
ip route get 192.214.4.74 from 192.214.4.83 iif eth1

echo "===== FORWARD ROUTE LILITH TO ARMISAEL ====="
ip route get 192.214.4.83 from 192.214.4.74 iif eth0

# ---------------------------------------------------------------------
# README baris 5670 | 9.10.1 - Pengujian Lilith Menuju Armisael
# Dijalankan di: Armisael, Lilith
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== ROUTE TO ARMISAEL ====="
ip route get 192.214.4.83

echo "===== LILITH TO ARMISAEL - AFTER REPAIR ====="
ping -c 4 -W 1 192.214.4.83

# ---------------------------------------------------------------------
# README baris 5700 | 9.10.2 - Pengujian Armisael Menuju Lilith
# Dijalankan di: Armisael, Lilith
# ---------------------------------------------------------------------
echo "===== ARMISAEL TO LILITH - AFTER REPAIR ====="
ping -c 4 -W 1 192.214.4.74

# ---------------------------------------------------------------------
# README baris 5719 | 9.10.3 - Pengujian Armisael Menuju Gateway
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
ping -c 3 -W 1 192.214.4.81

# ---------------------------------------------------------------------
# README baris 5733 | 9.10.4 - Pengujian Armisael Menuju SEELE
# Dijalankan di: SEELE
# ---------------------------------------------------------------------
ping -c 3 -W 1 8.8.8.8

