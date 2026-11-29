#!/bin/sh
# Rekap command Soal 11 - Casper Harus Jadi Hantu
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 6853 | 11.3.1 - Penyimpanan Baseline
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 6902 | 11.4.1 - Penambahan Rule Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP

# ---------------------------------------------------------------------
# README baris 6928 | 11.4.3 - Verifikasi Rule Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables -S

iptables -L INPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 7038 | 11.6.1 - Backup Script
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
cp /root/casper.sh /root/soal11/casper.sh.bak

# ---------------------------------------------------------------------
# README baris 7048 | 11.6.2 - Pembaruan Script Magi-Casper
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

# ---------------------------------------------------------------------
# README baris 7111 | 11.6.3 - Mekanisme Pencegahan Duplikasi Rule
# Dijalankan di: umum
# ---------------------------------------------------------------------
if ! iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null; then
    iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP
    echo "Incoming ICMP Echo Request blocked"
else
    echo "ICMP firewall rule already exists"
fi

# ---------------------------------------------------------------------
# README baris 7132 | 11.6.4 - Validasi Script
# Dijalankan di: umum
# ---------------------------------------------------------------------
sh -n /root/casper.sh && /root/casper.sh

# ---------------------------------------------------------------------
# README baris 7159 | 11.6.5 - Konfigurasi Startup
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
post-up /bin/sh /root/casper.sh > /root/casper-startup.log 2>&1

# ---------------------------------------------------------------------
# README baris 7173 | 11.7.1 - Pengujian dari Magi-Balthasar
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname

echo "===== BALTHASAR TO CASPER ====="
ping -c 4 -W 1 192.214.4.58

echo "===== CASPER TCP 5000 ====="
/usr/bin/nc -4 -zv -w 3 192.214.4.58 5000

# ---------------------------------------------------------------------
# README baris 7199 | 11.7.2 - Pengujian dari Lilith
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname

echo "===== LILITH TO CASPER ====="
ping -c 4 -W 1 192.214.4.58

echo "===== CASPER TCP 5000 ====="
/usr/bin/nc -4 -zv -w 3 192.214.4.58 5000

# ---------------------------------------------------------------------
# README baris 7229 | 11.8.1 - Pengujian Konektivitas
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 7261 | 11.9 - Pemeriksaan Counter Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

