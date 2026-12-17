#!/system/bin/sh
{
  echo "kptr_before=$(cat /proc/sys/kernel/kptr_restrict)"
  echo 0 > /proc/sys/kernel/kptr_restrict
  echo "write_rc=$?"
  echo "kptr_after=$(cat /proc/sys/kernel/kptr_restrict)"
  id
  grep -E 'Cap(Eff|Prm|Bnd)' /proc/self/status
} > /data/local/tmp/proof.txt 2>&1
cat /proc/kallsyms > /data/local/tmp/kallsyms.txt
ls -l /data/local/tmp/kallsyms.txt >> /data/local/tmp/proof.txt
head -5 /data/local/tmp/kallsyms.txt >> /data/local/tmp/proof.txt
