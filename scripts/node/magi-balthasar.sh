#!/bin/sh
# Rekap script untuk node: Magi-Balthasar
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 7 - Membangunkan MAGI
# =====================================================================

# README baris 3818 | 7.3.2 - Konfigurasi Magi-Balthasar
# Dijalankan di: Magi-Balthasar
cat > /root/balthasar.sh <<'EOF'
#!/bin/sh
set -e

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables >/dev/null 2>&1 || \
   ! apk info -e netcat-openbsd >/dev/null 2>&1; then
    apk update
    apk add iptables netcat-openbsd
fi

mkdir -p /root/magi-logs

echo "===== STARTING BALTHASAR SERVICES ====="

for PORT in 5000 5001; do
    LOG="/root/magi-logs/$PORT.log"

    if ss -lntH "sport = :$PORT" | grep -q .; then
        echo "TCP port $PORT is already listening"
    else
        nohup /usr/bin/nc -4 -d -l -k "$PORT" >> "$LOG" 2>&1 </dev/null &
        echo "Listener started on TCP port $PORT"
    fi
done

sleep 1

echo "===== FIREWALL ====="
iptables -S

echo "===== LISTENING PORTS ====="
ss -lntp

echo "===== BALTHASAR CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/balthasar.sh
/root/balthasar.sh

# README baris 4080 | 7.6.2 - Magi-Balthasar
# Dijalankan di: Magi-Balthasar
hostname

ss -lntp | grep -E ':5000|:5001'

echo "===== RECEIVED MESSAGE PORT 5000 ====="
cat /root/magi-logs/5000.log

echo "===== RECEIVED MESSAGE PORT 5001 ====="
cat /root/magi-logs/5001.log

# README baris 4246 | 7.8.3 - Verifikasi Magi-Balthasar
# Dijalankan di: Magi-Balthasar
hostname

echo "===== STARTUP STATUS ====="
tail -n 1 /root/balthasar-startup.log

echo "===== ACTIVE LISTENERS ====="
ss -lntp | grep -E ':5000|:5001'

echo "===== RECEIVED MESSAGE PORT 5000 ====="
grep -F 'after restart' /root/magi-logs/5000.log

echo "===== RECEIVED MESSAGE PORT 5001 ====="
grep -F 'after restart' /root/magi-logs/5001.log

# =====================================================================
# SOAL 11 - Casper Harus Jadi Hantu
# =====================================================================

# README baris 7173 | 11.7.1 - Pengujian dari Magi-Balthasar
# Dijalankan di: Magi-Balthasar
echo "===== SOURCE NODE ====="
hostname

echo "===== BALTHASAR TO CASPER ====="
ping -c 4 -W 1 192.214.4.58

echo "===== CASPER TCP 5000 ====="
/usr/bin/nc -4 -zv -w 3 192.214.4.58 5000

# =====================================================================
# SOAL 12 - Teknisi yang Kelewat Semangat
# =====================================================================

# README baris 8182 | 12.11.1 - Pengujian Magi-Balthasar
# Dijalankan di: Magi-Balthasar
hostname

ping -c 3 -W 1 192.214.4.58

# =====================================================================
# SOAL 13 - Firewall Magi-Balthasar
# =====================================================================

# README baris 8505 | 13.4.1 - Pengujian dari Unit-01
# Dijalankan di: Magi-Balthasar, Unit-01
nc -zvw2 192.214.4.59 5000
nc -zvw2 192.214.4.59 5001

# README baris 8539 | 13.4.3 - Pengujian Koneksi Internet
# Dijalankan di: Magi-Balthasar
ping -c 4 8.8.8.8

# README baris 8566 | 13.5 - Persistence
# Dijalankan di: Magi-Balthasar
sh /root/Magi-Balthasar.sh

