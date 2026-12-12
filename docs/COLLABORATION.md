# Collaboration rules

These rules apply to every Bonk repository. A decision in force in [decisions.md](decisions.md) wins over a rule here. In every repository, a change beyond a small fix, such as a new feature, a behavior change or a new dependency, is agreed on in an issue before its pull request.

## Language and writing

Everything written in a repository is in English: branch names, commits, pull requests, issues, identifiers, files, workflows, jobs, comments, logs and documentation. Translations meant for users are the only exception: interface texts, French README and site pages.

Sentences are short and factual, without filler, superlatives or marketing words. No emoji appears anywhere: code, interface, logs, command output, documentation, commits. A state is said in words (OK, ERROR, WARNING); interface pictograms are vector icons. Documentation carries no decorative symbol: no arrow and no dash as punctuation, but a comma, a colon or a new sentence. A README never scrolls horizontally: long commands are cut over several lines, and tables have three columns at most.

## Git

One working branch at a time, named type/short-topic. Every change reaches main through a pull request; main takes no direct commit and no force push. The formulas of homebrew-bonk and the ebuilds of bonk-overlay are the exception: a bot pushes them ([repositories.md](repositories.md)).

Commits follow Conventional Commits, lowercase, with a scope, in the imperative: fix(parser): reject truncated headers. Types: feat, fix, perf, test, docs, build, ci, chore, revert. The body lists the root causes fixed, the mechanisms added and the checks run. One commit is one coherent change: a restructuring and a behavior change never share a commit.

## Pull requests

A pull request is merged only when every check of the repository passes on it: formatting, lint, tests, CodeQL, zizmor and actionlint, and fuzzing of the format readers it touches. QEMU boot tests run before each release. A test, a lint rule or a threshold is never disabled, skipped or relaxed to get a pull request through. A failing test reveals a bug or a wrong test, and which one is proved before the test changes.

Every fixed bug gets a regression test that failed before the fix. Every new reader of a format that comes from outside (image, archive, partition table, catalog) gets a fuzz target.

Each pull request states the highest proof level it reached, and a lower level never stands in for a higher one. P0 is unit tests and tables of cases. P1 is fuzzing of every reader of outside data, corpus kept. P2 is end to end on an image file or a simulated disk. P3 is a boot under QEMU, seen on the serial console. P4 is real hardware.

Anything that writes a boot sector, a partition table or a signature needs P3 before merge and P4 before it is announced as supported.

A pull request description says what changed and how it was checked.

## Code hygiene

Small functions: about 50 lines at most, one responsibility each. Split to lower complexity (nesting, local variables, mixed levels of abstraction), never to reach a line count. A flat exhaustive match or a straight sequence that already delegates each step may be longer. A long test becomes a table of cases.

No god files. Split files by function and by category. Usual traps: a main that does everything, a global stylesheet that carries component styles, a utils, helpers or common module that keeps growing.

Folders are organized by domain, so the code grows and stays easy to maintain.

One rule, one implementation. A business rule is written once, in the core, and every interface (command line, window, mobile, site) uses it. The core knows no interface; an interface holds no business rule.

Lists, choices, filters and labels that depend on content come from the data (catalog, configuration); adding an item does not require a code change. A hard-coded value exists only for an invariant.

No dead code: no unused function, module, style, script or dependency, and no versioned duplicate (v1, v2, legacy, old, new). The pull request that replaces code removes the old code. A name that designates an outside format or standard is fine.

A touched file or function that breaks these rules is split in the same pull request, or recorded in an issue if the split is out of scope.

## Comments

Code is read through its names, types and tests, and by default carries no comment. A comment exists only for what the code cannot carry: an invariant, a hardware or platform constraint, the reason for a choice that is not obvious, a reference to a public standard. One technical English sentence, no bold, list or emphasis, for example: // MBR signature, offset 510.

Not allowed: paraphrase of the code, descriptive file headers, banners or separators, numbered steps, history, commented-out code, TODO without an issue, doc comments on a function whose name and signature already say it all. Kept: SAFETY comments and the Safety and Errors sections the lints require, license headers, the reason a lint is disabled, tool directives. A comment states its reason itself.

## Engineering

A diagnosis rests on facts anyone can check: logs, source code, command output, official documentation.

A fix addresses the root cause. No patch hides an error: no silent catch, no unwrap or ignore to quiet the compiler, no disabled test. When the real fix is out of scope, the minimal fix lands and the root cause is recorded in an issue.

Readable, decoupled, strongly typed code. Simplicity before generality: no abstraction without two real uses. As few third-party libraries and tools as possible; every new dependency is justified in the pull request (need, alternatives, maintenance, license, weight).

Validate at the boundaries (user input, network, files, system calls) and handle each failure with an explicit, logged fallback; inside, trust the types. A failed environment detection never crashes the program: it falls back to an explicit default. Detect features rather than identities (operating system, browser, user agent) whenever possible.

## Platforms

Bonk runs on the hosts of [reference/platforms.md](reference/platforms.md#hosts). Any change that touches the system (files, disks, processes, privileges, network, hardware, windowing) is checked and implemented for every host, or the host left out is named in the pull request and in [status.md](status.md). Platform code lives behind a common interface.

## Security

No secret in code, commits, logs or documentation: keys, tokens, passwords, certificates, real environment files. Secrets come from environment variables or a dedicated store; a versioned example file shows their names.

Automated tests use no real data and write only to image files, loop devices and QEMU disks; hardware checks use a dedicated test key.

A vulnerability is reported privately, as described in [SECURITY.md](SECURITY.md), never in a public issue.
