# Linux Task 01 — Secure File Management & User Configuration

A reusable, evidence-first project template for completing the uploaded **Practical Task: Secure File Management & User Configuration on Kali Linux**.

## Scope

This repository follows the task sheet only. It does not add extra lab objectives. It includes:
- a step-by-step runbook and copy/paste command record;
- a script for the file operations that must be performed as `agent007`;
- a separate administrator-only ownership-change step;
- evidence folders with placeholders (not fabricated results);
- a small GitHub Actions workflow to check the repository's shell script syntax and required project files.

> The GitHub Actions workflow validates the submitted project files. It does **not** create Linux users, change host permissions, or run the lab on GitHub-hosted runners.

## Start here

1. Read [`docs/task-checklist.md`](docs/task-checklist.md).
2. Follow [`docs/runbook.md`](docs/runbook.md) on your Kali Linux machine.
3. Run the `agent007` file-operation script only while logged in as `agent007`.
4. Perform the ownership change in the administrator stage, then switch back to `agent007` to observe it.
5. Save your actual outputs in `evidence/` and complete [`evidence/explanation.txt`](evidence/explanation.txt).

## Project layout

```text
.
├── .github/workflows/validate.yml
├── commands/
│   └── command-record.md
├── docs/
│   ├── runbook.md
│   └── task-checklist.md
├── evidence/
│   ├── command-history/
│   ├── final-tree/
│   ├── screenshots/
│   └── explanation.txt
├── scripts/
│   ├── agent007-file-operations.sh
│   └── admin-change-owner.sh
└── README.md
```

## Safety and accuracy

- Do not perform the file operations as root.
- The user-creation step and the task's explicit ownership-change step require administrator privileges.
- Do not commit passwords, private keys, or unrelated personal data.
- Evidence files are intentionally empty/placeholders until you complete the task yourself.
