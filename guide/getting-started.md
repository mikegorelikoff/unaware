# Getting started

## 1. Install for your account

Use an ARM64 Mac or Linux machine with Git, curl and uv on your PATH. Run:

```sh
curl -fsSL https://github.com/mikegorelikoff/unaware/releases/latest/download/install.sh | sh
```

## 2. Open a project

Open a fresh Codex or Claude Code session in a Git repository that already has a commit. Use a host signed in to its provider. Send this as a chat message:

```text
Activate software-factory
```

The agent should reply **SOFTWARE FACTORY ONLINE — Awaiting objective.** Activation alone leaves the project files untouched.

## 3. Give it a measurable task

> Add an integer rectangle area function in area.py. Verify that area(3, 4) returns 12 and area(0, 9) returns 0. Return the candidate Git tree and the check results.

Keep the first change small enough that you can inspect the result yourself. If the host requests clarification, tell it which file, function and examples you expect.

## 4. Inspect the result

Ask for the run ID, candidate tree and verification report. Match the reported cases to the examples you supplied. Save the run ID if you intend to return later.

[How to review a candidate](verification.md) · [Resume in a new session](runs-and-recovery.md)
