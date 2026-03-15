---
title: "Teaching My Agent to Do SEO"
date: 2026-03-15
tags: pi-coding-agent, extensions, developer-tools, workflow, ai-coding
description: >
  I wanted to check my Google Search Console. Instead of opening a browser,
  I built a CLI integration and a pi skill that does it for me — and now
  my agent gives me better SEO advice than I'd give myself.
---

## Working Title
Teaching My Agent to Do SEO
(alt: "My Coding Agent Gives Better SEO Advice Than I Do")

## Hook (1-2 paragraphs)

I wanted to check how my blog was doing in Google Search. The normal move: open
Search Console, click around, squint at graphs, forget what I learned. Instead, I
asked my coding agent if it could just look at the data for me. It couldn't — yet.
Forty minutes later, it could.

This is the story of building a Google Search Console integration into my `pic` CLI,
what the data actually told me about my site, and how I turned the whole workflow into
a reusable skill so my agent can optimize every post I write going forward.

## Key Beats

1. **The lazy impulse that started it all** — I asked my agent to look at my GSC. It
   couldn't. I asked whether browser automation or the API would be better. API won
   because: one-time setup, structured data, scriptable, fits the existing `pic ops`
   pattern I already have for Sentry/Railway/Cloudflare.

2. **Building the integration in one session** — Service account auth with JWT signing,
   six CLI commands (`triage`, `queries`, `pages`, `compare`, `sitemaps`, `inspect`),
   pi extension tools so the LLM can call them, a `/gsc` slash command. Follows the
   exact same pattern as every other ops integration. The boring infrastructure pays off
   — adding a new service is mostly copy-paste-adapt.

3. **What the data actually said** — This is the meat. My pi-coding-agent post drives
   79% of all clicks. "opencode subagents" has 5,376 impressions but only 1% CTR because
   the title ("Finally Understanding Subagents") doesn't match what people are searching for.
   My slash commands post has 1,213 impressions and zero clicks. The data is brutally honest
   in ways that "checking your analytics" never is.

4. **The embarrassing stuff the agent found** — Sitemap was missing my 6 newest posts.
   No robots.txt. The about page had the wrong canonical URL. My sitemap listed every
   post twice (with and without `.md`). These are basic mistakes I'd been living with for
   months. The agent spotted them in seconds because it could cross-reference GSC data
   with the actual source files.

5. **Turning it into a skill** — The one-shot analysis was useful, but the real value is
   making it repeatable. I created an `seo-optimize` skill that lives in the project. Now
   when I finish writing a post, the agent pulls live GSC data, compares my title against
   actual search queries, checks my tags against real traffic patterns, and tells me what
   to fix — with specific numbers.

## The Money Quote

`pic ops gsc triage` output showing the "+238% clicks" and the top queries. The moment
where the agent points out that "opencode subagents" has 5,376 impressions at 1% CTR and
says: "Renaming this post from 'Finally Understanding Subagents' to something matching
the actual search query could mean +107 clicks per quarter." That's the kind of specific,
data-backed advice that makes you go "oh, I should actually do that."

## Closing Angle

The pattern here isn't really about SEO. It's about the compounding value of building tools
that build tools. The ops framework I built months ago for Sentry made the GSC integration
trivial. The GSC integration made the SEO skill possible. The skill makes every future post
better. Each layer is simple — the compound effect is not. This is what I mean when I say
pi lets you build your workflow instead of adapting to someone else's.

## Artifacts to Include

- The `pic ops gsc triage` output (the actual numbers — 115 clicks, +238%, top queries)
- Before/after of the sitemap (42 duplicate URLs → 21 clean URLs)
- The skill's output format — showing the structured recommendation for a post
- Maybe a screenshot of `/gsc` slash command in the TUI
- The `pic ops gsc inspect` output showing a page's indexing status
