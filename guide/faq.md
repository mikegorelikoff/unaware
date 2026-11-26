# Troubleshooting

### Does everyone need a copy of the development repository?

The installer downloads a release from the public repository. Each teammate runs it once under their own account and uses their own authenticated Codex or Claude Code session.

### Which machines can use the release?

The packaged targets are macOS on Apple silicon and ARM64 Linux. Check your machine with `uname -sm`. On Linux, SQLite must be at least 3.42 in the Python interpreter selected by uv.

### Why does a chart show no cost or no historical values?

Open Usage & cost and check the coverage. A worker may report tokens without a price. An older check may have no recorded date and appear only in All history. A run that currently has queued work can still have zero observed attempts during a past window. [Metric definitions and date windows](factory-analytics.md)

### My agent does not recognize the skill

Start a new session after installation. Ask for `software-factory` by its full name. If installation reported an existing skill at the destination, inspect the reported path and identify who manages it before replacing anything.

### I can activate the skill but a worker will not start

Check that your chosen provider CLI is signed in on this machine. Ask the host to inspect the run and report the provider error. Activation and starting a model worker are separate operations.

### Can I pick up a run after updating?

Yes. Reopen the same project, retain its state and the original installed generation, and ask to inspect the run ID.

[Installation and agents](install-and-agents.md) · [Runs and recovery](runs-and-recovery.md)

### The run is waiting and there are no model attempts. Is it stuck?

Read the wait condition first. A task can be waiting for an observed signal, a particular file digest or a Git state. Model attempts may legitimately stay at zero until the condition is satisfied. [Recovery by state](runs-and-recovery.md)

### Git says the example tree is unknown

The IDs in the worked example belong to its original repository. Copy the base and tree from your own delivery report and run Git in the project that retained the candidate.

### Can I ask for a whole application?

Yes. Choose New objective and describe the behavior. For a personal board, include adding tasks, marking them complete and retaining them after reload. For a shared service, include what a second client should observe. The planner records its chosen stack, alternatives and acceptance scenario. The browser profile can ship an offline React or plain browser app, and the macOS WSGI/SQLite verifier checks persistent services. A successful delivery includes an application archive, launch instructions and an exact-tree receipt. [Supported profiles and launch instructions](operator-workspace.md)

### How autonomous is it?

For admitted work the controller can schedule workers, check candidates, retain evidence and survive a chat interruption. You can supply an ordinary product objective. The installed workspace planner proposes an observable acceptance scenario before dispatch. If a required check is unavailable or a provider's effect is uncertain, inspect the blocker. An authorized loopback Gitea integration can publish a candidate and merge automatically after independent CI and review. Open Merge queue for the actual decision and landed revision.
