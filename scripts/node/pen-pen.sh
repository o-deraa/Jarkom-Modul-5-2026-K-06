#!/bin/sh
# Rekap script untuk node: Pen-Pen
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 8 - Mengenali Kondisi Normal
# =====================================================================

# README baris 4327 | 8.2.1 - Pembuatan Script penpen.sh
# Dijalankan di: Pen-Pen
cat > /root/penpen.sh <<'EOF'
#!/bin/sh
set -e

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables >/dev/null 2>&1 || \
   ! apk info -e netcat-openbsd >/dev/null 2>&1; then
    apk add --no-cache iptables netcat-openbsd
fi

echo "===== STARTING PEN-PEN SERVICE ====="

mkdir -p /root/service-logs

PORT=80
MESSAGE="Welcome to $(hostname)"

if ss -lntH "sport = :$PORT" | grep -q .; then
    echo "TCP port $PORT is already listening"
else
    nohup /bin/sh -c '
        while true; do
            printf "%s\n" "$2" | /usr/bin/nc -4 -N -l "$1"
            sleep 0.1
        done
    ' listener "$PORT" "$MESSAGE" \
        >> /root/service-logs/80.log 2>&1 </dev/null &
fi

sleep 1

echo "===== VERIFYING LISTENER ====="

if ! ss -lntH "sport = :$PORT" | grep -q .; then
    echo "ERROR: TCP port $PORT is not listening"
    exit 1
fi

ss -lntp

echo "===== PEN-PEN CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/penpen.sh
/root/penpen.sh

# README baris 4382 | 8.2.1 - Pembuatan Script penpen.sh
# Dijalankan di: Pen-Pen
MESSAGE="Welcome to $(hostname)"

# README baris 4392 | 8.2.2 - Verifikasi Layanan Pen-Pen
# Dijalankan di: Pen-Pen
ss -lntp | grep ':80 '

# README baris 4398 | 8.2.2 - Verifikasi Layanan Pen-Pen
# Dijalankan di: Pen-Pen
for i in 1 2 3 4 5; do
    echo "===== CONNECTION $i ====="

    /usr/bin/nc -4 -N -w 3 127.0.0.1 80 </dev/null
    echo "Exit code: $?"

    sleep 1
done

# README baris 4413 | 8.2.2 - Verifikasi Layanan Pen-Pen
# Dijalankan di: Pen-Pen
time /usr/bin/nc -4 -zv -w 3 127.0.0.1 22
echo "Exit code: $?"

# README baris 4621 | 8.5.3 - Verifikasi Persistensi Setelah Restart
# Dijalankan di: Pen-Pen
tail -n 1 /root/penpen-startup.log
ip -4 -br addr
ss -lntp | grep ':80 '

# =====================================================================
# SOAL 14 - Jam Kunjungan Sang Pinguin (Pen-Pen)
# =====================================================================

# README baris 8633 | 14.2 - Konfigurasi Jadwal
# Dijalankan di: Pen-Pen
PILOT_START="00:00"
PILOT_STOP="09:00"
PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"

STAF_START="10:00"
STAF_STOP="16:00"

# README baris 8671 | 14.4 - Pengujian Konektivitas
# Dijalankan di: Pen-Pen, Unit-01
nc -zvw2 192.214.3.194 80

# README baris 8731 | 14.5 - Persistence Firewall
# Dijalankan di: Pen-Pen
iptables -L Q14_TIME -n -v --line-numbers

# =====================================================================
# SOAL 17 - Magic Black Route pada Fuyutsuki
# =====================================================================

# README baris 9169 | 17.2.4 - Fuyutsuki
# Dijalankan di: Pen-Pen, Zeruel
ip route

# README baris 9193 | 17.3 - Mengaktifkan IP Forwarding
# Dijalankan di: Fuyutsuki, Magi-Casper, Pen-Pen
echo 1 > /proc/sys/net/ipv4/ip_forward

# README baris 9207 | 17.4.1 - Rule 1 — Destination NAT (DNAT)
# Dijalankan di: Magi-Casper, Pen-Pen, Zeruel
iptables -t nat -A PREROUTING -s 192.214.4.58 -d 192.214.4.82 -p tcp --dport 9000 -j DNAT --to-destination 192.214.3.194:9000

# README baris 9219 | 17.4.2 - Rule 2 — Source NAT (SNAT)
# Dijalankan di: Fuyutsuki, Pen-Pen
iptables -t nat -A POSTROUTING -s 192.214.4.58 -d 192.214.3.194 -p tcp --dport 9000 -j SNAT --to-source 192.214.4.57

# README baris 9247 | 17.5.1 - Pen-Pen
# Dijalankan di: Pen-Pen
nc -lv -p 9000

