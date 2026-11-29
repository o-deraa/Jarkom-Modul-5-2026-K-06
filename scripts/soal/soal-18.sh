#!/bin/sh
# Rekap command Soal 18 - Gerbang Monolith dan Radar
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 9522 | 18.2 - Identifikasi Interface dan Routing Shigeru
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
ip -br a
ip route

# ---------------------------------------------------------------------
# README baris 9541 | 18.3.1 - Pemeriksaan Rule Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -L FORWARD -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 9563 | 18.3.2 - Penerapan Rule Firewall pada Chain FORWARD
# Dijalankan di: Gendou, Shigeru
# ---------------------------------------------------------------------
iptables -L FORWARD -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 9579 | 18.4.1 - Pembuatan Script Persistensi
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
/root/init.sh

# ---------------------------------------------------------------------
# README baris 9587 | 18.4.1 - Pembuatan Script Persistensi
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
cat > /root/init.sh <<'EOF'
#!/bin/sh

# Q18 - Gerbang Monolith dan Radar
# Persistensi firewall Shigeru

# Bersihkan rule FORWARD agar tidak duplikat
iptables -F FORWARD

# Izinkan koneksi yang sudah terbentuk dan paket balasan
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Izinkan ping dari subnet Terminal menuju zona Monolith
iptables -A FORWARD -i eth0 -s 192.214.4.56/29 -d 192.214.4.80/29 -p icmp --icmp-type echo-request -j ACCEPT

# Izinkan ping dari subnet Terminal menuju zona Radar
iptables -A FORWARD -i eth0 -s 192.214.4.56/29 -d 192.214.4.88/29 -p icmp --icmp-type echo-request -j ACCEPT

# Izinkan node pada zona Monolith memulai koneksi keluar
iptables -A FORWARD -s 192.214.4.80/29 -j ACCEPT

# Izinkan node pada zona Radar memulai koneksi keluar
iptables -A FORWARD -s 192.214.4.88/29 -j ACCEPT

# Blokir koneksi baru dari arah Gendo menuju zona Monolith
iptables -A FORWARD -i eth0 -d 192.214.4.80/29 -j DROP

# Blokir koneksi baru dari arah Gendo menuju zona Radar
iptables -A FORWARD -i eth0 -d 192.214.4.88/29 -j DROP
EOF

chmod +x /root/init.sh

# ---------------------------------------------------------------------
# README baris 9628 | 18.4.2 - Integrasi dengan Startup Router
# Dijalankan di: umum
# ---------------------------------------------------------------------
[ -f /root/init.sh ] && [ -x /root/init.sh ] && /root/init.sh

# ---------------------------------------------------------------------
# README baris 9636 | 18.4.2 - Integrasi dengan Startup Router
# Dijalankan di: umum
# ---------------------------------------------------------------------
sh /root/init.sh

# ---------------------------------------------------------------------
# README baris 9642 | 18.4.2 - Integrasi dengan Startup Router
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -L FORWARD -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 9652 | 18.4.3 - Verifikasi Persistensi
# Dijalankan di: Shigeru
# ---------------------------------------------------------------------
iptables -L FORWARD -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 9668 | 18.5.1 - Pengujian Magi-Casper ke Zeruel
# Dijalankan di: Magi-Casper, Zeruel
# ---------------------------------------------------------------------
ping -c 4 192.214.4.82

# ---------------------------------------------------------------------
# README baris 9688 | 18.5.2 - Pengujian Lilith ke Zeruel
# Dijalankan di: Lilith, Zeruel
# ---------------------------------------------------------------------
ping -c 4 192.214.4.82

# ---------------------------------------------------------------------
# README baris 9712 | 18.6.1 - Magi-Casper ke Zeruel Setelah Restart
# Dijalankan di: Magi-Casper, Zeruel
# ---------------------------------------------------------------------
ping -c 4 192.214.4.82

# ---------------------------------------------------------------------
# README baris 9724 | 18.6.2 - Lilith ke Zeruel Setelah Restart
# Dijalankan di: Lilith, Zeruel
# ---------------------------------------------------------------------
ping -c 4 192.214.4.82

