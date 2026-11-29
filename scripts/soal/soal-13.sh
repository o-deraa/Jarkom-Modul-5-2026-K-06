#!/bin/sh
# Rekap command Soal 13 - Firewall Magi-Balthasar
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 8472 | 13.3.1 - Mengizinkan Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables -A INPUT -p tcp -s 192.214.4.58 --dport 5000:5001 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 8478 | 13.3.2 - Mengizinkan Node Pilot
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -p tcp -s 192.214.4.66 --dport 5000:5001 -j ACCEPT
iptables -A INPUT -p tcp -s 192.214.4.67 --dport 5000:5001 -j ACCEPT
iptables -A INPUT -p tcp -s 192.214.4.68 --dport 5000:5001 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 8486 | 13.3.3 - Menolak Koneksi dari Node Lain
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -p tcp --dport 5000:5001 \
  -j REJECT --reject-with icmp-port-unreachable

# ---------------------------------------------------------------------
# README baris 8505 | 13.4.1 - Pengujian dari Unit-01
# Dijalankan di: Magi-Balthasar, Unit-01
# ---------------------------------------------------------------------
nc -zvw2 192.214.4.59 5000
nc -zvw2 192.214.4.59 5001

# ---------------------------------------------------------------------
# README baris 8522 | 13.4.2 - Pengujian dari Lilith
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
nc -zvw2 192.214.4.59 5000
nc -zvw2 192.214.4.59 5001

# ---------------------------------------------------------------------
# README baris 8539 | 13.4.3 - Pengujian Koneksi Internet
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
ping -c 4 8.8.8.8

# ---------------------------------------------------------------------
# README baris 8566 | 13.5 - Persistence
# Dijalankan di: Magi-Balthasar
# ---------------------------------------------------------------------
sh /root/Magi-Balthasar.sh

