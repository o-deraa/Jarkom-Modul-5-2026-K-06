#!/bin/sh
# Rekap command Soal 7 - Membangunkan MAGI
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 3742 | 7.2.1 - Penyesuaian Paket
# Dijalankan di: umum
# ---------------------------------------------------------------------
apk update
apk add iptables netcat-openbsd

# ---------------------------------------------------------------------
# README baris 3759 | 7.3.1 - Konfigurasi Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3818 | 7.3.2 - Konfigurasi Magi-Balthasar
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3874 | 7.3.3 - Konfigurasi Magi-Melchior
# Dijalankan di: Magi-Casper, Magi-Melchior
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 3922 | 7.3.4 - Penjelasan Konfigurasi Listener
# Dijalankan di: umum
# ---------------------------------------------------------------------
nohup /usr/bin/nc -4 -d -l -k "$PORT" >> "$LOG" 2>&1 </dev/null &

# ---------------------------------------------------------------------
# README baris 3942 | 7.3.4 - Penjelasan Konfigurasi Listener
# Dijalankan di: umum
# ---------------------------------------------------------------------
ss -lntH "sport = :$PORT"

# ---------------------------------------------------------------------
# README baris 3956 | 7.4 - Pemeriksaan Kebijakan Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -S

# ---------------------------------------------------------------------
# README baris 3986 | 7.5.1 - Persiapan Node Pengirim
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
if ! apk info -e netcat-openbsd >/dev/null 2>&1; then
    apk add --no-cache netcat-openbsd
fi

nc -h 2>&1 | head -n 5

# ---------------------------------------------------------------------
# README baris 4020 | 7.5.2 - Pengujian Konektivitas TCP
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
echo "===== CASPER TCP 5000 ====="
nc -4 -zv -w 3 192.214.4.58 5000

echo "===== BALTHASAR TCP 5000 ====="
nc -4 -zv -w 3 192.214.4.59 5000

echo "===== BALTHASAR TCP 5001 ====="
nc -4 -zv -w 3 192.214.4.59 5001

echo "===== MELCHIOR TCP 5000 ====="
nc -4 -zv -w 3 192.214.4.60 5000

# ---------------------------------------------------------------------
# README baris 4042 | 7.5.3 - Pengiriman Pesan
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
echo "===== SENDING TO CASPER ====="
printf 'Hello Casper, this is Lilith\n' | nc -4 -N -w 3 192.214.4.58 5000

echo "===== SENDING TO BALTHASAR PORT 5000 ====="
printf 'Hello Balthasar, this is Lilith\n' | nc -4 -N -w 3 192.214.4.59 5000

echo "===== SENDING TO BALTHASAR PORT 5001 ====="
printf 'Lilith testing Balthasar port 5001\n' | nc -4 -N -w 3 192.214.4.59 5001

echo "===== SENDING TO MELCHIOR ====="
printf 'Hello Melchior, this is Lilith\n' | nc -4 -N -w 3 192.214.4.60 5000

# ---------------------------------------------------------------------
# README baris 4064 | 7.6.1 - Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
hostname

ss -lntp | grep ':5000'

cat /root/magi-logs/5000.log

# ---------------------------------------------------------------------
# README baris 4080 | 7.6.2 - Magi-Balthasar
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
hostname

ss -lntp | grep -E ':5000|:5001'

echo "===== RECEIVED MESSAGE PORT 5000 ====="
cat /root/magi-logs/5000.log

echo "===== RECEIVED MESSAGE PORT 5001 ====="
cat /root/magi-logs/5001.log

# ---------------------------------------------------------------------
# README baris 4100 | 7.6.3 - Magi-Melchior
# Dijalankan di: Magi-Melchior
# ---------------------------------------------------------------------
hostname

ss -lntp | grep ':5000'

cat /root/magi-logs/5000.log

# ---------------------------------------------------------------------
# README baris 4179 | 7.7.2 - Kompatibilitas Environment Startup
# Dijalankan di: umum
# ---------------------------------------------------------------------
/usr/bin/nc

# ---------------------------------------------------------------------
# README baris 4217 | 7.8.1 - Pengiriman Pesan Setelah Restart
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
printf 'Lilith to Casper - after restart\n' | nc -4 -N -w 3 192.214.4.58 5000

printf 'Lilith to Balthasar 5000 - after restart\n' | nc -4 -N -w 3 192.214.4.59 5000

printf 'Lilith to Balthasar 5001 - after restart\n' | nc -4 -N -w 3 192.214.4.59 5001

printf 'Lilith to Melchior - after restart\n' | nc -4 -N -w 3 192.214.4.60 5000

# ---------------------------------------------------------------------
# README baris 4229 | 7.8.2 - Verifikasi Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
hostname

echo "===== STARTUP STATUS ====="
tail -n 1 /root/casper-startup.log

echo "===== ACTIVE LISTENER ====="
ss -lntp | grep ':5000'

echo "===== RECEIVED MESSAGE ====="
grep -F 'after restart' /root/magi-logs/5000.log

# ---------------------------------------------------------------------
# README baris 4246 | 7.8.3 - Verifikasi Magi-Balthasar
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
hostname

echo "===== STARTUP STATUS ====="
tail -n 1 /root/balthasar-startup.log

echo "===== ACTIVE LISTENERS ====="
ss -lntp | grep -E ':5000|:5001'

echo "===== RECEIVED MESSAGE PORT 5000 ====="
grep -F 'after restart' /root/magi-logs/5000.log

echo "===== RECEIVED MESSAGE PORT 5001 ====="
grep -F 'after restart' /root/magi-logs/5001.log

# ---------------------------------------------------------------------
# README baris 4266 | 7.8.4 - Verifikasi Magi-Melchior
# Dijalankan di: Magi-Melchior
# ---------------------------------------------------------------------
hostname

echo "===== STARTUP STATUS ====="
tail -n 1 /root/melchior-startup.log

echo "===== ACTIVE LISTENER ====="
ss -lntp | grep ':5000'

echo "===== RECEIVED MESSAGE ====="
grep -F 'after restart' /root/magi-logs/5000.log

