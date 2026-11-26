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

### The run is waiting and there are no model attempts. Is it stuck?

Read the wait condition first. A task can be waiting for an observed signal, a particular file digest or a Git state. Model attempts may legitimately stay at zero until the condition is satisfied. [Recovery by state](runs-and-recovery.md)

### Git says the example tree is unknown

The IDs in the worked example belong to its original repository. Copy the base and tree from your own delivery report and run Git in the project that retained the candidate.

### Can I ask for a whole application?

Describe the behavior as independent scenarios and ask the host which checks it can run on your platform. The macOS stateful application profile can build a supported standard-library Python zipapp and run a sequence of requests against the same private SQLite database. In one exercised order application, a sale, a reversal and a zero change left balances of 36, 24 and 24. A different build system or an external service needs its own supported check. Ask the host to identify any uncovered criteria before acceptance.

### How autonomous is it?

For admitted work the controller can schedule workers, check candidates, retain evidence and survive a chat interruption. An operator supplies the objective and acceptance criteria. If a required check is unavailable or a provider's effect is uncertain, inspect the blocker. Integration needs separate authorization.
