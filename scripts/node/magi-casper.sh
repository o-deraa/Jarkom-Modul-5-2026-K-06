#!/bin/sh
# Rekap script untuk node: Magi-Casper
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 7 - Membangunkan MAGI
# =====================================================================

# README baris 3759 | 7.3.1 - Konfigurasi Magi-Casper
# Dijalankan di: Magi-Casper
cat > /root/casper.sh <<'EOF'
#!/bin/sh
set -e

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables netcat-openbsd >/dev/null 2>&1; then
    apk update
    apk add iptables netcat-openbsd
fi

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
/root/casper.sh

# README baris 3874 | 7.3.3 - Konfigurasi Magi-Melchior
# Dijalankan di: Magi-Casper, Magi-Melchior
cat > /root/melchior.sh <<'EOF'
#!/bin/sh
set -e

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables >/dev/null 2>&1 || \
   ! apk info -e netcat-openbsd >/dev/null 2>&1; then
    apk update
    apk add iptables netcat-openbsd
fi

mkdir -p /root/magi-logs

echo "===== STARTING MELCHIOR SERVICE ====="

PORT=5000
LOG="/root/magi-logs/$PORT.log"

if ss -lntH "sport = :$PORT" | grep -q .; then
    echo "TCP port $PORT is already listening"
else
    nohup /usr/bin/nc -4 -d -l -k "$PORT" >> "$LOG" 2>&1 </dev/null &
    echo "Listener started on TCP port $PORT"
fi

sleep 1

echo "===== FIREWALL ====="
iptables -S

echo "===== LISTENING PORTS ====="
ss -lntp

echo "===== MELCHIOR CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/melchior.sh
/root/melchior.sh

# README baris 4064 | 7.6.1 - Magi-Casper
# Dijalankan di: Magi-Casper
hostname

ss -lntp | grep ':5000'

cat /root/magi-logs/5000.log

# README baris 4229 | 7.8.2 - Verifikasi Magi-Casper
# Dijalankan di: Magi-Casper
hostname

echo "===== STARTUP STATUS ====="
tail -n 1 /root/casper-startup.log

echo "===== ACTIVE LISTENER ====="
ss -lntp | grep ':5000'

echo "===== RECEIVED MESSAGE ====="
grep -F 'after restart' /root/magi-logs/5000.log

# =====================================================================
# SOAL 11 - Casper Harus Jadi Hantu
# =====================================================================

# README baris 6853 | 11.3.1 - Penyimpanan Baseline
# Dijalankan di: Magi-Casper
mkdir -p /root/soal11

{
    echo "===== HOSTNAME ====="
    hostname

    echo "===== IP ADDRESS ====="
    ip -4 -br addr

    echo "===== ROUTING TABLE ====="
    ip route

    echo "===== FIREWALL ====="
    iptables -S

    echo "===== FIREWALL COUNTERS ====="
    iptables -L -n -v --line-numbers

    echo "===== NFTABLES ====="
    nft list ruleset

    echo "===== ICMP CONFIGURATION ====="
    sysctl net.ipv4.icmp_echo_ignore_all

    echo "===== ACTIVE LISTENER ====="
    ss -lntp | grep ':5000 '

    echo "===== SAVED NETWORK CONFIG ====="
    cat /etc/network/interfaces

    echo "===== CASPER SCRIPT ====="
    cat /root/casper.sh

} 2>&1 | tee /root/soal11/before.txt

# README baris 6902 | 11.4.1 - Penambahan Rule Firewall
# Dijalankan di: Magi-Casper
iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP

# README baris 6928 | 11.4.3 - Verifikasi Rule Firewall
# Dijalankan di: Magi-Casper
iptables -S

iptables -L INPUT -n -v --line-numbers

# README baris 7038 | 11.6.1 - Backup Script
# Dijalankan di: Magi-Casper
cp /root/casper.sh /root/soal11/casper.sh.bak

# README baris 7048 | 11.6.2 - Pembaruan Script Magi-Casper
# Dijalankan di: Magi-Casper
cat > /root/casper.sh <<'EOF'
#!/bin/sh
set -e

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables netcat-openbsd >/dev/null 2>&1; then
    apk update
    apk add iptables netcat-openbsd
fi

echo "===== CONFIGURING CASPER FIREWALL ====="

if ! iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null; then
    iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP
    echo "Incoming ICMP Echo Request blocked"
else
    echo "ICMP firewall rule already exists"
fi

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

