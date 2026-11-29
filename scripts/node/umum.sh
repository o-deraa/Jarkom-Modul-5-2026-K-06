#!/bin/sh
# Rekap script untuk node: umum
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 2 - Geofront Gelap Gulita
# =====================================================================

# README baris 347 | 2.2 - Konfigurasi IP Address dan IP Forwarding
# Dijalankan di: umum
ip addr add <IP_ADDRESS>/<PREFIX> dev <INTERFACE>

# README baris 353 | 2.2 - Konfigurasi IP Address dan IP Forwarding
# Dijalankan di: umum
sysctl -w net.ipv4.ip_forward=1

# README baris 359 | 2.2 - Konfigurasi IP Address dan IP Forwarding
# Dijalankan di: umum
ip -br addr
ip route
sysctl net.ipv4.ip_forward

# =====================================================================
# SOAL 3 - Pulau Pulau yang Terpisah
# =====================================================================

# README baris 1448 | 3.10 - Verifikasi Routing Router Cabang
# Dijalankan di: umum
ip route

# =====================================================================
# SOAL 4 - Haus Kabar dari Dunia Luar
# =====================================================================

# README baris 1731 | 4.2.1 - Pembuatan Tabel NAT
# Dijalankan di: umum
nft add table ip nat

# README baris 1739 | 4.2.2 - Pembuatan Chain POSTROUTING
# Dijalankan di: umum
nft 'add chain ip nat postrouting { type nat hook postrouting priority srcnat; policy accept; }'

# README baris 1749 | 4.2.3 - Pembuatan Rule MASQUERADE
# Dijalankan di: umum
nft add rule ip nat postrouting ip saddr 192.214.0.0/21 oifname "eth0" counter masquerade

# README baris 1775 | 4.2.4 - Verifikasi Rule NAT
# Dijalankan di: umum
nft list ruleset

# README baris 1807 | 4.3 - Konfigurasi DNS
# Dijalankan di: umum
printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

# README baris 1813 | 4.3 - Konfigurasi DNS
# Dijalankan di: umum
cat /etc/resolv.conf

# =====================================================================
# SOAL 5 - Pintu Depan Dikunci Rapat
# =====================================================================

# README baris 2255 | 5.4.1 - Mengizinkan Komunikasi Loopback
# Dijalankan di: umum
iptables -A INPUT -i lo -j ACCEPT

# README baris 2286 | 5.4.3 - Menolak Paket INVALID
# Dijalankan di: umum
iptables -A INPUT -m conntrack --ctstate INVALID -j DROP

iptables -A FORWARD -m conntrack --ctstate INVALID -j DROP

# README baris 2298 | 5.4.4 - Mengizinkan Balasan Koneksi yang Sudah Ada
# Dijalankan di: umum
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# README baris 2337 | 5.4.6 - Mengizinkan Traffic Internal Menuju Internet
# Dijalankan di: umum
iptables -A FORWARD ! -i eth0 -o eth0 \
    -s 192.214.0.0/21 -j ACCEPT

# README baris 2357 | 5.4.7 - Mengizinkan Komunikasi Antar-LAN
# Dijalankan di: umum
iptables -A FORWARD ! -i eth0 ! -o eth0 \
    -s 192.214.0.0/21 \
    -d 192.214.0.0/21 \
    -j ACCEPT

# README baris 2377 | 5.4.8 - Menetapkan Default Policy
# Dijalankan di: umum
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# README baris 2412 | 5.5.1 - Konfigurasi Lengkap gendo.sh
# Dijalankan di: umum
#!/bin/sh

set -eu

# ==========================================
# GENDOU ROUTER CONFIGURATION
# Soal 2 - 5
# ==========================================

INTERNAL="192.214.0.0/21"
WAN="eth0"

# Memastikan script dijalankan pada Gendou
case "$(hostname)" in
    Gendou|Gendo|gendou|gendo) ;;
    *)
        echo "ERROR: Script hanya untuk router Gendou."
        exit 1
        ;;
esac

# ==========================================
# SOAL 2 - IP ADDRESSING
# ==========================================

