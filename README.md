# AugmentedCodeSkills

*Practical agent workflows for software engineers.*

[orchestrate](skills/orchestrate/SKILL.md) delegates planning, implementation and whole-change review. The coordinator reuses your current linked worktree or creates a sibling worktree at detached HEAD from the main checkout. It runs final checks and leaves the worktree and unstaged edits for you to review.

[review-ios](skills/review-ios/SKILL.md) reviews staged, unstaged and untracked changes by default. It checks specialist suggestions against the code before reporting them. Request fixes separately by ID, for example “Fix M1 and S2”.

## Install

From the checkout on macOS or Linux with Bash 3.2 or newer, run:

```bash
./install.sh
./install.sh --status
./install.sh --codex --skill orchestrate
./install.sh --claude --skill review-ios
./install.sh --uninstall
./install.sh --help
```

Installation defaults to both skills in [Codex](https://developers.openai.com/codex/skills/) (`~/.agents/skills/`) and [Claude Code](https://code.claude.com/docs/en/skills) (`~/.claude/skills/`). Each link points directly to an [Agent Skills](https://agentskills.io/specification) directory. Uninstall before moving the checkout. Only links matching this checkout are removed. Conflicts produce a nonzero exit while other safe entries are processed.

## In a session

| Codex CLI | Claude Code |
| --- | --- |
| `$orchestrate Add offline search and use review-ios for final review` | `/orchestrate Add offline search and use review-ios for final review` |
| `$review-ios Review only the staged changes` | `/review-ios Review only the staged changes` |

Both workflows use native delegation where available and disclose local fallback. Optional specialist skills can extend coverage.

## Example review (fictional)

**Augmented Code · iOS review**

All uncommitted changes · 2 files · Persistence, Correctness

Must fix 1 · Should fix 0 · Nice to have 0

### Must fix

**M1 · Failed save discards draft** — `Editor.swift:42`

The catch block clears the draft after a failed save. Users lose their edits on disk errors. Clear only after success and allow retry.

3 candidates · 1 rejected · 1 merged · 1 verified

**Verdict** Block release pending M1. Static inspection only. Working tree unchanged.