# README baris 7159 | 11.6.5 - Konfigurasi Startup
# Dijalankan di: Magi-Casper
post-up /bin/sh /root/casper.sh > /root/casper-startup.log 2>&1

# README baris 7229 | 11.8.1 - Pengujian Konektivitas
# Dijalankan di: Magi-Casper
echo "===== SOURCE NODE ====="
hostname

echo "===== CASPER TO BALTHASAR ====="
ping -c 4 -W 1 192.214.4.59

echo "===== CASPER TO LILITH ====="
ping -c 4 -W 1 192.214.4.74

echo "===== TCP 5000 LISTENER ====="
ss -lntp | grep ':5000 '

echo "===== FIREWALL COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

# README baris 7261 | 11.9 - Pemeriksaan Counter Firewall
# Dijalankan di: Magi-Casper
iptables -L INPUT -n -v --line-numbers

# =====================================================================
# SOAL 12 - Teknisi yang Kelewat Semangat
# =====================================================================

# README baris 7351 | 12.1.4 - Penyesuaian Package Manager
# Dijalankan di: Magi-Casper
apk update

# README baris 7367 | 12.2.1 - Pembuatan Script Audit
# Dijalankan di: Magi-Casper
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

# README baris 7462 | 12.2.2 - Penyimpanan Baseline
# Dijalankan di: Magi-Casper
/root/soal12/audit.sh > /root/soal12/before.txt 2>&1

cat /root/soal12/before.txt

# README baris 7497 | 12.3.1 - Pengunduhan Script Sabotase
# Dijalankan di: Magi-Casper
/tmp/gdown-env/bin/gdown \
    1Yb5kX1NKafOGDTbAE7WMYHZkQgpWLTvZ \
    -O /root/break_fw.sh

# README baris 7505 | 12.3.1 - Pengunduhan Script Sabotase
# Dijalankan di: Magi-Casper
ls -lh /root/break_fw.sh

file /root/break_fw.sh

sha256sum /root/break_fw.sh

# README baris 7523 | 12.3.2 - Menjalankan Script Sabotase
# Dijalankan di: Magi-Casper
chmod +x /root/break_fw.sh

/root/break_fw.sh

# README baris 7539 | 12.4.1 - Pengujian Magi-Casper
# Dijalankan di: Magi-Casper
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

# README baris 7598 | 12.5.1 - Perbandingan Konfigurasi
# Dijalankan di: Magi-Casper
/root/soal12/audit.sh > /root/soal12/after.txt 2>&1

echo "===== SABOTAGE DIFFERENCES ====="
diff -u /root/soal12/before.txt /root/soal12/after.txt

# README baris 7650 | 12.5.2 - Pemeriksaan Rule Firewall
# Dijalankan di: Magi-Casper
iptables -S

# README baris 7660 | 12.5.3 - Pemeriksaan Counter Firewall
# Dijalankan di: Magi-Casper
echo "===== INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== OUTPUT COUNTERS ====="
iptables -L OUTPUT -n -v --line-numbers

echo "===== NFTABLES ====="
nft -a list ruleset

# README baris 7871 | 12.6.4 - Penyebab Keempat — Tidak Adanya Stateful Firewall
# Dijalankan di: Magi-Casper
-m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# README baris 8006 | 12.8.8 - Verifikasi Konfigurasi Firewall
# Dijalankan di: Magi-Casper
echo "===== FINAL FIREWALL RULES ====="
iptables -S

echo "===== INPUT CHAIN ====="
iptables -L INPUT -n -v --line-numbers

echo "===== OUTPUT CHAIN ====="
iptables -L OUTPUT -n -v --line-numbers

echo "===== NFTABLES ====="
nft list ruleset

# README baris 8045 | 12.9.1 - Pengujian Ping Gateway dan SEELE
# Dijalankan di: Magi-Casper
echo "===== SOURCE NODE ====="
hostname

echo "===== PING GATEWAY ====="
ping -c 3 -W 1 192.214.4.57

echo "===== PING SEELE ====="
ping -c 4 -W 1 8.8.8.8

# README baris 8066 | 12.9.2 - Pengujian DNS Resolution
# Dijalankan di: Magi-Casper
nslookup dl-cdn.alpinelinux.org

# README baris 8082 | 12.9.3 - Pengujian Update Repository
# Dijalankan di: Magi-Casper
echo "===== PACKAGE UPDATE ====="
apk update

echo "APK exit code: $?"

