#!/bin/sh
# Rekap script untuk node: Gendou
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 385 | 2.3.2 - Konfigurasi
# Dijalankan di: Gendou
ip addr add 192.214.4.105/30 dev eth1
ip addr add 192.214.4.133/30 dev eth2
ip addr add 192.214.4.129/30 dev eth3
ip addr add 192.214.4.125/30 dev eth4
ip addr add 192.214.4.121/30 dev eth5
ip addr add 192.214.4.117/30 dev eth6
ip addr add 192.214.4.113/30 dev eth7
ip addr add 192.214.4.109/30 dev eth8

sysctl -w net.ipv4.ip_forward=1

# README baris 402 | 2.3.3 - Konfigurasi DHCP
# Dijalankan di: Gendou, NAT1
ip link set eth0 up
udhcpc -i eth0 -n -q

# README baris 411 | 2.3.4 - Verifikasi
# Dijalankan di: Gendou
ip -br addr
ip route
sysctl net.ipv4.ip_forward

# README baris 553 | 2.4.5 - Pengujian Konektivitas Cabang Yui
# Dijalankan di: Gendou
ping -c 4 192.214.4.110

# README baris 625 | 2.5.3 - Pengujian Konektivitas Cabang Hikari
# Dijalankan di: Gendou
ping -c 4 -W 1 192.214.4.114

# README baris 733 | 2.6.4 - Pengujian Konektivitas Cabang Asuka
# Dijalankan di: Gendou
ping -c 4 -W 1 192.214.4.118

# README baris 782 | 2.7 - Konfigurasi Router Kaji
# Dijalankan di: Gendou
ping -c 4 -W 1 192.214.4.122

# README baris 819 | 2.8 - Konfigurasi Router Misato
# Dijalankan di: Gendou
ping -c 4 -W 1 192.214.4.126

# README baris 889 | 2.9.3 - Pengujian Konektivitas Cabang Shigeru
# Dijalankan di: Gendou
ping -c 4 -W 1 192.214.4.130

# README baris 997 | 2.10.4 - Pengujian Konektivitas Cabang Fuyutsuki
# Dijalankan di: Gendou
ping -c 4 -W 1 192.214.4.134

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1041 | 3.1 - Perancangan Static Routing
# Dijalankan di: Gendou
ip route replace <NETWORK>/<PREFIX> via <NEXT_HOP>

# README baris 1047 | 3.1 - Perancangan Static Routing
# Dijalankan di: Gendou
ip route replace default via <NEXT_HOP>

# README baris 1230 | 3.3.8 - Verifikasi Routing Table Gendou
# Dijalankan di: Gendou
ip route
ip route | grep ' via ' | wc -l

# =====================================================================
# SOAL 4 - Haus Kabar dari Dunia Luar
# =====================================================================

# README baris 1950 | 4.6 - Verifikasi Counter Rule NAT
# Dijalankan di: Gendou
nft -a list chain ip nat postrouting

# README baris 2011 | 4.7.1 - Pemeriksaan Counter Sebelum Pengujian
# Dijalankan di: Gendou
nft list chain ip nat postrouting

# README baris 2038 | 4.7.3 - Pemeriksaan Counter Setelah Pengujian
# Dijalankan di: Gendou
nft list chain ip nat postrouting

# =====================================================================
# SOAL 5 - Pintu Depan Dikunci Rapat
# =====================================================================

# README baris 2078 | 5.1 - Pemeriksaan Kondisi Awal Gendou
# Dijalankan di: Gendou
sysctl net.ipv4.ip_forward
ip route
iptables --version
iptables -S
command -v iptables-restore
nft list ruleset
ps aux | grep '[u]dhcpc'

# README baris 2320 | 5.4.5 - Mengizinkan Traffic Internal Menuju Gendou
# Dijalankan di: Gendou
iptables -A INPUT ! -i eth0 -s 192.214.0.0/21 -j ACCEPT

# README baris 2751 | 5.8 - Verifikasi Layanan Gendou
# Dijalankan di: Gendou
echo "===== LOOPBACK ====="
ping -c 3 -W 1 127.0.0.1

echo "===== INTERNET ====="
ping -c 3 -W 2 8.8.8.8

echo "===== DHCP CLIENT ====="
ps aux | grep '[u]dhcpc'

echo "===== DHCP ADDRESS ====="
ip -4 -br addr show dev eth0

echo "===== DEFAULT ROUTE ====="
ip route show default

# README baris 3036 | 5.12.1 - Konfigurasi Startup Otomatis
# Dijalankan di: Gendou
cat > /etc/network/interfaces <<'EOF'
auto lo
iface lo inet loopback

auto eth1
iface eth1 inet static
    address 192.214.4.105
    netmask 255.255.255.252
    post-up /bin/sh /root/gendo.sh > /root/gendo-startup.log 2>&1
EOF

sync

# README baris 3075 | 5.12.2 - Penyesuaian Kompatibilitas Script
# Dijalankan di: Gendou
cp /root/gendo.sh /root/gendo.sh.bak

sed -i 's|^ip -4 -br addr$|/sbin/ip -4 -br addr|' /root/gendo.sh

sh -n /root/gendo.sh

# README baris 3085 | 5.12.2 - Penyesuaian Kompatibilitas Script
# Dijalankan di: Gendou
echo "===== INTERFACES ====="
/sbin/ip -4 -br addr

# README baris 3119 | 5.12.4 - Pengujian Setelah Restart
# Dijalankan di: Gendou
echo "===== STARTUP STATUS ====="
tail -n 1 /root/gendo-startup.log

echo "===== IP ADDRESS ====="
ip -4 -br addr

echo "===== ROUTE COUNT ====="
ip route | wc -l

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

echo "===== DHCP ====="
ps aux | grep '[u]dhcpc'

