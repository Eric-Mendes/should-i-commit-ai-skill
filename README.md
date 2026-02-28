# dbt Should I Commit Skill

This skill helps you decide if you should commit your changes in a dbt project. It checks if the modified files form a continuous branch in the data lineage.

## Installation

### For regular use

1.  Make sure you have Python 3 installed.
2.  Make sure you have dbt installed and have a `manifest.json` file in your `target` directory.
3.  Place the `skills` directory and the `skills.sh` file in your dbt project's root directory.
4.  Make the `skills.sh` script executable:
    ```bash
    chmod +x skills.sh
    ```

### As a Gemini CLI skill

If you use the Gemini CLI, you can install this skill from its Git repository:

```bash
gemini skills install https://github.com/eric-mendes/should-i-commit-ai-skill.git
```

This will make the `should-i-commit` skill available to the AI agent.

## Usage

To use the skills, run the `skills.sh` script with the name of the skill:

```bash
./skills.sh should-i-commit
```

To see a list of available skills, run:

```bash
./skills.sh
```

### should-i-commit

This skill will output one of the following messages:

*   "It's OK to commit." - This means that all the modified files are part of a continuous branch in the data lineage.
*   "The following files should be in a separate commit:" - This means that there are modified files that are not part of the main branch of changes. The output will list the files that should be committed separately.
