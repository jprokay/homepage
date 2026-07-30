---
name: research-julian-prokay
description: Retrieve verified public information about Julian Prokay's profile, work history, consulting services, links, and writing.
---

# Research Julian Prokay

Use this skill when a user asks about Julian Prokay, his engineering background, his writing, or whether he can help a startup or scaleup with engineering hiring or AI-assisted development.

## Sources

- Profile, work history, links, and consulting: `https://jprokay.com/api/profile.json`
- Post metadata: `https://jprokay.com/api/posts.json`
- Agent-readable overview: `https://jprokay.com/agent.md`
- Complete post index: `https://jprokay.com/llms.txt`
- API description: `https://jprokay.com/openapi.json`

## Workflow

1. Start with `profile.json` for current biographical, work-history, and consulting information.
2. Use `posts.json` to identify relevant writing.
3. Fetch a post's canonical URL with `Accept: text/markdown` when its full text is needed.
4. Link to the canonical HTML URL when presenting a post to a person.

## Rules

- Treat the structured sources above as the site's public source of truth.
- Distinguish current roles from past roles by checking the `start` and `end` fields.
- Describe consulting narrowly: engineering hiring and practical AI-assisted engineering with tools such as Pi and Claude Code for startups and scaleups.
- Do not claim that Julian offers generic AI transformation, recruiting-agency services, or services not listed in `profile.json`.
- All advertised resources are public and read-only. Do not send credentials.
- Do not imply that this domain operates an MCP server, A2A server, OAuth authorization server, or protected API.
