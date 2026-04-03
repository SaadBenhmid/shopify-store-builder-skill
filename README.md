# Shopify Store Builder Skill for Claude Code

A Claude Code skill that builds, redesigns, or clones Shopify stores using the StorePipe MCP — from brand identity to live staging theme.

## What It Does

- **Clone mode**: Give it a reference store URL, it scrapes the design and recreates it 1:1 for your brand
- **Redesign mode**: Audits your existing store and builds a new design
- **Build from scratch**: Brand discovery flow, then builds everything

## Features

- HTML-first workflow (preview before converting to Shopify)
- Automated visual verification via Firecrawl
- 17 documented Shopify-specific gotchas and fixes
- Pre-deploy checklist to catch common bugs
- Full theme customizer support (all sections editable)
- Product and collection creation
- Responsive design (desktop, tablet, mobile)

## Requirements

| Requirement | Purpose |
|-------------|---------|
| **Claude Code** | The AI coding environment this skill runs in |
| **StorePipe MCP** | Shopify theme editing, product creation, image uploads |
| **Firecrawl MCP** | Scraping reference sites + visual verification (recommended) |
| **Store password** | Needed if your Shopify store is password-protected |

## Installation

### Option A: Install the .skill file
1. Download `shopify-store-builder.skill` from the [latest release](../../releases/latest)
2. Double-click the file — Claude Code installs it automatically

### Option B: Manual install
1. Copy `SKILL.md` to your Claude Code skills directory

## Usage

Just tell Claude Code what you want:

```
"Clone this store for my brand: https://example-jewelry.com"
"Redesign my Shopify store homepage"
"Build me a luxury jewelry store from scratch"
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
| v1.1.0 | 2026-04-03 | Verification protocol, 17 Shopify gotchas, pre-deploy checklist, HTML-first workflow, CSS fixes |
| v1.0.0 | 2026-04-01 | Initial release |

## License

MIT
