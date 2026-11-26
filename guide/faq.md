# Troubleshooting

### Does everyone need a copy of the development repository?

The installer downloads a release from the public repository. Each teammate runs it once under their own account and uses their own authenticated Codex or Claude Code session.

### Which machines can use the release?

The packaged targets are macOS on Apple silicon and ARM64 Linux. Check your machine with `uname -sm`. On Linux, SQLite must be at least 3.42 in the Python interpreter selected by uv.

### My agent does not recognize the skill

Start a new session after installation. Ask for `software-factory` by its full name. If installation reported an existing skill at the destination, inspect the reported path and identify who manages it before replacing anything.

### I can activate the skill but a worker will not start

Check that your chosen provider CLI is signed in on this machine. Ask the host to inspect the run and report the provider error. Activation and starting a model worker are separate operations.

### Can I pick up a run after updating?

Yes. Reopen the same project, retain its state and the original installed generation, and ask to inspect the run ID.

[Installation and agents](install-and-agents.md) · [Runs and recovery](runs-and-recovery.md)
