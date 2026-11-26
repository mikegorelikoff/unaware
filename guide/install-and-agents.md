# Installation and agents

Each teammate runs the installer under their own account. Start with an ARM64 Mac or Linux machine, a signed-in Codex or Claude Code installation, and Git and curl on PATH. The installer downloads a checksum-verified copy of uv if needed. The runtime uses CPython 3.12 with SQLite 3.42 or newer. uv can obtain a compatible Python interpreter when needed.

```sh
curl -fsSL https://github.com/mikegorelikoff/unaware/releases/latest/download/install.sh | sh
```

The default installation registers the `software-factory` skill for both hosts. It keeps the installed generations under `~/.software-factory/generations/`. Open a new host session so it picks up the skill registration.

## Check the installation

In a new project session, send `Activate software-factory`. The exact idle reply is **SOFTWARE FACTORY ONLINE — Awaiting objective.**

## Update

Run the installation command again to select the current release. New runs use the selected generation. Existing run IDs stay bound to the generation that admitted them. Keep the old generation directories while those runs exist.

[First-run example](getting-started.md) · [Published releases](https://github.com/mikegorelikoff/unaware/releases)

## Install in one project

The same release launcher accepts an installation root. Open a terminal at the project root:

```sh
curl -fsSL https://github.com/mikegorelikoff/unaware/releases/latest/download/install.sh | UNAWARE_ROOT="$PWD" sh
```

The default account-wide installation exposes the primary skill at `~/.agents/skills/software-factory` and `~/.claude/skills/software-factory`. A project installation puts these links under the chosen root. Both point into the same installed generation. Each teammate still signs in to whichever provider will execute their tasks.

## Verify each layer

1. **Installer:** it prints the selected generation digest. A checksum error happens before activation and should be investigated before retrying.
2. **Host:** the exact idle greeting in a fresh session confirms skill discovery.
3. **Worker and verifier:** run the [rectangle example](getting-started.md). The accepted cases and the candidate demonstrate execution, which the greeting alone does not exercise.
