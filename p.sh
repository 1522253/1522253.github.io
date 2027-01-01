#!/system/bin/sh
{
echo ID
id
echo BB
busybox
echo WHICH
for c in wget nc ping sh cat chmod md5sum nslookup getenforce; do which $c; done
echo ENF
getenforce
echo DNS
ping -c 1 example.com
echo HTTP
wget -O /data/local/tmp/h http://example.com
cat /data/local/tmp/h
echo SU
/system/xbin/su -c id
echo DONE
} > /data/local/tmp/r.txt 2>&1
cat /data/local/tmp/r.txt
