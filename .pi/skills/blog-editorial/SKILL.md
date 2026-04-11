---
name: blog-editorial
description: Curate "Top Posts" for llms.txt and site homepage based on GSC performance and strategic importance. Use this after a monthly performance review or when you want to freshen up your site's top-of-funnel content.
---

# Blog Editorial

Helps you make editorial decisions about which blog posts to promote as "Top Posts" or "Featured" by combining live Google Search Console (GSC) data with your strategic goals.

## When to Use

- **Monthly Review** — see what's trending and what's falling off
- **New Big Post** — when you've written something major and want to pin it
- **Auditing `llms.txt`** — freshening up the "Top Posts" section
- **Identifying "Ghost" Content** — finding posts that rank but don't get clicks (high impressions, low CTR)

## Workflow: Curate Top Posts

### Step 1: Pull Performance Data

```bash
# What is driving the most traffic lately?
pic ops gsc pages --period 28d --limit 10 --json

# What is trending up or down?
pic ops gsc compare --period 28d --dim page --json
```

### Step 2: Compare to Current "Top Posts"

Read your current editorial intent from the site scripts:

```bash
cat scripts/generate-llms-txt.sh
```

### Step 3: Analyze and Propose

Evaluate the data against the current pinned posts. Recommend changes based on:
1.  **The Winners:** Keep posts with >2% CTR and high impressions.
2.  **The Freshness:** Recommend pinning new posts (like the latest 2) to help them gain initial authority.
3.  **The Strategy:** Pin posts that link to your other services or "hub" posts.
4.  **The Fixes:** Identify posts with high impressions but low CTR—these are "Ghost" opportunities that need better titles or Descriptions (use `seo-optimize` skill to fix).

### Step 4: Apply Editorial Changes

The editorial changes are applied by updating the "Start llms.txt" heredoc in `scripts/generate-llms-txt.sh`.

```markdown
Update `scripts/generate-llms-txt.sh`:
- Title: ...
- URL: ...
- Summary: ...
```

## Reference: "Hub" Post Strategy

Pinnig "Hub" posts (posts with many internal links to your other content) is more valuable than pinning "leaf" posts. Hub posts act as an entry point for both humans and AI agents.

### Current Hubs of Interest:
- `018-pi-coding-agent`: Points to 019 and 020.
- `011-slash-commands`: Points to foundational workflow setups.
