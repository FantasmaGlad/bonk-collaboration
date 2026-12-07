# Work package 34: command-line progress and notifications

Status: in progress; step 1 done, step 2 waits for a decision.
Branches: one per step.
Started: 2026-12-07.

## Goal

Every long operation of the command line is followed the same way, in the terminal and outside it.

## Done when

--notify exists on catalog download, vault add, vault init, verify and backup, with one test per command through a fake notifier. The notify setting applies by default, and --notify and --no-notify win over it. Steps without a known size show an activity indicator. --progress json is unchanged. Notifications are seen on Windows and on a Linux desktop.

## Out of scope

Notifications on macOS, which need a signed application, and on Android, where the application shows its own.

## Steps

1. --notify on the long commands, one shared module, a notifier the tests replace (Bonk 449). Done, P0.
2. The notify setting applied by default, with --no-notify. Waits for a decision: the setting is on by default for the window, so every long command started from a script would notify the desktop. See [status.md](../status.md).
3. Activity indicator on the terminal line.

## Progress

2026-12-07: step 1 merged. The notices module watches the progress stream of each command, never a second path; four new end notices in English and French. vault init has no progress stream, so only its end is notified. catalog download is tested on failure only. 1007 tests. Not tried on a desktop.
