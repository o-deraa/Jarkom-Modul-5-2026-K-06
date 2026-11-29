#!/bin/sh
# Rekap command Soal 12 - Teknisi yang Kelewat Semangat
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 7351 | 12.1.4 - Penyesuaian Package Manager
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
apk update

# ---------------------------------------------------------------------
# README baris 7367 | 12.2.1 - Pembuatan Script Audit
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
mkdir -p /root/soal12

cat > /root/soal12/audit.sh <<'EOF'
#!/bin/sh

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== HOSTNAME ====="
hostname

echo "===== OPERATING SYSTEM ====="
cat /etc/os-release

echo "===== IP ADDRESS ====="
ip -4 -br addr

echo "===== ROUTING TABLE ====="
ip -4 route show table all

echo "===== POLICY ROUTING ====="
ip -4 rule show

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

echo "===== ICMP CONFIGURATION ====="
sysctl net.ipv4.icmp_echo_ignore_all

echo "===== REVERSE PATH FILTERING ====="
sysctl -a 2>/dev/null | grep '\.rp_filter'

echo "===== DNS CONFIGURATION ====="
cat /etc/resolv.conf

echo "===== PACKAGE MANAGERS ====="
command -v apk
command -v apt-get

echo "===== REPOSITORIES ====="
cat /etc/apk/repositories

echo "===== TCP 5000 LISTENER ====="
ss -lntp | grep ':5000 '

echo "===== SAVED NETWORK CONFIG ====="
cat /etc/network/interfaces

echo "===== CASPER STARTUP SCRIPT ====="
cat /root/casper.sh

EOF

chmod +x /root/soal12/audit.sh

# ---------------------------------------------------------------------
# README baris 7462 | 12.2.2 - Penyimpanan Baseline
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
/root/soal12/audit.sh > /root/soal12/before.txt 2>&1

cat /root/soal12/before.txt

# ---------------------------------------------------------------------
# README baris 7497 | 12.3.1 - Pengunduhan Script Sabotase
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
/tmp/gdown-env/bin/gdown \
    1Yb5kX1NKafOGDTbAE7WMYHZkQgpWLTvZ \
    -O /root/break_fw.sh

# ---------------------------------------------------------------------
# README baris 7505 | 12.3.1 - Pengunduhan Script Sabotase
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
ls -lh /root/break_fw.sh

file /root/break_fw.sh

sha256sum /root/break_fw.sh

# ---------------------------------------------------------------------
# README baris 7517 | 12.3.2 - Menjalankan Script Sabotase
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/soal12/audit.sh > /root/soal12/before.txt 2>&1

# ---------------------------------------------------------------------
# README baris 7523 | 12.3.2 - Menjalankan Script Sabotase
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
chmod +x /root/break_fw.sh

/root/break_fw.sh

# ---------------------------------------------------------------------
# README baris 7539 | 12.4.1 - Pengujian Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname

echo "===== PING GATEWAY ====="
ping -c 3 -W 1 192.214.4.57

echo "===== PING SEELE ====="
ping -c 3 -W 1 8.8.8.8

echo "===== DNS RESOLUTION ====="
timeout 15 nslookup dl-cdn.alpinelinux.org

echo "===== PACKAGE UPDATE ====="
timeout 30 apk update

echo "===== TCP 5000 LISTENER ====="
ss -lntp | grep ':5000 '

echo "===== INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== OUTPUT COUNTERS ====="
iptables -L OUTPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 7575 | 12.4.2 - Pengujian Unit-00
# Dijalankan di: Unit-00
# ---------------------------------------------------------------------
hostname

echo "===== PING CASPER ====="
ping -c 3 -W 1 192.214.4.58

echo "===== TCP 5000 CASPER ====="
/usr/bin/nc -4 -zv -w 3 192.214.4.58 5000

echo "===== NC EXIT CODE ====="
echo $?

# ---------------------------------------------------------------------
# README baris 7598 | 12.5.1 - Perbandingan Konfigurasi
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
/root/soal12/audit.sh > /root/soal12/after.txt 2>&1

