---
name: review-ios
description: Review iOS changes or pull requests with independent specialists, builds and tests in the current checkout, and verified findings.
---

# Augmented Code · iOS review

Read applicable AGENTS.md and CLAUDE.md. Review, build and test in the checkout where the work is being done. Don’t create copies or extra worktrees. Never change existing files, stage or switch revisions there.

## Establish scope

Before and after review, compare Git status, index entries and content fingerprints of tracked and nonignored untracked files. Include missing paths and symlink targets without following links. Disable optional Git locks. Use NUL-delimited records throughout path handling (`git status --porcelain=v1 -z`, `git ls-files --stage -z`, `git ls-files --others --exclude-standard -z`). Build output and ignored files may change. Tracked and nonignored untracked files must match the start, including project.pbxproj. Report differences or incomplete verification.

1. Honor explicit scope, including a staged-only request, range or PR, even if the checkout has other edits.
2. Otherwise review all pending changes. Inspect both cached and working diffs and read nonignored untracked files.
3. On a clean checkout, including detached HEAD, identify the PR matching the revision and use its base. Otherwise use the repository's default branch. Review from the merge base to HEAD (`git diff <base>...HEAD`). If the base or history cannot be established, explain the gap and request the missing reference.

Count each affected file once, including deletions and counting renames once. Only report zero and stop when the resolved scope is empty.

For an associated PR, inspect failing CI checks first. Compare failures with the base where possible. Read relevant review threads and linked PRs. Recheck settled claims against the current code. Distinguish evidence for the reviewed revision and pending edits from stale or unavailable results.

## Divide the review

Use one independent specialist for a focused change, two for a typical PR and three for broad or high-risk changes. Assign distinct flows or files, including their callers and tests. Share the scope, project rules and relevant PR context. Run native reviewers in parallel where possible. Specialists perform static inspection only, with no launches, builds, tests or further delegation. If acting as a leaf or delegation is unavailable, cover missing perspectives locally and disclose the limitation.

Every reviewer checks correctness. Trace reachable failures, retries, duplicate submissions, recovery and data loss. For removed blocks, account for each side effect and where it happens now. Use relevant perspectives as a checklist across assignments. Use installed specialist skills where helpful.

- SwiftUI and UIKit — check state ownership, observation, rendering cost, navigation, lifecycle, interoperability and API availability. Check loading, empty and missing states, draft preservation, localization and accessibility.
- Swift Concurrency — check isolation and Sendable boundaries, task and observation lifetimes, cancellation and stale results.
- Persistence — inspect transactions, partial writes, migration from shipped schemas and CloudKit compatibility when enabled.
- Architecture and contracts — check public API and client source compatibility against the intended release policy. Check package dependencies and project conventions. Verify server assumptions against API docs, generated models and available responses. Flag consequential assumptions that remain unchecked.
- Testing — check regression assertions, deterministic async synchronization, realistic failures and justification for snapshot changes.

Inspect unexpected configuration changes, credentials and machine-specific paths without quoting secrets. Request locations, triggers, evidence, impact and proposed fixes.

## Verify independently

The coordinator builds and runs affected tests in that checkout. Reuse its open Xcode workspace, DerivedData and simulator. If the simulator is missing or in use by another agent, create a dedicated one. Follow project instructions and prefer Xcode MCP. Only the coordinator may launch apps, including through hosted or UI tests, after notifying the user. Run feasible checks independently, including compile-only checks when a runtime is unavailable. Explain what was skipped and why.

Trace each candidate through callers and tests yourself. Check framework assumptions against SDK declarations or official documentation. Reproduce likely blockers with a temporary test file in the checkout. Only add new files. Delete them before the final comparison and report, even if checks fail. If verification requires changing existing files, including project.pbxproj, or reverting production code to prove a cause, label the finding **Source-traced** instead and explain the gap.

Reject unsupported claims regardless of agreement. Merge duplicates by root cause and assign severity yourself. Count defects introduced or materially worsened by the change. Describe the added impact when an older defect becomes more reachable.

## Report

Use portable Markdown. Fill this outline with actual results.

**Augmented Code · iOS review**

Scope · affected file count  
Participating specialists · local coverage  
Must fix 0 · Should fix 0 · Nice to have 0

Group by priority, omitting empty sections. Number each group from 1. Must fix (M) blocks release. Should fix (S) materially improves the change before merge. Give every M and S a concise entry.

**M1 · Short title** — `path:line`

- Evidence — concrete trigger and execution path
- Impact — observable consequence and how often the trigger occurs when known
- Resolution — targeted correction

Label evidence **Reproduced** for an observed failure on the reviewed change, **Probed** for an isolated experiment or **Source-traced** for static evidence. Identify any blocker that remains unreproduced. Limit Nice to have (N) to five evidence-backed one-liners with ID, location and evidence label.

Use **Questions** for uncertain intent, including behavior tests explicitly assert unless a defect is established. Put relevant unchanged issues under **Existing issues**. Exclude both from finding counts and blockers.

End with checks and results, verification gaps, working-tree comparison and a verdict qualified by blockers and coverage. Keep IDs stable within this report. For a later explicit fix request, resolve IDs against this report, recheck source and handle selected edits separately after the review. Ask for clarification if references are ambiguous.
