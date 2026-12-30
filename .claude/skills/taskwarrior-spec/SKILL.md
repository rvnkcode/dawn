---
name: taskwarrior-spec
description: Analyze how Taskwarrior actually behaves, from its source code, man pages, official docs and tests, and report the specification with evidence. Use whenever a question touches Taskwarrior behavior or data - commands, filters, task attributes and status, dates and durations, recurrence, urgency, dependencies, UDAs, contexts, reports, hooks, DOM, JSON import/export, storage, undo or sync - including when designing a dawn feature that mirrors, imports from or deviates from Taskwarrior ("how does task do X?", "Taskwarrior 사양", "Taskwarrior처럼 동작하게").
---

# Taskwarrior specification analysis

Taskwarrior has no single specification. The man pages, the website and the
code each describe part of it, for different versions, and they disagree in
places. The job is to find what the program does, check it against what the
docs promise, and report both with evidence. Do not answer from memory:
Taskwarrior 3 replaced the storage and sync layers, so 2.x knowledge is often
wrong.

## Sources

| Source | Where | Trust it for |
| --- | --- | --- |
| Source code | `~/Downloads/taskwarrior` (`$TW` below) | What this revision does |
| Tests | `$TW/test/` | Behavior the maintainers intend, edge cases |
| Man page source | `$TW/doc/man/*.in` | Documented contract of this revision |
| Installed man pages | `man task`, `man taskrc`, `man task-color`, `man task-sync` | Documented contract of the installed binary |
| Official site | <https://taskwarrior.org/docs/> | Concepts, rationale, examples |
| Installed binary | `scripts/tw-sandbox.sh` | Confirming behavior |

If the checkout is missing, ask the user where it is.

Things that mislead:

- **Versions differ.** The checkout can be newer than the installed `task`.
  A feature may exist in one and not the other. Compare them first, and use
  `git -C $TW show v<version>:<path>` to read the code of the installed version.
- **`src/libshared` may be empty.** It is a git submodule that holds date,
  duration, color and config-file parsing (`Datetime.cpp`, `Duration.cpp`,
  `Configuration.cpp`). Get its pinned commit with
  `git -C $TW ls-tree HEAD src/libshared`, then read
  `https://raw.githubusercontent.com/GothenburgBitFactory/libshared/<commit>/src/<file>`.
- **Storage and sync live in TaskChampion**, a separate Rust crate.
  `$TW/src/taskchampion-cpp` is only a bridge. Take the version from
  `$TW/Cargo.lock` and read `https://docs.rs/taskchampion/<version>/` or the
  matching `v<version>` tag on GitHub.
- **`doc/devel/rfcs/` is historical.** Its own README says many RFCs were never
  completely implemented. Cite one for intent, never as current behavior.
- **Website pages rarely state a version**, and many date from 2.4. When a page
  disagrees with the code, report the difference.

## Workflow

1. **Fix the scope and versions.** Turn the request into specific questions.
   Record the versions:

   ```bash
   TW=~/Downloads/taskwarrior
   git -C "$TW" describe --tags
   task --version
   git -C "$TW" ls-tree HEAD src/libshared
   grep -A1 'name = "taskchampion"' "$TW/Cargo.lock"
   ```

   The installed binary can use another TaskChampion version:
   `git -C "$TW" show v<version>:Cargo.lock`.

2. **Read the documented contract.** Read the relevant man page sections and
   website pages. `references/source-map.md` lists both by topic.

3. **Trace the implementation.** Start from the files in the source map and
   follow the calls to where the behavior is decided. Note defaults (they are in
   the `configurationDefaults` string in `src/Context.cpp`), validation, error
   messages and side effects on other attributes.

4. **Read the tests** for the topic. They often settle edge cases that the docs
   leave open.

5. **Run it** when a claim is surprising, sources conflict, or the code path is
   hard to follow. Use the sandbox script, never plain `task`, because plain
   `task` reads and writes the user's real task data:

   ```bash
   S="/path/to/taskwarrior-spec/scripts/tw-sandbox.sh" # use the real absolute path
   export TW_SANDBOX=$(mktemp -d) # one directory per experiment
   $S add "pay rent" due:tomorrow recur:monthly
   $S list # generates the recurring instances
   $S export
   sqlite3 "$TW_SANDBOX/data/taskchampion.sqlite3" 'select data from tasks'
   ```

   - Shell variables do not persist between tool calls. Set them again in each
     call, and reuse the same `TW_SANDBOX` path to continue an experiment.
   - Look at the database as well as the output. `export`, `_get` and `info` can
     each show a different value from the stored one, such as for `status`.
   - For behavior that depends on time, use a short offset (`wait:now+5s`, then
     `sleep 6`), or `faketime` if it is installed.
   - The script closes stdin, so `import -` silently imports nothing. Pass a file:
     `$S import "$TW_SANDBOX/tasks.json"`.
   - This runs the installed version. State that when it differs from the source.

6. **Reconcile and report.** Where sources disagree, the code decides what
   happens, and the docs and tests show what was intended. Report the
   disagreement; it matters to anyone reimplementing the behavior.

For a broad request ("the whole data model"), split it by topic and cover each
one, rather than skimming everything.

## Report

Reply in the user's language. Scale the report to the question: a narrow
question needs a few sentences with citations, not every section below. Write a
file only when the user asks for one.

```markdown
# Taskwarrior: <topic>

Versions: source <git describe>, installed <task --version>

## Behavior
<rules, stated precisely enough to reimplement: inputs, defaults, state
changes, errors. Cite each one.>

## Edge cases

## Differences between sources
<docs vs. code vs. installed version>

## Not verified
<what could not be confirmed, and why>
```

Cite code as `src/recur.cpp:67`, man pages by section (`task(1)`, "CONTEXT"),
and web pages by URL. Mark a claim that you inferred rather than read or
observed. Add implications for dawn only if the request is about dawn; compare
against `docs/` in the dawn repository in that case.
