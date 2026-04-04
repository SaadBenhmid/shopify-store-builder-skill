# Shopify Store Builder Skill for Claude Code

A Claude Code skill that builds, redesigns, or clones Shopify stores using the StorePipe MCP — from brand identity to live staging theme.

## One-Line Install

**macOS / Linux:**
```bash
curl -sL https://raw.githubusercontent.com/SaadBenhmid/shopify-store-builder-skill/master/install.sh | bash
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/SaadBenhmid/shopify-store-builder-skill/master/install.bat -OutFile $env:TEMP\install.bat; & $env:TEMP\install.bat
```

This installs the skill + optionally sets up Nano Banana MCP for AI image generation.

## What It Does

- **Clone mode**: Give it a reference store URL, it scrapes the design and recreates it 1:1 for your brand
- **Redesign mode**: Audits your existing store and builds a new design
- **Build from scratch**: Brand discovery flow, then builds everything

## Features

- HTML-first workflow (preview before converting to Shopify)
- Automated visual verification via Firecrawl
- AI image generation via Nano Banana MCP (Gemini 2.5 Flash)
- 17 documented Shopify-specific gotchas and fixes
- Pre-deploy checklist to catch common bugs
- Full theme customizer support (all sections editable)
- Product and collection creation
- Responsive design (desktop, tablet, mobile)

## Requirements

| Requirement | Required? | Purpose |
|-------------|-----------|---------|
| **Claude Code** | Yes | The AI coding environment this skill runs in |
| **StorePipe MCP** | Yes | Shopify theme editing, product creation, image uploads |
| **Firecrawl MCP** | Recommended | Scraping reference sites + visual verification |
| **Nano Banana MCP** | Optional | AI image generation for product photos and hero images |
| **Store password** | If protected | Needed if your Shopify store is password-protected |

## Installation (Manual)

### Option A: Download the .skill file
1. Download `shopify-store-builder.skill` from the [latest release](../../releases/latest)
2. Double-click the file — Claude Code installs it automatically

### Option B: Copy SKILL.md
1. Copy `SKILL.md` to your Claude Code skills directory

### Option C: Add Nano Banana MCP separately
```bash
claude mcp add nano-banana npx nano-banana-mcp -e GEMINI_API_KEY=your-key-here
```
Get a free Gemini API key at: https://aistudio.google.com/app/apikey

## Usage

Just tell Claude Code what you want:

```
"Clone this store for my brand: https://example-jewelry.com"
"Redesign my Shopify store homepage"
"Build me a luxury jewelry store from scratch"
"Generate product images for my jewelry collection"
```

The skill will guide you through the process step by step.

## How It Works

```
1. Scrape reference site (clone mode) or brand discovery (new build)
2. Build HTML mockup → you preview and approve
3. Convert to Shopify Liquid sections
4. Deploy to staging theme (never publishes automatically)
5. Verify via Firecrawl (if available)
6. Fix issues → re-verify → done
```

## Staying Updated

This skill does NOT auto-update. To get new versions:

1. **Watch this repo** (click Watch > Releases only) to get notified
2. Download the new `.skill` file from Releases
3. Double-click to install (replaces the old version)

## Version History

| Version | Date | Changes |
|---------|------|---------|
| v1.2.0 | 2026-04-04 | Added Nano Banana MCP for AI image generation, one-line installer |
| v1.1.0 | 2026-04-03 | Verification protocol, 17 Shopify gotchas, pre-deploy checklist, HTML-first workflow |
| v1.0.0 | 2026-04-01 | Initial release |

## Related Projects

- [Nano Banana MCP](https://github.com/ConechoAI/Nano-Banana-MCP) — AI image generation via Google Gemini
- [StorePipe](https://storepipe.io) — Shopify theme editing MCP
- [Firecrawl](https://firecrawl.dev) — Web scraping and browser interaction

## License

MIT