echo "===== FIREWALL ====="
iptables -S

echo "===== NAT ====="
nft list chain ip nat postrouting

echo "===== INTERNET ====="
ping -c 3 -W 2 8.8.8.8

# =====================================================================
# SOAL 6 - Alamat Para Pilot
# =====================================================================

# README baris 3453 | 6.6.1 - Script Audit Konektivitas
# Dijalankan di: Gendou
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

# =====================================================================
# SOAL 9 - Jalur Belakang Diutak-atik
# =====================================================================

# README baris 5445 | 9.8.1 - Memperbaiki Default Route
# Dijalankan di: Gendou
ip route replace default via 192.214.4.129 dev eth0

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

# README baris 5995 | 10.2.4 - Konfigurasi Normal NAT Gendou
# Dijalankan di: Gendou
table ip nat {
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;
        ip saddr 192.214.0.0/21 oifname "eth0" counter masquerade
    }
}

# README baris 6023 | 10.3 - Pelaksanaan Sabotase
# Dijalankan di: Gendou
chmod +x /root/break_nat.sh
/root/break_nat.sh

# README baris 6112 | 10.5 - Reconnaissance dan Identifikasi Perubahan Konfigurasi
# Dijalankan di: Gendou, Misato
/root/soal10/audit.sh > /root/soal10/after.txt 2>&1

hostname
diff -u /root/soal10/before.txt /root/soal10/after.txt

# README baris 6274 | 10.6.3 - Dampak terhadap Firewall Gendou
# Dijalankan di: Gendou
-A FORWARD ! -i eth0 -o eth0 -s 192.214.0.0/21 -j ACCEPT

# README baris 6340 | 10.7.1 - Rule RETURN Sabotase
# Dijalankan di: Gendou
-A POSTROUTING -s 192.214.4.64/29 -o eth0 -j RETURN

# README baris 6361 | 10.7.2 - Perbedaan Chain NAT
# Dijalankan di: Gendou
table ip nat {
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;

        ip saddr 192.214.0.0/21 oifname "eth0" counter masquerade
    }

    chain POSTROUTING {
        type nat hook postrouting priority srcnat; policy accept;

        ip saddr 192.214.4.64/29 oifname "eth0" counter return
    }
}

# README baris 6428 | 10.8.2 - Counter Firewall Gendou
# Dijalankan di: Gendou
iptables -L FORWARD -n -v --line-numbers

# README baris 6452 | 10.8.3 - Counter Rule RETURN Gendou
# Dijalankan di: Gendou
iptables -t nat -L POSTROUTING -n -v --line-numbers

nft -a list table ip nat

# README baris 6674 | 10.10.3 - Menghapus Rule RETURN pada Gendou
# Dijalankan di: Gendou
iptables -t nat -D POSTROUTING \
    -s 192.214.4.64/29 \
    -o eth0 \
    -j RETURN

# README baris 6683 | 10.10.3 - Menghapus Rule RETURN pada Gendou
# Dijalankan di: Gendou
iptables -t nat -S

nft -s list table ip nat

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
# SOAL 18 - Gerbang Monolith dan Radar
# =====================================================================

# README baris 9563 | 18.3.2 - Penerapan Rule Firewall pada Chain FORWARD
# Dijalankan di: Gendou, Shigeru
iptables -L FORWARD -n -v --line-numbers

# =====================================================================
# SOAL 20 - Uji Kebakaran Geofront
# =====================================================================

# README baris 9942 | 20.2.1 - Backup Firewall
# Dijalankan di: Gendou
iptables-save > /root/gendo.rules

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

# README baris 9991 | 20.2.2 - Backup Tambahan NAT Gendou
# Dijalankan di: Gendou
nft -s list ruleset > /root/soal20/gendo-nftables.rules

# README baris 10020 | 20.3.1 - Gendou
# Dijalankan di: Gendou
grep -c '^ip route replace ' /root/gendo.sh

# README baris 10151 | 20.5.1 - Penghapusan Firewall dan NAT
# Dijalankan di: Gendou
for TABLE in filter mangle raw security
do
    iptables -t "$TABLE" -F
    iptables -t "$TABLE" -X
done

nft delete table ip nat

# README baris 10179 | 20.5.2 - Penghapusan Rute Manual
# Dijalankan di: Gendou
grep '^ip route replace ' /root/gendo.sh \
    | sed 's/^ip route replace /ip route del /' \
    > /root/soal20/delete-routes.sh

sh -e /root/soal20/delete-routes.sh

# README baris 10221 | 20.5.3 - Dokumentasi Setelah Penghapusan
# Dijalankan di: Gendou
nft list table ip nat

# README baris 10263 | 20.6.1 - Pemulihan Gendou
# Dijalankan di: Gendou
iptables-restore < /root/gendo.rules
/bin/sh /root/gendo.sh
/root/soal20/snapshot.sh restore1

# README baris 10271 | 20.6.1 - Pemulihan Gendou
# Dijalankan di: Gendou
iptables-restore < /root/gendo.rules
/bin/sh /root/gendo.sh
/root/soal20/snapshot.sh restore2

# README baris 10441 | 20.8.1 - Pengujian Gendou
# Dijalankan di: Gendou
ping -c 4 -W 1 8.8.8.8

sysctl net.ipv4.ip_forward

iptables -L FORWARD -n -v

nft list chain ip nat postrouting

# README baris 10542 | 20.8.4 - Pengujian Konektivitas Akhir Unit-01
# Dijalankan di: Gendou, Misato, Unit-01
hostname

ping -c 3 -W 1 192.214.4.65

ping -c 3 -W 1 192.214.4.74

ping -c 4 -W 1 8.8.8.8

nc -zv -w 3 192.214.4.58 5000
echo "NC exit code: $?"
