# Contributing

Verasic repos use **feature branches + pull requests**. Do not push directly to `main` (or the repo default branch).

## Workflow

1. Branch from `main`: `git checkout -b feat/my-change`
2. Commit with [Conventional Commits](https://www.conventionalcommits.org/) style (see verasic-git-commits-convention skill)
3. Push the branch and open a PR
4. Wait for the **`ci`** check to pass
5. Merge after review

## Local hooks

**Prerequisites:** Verasic harness (`.agents/skills/verasic-*`, `.cursor/`) is **gitignored** — install after clone:

```bash
npx skills add Milkywayrules/verasic-skills
bash .agents/skills/verasic-init/scripts/init.sh --yes --profile cursor-hybrid
bun install && bunx lefthook install
```

**Do not** run `npx skills add Milkywayrules/dioilham-skills` inside this source repo. That creates duplicate `.agents/skills/dio-*` copies alongside the canonical macros in committed `skills/`. When developing dio macros locally, use `./install.sh` to symlink into `$CURSOR_SKILLS_DIR` (default `~/.cursor/skills`).

Verasic skill version pins: [verasic-compat.yaml](verasic-compat.yaml) is the source of truth. **`skills-lock.json`** is local-only (gitignored) — regenerate with `npx skills add …` when needed; do not commit it.

This repo uses [lefthook](https://github.com/evilmartians/lefthook) for local enforcement:

- **pre-commit** — governance reminder on the default branch (**warn-only**; always exits 0)
- **pre-push** — blocks direct pushes to the default branch (soft enforcement)
- **commit-msg** — verasic commit message convention (strip attribution trailers, style floor)

After clone, install lefthook and register hooks (required — hooks do not run until this step):

```bash
bun install && bunx lefthook install   # pinned in package.json
# or: go install github.com/evilmartians/lefthook/v2@latest && lefthook install
# or: brew install lefthook && lefthook install
```

Without `lefthook install`, pre-commit, pre-push, and commit-msg checks are **not** active locally. CI still runs the **`ci`** check on PRs.

Break-glass only (pre-push bypass):

```bash
VERASIC_GOVERNANCE_BYPASS=1 git push origin main
```

## CI

The required status check name is **`ci`**. Do not rename the job without updating governance docs and OpenTofu.

The workflow runs skill hygiene checks (every `skills/*/SKILL.md` has a body, a description, `disable-model-invocation: true` and a `name:` that matches its directory), tests `install.sh`, and validates the Claude Code plugin manifests with `claude plugin validate`.

## Hard protection

GitHub branch protection applies when the org plan allows and OpenTofu `enable_hard_protection=true` is applied. Until then, hooks + culture enforce the same floor.
