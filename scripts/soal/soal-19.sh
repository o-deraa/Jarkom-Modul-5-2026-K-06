#!/bin/sh
# Rekap command Soal 19 - Hukuman untuk Sang Pengkhianat — Isolasi Armisael
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 9788 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
# ---------------------------------------------------------------------
nc -l -p 9000 >/tmp/nc9000.log 2>&1 &

# ---------------------------------------------------------------------
# README baris 9796 | 19.4 - Persiapan Listener TCP 9000
# Dijalankan di: Armisael, Lilith, Zeruel
# ---------------------------------------------------------------------
ps

# ---------------------------------------------------------------------
# README baris 9816 | 19.5.1 - Armisael menuju Seele
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
ping -c 4 8.8.8.8

# ---------------------------------------------------------------------
# README baris 9822 | 19.5.1 - Armisael menuju Seele
# Dijalankan di: Armisael
# ---------------------------------------------------------------------
nc -v 8.8.8.8 53

# ---------------------------------------------------------------------
# README baris 9834 | 19.5.2 - Armisael menuju Zeruel
# Dijalankan di: Armisael, Zeruel
# ---------------------------------------------------------------------
ping -c 4 192.214.4.82
nc -v 192.214.4.82 9000

# ---------------------------------------------------------------------
# README baris 9847 | 19.5.3 - Armisael menuju Lilith
# Dijalankan di: Armisael, Lilith
# ---------------------------------------------------------------------
ping -c 4 192.214.4.74
nc -v 192.214.4.74 9000

# ---------------------------------------------------------------------
# README baris 9864 | 19.6.1 - Zeruel menuju Seele
# Dijalankan di: Zeruel
# ---------------------------------------------------------------------
ping -c 4 8.8.8.8

# ---------------------------------------------------------------------
# README baris 9870 | 19.6.1 - Zeruel menuju Seele
# Dijalankan di: Zeruel
# ---------------------------------------------------------------------
nc -v 8.8.8.8 53

# ---------------------------------------------------------------------
# README baris 9882 | 19.6.2 - Zeruel menuju Lilith
# Dijalankan di: Lilith, Zeruel
# ---------------------------------------------------------------------
ping -c 4 192.214.4.74

# ---------------------------------------------------------------------
# README baris 9888 | 19.6.2 - Zeruel menuju Lilith
# Dijalankan di: Lilith, Zeruel
# ---------------------------------------------------------------------
nc -v 192.214.4.74 9000

