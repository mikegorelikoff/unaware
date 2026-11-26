# Inspect a run from the terminal

The chat is the normal entry point. The following commands are useful when you want a second view of the persisted state, need to hand a run to another session, or want to verify the host's summary yourself. Open the terminal in the project that owns the run.

## Select the installed launcher and state

```sh
skill="$HOME/.agents/skills/software-factory"
state="$PWD/_factory/runtime"
factory() { python3 -I -B "$skill/scripts/control.py" --state "$state" "$@"; }
```

This example uses the default installation and output directory. For a project-local installation, start the skill path at the installation root instead of your home directory. For a custom state directory, point `state` at the original one.

## Read before changing anything

```sh
factory list
factory status rectangle
python3 -I -B "$skill/scripts/control.py" observe --state "$state" events rectangle
```

Replace `rectangle` with the ID shown by `list`. Status includes the objective, policy, tasks, current attempts and check definitions. The events view orders the transitions. To request a dependency diagram, use `dependencies` in place of `events`.

## Pause, resume and drive

```sh
factory pause rectangle
factory status rectangle
factory resume rectangle
factory run rectangle
```

These commands change state. Use them on an active run you control and inspect between commands. Pause suspends further dispatch. Resume permits it again. Run drives eligible work in the foreground. For detached execution use `python3 -I -B "$skill/scripts/control.py" start --state "$state" rectangle` and inspect status when you return.

## Inspect the Git delivery

Copy the base and tree from **your** delivery report, then substitute them for BASE and TREE below. A Git tree identifies a snapshot of files. The base is a commit and records a point in history.

```sh
git diff --stat BASE TREE
git diff BASE TREE -- area.py
git show TREE:area.py
```

These Git operations read the retained objects in the target repository. The candidate tree and its ref must be present there. [Worked example](worked-example.md) · [Recovery](runs-and-recovery.md)
