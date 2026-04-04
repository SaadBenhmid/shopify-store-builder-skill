#!/bin/bash
# ============================================================
# SaadBenhmid Skills Installer for Claude Code
# One-line install: curl -sL https://raw.githubusercontent.com/SaadBenhmid/shopify-store-builder-skill/master/install.sh | bash
# ============================================================

set -e

GITHUB_USER="SaadBenhmid"
TEMP_DIR=$(mktemp -d)
INSTALLED=0
FAILED=0

echo ""
echo "================================================"
echo "  Claude Code Skills Installer"
echo "  by $GITHUB_USER"
echo "================================================"
echo ""

# ---- SKILL REPOS TO INSTALL ----
# Add new skill repos here as you create them
SKILL_REPOS=(
  "shopify-store-builder-skill"
  # "next-skill-repo-name"
  # "another-skill-repo-name"
)

# ---- INSTALL SKILLS ----
for REPO in "${SKILL_REPOS[@]}"; do
  echo ">> Installing skill: $REPO"

  # Find the .skill file in the latest release
  DOWNLOAD_URL=$(curl -sL "https://api.github.com/repos/$GITHUB_USER/$REPO/releases/latest" | grep "browser_download_url.*\.skill" | head -1 | cut -d '"' -f 4)

  if [ -z "$DOWNLOAD_URL" ]; then
    echo "   No .skill file found in latest release, trying repo root..."
    DOWNLOAD_URL="https://raw.githubusercontent.com/$GITHUB_USER/$REPO/master/$(echo $REPO | sed 's/-skill$//').skill"
  fi

  SKILL_FILE="$TEMP_DIR/$REPO.skill"

  if curl -sL -o "$SKILL_FILE" "$DOWNLOAD_URL" && [ -s "$SKILL_FILE" ]; then
    # Install via claude CLI if available, otherwise copy to skills dir
    if command -v claude &> /dev/null; then
      claude skill install "$SKILL_FILE" 2>/dev/null && echo "   Installed via claude CLI" || {
        # Fallback: copy to Claude skills directory
        SKILLS_DIR="$HOME/.claude/skills"
        mkdir -p "$SKILLS_DIR/$REPO"
        cp "$SKILL_FILE" "$SKILLS_DIR/$REPO/"
        echo "   Copied to $SKILLS_DIR/$REPO/"
      }
    else
      SKILLS_DIR="$HOME/.claude/skills"
      mkdir -p "$SKILLS_DIR/$REPO"
      cp "$SKILL_FILE" "$SKILLS_DIR/$REPO/"
      echo "   Copied to $SKILLS_DIR/$REPO/"
    fi
    INSTALLED=$((INSTALLED + 1))
  else
    echo "   FAILED to download from $DOWNLOAD_URL"
    FAILED=$((FAILED + 1))
  fi
  echo ""
done

# ---- SETUP NANO BANANA MCP ----
echo ">> Setting up Nano Banana MCP (AI image generation)..."
echo ""
echo "   Nano Banana MCP requires a Gemini API key."
echo "   Get one free at: https://aistudio.google.com/app/apikey"
echo ""
read -p "   Enter your Gemini API key (or press Enter to skip): " GEMINI_KEY

if [ -n "$GEMINI_KEY" ]; then
  # Determine Claude Code config location
  if [ -f "$HOME/.claude/settings.json" ]; then
    CONFIG_FILE="$HOME/.claude/settings.json"
  elif [ -f "$HOME/.claude.json" ]; then
    CONFIG_FILE="$HOME/.claude.json"
  else
    CONFIG_FILE="$HOME/.claude/settings.json"
    mkdir -p "$HOME/.claude"
  fi

  echo ""
  echo "   To complete Nano Banana setup, add this to your Claude Code MCP settings:"
  echo ""
  echo '   {
     "mcpServers": {
       "nano-banana": {
         "command": "npx",
         "args": ["nano-banana-mcp"],
         "env": {
           "GEMINI_API_KEY": "'"$GEMINI_KEY"'"
         }
       }
     }
   }'
  echo ""
  echo "   Or run: claude mcp add nano-banana npx nano-banana-mcp -e GEMINI_API_KEY=$GEMINI_KEY"
  echo ""

  # Try auto-install via claude CLI
  if command -v claude &> /dev/null; then
    claude mcp add nano-banana npx nano-banana-mcp -e "GEMINI_API_KEY=$GEMINI_KEY" 2>/dev/null && {
      echo "   Nano Banana MCP auto-configured!"
    } || {
      echo "   Could not auto-configure. Please add manually using the config above."
    }
  fi
else
  echo "   Skipped Nano Banana MCP setup. You can add it later with:"
  echo "   claude mcp add nano-banana npx nano-banana-mcp -e GEMINI_API_KEY=your-key"
fi

# ---- SUMMARY ----
echo ""
echo "================================================"
echo "  Installation Complete!"
echo "  Skills installed: $INSTALLED"
[ $FAILED -gt 0 ] && echo "  Failed: $FAILED"
echo ""
echo "  Installed skills:"
for REPO in "${SKILL_REPOS[@]}"; do
  echo "    - $REPO"
done
echo ""
echo "  To use: just start Claude Code and describe"
echo "  what you want to build!"
echo "================================================"
echo ""

# Cleanup
rm -rf "$TEMP_DIR"
