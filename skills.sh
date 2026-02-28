#!/bin/bash

# To add a new skill, add a new case statement below.
# The name of the skill should be the name of the file in the skills directory.
# The description should be a short summary of what the skill does.

show_help() {
  echo "Usage: ./skills.sh [skill_name]"
  echo ""
  echo "Available skills:"
  echo "  should-i-commit - Checks if the changed files are part of a continuous branch of the data lineage."
}

if [ -z "$1" ]; then
  show_help
  exit 0
fi

case "$1" in
  "should-i-commit")
    python3 skills/should-i-commit/should-i-commit.py
    ;;
  *)
    echo "Unknown skill: $1"
    show_help
    exit 1
    ;;
esac
