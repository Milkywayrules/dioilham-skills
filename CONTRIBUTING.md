# Contributing

Verasic repos use **feature branches + pull requests**. Do not push directly to `main` (or the repo default branch).

## Workflow

1. Branch from `main`: `git checkout -b feat/my-change`
2. Commit with [Conventional Commits](https://www.conventionalcommits.org/) style (see verasic-git-commits skill)
3. Push the branch and open a PR
4. Wait for the **`ci`** check to pass
5. Merge after review

## Local hooks

This repo uses [lefthook](https://github.com/evilmartians/lefthook) for local enforcement:

- **pre-commit** — governance checks (`.github/verasic-governance/hooks/pre-commit`)
- **pre-push** — blocks direct pushes to the default branch
- **commit-msg** — verasic commit message convention (strip attribution trailers, style floor)

After clone, install lefthook and register hooks (required — hooks do not run until this step):

```bash
# install lefthook (pick one)
bun install && bunx lefthook install                    # this repo (package.json devDependency)
go install github.com/evilmartians/lefthook@latest   # or brew install lefthook, etc.
lefthook install
```

For **cursor-hybrid** harness setup after clone, also run `bash scripts/patch-cursor-hybrid-paths.sh` once after `verasic-init --yes --profile cursor-hybrid` (see README).

Without `lefthook install`, pre-commit, pre-push, and commit-msg checks are **not** active locally. CI still runs the **`ci`** check on PRs.

Break-glass only (pre-push bypass):

```bash
VERASIC_GOVERNANCE_BYPASS=1 git push origin main
```

## CI

The required status check name is **`ci`**. Do not rename the job without updating governance docs and OpenTofu.

## Hard protection

GitHub branch protection applies when the org plan allows and OpenTofu `enable_hard_protection=true` is applied. Until then, hooks + culture enforce the same floor.