echo "===== CONFIGURING INTERFACES ====="

for iface in eth0 eth1 eth2 eth3 eth4 eth5 eth6 eth7 eth8
do
    ip link set "$iface" up
done

ip addr replace 192.214.4.105/30 dev eth1
ip addr replace 192.214.4.133/30 dev eth2
ip addr replace 192.214.4.129/30 dev eth3
ip addr replace 192.214.4.125/30 dev eth4
ip addr replace 192.214.4.121/30 dev eth5
ip addr replace 192.214.4.117/30 dev eth6
ip addr replace 192.214.4.113/30 dev eth7
ip addr replace 192.214.4.109/30 dev eth8

# Aktifkan IP forwarding
sysctl -w net.ipv4.ip_forward=1

# ==========================================
# SOAL 3 - STATIC ROUTING
# ==========================================

echo "===== CONFIGURING STATIC ROUTES ====="

# Cabang Yui
ip route replace 192.214.0.0/23 via 192.214.4.110 dev eth8
ip route replace 192.214.3.0/25 via 192.214.4.110 dev eth8
ip route replace 192.214.4.0/27 via 192.214.4.110 dev eth8
ip route replace 192.214.4.32/28 via 192.214.4.110 dev eth8
ip route replace 192.214.4.136/29 via 192.214.4.110 dev eth8
ip route replace 192.214.4.144/30 via 192.214.4.110 dev eth8

# Cabang Hikari
ip route replace 192.214.2.0/24 via 192.214.4.114 dev eth7
ip route replace 192.214.3.224/27 via 192.214.4.114 dev eth7
ip route replace 192.214.4.148/30 via 192.214.4.114 dev eth7

# Cabang Asuka
ip route replace 192.214.3.128/26 via 192.214.4.118 dev eth6
ip route replace 192.214.4.48/29 via 192.214.4.118 dev eth6
ip route replace 192.214.4.96/30 via 192.214.4.118 dev eth6
ip route replace 192.214.4.152/29 via 192.214.4.118 dev eth6

# Cabang Kaji
ip route replace 192.214.4.100/30 via 192.214.4.122 dev eth5

# Cabang Misato
ip route replace 192.214.4.64/29 via 192.214.4.126 dev eth4

# Cabang Shigeru
ip route replace 192.214.4.80/28 via 192.214.4.130 dev eth3
ip route replace 192.214.4.160/30 via 192.214.4.130 dev eth3

# Cabang Fuyutsuki
ip route replace 192.214.3.192/27 via 192.214.4.134 dev eth2
ip route replace 192.214.4.56/29 via 192.214.4.134 dev eth2
ip route replace 192.214.4.72/29 via 192.214.4.134 dev eth2
ip route replace 192.214.4.164/30 via 192.214.4.134 dev eth2
ip route replace 192.214.4.168/30 via 192.214.4.134 dev eth2

# ==========================================
# SOAL 5 - STATEFUL FIREWALL
# ==========================================

echo "===== CONFIGURING FIREWALL ====="

iptables-restore <<RULES
*filter
:INPUT DROP [0:0]
:FORWARD DROP [0:0]
:OUTPUT ACCEPT [0:0]

# Allow loopback
-A INPUT -i lo -j ACCEPT

# Allow DHCP replies from NAT1
-A INPUT -i $WAN -p udp --sport 67 --dport 68 -j ACCEPT

# Drop invalid packets
-A INPUT -m conntrack --ctstate INVALID -j DROP
-A FORWARD -m conntrack --ctstate INVALID -j DROP

# Allow established and related connections
-A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
-A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Allow internal network to Gendou
-A INPUT ! -i $WAN -s $INTERNAL -j ACCEPT

# Allow internal network to internet
-A FORWARD ! -i $WAN -o $WAN -s $INTERNAL -j ACCEPT

# Allow inter-LAN communication
-A FORWARD ! -i $WAN ! -o $WAN -s $INTERNAL -d $INTERNAL -j ACCEPT

COMMIT
RULES

# ==========================================
# SOAL 2 - DHCP CLIENT
# SOAL 3 - DEFAULT ROUTE VIA DHCP
# ==========================================

