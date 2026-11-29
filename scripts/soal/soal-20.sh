#!/bin/sh
# Rekap command Soal 20 - Uji Kebakaran Geofront
# Sumber: README.md, blok bash. Konsep rekap; tidak dijamin dapat dijalankan langsung.
# Tiap blok diberi keterangan node di baris "Dijalankan di:".

# ---------------------------------------------------------------------
# README baris 9942 | 20.2.1 - Backup Firewall
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables-save > /root/gendo.rules

# ---------------------------------------------------------------------
# README baris 9948 | 20.2.1 - Backup Firewall
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables-save > /root/casper.rules

# ---------------------------------------------------------------------
# README baris 9954 | 20.2.1 - Backup Firewall
# Dijalankan di: Misato
# ---------------------------------------------------------------------
iptables-save > /root/misato.rules

# ---------------------------------------------------------------------
# README baris 9970 | 20.2.1 - Backup Firewall
# Dijalankan di: Gendou, Magi-Casper, Misato
# ---------------------------------------------------------------------
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -P OUTPUT ACCEPT

for CHAIN in PREROUTING INPUT OUTPUT POSTROUTING
do
    iptables -t nat -P "$CHAIN" ACCEPT
done

iptables-save > /root/misato.rules

# ---------------------------------------------------------------------
# README baris 9991 | 20.2.2 - Backup Tambahan NAT Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
nft -s list ruleset > /root/soal20/gendo-nftables.rules

# ---------------------------------------------------------------------
# README baris 10020 | 20.3.1 - Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
grep -c '^ip route replace ' /root/gendo.sh

# ---------------------------------------------------------------------
# README baris 10042 | 20.3.2 - Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
echo "===== RESTORING DEFAULT ROUTE ====="
ip route replace default via 192.214.4.57 dev eth0

# ---------------------------------------------------------------------
# README baris 10049 | 20.3.2 - Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
cp /root/casper-firewall.rules \
    /root/soal20/casper-firewall.rules.bak

cp /root/casper.rules /root/casper-firewall.rules

# ---------------------------------------------------------------------
# README baris 10064 | 20.3.3 - Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
cat > /root/misato.sh <<'EOF'
#!/bin/sh
set -eu

export PATH=/usr/sbin:/usr/bin:/sbin:/bin

echo "===== RESTORING MISATO ROUTES ====="
ip route replace default via 192.214.4.125 dev eth0

echo "===== ENABLING IP FORWARDING ====="
sysctl -w net.ipv4.ip_forward=1

echo "===== ROUTING TABLE ====="
ip -4 route show

echo "===== MISATO CONFIGURATION COMPLETE ====="
EOF

chmod +x /root/misato.sh

# ---------------------------------------------------------------------
# README baris 10092 | 20.4 - Dokumentasi Konfigurasi
# Dijalankan di: umum
# ---------------------------------------------------------------------
mkdir -p /root/soal20

cat > /root/soal20/snapshot.sh <<'EOF'
#!/bin/sh
set -e

STAGE="${1:?Specify stage name}"
DIR="/root/soal20/$STAGE"

mkdir -p "$DIR"

iptables -S > "$DIR/filter.txt"
iptables -t nat -S > "$DIR/nat.txt"
ip -4 route show > "$DIR/routes.txt"
nft -s list ruleset > "$DIR/nftables.txt"

echo "===== HOSTNAME ====="
hostname

echo "===== STAGE ====="
echo "$STAGE"

echo "===== FILTER LINES ====="
wc -l < "$DIR/filter.txt"

echo "===== NAT LINES ====="
wc -l < "$DIR/nat.txt"

echo "===== ROUTE LINES ====="
wc -l < "$DIR/routes.txt"
EOF

chmod +x /root/soal20/snapshot.sh

# ---------------------------------------------------------------------
# README baris 10151 | 20.5.1 - Penghapusan Firewall dan NAT
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
for TABLE in filter mangle raw security
do
    iptables -t "$TABLE" -F
    iptables -t "$TABLE" -X
done

nft delete table ip nat

# ---------------------------------------------------------------------
# README baris 10165 | 20.5.1 - Penghapusan Firewall dan NAT
# Dijalankan di: Magi-Casper, Misato
# ---------------------------------------------------------------------
for TABLE in filter nat mangle raw security
do
    iptables -t "$TABLE" -F
    iptables -t "$TABLE" -X
done

# ---------------------------------------------------------------------
# README baris 10179 | 20.5.2 - Penghapusan Rute Manual
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
grep '^ip route replace ' /root/gendo.sh \
    | sed 's/^ip route replace /ip route del /' \
    > /root/soal20/delete-routes.sh

sh -e /root/soal20/delete-routes.sh

# ---------------------------------------------------------------------
# README baris 10191 | 20.5.2 - Penghapusan Rute Manual
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
ip route del default via 192.214.4.57 dev eth0

# ---------------------------------------------------------------------
# README baris 10197 | 20.5.2 - Penghapusan Rute Manual
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ip route del default via 192.214.4.125 dev eth0

