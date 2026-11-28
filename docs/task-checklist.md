# Task checklist — source requirements

Use this checklist against the uploaded lab sheet. Mark items only after completing and verifying them.

## User and account
- [ ] Create `agent007` with a home directory and `/bin/bash` shell.
- [ ] Add `agent007` to the `sudo` group.
- [ ] Set a password for `agent007`.
- [ ] Switch to `agent007`; perform the file operations as this account.

## Workspace and files
- [ ] Create `/home/agent007/mission/intel/`.
- [ ] Create `/home/agent007/mission/ops/backup/`.
- [ ] In `intel/`, create empty `targets.txt`, `routes.txt`, and `keys.txt`.
- [ ] Run `ls`, `ls -l`, and `ls -la`; redirect each output to `listing1.txt`, `listing2.txt`, and `listing3.txt` respectively in `intel/`.
- [ ] Copy `routes.txt` to `ops/backup/`.
- [ ] Remove `keys.txt` from `intel/` using `rm`.
- [ ] Set `targets.txt` permissions so owner has read/write, group has read only, and others have no permissions (`640`); verify with `ls -l`.
- [ ] Remove `ops/backup/routes.txt`, then copy `intel/routes.txt` back into `ops/backup/`.
- [ ] As root, change ownership of `intel/targets.txt` to another user (the task gives `root` as an example).
- [ ] Switch back to `agent007` and observe the ownership using `ls -l`.

## Required submission evidence
- [ ] Command history (`.bash_history` or a copy of commands used).
- [ ] Screenshot or text output of `ls -laR /home/agent007/mission/`.
- [ ] A 4–5 line explanation of `chmod`, `ls -l`, and `useradd`.

This checklist is derived from the supplied lab sheet; it does not add further lab requirements.
