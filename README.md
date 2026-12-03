# quant-agent-hub

This is a central place for the instructions GitHub Copilot uses across all repos in the team, if the repo owner decides so.

Built for GitHub Copilot (VS Code agent mode and Copilot CLI). It works the
same whichever model you select in Copilot (Claude, GPT, Gemini or other),
because Copilot loads the files, not the model.

## The core idea

The core idea is:
- to have a **central place for shared skills** which are useful across different people and different repositories. E.g. shared coding standards, information about computing environment (RiskLab, Nexus package place, etc.) so Copilot doesn't re-learn that all the time, etc.
- anyone in the team can, and is encouraged(!) to, **update and improve these skills and add new ones**.
- **updated skills are distributed automatically** into every repo listed in
  [`repos.txt`](repos.txt). Repos opt in or out at any time by adding or removing lines from this file.

- Rule of thumb: true for more than one repo → here. Otherwise → your repo.

```
quant-agent-hub (this repo)               your repo
  skills/shared-coding-standards/ ──▶     .github/skills/shared-coding-standards/
  skills/shared-production-check/ ──▶     .github/skills/shared-production-check/
  skills/shared-compute-env/      ──▶     .github/skills/shared-compute-env/
                                          .github/skills/.shared-version
                                          .github/skills/<your own skills>/
                                          .github/copilot-instructions.md
                                            (your repo's own notes)
```

## Skills available

| Skill | What it does |
|---|---|
| `shared-coding-standards` | Rules Copilot follows when it writes, changes or reviews code: how to work (small changes, no invented APIs, verify before claiming it works) and the standards (KISS, DRY, YAGNI, fail loudly, tested and a few more). |
| `shared-production-check` | Gap analysis of code changes against the production-level code standards, as a quick pass or full audit; offers to fix the gaps. For code intended for production runs. |
| `shared-compute-env` | Facts about where code runs and where data lives (Nexus repository, quarantine periods, RiskLab information, etc.; template, to be filled in). |

---

## Using the skills

1. Nothing to install. If your repo is in `repos.txt`, the skills are already
   in `.github/skills/`. Otherwise, please copy them over manually.
2. In Copilot Chat (agent mode), ask in plain words: *"review this change"*,
   *"is this job production ready?"*. You can also call a skill directly by
   typing `/` and its name, for example `/shared-coding-standards`.
3. **Do not edit `shared-*` folders in your repo** – the next sync overwrites
   them. To change a shared skill, open a merge request here.
4. `.github/skills/.shared-version` shows which hub version your repo has.

## Repo owners, skill authors, hub maintainers

### Add your repo

1. Add your GitLab project path as a new line in [`repos.txt`](repos.txt),
   for example `quant/alpha-research`.
2. Open a merge request here. Once merged, your repo receives a merge request
   with the skills.
3. Optional: add this to `.github/copilot-instructions.md` in your repo so
   Copilot always knows the skills exist:

   ```markdown
   Shared team skills are in `.github/skills/shared-*`. Follow
   `shared-coding-standards` when writing or reviewing code. Use
   `shared-production-check` before handing a job over to run on a schedule
   and `shared-compute-env` before running heavy jobs or touching shared data.
   ```

### Change or add a shared skill

1. Edit or add `skills/shared-<name>/SKILL.md` and open a merge request.
2. Keep it short: one job per skill, a description that says *what* it does
   and *when* to use it. The folder name must start with `shared-` and match
   the `name:` line in the file.

### How propagation works

- On every merge to the default branch that touches `skills/`, `repos.txt` or
  the sync script, the `sync-skills` job runs
  [`scripts/sync.sh`](scripts/sync.sh).
- For each repo in `repos.txt` it replaces `.github/skills/shared-*` with the
  current versions and pushes a branch `sync/quant-agent-hub`, which opens a
  merge request set to merge automatically when that repo's pipeline passes.
- Repos that are already up to date are skipped.
- To hold a repo on an older version, leave its sync merge request open.
- History: this repo shows who changed which skill and why; each repo shows
  when it received which version.

### One-time setup (hub maintainers)

1. Create a group access token with role **Developer** and scope
   **write_repository**, covering all repos in `repos.txt`.
2. Store it in this repo under *Settings → CI/CD → Variables* as `SYNC_TOKEN`
   (masked and protected). Never commit the token to any file.

   *Testing with a single repo:* if you can't create a group token (that
   needs the Owner role on the group), you can use a project access token
   created in the one target repo instead, with the same role and scope, and
   still store it in this repo as `SYNC_TOKEN`. It only reaches that one repo,
   so switch to a group token before adding more repos to `repos.txt`.
3. Fill in `skills/shared-compute-env/SKILL.md`.