echo "===== CHECKING DHCP ====="

if ps aux | grep '[u]dhcpc' | grep -q 'eth0'; then
    echo "DHCP client already running."
else
    udhcpc -i "$WAN" -n
fi

# Verify external address and default route
if ! ip -4 addr show dev "$WAN" scope global | grep -q 'inet '; then
    echo "ERROR: No external IPv4 address."
    exit 1
fi

if ! ip -4 route show default dev "$WAN" | grep -q '^default'; then
    echo "ERROR: No default route via NAT1."
    exit 1
fi

# ==========================================
# SOAL 4 - NAT MASQUERADE
# ==========================================

echo "===== CONFIGURING NAT ====="

# Create NAT table if it does not exist
if ! nft list table ip nat >/dev/null 2>&1; then
    nft add table ip nat
fi

# Create postrouting chain if needed
if ! nft list chain ip nat postrouting >/dev/null 2>&1; then
    nft 'add chain ip nat postrouting { type nat hook postrouting priority srcnat; policy accept; }'
fi

# Avoid duplicate masquerade rules
if ! nft list chain ip nat postrouting | grep -F "ip saddr $INTERNAL oifname \"$WAN\"" | grep -q masquerade; then
    nft add rule ip nat postrouting \
        ip saddr "$INTERNAL" \
        oifname "$WAN" \
        counter masquerade
fi

# ==========================================
# SOAL 4 - DNS CONFIGURATION
# ==========================================

echo "===== CONFIGURING DNS ====="

printf 'nameserver 8.8.8.8\nnameserver 1.1.1.1\n' > /etc/resolv.conf

# ==========================================
# VERIFICATION
# ==========================================

echo "===== INTERFACES ====="
ip -4 -br addr

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

echo "===== ROUTING TABLE ====="
ip -4 route

echo "===== IPTABLES FIREWALL ====="
iptables -S

echo "===== NAT RULESET ====="
nft list chain ip nat postrouting

echo "===== DNS CONFIGURATION ====="
cat /etc/resolv.conf

echo "===== CONFIGURATION COMPLETE ====="

# README baris 2622 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
chmod +x /root/gendo.sh

# README baris 2628 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
sh -n /root/gendo.sh

# README baris 2634 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
/root/gendo.sh

# README baris 2640 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
ls -l /root/gendo.sh
sh -n /root/gendo.sh && echo "Script syntax: OK"

# README baris 2670 | 5.6 - Verifikasi Konfigurasi Firewall
# Dijalankan di: umum
iptables -S

# README baris 2802 | 5.9 - Verifikasi Counter Firewall
# Dijalankan di: umum
echo "===== INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== FORWARD COUNTERS ====="
iptables -L FORWARD -n -v --line-numbers

echo "===== NAT COUNTERS ====="
nft list chain ip nat postrouting

# README baris 2864 | 5.10 - Verifikasi NAT MASQUERADE
# Dijalankan di: umum
nft list chain ip nat postrouting

# =====================================================================
# SOAL 6 - Alamat Para Pilot
# =====================================================================

# README baris 3316 | 6.4.1 - Template Konfigurasi
# Dijalankan di: umum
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

# =====================================================================
# SOAL 7 - Membangunkan MAGI
# =====================================================================

# README baris 3742 | 7.2.1 - Penyesuaian Paket
# Dijalankan di: umum
apk update
apk add iptables netcat-openbsd

# README baris 3922 | 7.3.4 - Penjelasan Konfigurasi Listener
# Dijalankan di: umum
nohup /usr/bin/nc -4 -d -l -k "$PORT" >> "$LOG" 2>&1 </dev/null &

# README baris 3942 | 7.3.4 - Penjelasan Konfigurasi Listener
# Dijalankan di: umum
ss -lntH "sport = :$PORT"

# README baris 3956 | 7.4 - Pemeriksaan Kebijakan Firewall
# Dijalankan di: umum
iptables -S

# README baris 4179 | 7.7.2 - Kompatibilitas Environment Startup
# Dijalankan di: umum
/usr/bin/nc