# ---------------------------------------------------------------------
# README baris 10207 | 20.5.3 - Dokumentasi Setelah Penghapusan
# Dijalankan di: umum
# ---------------------------------------------------------------------
/root/soal20/snapshot.sh deleted

# ---------------------------------------------------------------------
# README baris 10221 | 20.5.3 - Dokumentasi Setelah Penghapusan
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
nft list table ip nat

# ---------------------------------------------------------------------
# README baris 10239 | 20.5.4 - Pengujian Gangguan pada Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ping -c 3 -W 1 192.214.4.125
ping -c 3 -W 1 8.8.8.8

# ---------------------------------------------------------------------
# README baris 10263 | 20.6.1 - Pemulihan Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables-restore < /root/gendo.rules
/bin/sh /root/gendo.sh
/root/soal20/snapshot.sh restore1

# ---------------------------------------------------------------------
# README baris 10271 | 20.6.1 - Pemulihan Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
iptables-restore < /root/gendo.rules
/bin/sh /root/gendo.sh
/root/soal20/snapshot.sh restore2

# ---------------------------------------------------------------------
# README baris 10283 | 20.6.2 - Pemulihan Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables-restore < /root/casper.rules
/bin/sh /root/casper.sh
/root/soal20/snapshot.sh restore1

# ---------------------------------------------------------------------
# README baris 10291 | 20.6.2 - Pemulihan Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
iptables-restore < /root/casper.rules
/bin/sh /root/casper.sh
/root/soal20/snapshot.sh restore2

# ---------------------------------------------------------------------
# README baris 10310 | 20.6.3 - Pemulihan Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
iptables-restore < /root/misato.rules
/bin/sh /root/misato.sh
/root/soal20/snapshot.sh restore1

# ---------------------------------------------------------------------
# README baris 10318 | 20.6.3 - Pemulihan Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
iptables-restore < /root/misato.rules
/bin/sh /root/misato.sh
/root/soal20/snapshot.sh restore2

# ---------------------------------------------------------------------
# README baris 10342 | 20.7.1 - Perbandingan Jumlah Baris
# Dijalankan di: umum
# ---------------------------------------------------------------------
hostname

printf "%-15s %10s %10s %10s\n" \
    "STAGE" "FILTER" "NAT" "ROUTES"

for STAGE in baseline deleted restore1 restore2
do
    DIR="/root/soal20/$STAGE"

    printf "%-15s %10s %10s %10s\n" \
        "$STAGE" \
        "$(wc -l < "$DIR/filter.txt")" \
        "$(wc -l < "$DIR/nat.txt")" \
        "$(wc -l < "$DIR/routes.txt")"
done

# ---------------------------------------------------------------------
# README baris 10380 | 20.7.2 - Perbandingan Isi Konfigurasi
# Dijalankan di: umum
# ---------------------------------------------------------------------
for FILE in filter.txt nat.txt routes.txt nftables.txt
do
    echo "===== COMPARING $FILE ====="

    if diff -u \
        "/root/soal20/restore1/$FILE" \
        "/root/soal20/restore2/$FILE"
    then
        echo "PASS: Identical configuration"
    else
        echo "FAIL: Configuration differs"
    fi
done

# ---------------------------------------------------------------------
# README baris 10441 | 20.8.1 - Pengujian Gendou
# Dijalankan di: Gendou
# ---------------------------------------------------------------------
ping -c 4 -W 1 8.8.8.8

sysctl net.ipv4.ip_forward

iptables -L FORWARD -n -v

nft list chain ip nat postrouting

# ---------------------------------------------------------------------
# README baris 10473 | 20.8.2 - Pengujian Magi-Casper
# Dijalankan di: Magi-Casper
# ---------------------------------------------------------------------
ping -c 4 -W 1 8.8.8.8

apk update
echo "APK exit code: $?"

ss -lntp | grep ':5000 '

# ---------------------------------------------------------------------
# README baris 10497 | 20.8.2 - Pengujian Magi-Casper
# Dijalankan di: Unit-01
# ---------------------------------------------------------------------
ping -c 3 -W 1 192.214.4.58

nc -zv -w 3 192.214.4.58 5000

nc -zv -w 3 192.214.4.58 5001

# ---------------------------------------------------------------------
# README baris 10521 | 20.8.3 - Pengujian Misato
# Dijalankan di: Misato
# ---------------------------------------------------------------------
ping -c 3 -W 1 192.214.4.125
ping -c 4 -W 1 8.8.8.8
sysctl net.ipv4.ip_forward

# ---------------------------------------------------------------------
# README baris 10542 | 20.8.4 - Pengujian Konektivitas Akhir Unit-01
# Dijalankan di: Gendou, Misato, Unit-01
# ---------------------------------------------------------------------
hostname

ping -c 3 -W 1 192.214.4.65

ping -c 3 -W 1 192.214.4.74

ping -c 4 -W 1 8.8.8.8

nc -zv -w 3 192.214.4.58 5000
echo "NC exit code: $?"

