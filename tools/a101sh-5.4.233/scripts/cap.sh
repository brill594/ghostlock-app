#!/system/bin/sh
{
  echo "== id"; id
  echo "== caps"; grep Cap /proc/self/status
  echo "== kptr"; cat /proc/sys/kernel/kptr_restrict
  echo "== uname"; uname -a
  echo "== enforce"; cat /sys/fs/selinux/enforce
  echo "== dmesg tail"; dmesg 2>&1 | tail -300
  echo "== logcat tail"; logcat -d -t 200 2>&1 | tail -100
  echo "== pstore"; ls -l /sys/fs/pstore 2>&1
} > /data/local/tmp/cap.txt 2>&1
cat /proc/kallsyms > /data/local/tmp/kallsyms.txt 2>/dev/null
ls -l /data/local/tmp/kallsyms.txt >> /data/local/tmp/cap.txt
