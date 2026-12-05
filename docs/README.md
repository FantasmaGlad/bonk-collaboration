# Documentation map

One fact lives in one file. Before you add a fact, find the file that owns it; the others link to it.

| File | Owns |
| :--- | :--- |
| [overview.md](overview.md) | what Bonk is, how it is built, invariants |
| [repositories.md](repositories.md) | every repository, its content and protection |
| [status.md](status.md) | state today, pending decisions, defects, what is not verified |
| [roadmap.md](roadmap.md) | work left, by work package, in order |
| [decisions.md](decisions.md) | decisions in force, one line each |
| [log.md](log.md) | what was done and learned, newest first |
| [releases/](releases/) | one page per published release: notes, pull requests, checks |
| [maintainer.md](maintainer.md) | hardware tests, accounts and keys only the maintainer handles |
| [work/](work/) | one file per work package in progress |
| [procedures/](procedures/) | how to do one task, one file each |
| [reference/](reference/) | lasting technical facts, one file per subject |

Meeting notes live in [notes/](../notes/).

A work package keeps its number from the roadmap. When it is finished, its file leaves work/, its line leaves the roadmap, and what remains to test goes to maintainer.md.
