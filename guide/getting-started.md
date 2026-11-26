# Getting started

## 1. Install for your account

Use an ARM64 Mac or Linux machine with Git and curl on your PATH. Run:

```sh
curl -fsSL https://github.com/mikegorelikoff/unaware/releases/latest/download/install.sh | sh
```

## 2. Choose your entry point

To use the local web workspace, follow [Operate the factory in a browser](operator-workspace.md). It walks through giving the factory a product objective and choosing a stack automatically. For the chat-based function example, continue below.

### Open a project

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

## What should I see in my project?

Ask “Where did you save my plan and delivery report?” Under the default layout, look for `_factory/runs/<id>/plan.toon`, `_factory/runtime` and the delivery directory named by the host. Open the report and follow its task links. If the host reports only that it wrote code, ask for the independent verification result and the exact Git tree.

You can close a finished session and return to the same project later. In a fresh chat say “Find my rectangle run and show me its state, candidate and report.” [See the outputs from a real run](worked-example.md)