# =====================================================================
# SOAL 8 - Mengenali Kondisi Normal
# =====================================================================

# README baris 4546 | 8.4 - Mekanisme Kerja TCP Listener
# Dijalankan di: umum
while true; do
    printf "%s\n" "$MESSAGE" | /usr/bin/nc -4 -N -l "$PORT"
    sleep 0.1
done

# =====================================================================
# SOAL 9 - Jalur Belakang Diutak-atik
# =====================================================================

# README baris 5603 | 9.9.1 - Verifikasi Routing Table dan Policy Routing
# Dijalankan di: umum
echo "===== MAIN ROUTING TABLE ====="
ip route

echo "===== POLICY ROUTING ====="
ip rule show

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

# =====================================================================
# SOAL 10 - Para Pilot Terkunci di Dalam
# =====================================================================

# README baris 5965 | 10.2.2 - Penyimpanan Konfigurasi Awal
# Dijalankan di: umum
/root/soal10/audit.sh > /root/soal10/before.txt 2>&1

# README baris 5971 | 10.2.2 - Penyimpanan Konfigurasi Awal
# Dijalankan di: umum
/root/soal10/before.txt

# =====================================================================
# SOAL 11 - Casper Harus Jadi Hantu
# =====================================================================

# README baris 7111 | 11.6.3 - Mekanisme Pencegahan Duplikasi Rule
# Dijalankan di: umum
if ! iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null; then
    iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP
    echo "Incoming ICMP Echo Request blocked"
else
    echo "ICMP firewall rule already exists"
fi

# README baris 7132 | 11.6.4 - Validasi Script
# Dijalankan di: umum
sh -n /root/casper.sh && /root/casper.sh

# =====================================================================
# SOAL 12 - Teknisi yang Kelewat Semangat
# =====================================================================

# README baris 7517 | 12.3.2 - Menjalankan Script Sabotase
# Dijalankan di: umum
/root/soal12/audit.sh > /root/soal12/before.txt 2>&1

# README baris 7681 | 12.6.1 - Penyebab Pertama — Pemblokiran Seluruh ICMP Masuk
# Dijalankan di: umum
-A INPUT -p icmp -m icmp --icmp-type 8 -j DROP

# README baris 7687 | 12.6.1 - Penyebab Pertama — Pemblokiran Seluruh ICMP Masuk
# Dijalankan di: umum
-A INPUT -p icmp -j DROP

# README baris 7730 | 12.6.2 - Penyebab Kedua — Pemblokiran Permintaan DNS
# Dijalankan di: umum
-A OUTPUT -p udp -m udp --dport 53 -j DROP

# README baris 7925 | 12.8.1 - Backup Konfigurasi Setelah Sabotase
# Dijalankan di: umum
iptables-save > /root/soal12/sabotaged-firewall.rules

# README baris 7935 | 12.8.2 - Memperbaiki Rule ICMP
# Dijalankan di: umum
iptables -R INPUT 2 \
    -p icmp --icmp-type echo-request -j DROP

# README baris 7948 | 12.8.3 - Memblokir Paket INVALID
# Dijalankan di: umum
iptables -I INPUT 2 \
    -m conntrack --ctstate INVALID -j DROP

# README baris 7961 | 12.8.4 - Mengizinkan Balasan Koneksi
# Dijalankan di: umum
iptables -A INPUT \
    -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# README baris 7972 | 12.8.5 - Mengizinkan Layanan TCP 5000
# Dijalankan di: umum
iptables -A INPUT \
    -p tcp --dport 5000 \
    -m conntrack --ctstate NEW -j ACCEPT

# README baris 7984 | 12.8.6 - Menghapus Pemblokiran DNS
# Dijalankan di: umum
iptables -D OUTPUT -p udp --dport 53 -j DROP

# README baris 7994 | 12.8.7 - Mempertahankan Default Policy INPUT DROP
# Dijalankan di: umum
iptables -P INPUT DROP

# README baris 8321 | 12.13.2 - Penyimpanan Konfigurasi Firewall
# Dijalankan di: umum
iptables-save > /root/casper-firewall.rules

chmod 600 /root/casper-firewall.rules