echo "===== SABOTAGE DIFFERENCES ====="
diff -u /root/soal12/before.txt /root/soal12/after.txt

# ---------------------------------------------------------------------
# README baris 7650 | 12.5.2 - Pemeriksaan Rule Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables -S

# ---------------------------------------------------------------------
# README baris 7660 | 12.5.3 - Pemeriksaan Counter Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== OUTPUT COUNTERS ====="
iptables -L OUTPUT -n -v --line-numbers

echo "===== NFTABLES ====="
nft -a list ruleset

# ---------------------------------------------------------------------
# README baris 7681 | 12.6.1 - Penyebab Pertama — Pemblokiran Seluruh ICMP Masuk
# Dijalankan di: umum
# ---------------------------------------------------------------------
-A INPUT -p icmp -m icmp --icmp-type 8 -j DROP

# ---------------------------------------------------------------------
# README baris 7687 | 12.6.1 - Penyebab Pertama — Pemblokiran Seluruh ICMP Masuk
# Dijalankan di: umum
# ---------------------------------------------------------------------
-A INPUT -p icmp -j DROP

# ---------------------------------------------------------------------
# README baris 7730 | 12.6.2 - Penyebab Kedua — Pemblokiran Permintaan DNS
# Dijalankan di: umum
# ---------------------------------------------------------------------
-A OUTPUT -p udp -m udp --dport 53 -j DROP

# ---------------------------------------------------------------------
# README baris 7871 | 12.6.4 - Penyebab Keempat — Tidak Adanya Stateful Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
-m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# ---------------------------------------------------------------------
# README baris 7925 | 12.8.1 - Backup Konfigurasi Setelah Sabotase
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables-save > /root/soal12/sabotaged-firewall.rules

# ---------------------------------------------------------------------
# README baris 7935 | 12.8.2 - Memperbaiki Rule ICMP
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -R INPUT 2 \
    -p icmp --icmp-type echo-request -j DROP

# ---------------------------------------------------------------------
# README baris 7948 | 12.8.3 - Memblokir Paket INVALID
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -I INPUT 2 \
    -m conntrack --ctstate INVALID -j DROP

# ---------------------------------------------------------------------
# README baris 7961 | 12.8.4 - Mengizinkan Balasan Koneksi
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT \
    -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# ---------------------------------------------------------------------
# README baris 7972 | 12.8.5 - Mengizinkan Layanan TCP 5000
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT \
    -p tcp --dport 5000 \
    -m conntrack --ctstate NEW -j ACCEPT

# ---------------------------------------------------------------------
# README baris 7984 | 12.8.6 - Menghapus Pemblokiran DNS
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -D OUTPUT -p udp --dport 53 -j DROP

# ---------------------------------------------------------------------
# README baris 7994 | 12.8.7 - Mempertahankan Default Policy INPUT DROP
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -P INPUT DROP

# ---------------------------------------------------------------------
# README baris 8006 | 12.8.8 - Verifikasi Konfigurasi Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== FINAL FIREWALL RULES ====="
iptables -S

echo "===== INPUT CHAIN ====="
iptables -L INPUT -n -v --line-numbers

echo "===== OUTPUT CHAIN ====="
iptables -L OUTPUT -n -v --line-numbers

echo "===== NFTABLES ====="
nft list ruleset

# ---------------------------------------------------------------------
# README baris 8045 | 12.9.1 - Pengujian Ping Gateway dan SEELE
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname

echo "===== PING GATEWAY ====="
ping -c 3 -W 1 192.214.4.57

echo "===== PING SEELE ====="
ping -c 4 -W 1 8.8.8.8

# ---------------------------------------------------------------------
# README baris 8066 | 12.9.2 - Pengujian DNS Resolution
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
nslookup dl-cdn.alpinelinux.org

# ---------------------------------------------------------------------
# README baris 8082 | 12.9.3 - Pengujian Update Repository
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== PACKAGE UPDATE ====="
apk update

