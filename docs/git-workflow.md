# Git Workflow

The release branch is `main`. Development feature branches are:

- `feature/monitoring-system`
- `feature/health-check`

Work is committed in small, meaningful units. External PR creation and merging
require GitHub authentication and approval.

## Controlled merge conflict
The conflict exercise changed the same README monitoring section independently
on `feature/health-check` and `feature/monitoring-system`.

Commands used:

```bash
git switch main
git merge --no-ff feature/health-check
git merge --no-ff feature/monitoring-system
```

Git reported `CONFLICT (content): Merge conflict in README.md`. The conflict
was resolved by preserving both features in one accurate paragraph. The resolved
file was tested with `git diff --check`, staged, and committed as a merge
resolution.
