# Source map

Paths are relative to the Taskwarrior checkout. Web pages are under
`https://taskwarrior.org/docs/`. Man sections are in `task(1)` unless noted.
File locations can move between revisions; if one is missing, search for the
symbol.

| Topic | Code | Man section | Web | Tests |
| --- | --- | --- | --- | --- |
| Command line parsing | `src/CLI2.cpp`, `src/Lexer.cpp` | SYNOPSIS, COMMAND ABBREVIATION | `syntax/`, `escapes/` | `args`, `abbreviation`, `lexer_test.cpp` |
| Commands | `src/commands/Cmd<Name>.cpp` (flags in the constructor) | SUBCOMMANDS and the sections after it | `commands/` | `<command>.test.py` |
| Filters, expressions | `src/Filter.cpp`, `src/Eval.cpp`, `src/Variant.cpp` | FILTER, ATTRIBUTE MODIFIERS, EXPRESSIONS AND OPERATORS | `filter/`, `searching/` | `filter`, `operators`, `eval_test.cpp`, `variant_*_test.cpp` |
| Attributes, status, validation | `src/Task.cpp` (`validate`, `modify`, `getStatus`, `is_*`), `src/DOM.cpp`, `src/columns/` | ATTRIBUTES AND METADATA | `task/`, `terminology/`, `using_dates/` | `add`, `modify`, `wait` |
| Tags, virtual tags | `src/Task.cpp` (`hasTag`) | FILTER | `tags/` | `tag` |
| Priority, UDAs | `src/columns/ColUDA.cpp`, `src/Context.cpp` | `taskrc(5)` | `priority/`, `udas/` | `uda*`, `pri_sort` |
| Dates, durations | `src/libshared` (`Datetime.cpp`, `Duration.cpp`), `src/columns/ColTypeDate.cpp` | SPECIFYING DATES AND FREQUENCIES | `dates/`, `named_dates/`, `durations/`, `using_dates/` | `date.iso`, `dateformat`, `due`, `calc` |
| Recurrence | `src/recur.cpp`, `src/columns/ColRecur.cpp` | SPECIFYING DATES AND FREQUENCIES | `recurrence/` | `recurrence`, `feature.recurrence` |
| Iterative tasks (3.6+, experimental) | `src/Task.cpp` (`checkIterative`), `src/columns/ColIter*.cpp`, TaskChampion | `task-iterative(5)` | none listed | `iterative` |
| Dependencies | `src/dependency.cpp`, `src/Task.cpp` (`addDependency`) | ATTRIBUTES AND METADATA | `terminology/` | `dependencies`, `blocked` |
| Urgency | `src/Task.cpp` (`urgency_c`, `urgency_*`), `src/commands/CmdUrgency.cpp` | `taskrc(5)` | `urgency/` | `urgency`, `urgency_inherit` |
| Projects | `src/columns/ColProject.cpp`, `src/commands/CmdProjects.cpp`, `src/commands/CmdSummary.cpp` | ATTRIBUTES AND METADATA | `best-practices/` | `project`, `summary` |
| Contexts | `src/commands/CmdContext.cpp`, `src/CLI2.cpp` | CONTEXT | `context/` | `context` |
| Reports, sorting, formats | `src/commands/CmdCustom.cpp`, `src/sort.cpp`, `src/ViewTask.cpp`, `src/columns/` | `taskrc(5)` | `report/` | `reports`, `custom`, `sorting`, `format` |
| Color | `src/rules.cpp` | `task-color(5)` | `themes/` | `color.rules` |
| Configuration, defaults | `src/Context.cpp` (`configurationDefaults`), `src/commands/CmdConfig.cpp` | `taskrc(5)` | `configuration/`, `verbosity/` | `configuration`, `rc.override`, `taskrc` |
| Hooks | `src/Hooks.cpp`, `src/TDB2.cpp` (call sites) | `taskrc(5)` | `hooks/`, `hooks2/`, `hooks_guide/` | `hooks.*` |
| DOM references | `src/DOM.cpp` | HELPER SUBCOMMANDS (`_get`) | `dom/` | `dom2`, `dom_test.cpp` |
| JSON import/export | `src/Task.cpp` (`parseJSON`, `composeJSON`), `src/commands/CmdImport.cpp`, `src/commands/CmdExport.cpp` | MISCELLANEOUS SUBCOMMANDS | links to `doc/devel/rfcs/task.md`; check it against the code | `import`, `import-v2`, `export` |
| Storage, IDs, garbage collection | `src/TDB2.cpp`, `src/taskchampion-cpp/src/lib.rs`, TaskChampion | FILES | `ids/`, `upgrade-3/` | `gc`, `ids`, `tdb2_test.cpp` |
| Undo | `src/commands/CmdUndo.cpp`, `src/Operation.cpp`, TaskChampion | WRITE SUBCOMMANDS | none listed | `undo` |
| Sync | `src/commands/CmdSync.cpp`, TaskChampion | `task-sync(5)` | `sync/` | search `test/` for `sync` |
| Deprecated features | `src/legacy.cpp`, `ChangeLog` | none | `deprecated/`, `history/` | `upgrade` |

Test names without an extension are `test/<name>.test.py`. Regression tests for
single issues are `test/tw-<issue>.test.py` or `.test.sh`; search them by
keyword.

TaskChampion references:

- API: `https://docs.rs/taskchampion/<version>/`
- Data model and sync design: <https://gothenburgbitfactory.github.io/taskchampion/>