echo "APK exit code: $?"

# ---------------------------------------------------------------------
# README baris 8108 | 12.9.4 - Pemeriksaan Layanan TCP 5000
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
ss -lntp | grep ':5000 '

# ---------------------------------------------------------------------
# README baris 8122 | 12.10.1 - Pengujian Ping dan TCP 5000
# Dijalankan di: Unit-00
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== PING CASPER ====="
ping -c 4 -W 1 192.214.4.58

echo "===== TCP 5000 CASPER ====="
nc -zv -w 3 192.214.4.58 5000

echo "NC exit code: $?"

# ---------------------------------------------------------------------
# README baris 8150 | 12.10.2 - Pengujian Port yang Tidak Diizinkan
# Dijalankan di: Unit-00
# ---------------------------------------------------------------------
echo "===== UNAUTHORIZED TCP PORT 5001 ====="
nc -zv -w 3 192.214.4.58 5001

echo "NC exit code: $?"

# ---------------------------------------------------------------------
# README baris 8182 | 12.11.1 - Pengujian Magi-Balthasar
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
hostname

ping -c 3 -W 1 192.214.4.58

# ---------------------------------------------------------------------
# README baris 8198 | 12.11.2 - Pengujian Lilith
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
hostname

ping -c 3 -W 1 192.214.4.58

# ---------------------------------------------------------------------
# README baris 8216 | 12.12 - Pemeriksaan Counter Firewall Setelah Perbaikan
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== FINAL INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== FINAL OUTPUT COUNTERS ====="
iptables -L OUTPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 8313 | 12.13.1 - Backup Startup Script
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
cp /root/casper.sh /root/soal12/casper.sh.bak

# ---------------------------------------------------------------------
# README baris 8321 | 12.13.2 - Penyimpanan Konfigurasi Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables-save > /root/casper-firewall.rules

chmod 600 /root/casper-firewall.rules

cat /root/casper-firewall.rules

# ---------------------------------------------------------------------
# README baris 8350 | 12.13.3 - Validasi Konfigurasi Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables-restore --test < /root/casper-firewall.rules

echo "Validation exit code: $?"

# ---------------------------------------------------------------------
# README baris 8364 | 12.13.4 - Pembaruan Startup Script Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
cat > /root/casper.sh <<'EOF'
#!/bin/sh
set -e

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables netcat-openbsd >/dev/null 2>&1; then
    apk update
    apk add iptables netcat-openbsd
fi

echo "===== RESTORING CASPER FIREWALL ====="

FIREWALL="/root/casper-firewall.rules"

if [ ! -s "$FIREWALL" ]; then
    echo "ERROR: Firewall configuration not found"
    exit 1
fi

iptables-restore --test < "$FIREWALL"
iptables-restore < "$FIREWALL"

echo "===== VERIFYING INPUT POLICY ====="

if ! iptables -S INPUT | grep -qx -- '-P INPUT DROP'; then
    echo "ERROR: INPUT policy is not DROP"
    exit 1
fi

echo "INPUT policy: DROP"

echo "===== STARTING CASPER SERVICE ====="

mkdir -p /root/magi-logs

PORT=5000
LOG="/root/magi-logs/5000.log"

if ss -lntH "sport = :$PORT" | grep -q .; then
    echo "TCP port $PORT is already listening"
else
    nohup /usr/bin/nc -4 -d -l -k "$PORT" >> "$LOG" 2>&1 </dev/null &
    echo "Listener started on TCP port $PORT"
fi

sleep 1

echo "===== VERIFYING TCP LISTENER ====="

if ! ss -lntH "sport = :$PORT" | grep -q .; then
    echo "ERROR: TCP port $PORT is not listening"
    exit 1
fi

echo "===== INSTALLED PACKAGES ====="
apk info -e iptables
apk info -e netcat-openbsd

echo "===== FIREWALL ====="
iptables -S

echo "===== LISTENING PORTS ====="
ss -lntp

echo "===== CASPER CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/casper.sh

