# SEO Guidelines for jprokay.com

## Site Architecture

- **Platform:** Caddy server with Go templates, pure HTML/CSS, no JavaScript
- **Posts:** Markdown with YAML frontmatter in `site/posts/NNN-slug.md`
- **URLs:** Clean URLs (`/post/018-pi-coding-agent`), `.md` variants redirect via 301
- **Sitemap:** Auto-generated at `/public/sitemap.xml` and `/sitemap.xml`
- **llms.txt:** Auto-generated for AI agent crawling
- **robots.txt:** Points to sitemap

## Frontmatter Fields

```yaml
---
title: "Exact Title Shown in Search Results"     # Required. Max 60 chars for full display
date: 2026-02-15                                  # Required. ISO date
tags: tag1, tag2, tag3                            # Optional. Comma-separated
description: >                                     # Strongly recommended. 120-160 chars
  A compelling description that appears as the
  search snippet. Include primary keyword naturally.
---
```

### Title Rules

1. **Under 60 characters** — Google truncates after ~60ch
2. **Primary keyword near the front** — "Pi Coding Agent: ..." beats "My Thoughts on Pi Coding Agent"
3. **Match search queries** — Check GSC for how people actually phrase searches
4. **Include the tool/topic name** — "OpenCode Subagents" not "Understanding Subagents"
5. **Avoid clickbait** — This audience (developers) responds to specific, direct titles
6. **Rendered as:** `<title>{{ title }} | jprokay</title>` — the `| jprokay` suffix adds ~10 chars

### Description Rules

1. **120-160 characters** — Too short wastes snippet space, too long gets truncated
2. **Include primary keyword** — Must appear naturally in the first sentence
3. **Action-oriented or promise-oriented** — "Learn how to..." or "A practical guide to..."
4. **Match search intent** — If people search "opencode subagent example", mention "examples" and "configuration"
5. **Rendered as:** `<meta name="description">` and `<meta property="og:description">`

### Tag Rules

1. **Match real search queries** — Use exact phrases from GSC data
2. **Lowercase, human-readable** — `pi-coding-agent`, not `PI_CODING_AGENT`
3. **3-6 tags per post** — Enough to cover topics, not so many they're meaningless
4. **Rendered as:** `<meta property="article:tag">` and visible in post header
5. **Rendered in HTML** but NOT in JSON-LD structured data (future improvement)

### Standard Tag Vocabulary

Use these consistently across posts. Based on actual search query patterns:

| Tag | Use when post covers |
|-----|---------------------|
| `pi-coding-agent` | pi agent, extensions, tools, configuration |
| `opencode` | OpenCode editor/agent |
| `claude-code` | Claude Code CLI/agent |
| `subagents` | Sub-agent patterns in any tool |
| `extensions` | Pi extensions, plugin systems |
| `devenv` | devenv, Nix-based dev environments |
| `developer-tools` | General tooling posts |
| `ai-coding` | AI-assisted development broadly |
| `comparison` | Tool vs tool posts |
| `tutorial` | Step-by-step how-to posts |
| `workflow` | Development process/workflow posts |
| `mobile-dev` | Mobile development, remote work |

## Content Structure

### Headings

- **One H1 per page** — The post title (rendered by the template)
- **Use H2 for major sections** — These become potential featured snippet targets
- **Use H3 for subsections** — Don't skip heading levels
- **Include keywords in headings** — "Configuring OpenCode Subagents" not "Configuration"

### First Paragraph

- **Front-load the value proposition** — What will the reader learn?
- **Include primary keyword naturally** — Within the first 100 words
- **The first 2-3 paragraphs are the preview** on the feed page (see `index.html` template)

### Internal Linking

- **Link to related posts** when mentioning a topic you've covered
- **Use descriptive anchor text** — "see my [guide to pi extensions](/post/018-pi-coding-agent)" not "see [this post](/post/018-pi-coding-agent)"
- **Link from new posts to old** and update old posts to link to new ones

### Content Types That Work (from GSC data)

