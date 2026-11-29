#!/bin/sh
# Rekap command Soal 5 - Pintu Depan Dikunci Rapat
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 2078 | 5.1 - Pemeriksaan Kondisi Awal Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
sysctl net.ipv4.ip_forward
ip route
iptables --version
iptables -S
command -v iptables-restore
nft list ruleset
ps aux | grep '[u]dhcpc'

# ---------------------------------------------------------------------
# README baris 2255 | 5.4.1 - Mengizinkan Komunikasi Loopback
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -i lo -j ACCEPT

# ---------------------------------------------------------------------
# README baris 2267 | 5.4.2 - Mengizinkan DHCP dari NAT1
# Dijalankan di: NAT1
# ---------------------------------------------------------------------
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 2286 | 5.4.3 - Menolak Paket INVALID
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -m conntrack --ctstate INVALID -j DROP

iptables -A FORWARD -m conntrack --ctstate INVALID -j DROP

# ---------------------------------------------------------------------
# README baris 2298 | 5.4.4 - Mengizinkan Balasan Koneksi yang Sudah Ada
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# ---------------------------------------------------------------------
# README baris 2320 | 5.4.5 - Mengizinkan Traffic Internal Menuju Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables -A INPUT ! -i eth0 -s 192.214.0.0/21 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 2337 | 5.4.6 - Mengizinkan Traffic Internal Menuju Internet
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A FORWARD ! -i eth0 -o eth0 \
    -s 192.214.0.0/21 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 2357 | 5.4.7 - Mengizinkan Komunikasi Antar-LAN
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A FORWARD ! -i eth0 ! -o eth0 \
    -s 192.214.0.0/21 \
    -d 192.214.0.0/21 \
    -j ACCEPT

# ---------------------------------------------------------------------
# README baris 2377 | 5.4.8 - Menetapkan Default Policy
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# ---------------------------------------------------------------------
# README baris 2412 | 5.5.1 - Konfigurasi Lengkap gendo.sh
# Dijalankan di: umum
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 2622 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
# ---------------------------------------------------------------------
chmod +x /root/gendo.sh

# ---------------------------------------------------------------------
# README baris 2628 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
# ---------------------------------------------------------------------
sh -n /root/gendo.sh

# ---------------------------------------------------------------------
# README baris 2634 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/gendo.sh

# ---------------------------------------------------------------------
# README baris 2640 | 5.5.2 - Pemberian Permission dan Eksekusi Script
# Dijalankan di: umum
# ---------------------------------------------------------------------
ls -l /root/gendo.sh
sh -n /root/gendo.sh && echo "Script syntax: OK"

# ---------------------------------------------------------------------
# README baris 2670 | 5.6 - Verifikasi Konfigurasi Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -S

# ---------------------------------------------------------------------
# README baris 2712 | 5.7 - Hasil Pengujian Konektivitas Armisael
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
echo "===== INTERNET CONNECTIVITY ====="
ping -c 4 -W 2 8.8.8.8

echo "===== DNS CONNECTIVITY ====="
ping -4 -c 4 -W 2 deb.debian.org

echo "===== INTER-LAN CONNECTIVITY ====="
ping -c 4 -W 1 192.214.4.74

echo "===== ACCESS TO GENDOU ====="
ping -c 4 -W 1 192.214.4.129

# ---------------------------------------------------------------------
# README baris 2751 | 5.8 - Verifikasi Layanan Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 2802 | 5.9 - Verifikasi Counter Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
echo "===== INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== FORWARD COUNTERS ====="
iptables -L FORWARD -n -v --line-numbers

echo "===== NAT COUNTERS ====="
nft list chain ip nat postrouting

# ---------------------------------------------------------------------
# README baris 2864 | 5.10 - Verifikasi NAT MASQUERADE
# Dijalankan di: umum
# ---------------------------------------------------------------------
nft list chain ip nat postrouting

# ---------------------------------------------------------------------
# README baris 3036 | 5.12.1 - Konfigurasi Startup Otomatis
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3075 | 5.12.2 - Penyesuaian Kompatibilitas Script
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
cp /root/gendo.sh /root/gendo.sh.bak

sed -i 's|^ip -4 -br addr$|/sbin/ip -4 -br addr|' /root/gendo.sh

sh -n /root/gendo.sh

# ---------------------------------------------------------------------
# README baris 3085 | 5.12.2 - Penyesuaian Kompatibilitas Script
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
echo "===== INTERFACES ====="
/sbin/ip -4 -br addr

# ---------------------------------------------------------------------
# README baris 3119 | 5.12.4 - Pengujian Setelah Restart
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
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

