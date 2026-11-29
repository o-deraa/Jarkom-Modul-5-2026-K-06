#!/bin/sh
# Rekap command Soal 16 - Deteksi dan Pemblokiran Port Sensitif pada Tokyo3-Core
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 8940 | 16.2 - Identifikasi Perangkat
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
ip a

# ---------------------------------------------------------------------
# README baris 8952 | 16.2 - Identifikasi Perangkat
# Dijalankan di: Dummy-Plug
# ---------------------------------------------------------------------
ip -br a

# ---------------------------------------------------------------------
# README baris 8968 | 16.3.1 - Rule 1 — Pencatatan Percobaan Koneksi
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -I INPUT 1 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4

# ---------------------------------------------------------------------
# README baris 8976 | 16.3.2 - Rule 2 — Pemblokiran Port Sensitif
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -I INPUT 2 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j DROP

# ---------------------------------------------------------------------
# README baris 8984 | 16.3.3 - Verifikasi Rule
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 8999 | 16.4 - Pengujian Port Sensitif
# Dijalankan di: Dummy-Plug, Tokyo3-Core
# ---------------------------------------------------------------------
nc -w 2 192.214.4.106 22
nc -w 2 192.214.4.106 23
nc -w 2 192.214.4.106 3306

# ---------------------------------------------------------------------
# README baris 9019 | 16.5 - Pengujian Port yang Tetap Diizinkan
# Dijalankan di: Dummy-Plug
# ---------------------------------------------------------------------
nc -zvw2 192.214.4.106 80
nc -zvw2 192.214.4.106 8080

# ---------------------------------------------------------------------
# README baris 9039 | 16.6 - Verifikasi Counter Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 9062 | 16.7 - Persistence Firewall
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
echo "===== CONFIGURING Q16 SCAN DETECTION ====="

iptables -C INPUT -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4 2>/dev/null || iptables -I INPUT 1 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4

iptables -C INPUT -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j DROP 2>/dev/null || iptables -I INPUT 2 -s 192.214.4.51 -p tcp -m multiport --dports 22,23,3306 -j DROP

echo "[Q16] Scan detection configured."

# ---------------------------------------------------------------------
# README baris 9078 | 16.7.1 - Pengujian Persistence
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
sh /root/tokyo3-core.sh

# ---------------------------------------------------------------------
# README baris 9084 | 16.7.1 - Pengujian Persistence
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

