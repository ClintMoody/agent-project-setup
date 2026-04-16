#!/bin/bash
# Agent Project Setup — shell scaffold script
# Usage: bash setup.sh [project-name]
# Creates the full docs/ structure in the current directory (or a new subdirectory if name provided)

set -e

PROJECT_NAME="${1:-}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="$SCRIPT_DIR/../templates"

if [ -n "$PROJECT_NAME" ]; then
  mkdir -p "$PROJECT_NAME"
  cd "$PROJECT_NAME"
  echo "Creating project setup in: $(pwd)"
else
  echo "Creating project setup in: $(pwd)"
fi

# Create directory structure
mkdir -p docs/rules tests

# Copy templates (strip .template extension)
for template in "$TEMPLATES_DIR"/*.template; do
  filename=$(basename "$template" .template)
  if [ ! -f "$filename" ]; then
    cp "$template" "$filename"
    echo "  Created: $filename"
  else
    echo "  Skipped (exists): $filename"
  fi
done

# Copy rules template for common sections
for section in frontend api database auth; do
  if [ ! -f "docs/rules/$section.md" ]; then
    cp "$TEMPLATES_DIR/rules-section.md.template" "docs/rules/$section.md"
    # Replace placeholder section name
    sed -i "s/\[Section Name\]/$section/g" "docs/rules/$section.md" 2>/dev/null || \
    sed -i '' "s/\[Section Name\]/$section/g" "docs/rules/$section.md"
    echo "  Created: docs/rules/$section.md"
  fi
done

# Move files to docs/ if not already there
for f in prd.md constraints.md progress.md learnings.md load-testing-plan.md; do
  if [ -f "$f" ] && [ ! -f "docs/$f" ]; then
    mv "$f" "docs/$f"
    echo "  Moved: $f → docs/$f"
  fi
done

# Initialize git if not already initialized
if [ ! -d ".git" ]; then
  git init
  echo "  Initialized git repository"
fi

echo ""
echo "Project setup scaffolded."
echo ""
echo "Next steps:"
echo "  1. Open skill/prompt.md and paste its contents as your first message to your AI agent"
echo "  2. The agent will interview you and fill in all the template files"
echo "  3. Review CLAUDE.md before starting any implementation"
echo ""
echo "Or fill in the templates manually:"
echo "  - docs/prd.md           Product requirements"
echo "  - docs/constraints.md   What the agent must NOT do"
echo "  - docs/progress.md      Feature tracker"
echo "  - docs/learnings.md     Error log"
echo "  - CLAUDE.md             Agent instructions (link everything)"
