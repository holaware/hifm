# GitHub Issues

Use `gh` with `--repo holaware/hifm` for HiFM specs and tickets.
Use `gh issue view`, `gh issue list`, and `gh issue create --body-file`
to read, find, and publish issues.

Use GitHub sub-issues for parent links and native issue dependencies
for blockers. Use `--parent` and `--blocked-by` when creating tickets.
A ticket is ready to start when all its blockers are closed.

For Wayfinder, use a parent issue for the map. Assign child issues
before work starts. Record each decision on its child issue and link
the resolution from the map.

**PRs as a request surface: no.**
