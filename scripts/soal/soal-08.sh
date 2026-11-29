#!/bin/sh
# Rekap command Soal 8 - Mengenali Kondisi Normal
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 4327 | 8.2.1 - Pembuatan Script penpen.sh
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 4382 | 8.2.1 - Pembuatan Script penpen.sh
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
MESSAGE="Welcome to $(hostname)"

# ---------------------------------------------------------------------
# README baris 4392 | 8.2.2 - Verifikasi Layanan Pen-Pen
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
ss -lntp | grep ':80 '

# ---------------------------------------------------------------------
# README baris 4398 | 8.2.2 - Verifikasi Layanan Pen-Pen
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
for i in 1 2 3 4 5; do
    echo "===== CONNECTION $i ====="

    /usr/bin/nc -4 -N -w 3 127.0.0.1 80 </dev/null
    echo "Exit code: $?"

    sleep 1
done

# ---------------------------------------------------------------------
# README baris 4413 | 8.2.2 - Verifikasi Layanan Pen-Pen
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
time /usr/bin/nc -4 -zv -w 3 127.0.0.1 22
echo "Exit code: $?"

# ---------------------------------------------------------------------
# README baris 4434 | 8.3.1 - Pembuatan Script tokyo3-core.sh
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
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

# ---------------------------------------------------------------------
# README baris 4497 | 8.3.1 - Pembuatan Script tokyo3-core.sh
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
start_listener 80 "Welcome to $(hostname)"
start_listener 8080 "syifa imutz"

# ---------------------------------------------------------------------
# README baris 4510 | 8.3.2 - Verifikasi Layanan Tokyo3-Core
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
ss -lntp | grep -E ':80 |:8080 '

# ---------------------------------------------------------------------
# README baris 4516 | 8.3.2 - Verifikasi Layanan Tokyo3-Core
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
for PORT in 80 8080; do
    for i in 1 2 3; do
        echo "===== PORT $PORT - TEST $i ====="

        /usr/bin/nc -4 -N -w 3 127.0.0.1 "$PORT" </dev/null
        echo "Exit code: $?"

        sleep 1
    done
done

# ---------------------------------------------------------------------
# README baris 4531 | 8.3.2 - Verifikasi Layanan Tokyo3-Core
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
time /usr/bin/nc -4 -zv -w 3 127.0.0.1 22
echo "Exit code: $?"

# ---------------------------------------------------------------------
# README baris 4546 | 8.4 - Mekanisme Kerja TCP Listener
# Dijalankan di: umum
# ---------------------------------------------------------------------
while true; do
    printf "%s\n" "$MESSAGE" | /usr/bin/nc -4 -N -l "$PORT"
    sleep 0.1
done

# ---------------------------------------------------------------------
# README baris 4621 | 8.5.3 - Verifikasi Persistensi Setelah Restart
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
tail -n 1 /root/penpen-startup.log
ip -4 -br addr
ss -lntp | grep ':80 '

# ---------------------------------------------------------------------
# README baris 4629 | 8.5.3 - Verifikasi Persistensi Setelah Restart
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
tail -n 1 /root/tokyo3-core-startup.log
ip -4 -br addr
ss -lntp | grep -E ':80 |:8080 '

# ---------------------------------------------------------------------
# README baris 4659 | 8.6.1 - Pengujian Layanan Aktif dan Port Tertutup
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
echo "===== PEN-PEN TCP 80 ====="
/usr/bin/nc -4 -N -w 3 192.214.3.194 80 </dev/null
echo "Exit code: $?"

echo
echo "===== TOKYO3-CORE TCP 80 ====="
/usr/bin/nc -4 -N -w 3 192.214.4.106 80 </dev/null
echo "Exit code: $?"

echo
echo "===== TOKYO3-CORE TCP 8080 ====="
/usr/bin/nc -4 -N -w 3 192.214.4.106 8080 </dev/null
echo "Exit code: $?"

echo
echo "===== PEN-PEN CLOSED TCP 22 ====="
time /usr/bin/nc -4 -zv -w 3 192.214.3.194 22
echo "Exit code: $?"

echo
echo "===== TOKYO3-CORE CLOSED TCP 22 ====="
time /usr/bin/nc -4 -zv -w 3 192.214.4.106 22
echo "Exit code: $?"