cat /root/casper-firewall.rules

# README baris 8350 | 12.13.3 - Validasi Konfigurasi Firewall
# Dijalankan di: umum
iptables-restore --test < /root/casper-firewall.rules

echo "Validation exit code: $?"

# =====================================================================
# SOAL 13 - Firewall Magi-Balthasar
# =====================================================================

# README baris 8478 | 13.3.2 - Mengizinkan Node Pilot
# Dijalankan di: umum
iptables -A INPUT -p tcp -s 192.214.4.66 --dport 5000:5001 -j ACCEPT
iptables -A INPUT -p tcp -s 192.214.4.67 --dport 5000:5001 -j ACCEPT
iptables -A INPUT -p tcp -s 192.214.4.68 --dport 5000:5001 -j ACCEPT

# README baris 8486 | 13.3.3 - Menolak Koneksi dari Node Lain
# Dijalankan di: umum
iptables -A INPUT -p tcp --dport 5000:5001 \
  -j REJECT --reject-with icmp-port-unreachable

# =====================================================================
# SOAL 14 - Jam Kunjungan Sang Pinguin (Pen-Pen)
# =====================================================================

# README baris 8648 | 14.3 - Konfigurasi Firewall
# Dijalankan di: umum
sh /root/soal14.sh

# README baris 8679 | 14.4.1 - Pengujian Saat Jadwal Allow
# Dijalankan di: umum
PILOT_START="13:00"
PILOT_STOP="14:00"

# README baris 8700 | 14.4.2 - Pengujian Saat Jadwal Deny
# Dijalankan di: umum
PILOT_START="14:00"
PILOT_STOP="15:00"

# =====================================================================
# SOAL 15 - ICMP Rate Limiting pada Tokyo3-Core
# =====================================================================

# README baris 8787 | 15.3.1 - Rule 1 — Membatasi ICMP Echo Request
# Dijalankan di: umum
iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT

# README baris 8795 | 15.3.2 - Rule 2 — Membuang Paket Berlebih
# Dijalankan di: umum
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

# README baris 8803 | 15.3.3 - Verifikasi Rule
# Dijalankan di: umum
iptables -L INPUT -n -v --line-numbers

# README baris 8841 | 15.5 - Verifikasi Counter Firewall
# Dijalankan di: umum
iptables -L INPUT -n -v --line-numbers

# =====================================================================
# SOAL 16 - Deteksi dan Pemblokiran Port Sensitif pada Tokyo3-Core
# =====================================================================

# README baris 8968 | 16.3.1 - Rule 1 — Pencatatan Percobaan Koneksi
# Dijalankan di: umum
iptables -I INPUT 1 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4

# README baris 8976 | 16.3.2 - Rule 2 — Pemblokiran Port Sensitif
# Dijalankan di: umum
iptables -I INPUT 2 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j DROP

# README baris 8984 | 16.3.3 - Verifikasi Rule
# Dijalankan di: umum
iptables -L INPUT -n -v --line-numbers

# README baris 9039 | 16.6 - Verifikasi Counter Firewall
# Dijalankan di: umum
iptables -L INPUT -n -v --line-numbers

# =====================================================================
# SOAL 17 - Magic Black Route pada Fuyutsuki
# =====================================================================

# README baris 9128 | 17.2 - Identifikasi Alamat IP
# Dijalankan di: umum
ip -br a

# README baris 9402 | 17.9.2 - Pembuatan Script Persistensi
# Dijalankan di: umum
/root/init.sh

# README baris 9408 | 17.9.2 - Pembuatan Script Persistensi
# Dijalankan di: umum
cat > /root/init.sh <<'EOF'
#!/bin/sh

echo 1 > /proc/sys/net/ipv4/ip_forward

iptables -t nat -C PREROUTING \
-s 192.214.4.58 -d 192.214.4.82 \
-p tcp --dport 9000 \
-j DNAT --to-destination 192.214.3.194:9000 2>/dev/null || \
iptables -t nat -A PREROUTING \
-s 192.214.4.58 -d 192.214.4.82 \
-p tcp --dport 9000 \
-j DNAT --to-destination 192.214.3.194:9000

