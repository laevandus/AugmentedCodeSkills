---
name: review-ios
description: Perform a read-only iOS code review with relevant parallel specialists and independently verified findings.
---

# Augmented Code · iOS review

Read applicable AGENTS.md and CLAUDE.md. Apply the requested scope or default to all uncommitted changes. Inspect both cached and working diffs and read untracked files from git ls-files --others --exclude-standard. Include deletions and count distinct affected paths once per file, including renames once. For explicit ranges use their diff and surrounding source.

Before and after review compare Git status, index entries and content fingerprints of tracked and nonignored untracked files, including symlink targets and missing paths. Use read-only commands with optional Git locks disabled. Never edit, stage or run checks that write into the tree. Report differences or incomplete verification candidly. For empty scope report zero and skip delegation.

Select only relevant perspectives based on changed behavior and callers. Launch each independently in parallel via native subagents with the same scope, project rules, read-only constraints and no further delegation. Use installed specialist skills where helpful. If delegated as a leaf or parallel agents are unavailable, cover missing perspectives locally and disclose limitations.

- SwiftUI — trace state ownership, observation and rendering cost across navigation. Check loading, empty and missing states, draft preservation, localization and accessibility.
- Swift Concurrency — check isolation and Sendable boundaries. Trace task and observation ownership, cancellation and late results overwriting newer state.
- Persistence — inspect SwiftData, Core Data or GRDB transactions, partial writes and migration from shipped schemas. Check CloudKit compatibility when enabled.
- Architecture — trace API contracts, package dependencies and maintainability against project guidance.
- Testing — check regression assertions, deterministic async synchronization, realistic failures and justification for snapshot changes.
- Correctness — trace reachable edge cases, duplicate submissions, retries, error recovery and data loss.
- UIKit — check interoperability, lifecycle and Apple API availability.

Use project testing and architecture guidance as context without nested delegation. Inspect unexpected configuration changes, credentials and machine-specific paths without quoting secrets. Confirm build and test evidence matches the reviewed checkout, revision and pending edits. Report missing or stale evidence as a limitation.

Request candidate locations, triggers, evidence, impact and proposed fixes. Independently trace each path through callers and tests. Check framework assumptions against applicable SDK declarations or official documentation. Reject unsupported claims regardless of agreement. Merge surviving duplicates by root cause. Assign severity yourself.

## Report

Use portable Markdown. Fill this outline with actual results.

**Augmented Code · iOS review**

Scope · affected file count  
Participating specialists · local coverage  
Must fix 0 · Should fix 0 · Nice to have 0

Group by priority, omitting empty sections. Number each group from 1. Must fix (M) blocks release, Should fix (S) materially improves the change before merge, Nice to have (N) offers optional evidence-backed improvements.

### Must fix

**M1 · Short title** — `path:line`  
Evidence — concrete execution path  
Impact — observable consequence  
Resolution — targeted correction

End with candidate, rejected, merged duplicate and verified counts. Verified equals candidates minus rejected and merged duplicates. Give a verdict based on blockers, verification limitations and working-tree comparison. Qualify verdicts when coverage is incomplete.

Keep IDs stable within this report. For a later explicit fix request, resolve IDs against this report, recheck source and handle selected edits separately outside read-only review. Ask for clarification if references are ambiguous.