# README baris 8108 | 12.9.4 - Pemeriksaan Layanan TCP 5000
# Dijalankan di: Magi-Casper
ss -lntp | grep ':5000 '

# README baris 8216 | 12.12 - Pemeriksaan Counter Firewall Setelah Perbaikan
# Dijalankan di: Magi-Casper
echo "===== FINAL INPUT COUNTERS ====="
iptables -L INPUT -n -v --line-numbers

echo "===== FINAL OUTPUT COUNTERS ====="
iptables -L OUTPUT -n -v --line-numbers

# README baris 8313 | 12.13.1 - Backup Startup Script
# Dijalankan di: Magi-Casper
cp /root/casper.sh /root/soal12/casper.sh.bak

# README baris 8364 | 12.13.4 - Pembaruan Startup Script Magi-Casper
# Dijalankan di: Magi-Casper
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

# =====================================================================
# SOAL 13 - Firewall Magi-Balthasar
# =====================================================================

# README baris 8472 | 13.3.1 - Mengizinkan Magi-Casper
# Dijalankan di: Magi-Casper
iptables -A INPUT -p tcp -s 192.214.4.58 --dport 5000:5001 -j ACCEPT

# =====================================================================
# SOAL 17 - Magic Black Route pada Fuyutsuki
# =====================================================================

# README baris 9193 | 17.3 - Mengaktifkan IP Forwarding
# Dijalankan di: Fuyutsuki, Magi-Casper, Pen-Pen
echo 1 > /proc/sys/net/ipv4/ip_forward

# README baris 9207 | 17.4.1 - Rule 1 — Destination NAT (DNAT)
# Dijalankan di: Magi-Casper, Pen-Pen, Zeruel
iptables -t nat -A PREROUTING -s 192.214.4.58 -d 192.214.4.82 -p tcp --dport 9000 -j DNAT --to-destination 192.214.3.194:9000

# README baris 9283 | 17.6 - Pengujian Koneksi dari Magi-Casper
# Dijalankan di: Magi-Casper
nc -v 192.214.4.82 9000

# =====================================================================
# SOAL 18 - Gerbang Monolith dan Radar
# =====================================================================

# README baris 9668 | 18.5.1 - Pengujian Magi-Casper ke Zeruel
# Dijalankan di: Magi-Casper, Zeruel
ping -c 4 192.214.4.82

# README baris 9712 | 18.6.1 - Magi-Casper ke Zeruel Setelah Restart
# Dijalankan di: Magi-Casper, Zeruel
ping -c 4 192.214.4.82

# =====================================================================
# SOAL 20 - Uji Kebakaran Geofront
# =====================================================================

# README baris 9948 | 20.2.1 - Backup Firewall
# Dijalankan di: Magi-Casper
iptables-save > /root/casper.rules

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

# README baris 10042 | 20.3.2 - Magi-Casper
# Dijalankan di: Magi-Casper
echo "===== RESTORING DEFAULT ROUTE ====="
ip route replace default via 192.214.4.57 dev eth0

# README baris 10049 | 20.3.2 - Magi-Casper
# Dijalankan di: Magi-Casper
cp /root/casper-firewall.rules \
    /root/soal20/casper-firewall.rules.bak

cp /root/casper.rules /root/casper-firewall.rules

# README baris 10165 | 20.5.1 - Penghapusan Firewall dan NAT
# Dijalankan di: Magi-Casper, Misato
for TABLE in filter nat mangle raw security
do
    iptables -t "$TABLE" -F
    iptables -t "$TABLE" -X
done

# README baris 10191 | 20.5.2 - Penghapusan Rute Manual
# Dijalankan di: Magi-Casper
ip route del default via 192.214.4.57 dev eth0

# README baris 10283 | 20.6.2 - Pemulihan Magi-Casper
# Dijalankan di: Magi-Casper
iptables-restore < /root/casper.rules
/bin/sh /root/casper.sh
/root/soal20/snapshot.sh restore1

# README baris 10291 | 20.6.2 - Pemulihan Magi-Casper
# Dijalankan di: Magi-Casper
iptables-restore < /root/casper.rules
/bin/sh /root/casper.sh
/root/soal20/snapshot.sh restore2

# README baris 10473 | 20.8.2 - Pengujian Magi-Casper
# Dijalankan di: Magi-Casper
ping -c 4 -W 1 8.8.8.8

apk update
echo "APK exit code: $?"

ss -lntp | grep ':5000 '
