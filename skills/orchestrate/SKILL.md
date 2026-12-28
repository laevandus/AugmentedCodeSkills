---
name: orchestrate
description: Coordinate implementation with native planning, testing and independent whole-change review when requested.
---

# Orchestrate

You own scope, decisions and verification. Read applicable AGENTS.md and CLAUDE.md. Pass these constraints to every participant. Use native subagents only, with no further delegation. If unavailable, perform missing roles locally and disclose which lacked independence.

## Git boundaries

Before planning, record the current root, status, index entries, staged and unstaged diffs and untracked contents in context. Compare the absolute Git directory and common directory using `git rev-parse --absolute-git-dir` and `git rev-parse --path-format=absolute --git-common-dir`.

- If the directories differ, reuse this linked worktree, even with a detached HEAD or pending edits.
- In the main checkout, create one sibling worktree from HEAD with `git worktree add --detach "<unused-sibling-path>" HEAD`. Use the repository name and a short task slug, adding a numeric suffix on collision. If pending edits are needed for the task, ask how to proceed before creating the worktree. Never copy edits automatically. If detection or creation fails, stop and report the blocker.

Confirm the selected root, record its baseline and read its project instructions. Give every participant that absolute path. Run all work and verification there. Only the coordinator may create the initial worktree. Never remove worktrees, stage, commit, stash, reset, push or otherwise change Git state. Preserve existing work and staging even in partially staged files. Leave edits unstaged. Pause on conflicting concurrent edits. Include the worktree path and branch or detached HEAD in the final handoff.

## Workflow

1. Ask a read-only planner to explore callers, constraints and tests and propose a minimal implementation with risks and acceptance checks. Trace critical assumptions yourself and correct the plan before editing.
2. Give one implementer the approved scope and tests. Split only for independent changes with disjoint ownership and no shared dependencies. Collect test evidence and inspect integration after everyone finishes.
3. Start a fresh read-only reviewer only now. Provide requirements and the complete implementation including new files, without earlier conclusions. Request reproducible defects, locations, impact and missing coverage across task boundaries. Distinguish baseline issues. When explicitly asked for review-ios, run its instructions yourself instead, using its specialists directly. Disclose if missing and fall back to generic review.
4. Verify blockers yourself against execution paths. For up to two rounds, delegate confirmed blocking fixes with regression checks, then request scoped re-review of fixes and affected callers. Stop early when clear. Report remaining blockers after the limit.
5. Run applicable final build and tests using project instructions. Compare final status and index with baseline. Hand off changes for manual review with results, failures, limitations and unresolved findings.

Keep coordination in conversation. Skip intermediate reviews, planning files and ledgers.
