# AugmentedCodeSkills

*Practical agent workflows for software engineers.*

[orchestrate](skills/orchestrate/SKILL.md) delegates planning, implementation and whole-change review. The coordinator reuses your current linked worktree or creates a sibling worktree at detached HEAD from the main checkout. It runs final checks and leaves the worktree and unstaged edits for you to review.

[review-ios](skills/review-ios/SKILL.md) reviews the requested scope or defaults to staged, unstaged and untracked changes. On a clean checkout it reviews the branch against the PR base or default branch from their merge base.

The coordinator assigns one to three specialists, checks their findings independently and builds and runs affected tests in the current checkout when possible. It reuses the existing Xcode setup and removes temporary tests before reporting. Request fixes separately by ID, for example “Fix M1 and S2”.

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

All uncommitted changes · 2 files · Persistence specialist · Coordinator verified error recovery

Must fix 1 · Should fix 0 · Nice to have 0

### Must fix

**M1 · Failed save discards draft** — `Editor.swift:42`

- Evidence — **Reproduced**. The failed-save test forces a disk error and the catch block clears the draft.
- Impact — Users lose their edits whenever a save fails.
- Resolution — Clear the draft only after success and allow retry.

**Verification** Isolated build passed. The failed-save test failed on the change and passed on the base. Other affected tests passed. Device behavior unverified. Working tree unchanged.

**Verdict** Block release pending M1.
