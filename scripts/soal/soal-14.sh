#!/bin/sh
# Rekap command Soal 14 - Jam Kunjungan Sang Pinguin (Pen-Pen)
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 8633 | 14.2 - Konfigurasi Jadwal
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
PILOT_START="00:00"
PILOT_STOP="09:00"
PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"

STAF_START="10:00"
STAF_STOP="16:00"

# ---------------------------------------------------------------------
# README baris 8648 | 14.3 - Konfigurasi Firewall
# Dijalankan di: umum
# ---------------------------------------------------------------------
sh /root/soal14.sh

# ---------------------------------------------------------------------
# README baris 8671 | 14.4 - Pengujian Konektivitas
# Dijalankan di: Pen-Pen, Unit-01
# ---------------------------------------------------------------------
nc -zvw2 192.214.3.194 80

# ---------------------------------------------------------------------
# README baris 8679 | 14.4.1 - Pengujian Saat Jadwal Allow
# Dijalankan di: umum
# ---------------------------------------------------------------------
PILOT_START="13:00"
PILOT_STOP="14:00"

# ---------------------------------------------------------------------
# README baris 8700 | 14.4.2 - Pengujian Saat Jadwal Deny
# Dijalankan di: umum
# ---------------------------------------------------------------------
PILOT_START="14:00"
PILOT_STOP="15:00"

# ---------------------------------------------------------------------
# README baris 8731 | 14.5 - Persistence Firewall
# Dijalankan di: Pen-Pen
# ---------------------------------------------------------------------
iptables -L Q14_TIME -n -v --line-numbers

