#!/bin/sh
# Rekap command Soal 10 - Para Pilot Terkunci di Dalam
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 5891 | 10.2.1 - Pembuatan Script Audit
# Dijalankan di: Gendou, Misato
# ---------------------------------------------------------------------
mkdir -p /root/soal10

cat > /root/soal10/audit.sh <<'EOF'
#!/bin/sh

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== HOSTNAME ====="
hostname

echo "===== IP ADDRESS ====="
ip -4 -br addr

echo "===== ROUTING TABLE ====="
ip -4 route show table all

echo "===== POLICY ROUTING ====="
ip -4 rule show

echo "===== IP FORWARDING ====="
sysctl net.ipv4.ip_forward

echo "===== REVERSE PATH FILTERING ====="
sysctl -a 2>/dev/null | grep '\.rp_filter'

echo "===== IPTABLES FILTER ====="
iptables -t filter -S

echo "===== IPTABLES NAT ====="
iptables -t nat -S

echo "===== IPTABLES MANGLE ====="
iptables -t mangle -S

echo "===== IPTABLES RAW ====="
iptables -t raw -S

echo "===== IPTABLES SECURITY ====="
iptables -t security -S

echo "===== NFTABLES ====="
nft -s list ruleset

echo "===== SAVED NETWORK CONFIG ====="
cat /etc/network/interfaces
EOF

chmod +x /root/soal10/audit.sh

# ---------------------------------------------------------------------
# README baris 5965 | 10.2.2 - Penyimpanan Konfigurasi Awal
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/soal10/audit.sh > /root/soal10/before.txt 2>&1

# ---------------------------------------------------------------------
# README baris 5971 | 10.2.2 - Penyimpanan Konfigurasi Awal
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/soal10/before.txt

# ---------------------------------------------------------------------
# README baris 5979 | 10.2.3 - Konfigurasi Normal Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
default via 192.214.4.125 dev eth0
192.214.4.64/29 dev eth1 proto kernel scope link src 192.214.4.65
192.214.4.124/30 dev eth0 proto kernel scope link src 192.214.4.126

# ---------------------------------------------------------------------
# README baris 5995 | 10.2.4 - Konfigurasi Normal NAT Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
table ip nat {
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;
        ip saddr 192.214.0.0/21 oifname "eth0" counter masquerade
    }
}

# ---------------------------------------------------------------------
# README baris 6016 | 10.3 - Pelaksanaan Sabotase
# Dijalankan di: Misato
# ---------------------------------------------------------------------
chmod +x /root/break_nat.sh
/root/break_nat.sh

# ---------------------------------------------------------------------
# README baris 6023 | 10.3 - Pelaksanaan Sabotase
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
chmod +x /root/break_nat.sh
/root/break_nat.sh

# ---------------------------------------------------------------------
# README baris 6040 | 10.4.1 - Pengujian Unit-01
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
hostname

echo "===== PING GATEWAY ====="
ping -c 3 -W 1 192.214.4.65

echo "===== PING LILITH ====="
ping -c 3 -W 1 192.214.4.74

echo "===== PING SEELE ====="
ping -c 3 -W 1 8.8.8.8

# ---------------------------------------------------------------------
# README baris 6061 | 10.4.2 - Pengujian Unit-02 dan Unit-00
# Dijalankan di: Unit-00, Unit-02
# ---------------------------------------------------------------------
hostname
ping -c 3 -W 1 8.8.8.8

# ---------------------------------------------------------------------
# README baris 6080 | 10.4.3 - Pengujian Spy
# Dijalankan di: Spy
# ---------------------------------------------------------------------
hostname
ping -c 3 -W 1 8.8.8.8

# ---------------------------------------------------------------------
# README baris 6112 | 10.5 - Reconnaissance dan Identifikasi Perubahan Konfigurasi
# Dijalankan di: Gendou, Misato
# ---------------------------------------------------------------------
/root/soal10/audit.sh > /root/soal10/after.txt 2>&1

hostname
diff -u /root/soal10/before.txt /root/soal10/after.txt

# ---------------------------------------------------------------------
# README baris 6209 | 10.6.1 - Rule SNAT Sabotase
# Dijalankan di: Misato
# ---------------------------------------------------------------------
-A POSTROUTING -s 192.214.4.64/29 ! -d 192.214.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1

# ---------------------------------------------------------------------
# README baris 6274 | 10.6.3 - Dampak terhadap Firewall Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
-A FORWARD ! -i eth0 -o eth0 -s 192.214.0.0/21 -j ACCEPT

# ---------------------------------------------------------------------
# README baris 6340 | 10.7.1 - Rule RETURN Sabotase
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
-A POSTROUTING -s 192.214.4.64/29 -o eth0 -j RETURN

# ---------------------------------------------------------------------
# README baris 6361 | 10.7.2 - Perbedaan Chain NAT
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
table ip nat {
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;

        ip saddr 192.214.0.0/21 oifname "eth0" counter masquerade
    }

    chain POSTROUTING {
        type nat hook postrouting priority srcnat; policy accept;

        ip saddr 192.214.4.64/29 oifname "eth0" counter return
    }
}

# ---------------------------------------------------------------------
# README baris 6408 | 10.8.1 - Counter NAT Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
iptables -t nat -L POSTROUTING -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 6428 | 10.8.2 - Counter Firewall Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables -L FORWARD -n -v --line-numbers

# ---------------------------------------------------------------------
# README baris 6452 | 10.8.3 - Counter Rule RETURN Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables -t nat -L POSTROUTING -n -v --line-numbers

nft -a list table ip nat

# ---------------------------------------------------------------------
# README baris 6621 | 10.10.1 - Menghapus SNAT Sabotase pada Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
iptables -t nat -D POSTROUTING \
    -s 192.214.4.64/29 \
    ! -d 192.214.0.0/16 \
    -o eth0 \
    -j SNAT --to-source 172.31.99.1

# ---------------------------------------------------------------------
# README baris 6633 | 10.10.1 - Menghapus SNAT Sabotase pada Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
iptables -t nat -S

nft -s list ruleset

# ---------------------------------------------------------------------
# README baris 6647 | 10.10.2 - Pengujian Setelah Perbaikan Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== INTERNET AFTER MISATO REPAIR ====="
ping -c 4 -W 1 8.8.8.8

# ---------------------------------------------------------------------
# README baris 6674 | 10.10.3 - Menghapus Rule RETURN pada Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables -t nat -D POSTROUTING \
    -s 192.214.4.64/29 \
    -o eth0 \
    -j RETURN

# ---------------------------------------------------------------------
# README baris 6683 | 10.10.3 - Menghapus Rule RETURN pada Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables -t nat -S

nft -s list table ip nat

# ---------------------------------------------------------------------
# README baris 6709 | 10.11 - Pengujian Akhir Setelah Seluruh Perbaikan
# Dijalankan di: Gendou, Lilith, Misato, SEELE, Unit-01
# ---------------------------------------------------------------------
echo "===== SOURCE NODE ====="
hostname
ip -4 -br addr

echo "===== PING LILITH ====="
ping -c 3 -W 1 192.214.4.74

echo "===== PING SEELE AFTER FULL REPAIR ====="
ping -c 4 -W 1 8.8.8.8

