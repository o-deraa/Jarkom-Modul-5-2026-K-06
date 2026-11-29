#!/bin/sh
# Rekap command Soal 15 - ICMP Rate Limiting pada Tokyo3-Core
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 8771 | 15.2 - Identifikasi Tokyo3-Core
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
ip a

# ---------------------------------------------------------------------
# README baris 8787 | 15.3.1 - Rule 1 — Membatasi ICMP Echo Request
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 8795 | 15.3.2 - Rule 2 — Membuang Paket Berlebih
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

# ---------------------------------------------------------------------
# README baris 8803 | 15.3.3 - Verifikasi Rule
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 8818 | 15.4 - Pengujian Ping Flood
# Dijalankan di: Lilith, Tokyo3-Core
# ---------------------------------------------------------------------
ping -i 0.1 -c 50 192.214.4.106

# ---------------------------------------------------------------------
# README baris 8841 | 15.5 - Verifikasi Counter Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 8860 | 15.6 - Pengujian Ping Normal
# Dijalankan di: Lilith
# ---------------------------------------------------------------------
ping -c 5 -i 3 192.214.4.106

# ---------------------------------------------------------------------
# README baris 8909 | 15.8 - Persistence Firewall
# Dijalankan di: Tokyo3-Core
# ---------------------------------------------------------------------
iptables -L INPUT -n -v --line-numbers

