# Runbook

Follow this on your Kali Linux system. Use your own terminal and record the commands actually used.

## Stage 1 — administrator: create the account

Run these account-management commands from an account with sudo privileges:

```bash
sudo useradd -m -s /bin/bash -G sudo agent007
sudo passwd agent007
```

The lab allows administrator privileges for user creation and user modification. Set the password interactively; do not place it in a script or repository.

Switch to the new account:

```bash
su - agent007
whoami
```

Confirm that `whoami` prints `agent007`. Do not continue with the file operations as root.

## Stage 2 — agent007: workspace and file operations

From the `agent007` shell, run:

```bash
bash /path/to/this/repository/scripts/agent007-file-operations.sh
```

Replace `/path/to/this/repository` with the actual path where you placed this project. The script refuses to run as root and performs the lab's workspace/file/permission/copy-recovery actions.

If you prefer to type commands manually, use [`../commands/command-record.md`](../commands/command-record.md).

## Stage 3 — administrator: ownership change

The task specifically asks for an ownership change as root. From an administrator shell, run:

```bash
sudo bash /path/to/this/repository/scripts/admin-change-owner.sh
```

This changes ownership of `/home/agent007/mission/intel/targets.txt` to `root:root`, as permitted by the task's example. This is the explicit administrator operation; do not do the other file operations as root.

## Stage 4 — return to agent007 and verify

Switch back to `agent007`:

```bash
su - agent007
ls -l /home/agent007/mission/intel/targets.txt
ls -laR /home/agent007/mission/
```

Save the complete recursive listing to `evidence/final-tree/final-tree.txt` (or take a screenshot) and keep it as actual output from your machine.

## Stage 5 — collect submission evidence

- Save the commands you actually used to `evidence/command-history/command-history.txt`, or copy the relevant shell history there.
- Save the final `ls -laR` output or screenshot in `evidence/final-tree/` or `evidence/screenshots/`.
- Complete `evidence/explanation.txt` in 4–5 lines, explaining `chmod`, `ls -l`, and `useradd`.

Do not submit placeholder files as evidence. Replace them with genuine results from your lab run.
