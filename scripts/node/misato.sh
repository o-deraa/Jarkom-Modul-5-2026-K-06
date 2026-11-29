#!/bin/sh
# Rekap script untuk node: Misato
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 799 | 2.8 - Konfigurasi Router Misato
# Dijalankan di: Misato
ip addr add 192.214.4.126/30 dev eth0
ip addr add 192.214.4.65/29 dev eth1

sysctl -w net.ipv4.ip_forward=1

# README baris 808 | 2.8 - Konfigurasi Router Misato
# Dijalankan di: Misato
ip -br addr
ip route

ping -c 4 -W 1 192.214.4.125

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1199 | 3.3.5 - Konfigurasi Routing Cabang Misato
# Dijalankan di: Misato
ip route replace 192.214.4.64/29 via 192.214.4.126

# README baris 1391 | 3.7.2 - Router Misato
# Dijalankan di: Misato
ip route replace default via 192.214.4.125

# =====================================================================
# SOAL 10 - Para Pilot Terkunci di Dalam
# =====================================================================

# README baris 5891 | 10.2.1 - Pembuatan Script Audit
# Dijalankan di: Gendou, Misato
mkdir -p /root/soal10

cat > /root/soal10/audit.sh <<'EOF'
#!/bin/sh

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== HOSTNAME ====="
hostname

echo "===== IP ADDRESS ====="
ip -4 -br addr

echo "===== ROUTING TABLE ====="
ip -4 route show table all

echo "===== POLICY ROUTING ====="
ip -4 rule show

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

echo "===== REVERSE PATH FILTERING ====="
sysctl -a 2>/dev/null | grep '\.rp_filter'

echo "===== IPTABLES FILTER ====="
iptables -t filter -S

echo "===== IPTABLES NAT ====="
iptables -t nat -S

echo "===== IPTABLES MANGLE ====="
iptables -t mangle -S

echo "===== IPTABLES RAW ====="
iptables -t raw -S

echo "===== IPTABLES SECURITY ====="
iptables -t security -S

echo "===== NFTABLES ====="
nft -s list ruleset

echo "===== SAVED NETWORK CONFIG ====="
cat /etc/network/interfaces
EOF

chmod +x /root/soal10/audit.sh

# README baris 5979 | 10.2.3 - Konfigurasi Normal Misato
# Dijalankan di: Misato
default via 192.214.4.125 dev eth0
192.214.4.64/29 dev eth1 proto kernel scope link src 192.214.4.65
192.214.4.124/30 dev eth0 proto kernel scope link src 192.214.4.126

# README baris 6016 | 10.3 - Pelaksanaan Sabotase
# Dijalankan di: Misato
chmod +x /root/break_nat.sh
/root/break_nat.sh

# README baris 6112 | 10.5 - Reconnaissance dan Identifikasi Perubahan Konfigurasi
# Dijalankan di: Gendou, Misato
/root/soal10/audit.sh > /root/soal10/after.txt 2>&1

hostname
diff -u /root/soal10/before.txt /root/soal10/after.txt

# README baris 6209 | 10.6.1 - Rule SNAT Sabotase
# Dijalankan di: Misato
-A POSTROUTING -s 192.214.4.64/29 ! -d 192.214.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1

# README baris 6408 | 10.8.1 - Counter NAT Misato
# Dijalankan di: Misato
iptables -t nat -L POSTROUTING -n -v --line-numbers

# README baris 6621 | 10.10.1 - Menghapus SNAT Sabotase pada Misato
# Dijalankan di: Misato
iptables -t nat -D POSTROUTING \
    -s 192.214.4.64/29 \
    ! -d 192.214.0.0/16 \
    -o eth0 \
    -j SNAT --to-source 172.31.99.1

# README baris 6633 | 10.10.1 - Menghapus SNAT Sabotase pada Misato
# Dijalankan di: Misato
iptables -t nat -S

nft -s list ruleset

# README baris 6647 | 10.10.2 - Pengujian Setelah Perbaikan Misato
# Dijalankan di: Misato
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== INTERNET AFTER MISATO REPAIR ====="
ping -c 4 -W 1 8.8.8.8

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
# SOAL 20 - Uji Kebakaran Geofront
# =====================================================================

# README baris 9954 | 20.2.1 - Backup Firewall
# Dijalankan di: Misato
iptables-save > /root/misato.rules

# README baris 9970 | 20.2.1 - Backup Firewall
# Dijalankan di: Gendou, Magi-Casper, Misato
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -P OUTPUT ACCEPT

for CHAIN in PREROUTING INPUT OUTPUT POSTROUTING
do
    iptables -t nat -P "$CHAIN" ACCEPT
done

iptables-save > /root/misato.rules

# README baris 10064 | 20.3.3 - Misato
# Dijalankan di: Misato
cat > /root/misato.sh <<'EOF'
#!/bin/sh
set -eu

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== RESTORING MISATO ROUTES ====="
ip route replace default via 192.214.4.125 dev eth0

echo "===== ENABLING IP FORWARDING ====="
sysctl -w net.ipv4.ip_forward=1

echo "===== ROUTING TABLE ====="
ip -4 route show

echo "===== MISATO CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/misato.sh

# README baris 10165 | 20.5.1 - Penghapusan Firewall dan NAT
# Dijalankan di: Magi-Casper, Misato
for TABLE in filter nat mangle raw security
do
    iptables -t "$TABLE" -F
    iptables -t "$TABLE" -X
done

# README baris 10197 | 20.5.2 - Penghapusan Rute Manual
# Dijalankan di: Misato
ip route del default via 192.214.4.125 dev eth0

# README baris 10239 | 20.5.4 - Pengujian Gangguan pada Misato
# Dijalankan di: Misato
ping -c 3 -W 1 192.214.4.125
ping -c 3 -W 1 8.8.8.8

# README baris 10310 | 20.6.3 - Pemulihan Misato
# Dijalankan di: Misato
iptables-restore < /root/misato.rules
/bin/sh /root/misato.sh
/root/soal20/snapshot.sh restore1

# README baris 10318 | 20.6.3 - Pemulihan Misato
# Dijalankan di: Misato
iptables-restore < /root/misato.rules
/bin/sh /root/misato.sh
/root/soal20/snapshot.sh restore2

# README baris 10521 | 20.8.3 - Pengujian Misato
# Dijalankan di: Misato
ping -c 3 -W 1 192.214.4.125
ping -c 4 -W 1 8.8.8.8
sysctl net.ipv4.ip_forward

# README baris 10542 | 20.8.4 - Pengujian Konektivitas Akhir Unit-01
# Dijalankan di: Gendou, Misato, Unit-01
hostname

ping -c 3 -W 1 192.214.4.65

ping -c 3 -W 1 192.214.4.74

ping -c 4 -W 1 8.8.8.8

nc -zv -w 3 192.214.4.58 5000
echo "NC exit code: $?"
