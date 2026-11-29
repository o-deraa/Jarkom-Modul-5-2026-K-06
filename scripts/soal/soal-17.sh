#!/bin/sh
# Rekap command Soal 17 - Magic Black Route pada Fuyutsuki
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 9128 | 17.2 - Identifikasi Alamat IP
# Dijalankan di: umum
# ---------------------------------------------------------------------
ip -br a

# ---------------------------------------------------------------------
# README baris 9169 | 17.2.4 - Fuyutsuki
# Dijalankan di: Pen-Pen, Zeruel
# ---------------------------------------------------------------------
ip route

# ---------------------------------------------------------------------
# README baris 9193 | 17.3 - Mengaktifkan IP Forwarding
# Dijalankan di: Fuyutsuki, Magi-Casper, Pen-Pen
# ---------------------------------------------------------------------
echo 1 > /proc/sys/net/ipv4/ip_forward

# ---------------------------------------------------------------------
# README baris 9207 | 17.4.1 - Rule 1 — Destination NAT (DNAT)
# Dijalankan di: Magi-Casper, Pen-Pen, Zeruel
# ---------------------------------------------------------------------
iptables -t nat -A PREROUTING -s 192.214.4.58 -d 192.214.4.82 -p tcp --dport 9000 -j DNAT --to-destination 192.214.3.194:9000

# ---------------------------------------------------------------------
# README baris 9219 | 17.4.2 - Rule 2 — Source NAT (SNAT)
# Dijalankan di: Fuyutsuki, Pen-Pen
# ---------------------------------------------------------------------
iptables -t nat -A POSTROUTING -s 192.214.4.58 -d 192.214.3.194 -p tcp --dport 9000 -j SNAT --to-source 192.214.4.57

# ---------------------------------------------------------------------
# README baris 9231 | 17.4.3 - Verifikasi Rule NAT
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
iptables -t nat -L -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 9247 | 17.5.1 - Pen-Pen
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
nc -lv -p 9000

# ---------------------------------------------------------------------
# README baris 9263 | 17.5.2 - Zeruel
# Dijalankan di: Zeruel
# ---------------------------------------------------------------------
nc -lv -p 9000

# ---------------------------------------------------------------------
# README baris 9283 | 17.6 - Pengujian Koneksi dari Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
nc -v 192.214.4.82 9000

# ---------------------------------------------------------------------
# README baris 9328 | 17.7 - Verifikasi Connection Tracking
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
apk add conntrack-tools

# ---------------------------------------------------------------------
# README baris 9334 | 17.7 - Verifikasi Connection Tracking
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
conntrack -L -p tcp

# ---------------------------------------------------------------------
# README baris 9340 | 17.7 - Verifikasi Connection Tracking
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
conntrack -L -p tcp | grep 9000

# ---------------------------------------------------------------------
# README baris 9384 | 17.9.1 - Pemeriksaan Mekanisme Startup
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
cat /etc/alpinet-init.sh

# ---------------------------------------------------------------------
# README baris 9392 | 17.9.1 - Pemeriksaan Mekanisme Startup
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
[ -f /root/init.sh ] && [ -x /root/init.sh ] && /root/init.sh

# ---------------------------------------------------------------------
# README baris 9402 | 17.9.2 - Pembuatan Script Persistensi
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/init.sh

# ---------------------------------------------------------------------
# README baris 9408 | 17.9.2 - Pembuatan Script Persistensi
# Dijalankan di: umum
# ---------------------------------------------------------------------
cat > /root/init.sh <<'EOF'
#!/bin/sh

echo 1 > /proc/sys/net/ipv4/ip_forward

iptables -t nat -C PREROUTING \
-s 192.214.4.58 -d 192.214.4.82 \
-p tcp --dport 9000 \
-j DNAT --to-destination 192.214.3.194:9000 2>/dev/null || \
iptables -t nat -A PREROUTING \
-s 192.214.4.58 -d 192.214.4.82 \
-p tcp --dport 9000 \
-j DNAT --to-destination 192.214.3.194:9000

iptables -t nat -C POSTROUTING \
-s 192.214.4.58 -d 192.214.3.194 \
-p tcp --dport 9000 \
-j SNAT --to-source 192.214.4.57 2>/dev/null || \
iptables -t nat -A POSTROUTING \
-s 192.214.4.58 -d 192.214.3.194 \
-p tcp --dport 9000 \
-j SNAT --to-source 192.214.4.57
EOF

# ---------------------------------------------------------------------
# README baris 9442 | 17.9.3 - Memberikan Permission Executable
# Dijalankan di: umum
# ---------------------------------------------------------------------
chmod +x /root/init.sh

# ---------------------------------------------------------------------
# README baris 9448 | 17.9.3 - Memberikan Permission Executable
# Dijalankan di: umum
# ---------------------------------------------------------------------
ls -l /root/init.sh

# ---------------------------------------------------------------------
# README baris 9458 | 17.9.4 - Pengujian Script Persistensi
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/init.sh

# ---------------------------------------------------------------------
# README baris 9464 | 17.9.4 - Pengujian Script Persistensi
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -t nat -L -n -v

# ---------------------------------------------------------------------
# README baris 9476 | 17.10 - Pengujian Persistensi Setelah Restart
# Dijalankan di: Fuyutsuki
# ---------------------------------------------------------------------
iptables -t nat -L -n -v