| Type | Example Query Pattern | What Works |
|------|----------------------|------------|
| **Comparison** | "opencode vs pi", "devenv vs mise" | Direct, opinionated, with code examples |
| **Tutorial/How-to** | "opencode subagent example" | Step-by-step with copy-paste configs |
| **Tool deep-dive** | "pi coding agent extensions" | Practical, from real usage experience |
| **Process/Workflow** | "how i use agents" | Authentic, showing real workflows |

### Content Types That Don't Work (from GSC data)

| Type | Why |
|------|-----|
| **Vague reflections** | "Finally Understanding X" — low CTR, people want specifics |
| **Outdated reference** | Slash commands post — Anthropic's own docs outrank |
| **Generic AI opinion** | "Reformed AI Skeptic" — too broad, too competitive |

## Technical SEO

### Canonical URLs

- Every page must have `<link rel="canonical">` pointing to itself
- Posts use: `https://jprokay.com/post/<slug>` (no `.md`, no trailing slash)
- Homepage: `https://jprokay.com/`
- About: `https://jprokay.com/about`

### Open Graph & Twitter Cards

- Every post has per-page OG tags (handled by `post.html` template)
- `og:type` = `article` for posts, `website` for homepage, `profile` for about
- `article:published_time` set from frontmatter date

### Sitemap

- Auto-generated by `scripts/generate-sitemap.sh` on push to main
- GitHub Action triggers on: `site/posts/*.md`, `site/about.html`, script changes
- Only clean URLs (no `.md` variants)
- `lastmod` from post frontmatter dates

### Page Speed

- No JavaScript — inherently fast
- Lighthouse CI runs on every push (thresholds: perf 0.9, a11y 0.95, SEO 0.95)
- Static assets cached with `max-age=31536000, immutable`
- Fonts preloaded

## Known Search Landscape (Updated 2026-03-15)

### Strong Positions (page 1)

| Topic | Avg Position | Key Queries |
|-------|-------------|-------------|
| Pi coding agent | 8.0 | "pi agent", "opencode vs pi", "pi vs opencode" |
| Subagents | 9.9 | "opencode subagents", "opencode subagent" |
| Devenv | 7.4 | "devenv vs mise", "mise vs devenv" |

### Opportunity Zones (page 2-3, high impressions)

| Topic | Impressions | Position | Issue |
|-------|------------|----------|-------|
| Claude slash commands | 1,213 | 16.4 | Content outdated, can't outrank Anthropic docs |
| Subagent examples | 766 | 12.0 | Title doesn't match search intent |
| Pi-coding-agent branded | 80 | 19.2 | Exact match query, should rank higher |

### Content Gaps (queries with no dedicated post)

| Query Cluster | Total Impressions | Opportunity |
|--------------|-------------------|-------------|
| "pi vs claude code" comparisons | 295+ | Dedicated comparison post |
| "pi extensions" / "pi agent tools" | 50+ | Extension tutorial/guide |
| "opencode subagent example" | 34+ | Practical examples post |

## Checklist: Before Publishing a Post

- [ ] Title under 60 characters, primary keyword near the front
- [ ] Description 120-160 characters, includes primary keyword
- [ ] Tags use standard vocabulary, match real search queries
- [ ] First paragraph front-loads value, includes primary keyword
- [ ] H2/H3 headings include relevant keywords
- [ ] Internal links to 1-2 related posts
- [ ] Frontmatter date is set correctly
- [ ] Run `docker compose up` and verify post renders correctly
- [ ] Sitemap will auto-update on push (verify Action runs)

## Checklist: Post-Publish SEO Check (1-2 weeks later)

- [ ] `pic ops gsc inspect "https://jprokay.com/post/<slug>"` — verify indexed
- [ ] `pic ops gsc pages --filter "<slug>" --period 7d` — check initial performance
- [ ] `pic ops gsc queries --period 7d --limit 50` — see if new queries appear
- [ ] Revise title/description if CTR is below 2% with >50 impressions
