# quant-agent-hub

One place for the instructions GitHub Copilot uses across all team repos.

Built for GitHub Copilot (VS Code agent mode and Copilot CLI). It works the
same whichever model you select in Copilot (Claude, GPT, Gemini or other),
because Copilot loads the files, not the model.

## The idea in one minute

- A **skill** is a short markdown file (`SKILL.md`) that tells the agent how
  we do one thing, such as reviewing code. The agent opens it when relevant.
- **Shared skills live here**, once. A CI job copies them into every repo
  listed in [`repos.txt`](repos.txt).
- **Repo-specific instructions stay in their own repo.**
- Rule of thumb: true for more than one repo → here. Otherwise → your repo.

```
quant-agent-hub (this repo)            your repo
  skills/shared-qa/            ──▶     .github/skills/shared-qa/
  skills/shared-code-review/   ──▶     .github/skills/shared-code-review/
  skills/shared-compute-env/   ──▶     .github/skills/shared-compute-env/
  skills/shared-production-check/ ─▶   .github/skills/shared-production-check/
                                       .github/skills/.shared-version
                                       .github/skills/<your own skills>/
                                       .github/copilot-instructions.md
                                         (your repo's own notes)
```

## Skills available

| Skill | What it does |
|---|---|
| `shared-code-review` | Reviews a change against KISS, DRY, YAGNI and a few other principles. |
| `shared-qa` | Checklist to run before calling code or results finished. |
| `shared-production-check` | Gap analysis of a scheduled job against the production standard; offers to fix (draft). |
| `shared-compute-env` | Facts about where code runs and where data lives (template, to be filled in). |

---

## Tier 1 – Using the skills (everyone)

1. Nothing to install. If your repo is in `repos.txt`, the skills are already
   in `.github/skills/`.
2. In Copilot Chat (agent mode), ask in plain words: *"review this change"*,
   *"QA this before I share it"*. You can also call a skill directly by
   typing `/` and its name, for example `/shared-code-review`.
3. **Do not edit `shared-*` folders in your repo** – the next sync overwrites
   them. To change a shared skill, open a merge request here.
4. `.github/skills/.shared-version` shows which hub version your repo has.

## Tier 2 – Repo owners and hub maintainers

### Add your repo

1. Add your GitLab project path as a new line in [`repos.txt`](repos.txt),
   for example `quant/alpha-research`.
2. Open a merge request here. Once merged, your repo receives a merge request
   with the skills.
3. Optional: add this to `.github/copilot-instructions.md` in your repo so
   Copilot always knows the skills exist:

   ```markdown
   Shared team skills are in `.github/skills/shared-*`. Use `shared-qa`
   before reporting work as done and `shared-compute-env` before running
   heavy jobs or touching shared data.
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
   (masked and protected).
3. Fill in `skills/shared-compute-env/SKILL.md`.
