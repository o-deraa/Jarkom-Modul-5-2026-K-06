#!/bin/sh
# Rekap script untuk node: Magi-Melchior
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 7 - Membangunkan MAGI
# =====================================================================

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

# README baris 4100 | 7.6.3 - Magi-Melchior
# Dijalankan di: Magi-Melchior
hostname

ss -lntp | grep ':5000'

cat /root/magi-logs/5000.log

# README baris 4266 | 7.8.4 - Verifikasi Magi-Melchior
# Dijalankan di: Magi-Melchior
hostname

echo "===== STARTUP STATUS ====="
tail -n 1 /root/melchior-startup.log

echo "===== ACTIVE LISTENER ====="
ss -lntp | grep ':5000'

echo "===== RECEIVED MESSAGE ====="
grep -F 'after restart' /root/magi-logs/5000.log

