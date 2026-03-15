---
title: "The Killer Agentic Use Case Isn't Coding — It's QA"
date: 2026-03-03
tags: ai, tooling, qa, agents, cmux, pi, developer experience
description: >
  Everyone's building agents that write code in parallel. But parallel coding
  hits coordination overhead fast. QA is the embarrassingly parallel problem
  nobody's talking about — and a persona-driven agent just found bugs my
  real HVAC tester missed.
---

## Working Title
"The Killer Agentic Use Case Isn't Coding — It's QA"
Alt: "My AI HVAC Contractor Found Bugs My Real One Missed"

## Hook (1-2 paragraphs)
Open with the Amdahl's Law tension: everyone's racing to parallelize coding with agents — fleet of coders, each on a different file, merge at the end. Sounds great, works poorly. Agents step on each other's files, make contradictory design decisions, create merge conflicts. Classic Brooks's Law wearing a new hat.

Then the turn: I accidentally stumbled into the use case that actually IS embarrassingly parallel — QA. Spun up an AI agent with the persona of Mike Henderson, a mid-size HVAC contractor evaluating my construction takeoff app. Twelve minutes later I had a field evaluation report that found bugs my actual HVAC tester friend Benny had missed. No contention, no coordination, purely additive perspectives.

## Key Beats

1. **The parallel coding skepticism.** I've been building agent orchestration tools (cmux + pic fleets) and the obvious use case is "throw 4 agents at the codebase." But every time I try it, coordination overhead eats the gains. Agents conflict. The merge is painful. Amdahl's Law doesn't care that your workers are LLMs.

2. **The insight: review has zero contention.** QA agents don't write to the same files. They don't need to merge. A contractor persona and an error-hunter can test the same running app simultaneously and their outputs are purely additive. Different lenses, no conflicts.

3. **Building the persona.** Wrote a role file for "Mike Henderson" — mechanical estimator, 3-5 commercial jobs a week, uses Bluebeam and On-Screen Takeoff. Gave him specific concerns: can I calibrate scale? Are my keyboard shortcuts there? Can I name my projects? The role file is 80 lines of markdown. That's it.

4. **The plumbing: cmux + pi.** Each QA agent gets its own cmux workspace with a terminal and a browser side-by-side. The agent calls `cmux_browser` tools to navigate, snapshot, fill forms, click buttons. Had to solve shadow DOM — Lit web components are invisible to the native accessibility tree, so built a recursive shadow DOM walker that produces a snapshot the LLM can actually read. Honest about the debugging: workspace refs had an `OK ` prefix bug that kept renaming MY terminal instead of the agent's. Shell quoting mangled apostrophes in "You've used Bluebeam for years." Three deploys before it worked.

5. **The result.** Mike registered an account, navigated to upload, created a project, explored the takeoff editor, tried the assembly system, checked the automation rules, and attempted the Excel export. His 12-minute report found: invite code registration dead-end, settings page 404, debug panel visible in production, assembly dialog not resetting, "Skip for now" routing to wrong URL, no project rename anywhere. Five P1 blockers, six P2 issues, four P3 feature requests.

6. **What my real tester missed.** Benny — who actually works in HVAC — caught some of the same things (project renaming). But he skipped the invite code problem (he already had one), didn't notice the debug panel (he's used to dev tools), and never tried the settings link. He can't be a first-time user of a tool he's been testing for weeks.

7. **From report to backlog.** Fed the findings into pic to create an epic with 15 tasks, each with acceptance criteria. Some I already had on my list. Others (copy/duplicate assembly, per-page measurement totals, explaining "AI-powered processing") were genuinely new. Total time from deploy to prioritized backlog: about 20 minutes.

## The Money Quote
"The bones are right. The people who built this understand HVAC estimating. The elbow automation is genuinely clever. But it's not ready to replace Bluebeam for production work." — direct from the agent's report, written in the voice of a contractor talking to his boss. It's the kind of honest, domain-specific feedback that's almost impossible to get from your engineering team.

## Closing Angle
The framing isn't "AI replaces QA." It's: you literally cannot be a beginner at your own product. Your testers develop the same blind spots you have. Persona-driven QA agents give you a perspective that doesn't exist on your team — a first-time user who actually knows the domain. And unlike parallel coding, you can run five of these simultaneously with zero coordination cost. The embarrassingly parallel problem in software isn't writing code. It's looking at it from enough angles.

## Artifacts to Include
- The qa-contractor role file (80 lines of persona + instructions)
- Screenshot of cmux showing the agent's workspace: terminal on left, browser on right with the registration form
- The sidebar showing fleet status (the "qa-contractor #17" screenshot)
- A trimmed version of Mike's report (the "Would You Switch?" section is gold)
- The epic summary: 15 tasks, 5 P1 / 6 P2 / 4 P3
- Maybe the shadow DOM snapshot output (showing what the agent "sees")
