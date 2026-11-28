# Command record (copy/paste reference)

This is a reference record of the commands intended for the lab. For submission, preserve the commands you **actually ran**; edit this file if your commands differed.

## Administrator — account setup

```bash
sudo useradd -m -s /bin/bash -G sudo agent007
sudo passwd agent007
su - agent007
whoami
```

## agent007 — workspace, files, listings, permissions, recovery

```bash
mkdir -p /home/agent007/mission/intel
mkdir -p /home/agent007/mission/ops/backup
cd /home/agent007/mission/intel

touch targets.txt routes.txt keys.txt
ls > listing1.txt
ls -l > listing2.txt
ls -la > listing3.txt

cp routes.txt /home/agent007/mission/ops/backup/
rm keys.txt
chmod 640 targets.txt
ls -l targets.txt

rm /home/agent007/mission/ops/backup/routes.txt
cp routes.txt /home/agent007/mission/ops/backup/
```

## Administrator — task's explicit ownership change

```bash
sudo chown root:root /home/agent007/mission/intel/targets.txt
```

## agent007 — observe and capture final tree

```bash
ls -l /home/agent007/mission/intel/targets.txt
ls -laR /home/agent007/mission/ > /path/to/evidence/final-tree/final-tree.txt
```

Use a real evidence destination path on your system. Do not copy a placeholder output and present it as a result.
