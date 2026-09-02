#!/usr/bin/env bash
set -euo pipefail

# ─────────────────────────────────────────────────────────────
#  All Design Skills for Vibecoder — global installer
#  Installs curated design skills from their ORIGINAL repos
#  (full credit preserved) + the /tasarim router (this repo's own).
# ─────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "▶ All Design Skills for Vibecoder — global install"
echo "  Skills install into ~/.claude via 'npx skills'. Original authors keep credit."
echo

echo "→ Leonxlnx/taste-skill (full taste pack)"
npx --yes skills add Leonxlnx/taste-skill -g --all

echo "→ pbakaus/impeccable (design language + 28 sub-commands)"
npx --yes skills add pbakaus/impeccable -g -s impeccable -y

echo "→ pproenca/dot-skills (Emil Kowalski animations)"
npx --yes skills add pproenca/dot-skills -g -s emilkowal-animations --full-depth -y

echo "→ vercel-labs/agent-skills (design-relevant skills)"
npx --yes skills add vercel-labs/agent-skills -g \
  -s web-design-guidelines,react-best-practices,composition-patterns,react-view-transitions,react-native-skills -y

echo "→ Nutlope/hallmark (anti-AI-slop tasarim dili, 21 tema + 58 slop kapisi)"
npx --yes skills add Nutlope/hallmark -g -s hallmark -y

echo "→ nextlevelbuilder/ui-ux-pro-max-skill (UI/UX zekasi + design-system + slides + banner)"
npx --yes skills add nextlevelbuilder/ui-ux-pro-max-skill -g --all

echo "→ anthropics/skills (frontend-design, canvas-design, theme-factory)"
npx --yes skills add anthropics/skills -g -s frontend-design,canvas-design,theme-factory -y

echo "→ superdesign (bundled mockup-first workflow) + /tasarim router"
mkdir -p "$HOME/.claude/skills/superdesign" "$HOME/.claude/commands"
cp -R "$SCRIPT_DIR/skills/superdesign/." "$HOME/.claude/skills/superdesign/"
cp "$SCRIPT_DIR/commands/tasarim.md" "$HOME/.claude/commands/tasarim.md"

echo
echo "✓ Done."
echo "  Restart Claude Code, then run:  /tasarim <your design task>"
echo "  e.g.  /tasarim premium landing page for my SaaS"
