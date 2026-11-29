#!/bin/sh
# Rekap script untuk node: Shigeru
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 839 | 2.9.1 - Router Shigeru
# Dijalankan di: Shigeru
ip addr add 192.214.4.130/30 dev eth0
ip addr add 192.214.4.81/29 dev eth1
ip addr add 192.214.4.161/30 dev eth2

sysctl -w net.ipv4.ip_forward=1

# README baris 849 | 2.9.1 - Router Shigeru
# Dijalankan di: Shigeru
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.129

# README baris 897 | 2.9.3 - Pengujian Konektivitas Cabang Shigeru
# Dijalankan di: Shigeru
ping -c 4 -W 1 192.214.4.162

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1207 | 3.3.6 - Konfigurasi Routing Cabang Shigeru
# Dijalankan di: Shigeru
ip route replace 192.214.4.80/28 via 192.214.4.130
ip route replace 192.214.4.160/30 via 192.214.4.130

# README baris 1403 | 3.8.1 - Router Shigeru
# Dijalankan di: Shigeru
ip route replace default via 192.214.4.129
ip route replace 192.214.4.88/29 via 192.214.4.162

# =====================================================================
# SOAL 9 - Jalur Belakang Diutak-atik
# =====================================================================

# README baris 4827 | 9.2 - Penyimpanan Baseline Sebelum Sabotase
# Dijalankan di: Shigeru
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

# README baris 4925 | 9.3 - Pelaksanaan Sabotase
# Dijalankan di: Shigeru
chmod +x /root/break_routing.sh
/root/break_routing.sh

# README baris 5002 | 9.5 - Reconnaissance Shigeru Setelah Sabotase
# Dijalankan di: Shigeru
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

# README baris 5065 | 9.5.1 - Perbandingan Konfigurasi
# Dijalankan di: Shigeru
diff -u /root/soal9/before.txt /root/soal9/after.txt

# README baris 5192 | 9.6.2 - Penyebab Kedua — Penambahan Blackhole Route
# Dijalankan di: Shigeru
ip route get 192.214.4.74

# README baris 5451 | 9.8.1 - Memperbaiki Default Route
# Dijalankan di: Shigeru
ip route show default

# README baris 5467 | 9.8.2 - Menghapus Blackhole Route
# Dijalankan di: Shigeru
ip route del blackhole 192.214.4.72/29

# README baris 5473 | 9.8.2 - Menghapus Blackhole Route
# Dijalankan di: Shigeru
ip route get 192.214.4.74

# README baris 5483 | 9.8.3 - Menghapus Policy Routing Sabotase
# Dijalankan di: Shigeru
ip rule del pref 90 iif eth1 lookup 100

# README baris 5489 | 9.8.3 - Menghapus Policy Routing Sabotase
# Dijalankan di: Shigeru
ip route del unreachable default table 100

# README baris 5495 | 9.8.3 - Menghapus Policy Routing Sabotase
# Dijalankan di: Shigeru
ip rule show
ip route show table 100

# README baris 5514 | 9.8.4 - Mengaktifkan Kembali IP Forwarding
# Dijalankan di: Shigeru
sysctl -w net.ipv4.ip_forward=1

# README baris 5520 | 9.8.4 - Mengaktifkan Kembali IP Forwarding
# Dijalankan di: Shigeru
sysctl net.ipv4.ip_forward

# README baris 5536 | 9.8.5 - Rekapitulasi Command Perbaikan
# Dijalankan di: Shigeru
ip route replace default via 192.214.4.129 dev eth0

ip route del blackhole 192.214.4.72/29

ip rule del pref 90 iif eth1 lookup 100

ip route del unreachable default table 100

sysctl -w net.ipv4.ip_forward=1

# README baris 5564 | 9.9 - Audit Konfigurasi Setelah Perbaikan
# Dijalankan di: Shigeru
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

# README baris 5624 | 9.9.2 - Verifikasi Routing Lookup Dua Arah
# Dijalankan di: Shigeru
echo "===== FORWARD ROUTE ARMISAEL TO LILITH ====="
ip route get 192.214.4.74 from 192.214.4.83 iif eth1

echo "===== FORWARD ROUTE LILITH TO ARMISAEL ====="
ip route get 192.214.4.83 from 192.214.4.74 iif eth0

# =====================================================================
# SOAL 18 - Gerbang Monolith dan Radar
# =====================================================================

# README baris 9522 | 18.2 - Identifikasi Interface dan Routing Shigeru
# Dijalankan di: Shigeru
ip -br a
ip route

# README baris 9563 | 18.3.2 - Penerapan Rule Firewall pada Chain FORWARD
# Dijalankan di: Gendou, Shigeru
iptables -L FORWARD -n -v --line-numbers

# README baris 9579 | 18.4.1 - Pembuatan Script Persistensi
# Dijalankan di: Shigeru
/root/init.sh

# README baris 9587 | 18.4.1 - Pembuatan Script Persistensi
# Dijalankan di: Shigeru
cat > /root/init.sh <<'EOF'
#!/bin/sh

# Q18 - Gerbang Monolith dan Radar
# Persistensi firewall Shigeru

# Bersihkan rule FORWARD agar tidak duplikat
iptables -F FORWARD

# Izinkan koneksi yang sudah terbentuk dan paket balasan
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Izinkan ping dari subnet Terminal menuju zona Monolith
iptables -A FORWARD -i eth0 -s 192.214.4.56/29 -d 192.214.4.80/29 -p icmp --icmp-type echo-request -j ACCEPT

# Izinkan ping dari subnet Terminal menuju zona Radar
iptables -A FORWARD -i eth0 -s 192.214.4.56/29 -d 192.214.4.88/29 -p icmp --icmp-type echo-request -j ACCEPT

# Izinkan node pada zona Monolith memulai koneksi keluar
iptables -A FORWARD -s 192.214.4.80/29 -j ACCEPT

# Izinkan node pada zona Radar memulai koneksi keluar
iptables -A FORWARD -s 192.214.4.88/29 -j ACCEPT

# Blokir koneksi baru dari arah Gendo menuju zona Monolith
iptables -A FORWARD -i eth0 -d 192.214.4.80/29 -j DROP

# Blokir koneksi baru dari arah Gendo menuju zona Radar
iptables -A FORWARD -i eth0 -d 192.214.4.88/29 -j DROP
EOF

chmod +x /root/init.sh

# README baris 9652 | 18.4.3 - Verifikasi Persistensi
# Dijalankan di: Shigeru
iptables -L FORWARD -n -v --line-numbers