iptables -t nat -C POSTROUTING \
-s 192.214.4.58 -d 192.214.3.194 \
-p tcp --dport 9000 \
-j SNAT --to-source 192.214.4.57 2>/dev/null || \
iptables -t nat -A POSTROUTING \
-s 192.214.4.58 -d 192.214.3.194 \
-p tcp --dport 9000 \
-j SNAT --to-source 192.214.4.57
EOF

# README baris 9442 | 17.9.3 - Memberikan Permission Executable
# Dijalankan di: umum
chmod +x /root/init.sh

# README baris 9448 | 17.9.3 - Memberikan Permission Executable
# Dijalankan di: umum
ls -l /root/init.sh

# README baris 9458 | 17.9.4 - Pengujian Script Persistensi
# Dijalankan di: umum
/root/init.sh

# README baris 9464 | 17.9.4 - Pengujian Script Persistensi
# Dijalankan di: umum
iptables -t nat -L -n -v

# =====================================================================
# SOAL 18 - Gerbang Monolith dan Radar
# =====================================================================

# README baris 9541 | 18.3.1 - Pemeriksaan Rule Firewall
# Dijalankan di: umum
iptables -L FORWARD -n -v --line-numbers

# README baris 9628 | 18.4.2 - Integrasi dengan Startup Router
# Dijalankan di: umum
[ -f /root/init.sh ] && [ -x /root/init.sh ] && /root/init.sh

# README baris 9636 | 18.4.2 - Integrasi dengan Startup Router
# Dijalankan di: umum
sh /root/init.sh

# README baris 9642 | 18.4.2 - Integrasi dengan Startup Router
# Dijalankan di: umum
iptables -L FORWARD -n -v --line-numbers

# =====================================================================
# SOAL 20 - Uji Kebakaran Geofront
# =====================================================================

# README baris 10092 | 20.4 - Dokumentasi Konfigurasi
# Dijalankan di: umum
mkdir -p /root/soal20

cat > /root/soal20/snapshot.sh <<'EOF'
#!/bin/sh
set -e

STAGE="${1:?Specify stage name}"
DIR="/root/soal20/$STAGE"

mkdir -p "$DIR"

iptables -S > "$DIR/filter.txt"
iptables -t nat -S > "$DIR/nat.txt"
ip -4 route show > "$DIR/routes.txt"
nft -s list ruleset > "$DIR/nftables.txt"

echo "===== HOSTNAME ====="
hostname

echo "===== STAGE ====="
echo "$STAGE"

echo "===== FILTER LINES ====="
wc -l < "$DIR/filter.txt"

echo "===== NAT LINES ====="
wc -l < "$DIR/nat.txt"

echo "===== ROUTE LINES ====="
wc -l < "$DIR/routes.txt"
EOF

chmod +x /root/soal20/snapshot.sh

# README baris 10207 | 20.5.3 - Dokumentasi Setelah Penghapusan
# Dijalankan di: umum
/root/soal20/snapshot.sh deleted

# README baris 10342 | 20.7.1 - Perbandingan Jumlah Baris
# Dijalankan di: umum
hostname

printf "%-15s %10s %10s %10s\n" \
    "STAGE" "FILTER" "NAT" "ROUTES"

for STAGE in baseline deleted restore1 restore2
do
    DIR="/root/soal20/$STAGE"

    printf "%-15s %10s %10s %10s\n" \
        "$STAGE" \
        "$(wc -l < "$DIR/filter.txt")" \
        "$(wc -l < "$DIR/nat.txt")" \
        "$(wc -l < "$DIR/routes.txt")"
done

# README baris 10380 | 20.7.2 - Perbandingan Isi Konfigurasi
# Dijalankan di: umum
for FILE in filter.txt nat.txt routes.txt nftables.txt
do
    echo "===== COMPARING $FILE ====="

    if diff -u \
        "/root/soal20/restore1/$FILE" \
        "/root/soal20/restore2/$FILE"
    then
        echo "PASS: Identical configuration"
    else
        echo "FAIL: Configuration differs"
    fi
done
