#!/bin/sh
# Rekap script untuk node: Zeruel
# Sumber: README.md, blok bash yang menyebut node ini. Dikelompokkan per soal.

# =====================================================================
# SOAL 17 - Magic Black Route pada Fuyutsuki
# =====================================================================

# README baris 9169 | 17.2.4 - Fuyutsuki
# Dijalankan di: Pen-Pen, Zeruel
ip route

# README baris 9207 | 17.4.1 - Rule 1 — Destination NAT (DNAT)
# Dijalankan di: Magi-Casper, Pen-Pen, Zeruel
iptables -t nat -A PREROUTING -s 192.214.4.58 -d 192.214.4.82 -p tcp --dport 9000 -j DNAT --to-destination 192.214.3.194:9000

# README baris 9263 | 17.5.2 - Zeruel
# Dijalankan di: Zeruel
nc -lv -p 9000

# =====================================================================
# SOAL 18 - Gerbang Monolith dan Radar
# =====================================================================

# README baris 9668 | 18.5.1 - Pengujian Magi-Casper ke Zeruel
# Dijalankan di: Magi-Casper, Zeruel
ping -c 4 192.214.4.82

# README baris 9688 | 18.5.2 - Pengujian Lilith ke Zeruel
# Dijalankan di: Lilith, Zeruel
ping -c 4 192.214.4.82

# README baris 9712 | 18.6.1 - Magi-Casper ke Zeruel Setelah Restart
# Dijalankan di: Magi-Casper, Zeruel
ping -c 4 192.214.4.82

# README baris 9724 | 18.6.2 - Lilith ke Zeruel Setelah Restart
# Dijalankan di: Lilith, Zeruel
ping -c 4 192.214.4.82

# =====================================================================
# SOAL 19 - Hukuman untuk Sang Pengkhianat — Isolasi Armisael
# =====================================================================

# README baris 9788 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
nc -l -p 9000 >/tmp/nc9000.log 2>&1 &

# README baris 9796 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
ps

# README baris 9834 | 19.5.2 - Armisael menuju Zeruel
# Dijalankan di: Armisael, Zeruel
ping -c 4 192.214.4.82
nc -v 192.214.4.82 9000

# README baris 9864 | 19.6.1 - Zeruel menuju Seele
# Dijalankan di: Zeruel
ping -c 4 8.8.8.8

# README baris 9870 | 19.6.1 - Zeruel menuju Seele
# Dijalankan di: Zeruel
nc -v 8.8.8.8 53

# README baris 9882 | 19.6.2 - Zeruel menuju Lilith
# Dijalankan di: Lilith, Zeruel
ping -c 4 192.214.4.74

# README baris 9888 | 19.6.2 - Zeruel menuju Lilith
# Dijalankan di: Lilith, Zeruel
nc -v 192.214.4.74 9000

