---
name: seo-optimize
description: SEO optimization for jprokay.com blog posts. Use after writing or editing a post to optimize title, description, tags, and structure for search. Pulls live Google Search Console data to match real query patterns. Also use when planning what to write next.
---

# SEO Optimize

Optimizes blog posts for search performance using live Google Search Console data and SEO best practices specific to jprokay.com.

## When to Use

- **After writing a post** — optimize title, description, tags before publishing
- **Updating an existing post** — refresh SEO based on current search data
- **Planning content** — find opportunities based on what people are searching for
- **Reviewing performance** — check how posts are performing and what to improve

## Prerequisites

GSC must be configured:
```bash
pic ops config list  # Verify gsc.key_file and gsc.site_url are set
```

## Workflow: Optimize a Post

### Step 1: Gather Search Context

Pull current GSC data to understand what people are actually searching for:

```bash
# What queries are driving traffic now?
pic ops gsc queries --period 3m --limit 100 --json

# What pages perform best?
pic ops gsc pages --period 3m --limit 50 --json

# What's trending up/down?
pic ops gsc compare --period 28d --json
```

### Step 2: Read the Post

Read the post's frontmatter and content:

```bash
# Posts are in site/posts/NNN-slug.md
cat site/posts/<post-file>.md
```

### Step 3: Analyze and Recommend

Compare the post against the [SEO Guidelines](references/seo-guidelines.md) and the live search data. Produce recommendations for:

1. **Title** — Does it match actual search queries? Is it under 60 chars?
2. **Description** — Does it contain target keywords? Is it 120-160 chars?
3. **Tags** — Do they match real search terms from GSC?
4. **Content gaps** — Are there high-impression queries the post should address?
5. **Internal linking** — Should other posts link here, or vice versa?

### Step 4: Apply Changes

Edit the post frontmatter and content as needed. Always explain **why** each change helps, referencing specific GSC data (impressions, position, CTR).

## Workflow: Plan Next Post

### Step 1: Find Opportunities

```bash
# High impressions, low CTR = title/description problem
pic ops gsc queries --period 3m --limit 100 --json | \
  jq '[.queries[] | select(.impressions > 20 and .ctr < 3)] | sort_by(-.impressions)'

# High impressions, poor position = content gap (need a dedicated post)
pic ops gsc queries --period 3m --limit 100 --json | \
  jq '[.queries[] | select(.impressions > 20 and .position > 15)] | sort_by(-.impressions)'

# What's trending up? (new queries appearing)
pic ops gsc compare --period 28d --json | \
  jq '[.results[] | select(.status == "new")] | sort_by(-.impressions)'
```

### Step 2: Cluster Queries

Group related queries into topic clusters. Each cluster is a potential post:

```bash
# Example: find all queries related to a topic
pic ops gsc queries --period 3m --limit 200 --filter "subagent" --json
```

### Step 3: Recommend Topics

For each cluster, provide:
- Suggested title (matching top query patterns)
- Estimated search volume (total impressions in cluster)
- Current coverage (which existing posts partially cover this?)
- Suggested angle (tutorial, comparison, guide, opinion)

## Workflow: Audit Existing Post

### Step 1: Check Indexing

```bash
pic ops gsc inspect "https://jprokay.com/post/<slug>"
```

### Step 2: Check Performance

```bash
# How is this specific page doing?
pic ops gsc pages --filter "<slug>" --period 3m --json

# What queries lead to this page?
# (Use the full GSC query data and cross-reference)
pic ops gsc queries --period 3m --limit 200 --json
```

### Step 3: Compare Periods

```bash
pic ops gsc compare --period 28d --dim page --json
```

## Output Format

When providing recommendations, use this structure:

```markdown
## SEO Analysis: <post-title>

### Current Frontmatter
- Title: ...
- Description: ...
- Tags: ...

### Search Context (from GSC)
- Related queries: <list with impressions, position, CTR>
- Current page performance: <clicks, impressions, position>
- Indexing status: <from inspect>

### Recommendations

#### Title
- Current: "..."
- Suggested: "..."
- Why: Matches query "X" (Y impressions, pos Z) — currently titled differently than how people search

#### Description  
- Current: "..."
- Suggested: "..."
- Why: Missing keyword "X" that has Y impressions

#### Tags
- Current: ...
- Suggested: ...
- Why: Aligned with actual search terms from GSC

#### Content Suggestions
- [ ] Add section about X (query "X" has Y impressions, no coverage)
- [ ] Add internal link to post NNN (related topic, cross-linking helps both)
- [ ] Update outdated section about Y (freshness signal)

### Expected Impact
- Target queries: ...
- Current impressions: ...
- Projected CTR improvement: ...
```

## Reference

See [SEO Guidelines](references/seo-guidelines.md) for the full checklist and jprokay.com-specific patterns.
