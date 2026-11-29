#!/bin/sh
# Rekap script untuk node: Tokyo3-Core
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 8 - Mengenali Kondisi Normal
# =====================================================================

# README baris 4434 | 8.3.1 - Pembuatan Script tokyo3-core.sh
# Dijalankan di: Tokyo3-Core
cat > /root/tokyo3-core.sh <<'EOF'
#!/bin/sh
set -e

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== INSTALLING PACKAGES ====="

if ! apk info -e iptables >/dev/null 2>&1 || \
   ! apk info -e netcat-openbsd >/dev/null 2>&1; then
    apk add --no-cache iptables netcat-openbsd
fi

mkdir -p /root/service-logs

start_listener() {
    PORT="$1"
    MESSAGE="$2"

    if ss -lntH "sport = :$PORT" | grep -q .; then
        echo "TCP port $PORT is already listening"
        return
    fi

    nohup /bin/sh -c '
        while true; do
            printf "%s\n" "$2" | /usr/bin/nc -4 -N -l "$1"
            sleep 0.1
        done
    ' listener "$PORT" "$MESSAGE" \
        >> "/root/service-logs/$PORT.log" 2>&1 </dev/null &
}

echo "===== STARTING TOKYO3-CORE SERVICES ====="

start_listener 80 "Welcome to $(hostname)"
start_listener 8080 "syifa imutz"

sleep 1

echo "===== VERIFYING LISTENERS ====="

for PORT in 80 8080; do
    if ! ss -lntH "sport = :$PORT" | grep -q .; then
        echo "ERROR: TCP port $PORT is not listening"
        exit 1
    fi
done

ss -lntp

echo "===== TOKYO3-CORE CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/tokyo3-core.sh
/root/tokyo3-core.sh

# README baris 4497 | 8.3.1 - Pembuatan Script tokyo3-core.sh
# Dijalankan di: Tokyo3-Core
start_listener 80 "Welcome to $(hostname)"
start_listener 8080 "syifa imutz"

# README baris 4510 | 8.3.2 - Verifikasi Layanan Tokyo3-Core
# Dijalankan di: Tokyo3-Core
ss -lntp | grep -E ':80 |:8080 '

# README baris 4516 | 8.3.2 - Verifikasi Layanan Tokyo3-Core
# Dijalankan di: Tokyo3-Core
for PORT in 80 8080; do
    for i in 1 2 3; do
        echo "===== PORT $PORT - TEST $i ====="

        /usr/bin/nc -4 -N -w 3 127.0.0.1 "$PORT" </dev/null
        echo "Exit code: $?"

        sleep 1
    done
done

# README baris 4531 | 8.3.2 - Verifikasi Layanan Tokyo3-Core
# Dijalankan di: Tokyo3-Core
time /usr/bin/nc -4 -zv -w 3 127.0.0.1 22
echo "Exit code: $?"

# README baris 4629 | 8.5.3 - Verifikasi Persistensi Setelah Restart
# Dijalankan di: Tokyo3-Core
tail -n 1 /root/tokyo3-core-startup.log
ip -4 -br addr
ss -lntp | grep -E ':80 |:8080 '

# =====================================================================
# SOAL 15 - ICMP Rate Limiting pada Tokyo3-Core
# =====================================================================

# README baris 8771 | 15.2 - Identifikasi Tokyo3-Core
# Dijalankan di: Tokyo3-Core
ip a

# README baris 8818 | 15.4 - Pengujian Ping Flood
# Dijalankan di: Lilith, Tokyo3-Core
ping -i 0.1 -c 50 192.214.4.106

# README baris 8909 | 15.8 - Persistence Firewall
# Dijalankan di: Tokyo3-Core
iptables -L INPUT -n -v --line-numbers

# =====================================================================
# SOAL 16 - Deteksi dan Pemblokiran Port Sensitif pada Tokyo3-Core
# =====================================================================

# README baris 8940 | 16.2 - Identifikasi Perangkat
# Dijalankan di: Tokyo3-Core
ip a

# README baris 8999 | 16.4 - Pengujian Port Sensitif
# Dijalankan di: Dummy-Plug, Tokyo3-Core
nc -w 2 192.214.4.106 22
nc -w 2 192.214.4.106 23
nc -w 2 192.214.4.106 3306

# README baris 9062 | 16.7 - Persistence Firewall
# Dijalankan di: Tokyo3-Core
echo "===== CONFIGURING Q16 SCAN DETECTION ====="

iptables -C INPUT -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4 2>/dev/null || iptables -I INPUT 1 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4

iptables -C INPUT -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j DROP 2>/dev/null || iptables -I INPUT 2 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j DROP

echo "[Q16] Scan detection configured."

# README baris 9078 | 16.7.1 - Pengujian Persistence
# Dijalankan di: Tokyo3-Core
sh /root/tokyo3-core.sh

# README baris 9084 | 16.7.1 - Pengujian Persistence
# Dijalankan di: Tokyo3-Core
iptables -L INPUT -n -v --line-numbers

