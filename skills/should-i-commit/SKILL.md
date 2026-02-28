---
name: should-i-commit
description: Checks if the changed files are part of a continuous branch of the dbt data lineage. Use when the user asks if they should commit their changes in a dbt project.
---

# dbt Should I Commit Skill

This skill helps the agent decide if the user should commit their changes in a dbt project. It checks if the modified files form a continuous branch in the data lineage.

## Usage

The agent can run the script located in the skill's directory. Since skills are installed in various locations, the agent should find the path to the `should-i-commit.py` script.

If the skill is in the workspace at `.gemini/skills/should-i-commit/` or `skills/should-i-commit/`, the agent can run:

```bash
python3 skills/should-i-commit/should-i-commit.py
```

The output will be:
- "It's OK to commit."
- "The following files should be in a separate commit:" followed by a list of files.

## Logic

The script:
1.  Gets modified files from `git status`.
2.  Parses `target/manifest.json`.
3.  Builds the data lineage (models only).
4.  Checks if all modified nodes are connected in the lineage graph.
5.  If not, identifies the "orphaned" nodes that should be committed separately.
