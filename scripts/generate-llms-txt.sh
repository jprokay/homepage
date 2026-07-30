#!/bin/bash

# Generate llms.txt from posts directory
# This script creates an llms.txt file with blog information

POSTS_DIR="site/posts"
LLMS_FILE="site/llms.txt"
DOMAIN="https://jprokay.com"

# Start llms.txt
cat > "$LLMS_FILE" << 'EOF'
# Julian Prokay

> Principal engineer with 15 years of experience architecting systems, building teams, and deploying infrastructure. Writing about AI-assisted development, software engineering, and the systems around both.

I'm Julian Prokay. I currently work on agentic insurance at Counterpart and write about the practical side of building software with agents: where they help, where they make a mess, and how the engineer's job changes when writing the code is no longer the bottleneck.

## Consulting

I help startups and scaleups with engineering hiring and practical AI-assisted development using tools such as Pi and Claude Code. That can mean designing an interview loop, reviewing an agent workflow, training a team, or putting guardrails around agentic development. I am not selling a generic "AI transformation."

Contact: [LinkedIn](https://www.linkedin.com/in/julian-prokay/)

Structured details: [profile.json](https://jprokay.com/api/profile.json)

## Top Posts

- ["Claude Code Alternatives: Uncoupling from Anthropic with Pi Agent"](https://jprokay.com/post/020-uncoupling-from-anthropic): Strategies for model independence and why Gemini 3 Flash is a killer implementation model.
- ["QA is the Killer App for PI & Claude Coding Agents"](https://jprokay.com/post/019-qa-agents-not-coding-agents): Using persona-driven agents to automate end-to-end browser testing.
- ["pi: The Coding Agent For Your Workflow"](https://jprokay.com/post/018-pi-coding-agent): A deep dive into the extensible agent harness that replaced Claude Code for my daily work.
- ["Claude Code Custom Slash Commands: List & Workflow Guide"](https://jprokay.com/post/011-slash-commands): Practical examples and templates for orchestrating dev cycles with custom slash commands.

## All Posts

EOF

# Process each post in reverse order (newest first)
for post in $(ls -r "$POSTS_DIR"/*.md); do
    if [ -f "$post" ]; then
        # Extract filename without path and extension
        filename=$(basename "$post" .md)
        
        # Extract title from frontmatter
        title=$(grep -m1 "^title:" "$post" | sed 's/title: //')
        
        # Extract description from frontmatter (handles multi-line YAML with >)
        description=$(awk '
            /^---$/ { in_fm = !in_fm; next }
            in_fm && /^description:/ {
                val = substr($0, 13)
                gsub(/^[ \t]+|[ \t]+$/, "", val)
                if (val == ">" || val == "|") {
                    while ((getline line) > 0) {
                        if (line ~ /^[^ \t]/ || line ~ /^---$/) break
                        gsub(/^[ \t]+|[ \t]+$/, "", line)
                        if (result != "") result = result " "
                        result = result line
                    }
                    print result
                } else {
                    print val
                }
                exit
            }
        ' "$post")
        
        # Add entry to llms.txt
        echo "- [$title]($DOMAIN/post/$filename): $description" >> "$LLMS_FILE"
    fi
done

# Add remaining sections
cat >> "$LLMS_FILE" << 'EOF'

## Technical Interests

- AI-assisted development workflows
- Model Context Protocol (MCP) and AI tool integration
- Minimalist web architectures
- Developer productivity and automation
- Software engineering best practices

## Contact

- [LinkedIn](https://www.linkedin.com/in/julian-prokay/)
- [GitHub](https://github.com/jprokay)
- [Bandcamp](https://bandcamp.com/jbeard)

## Machine-readable resources

- [Agent overview](https://jprokay.com/agent.md)
- [Profile, work history, links, and consulting](https://jprokay.com/api/profile.json)
- [Post metadata](https://jprokay.com/api/posts.json)
- [API documentation](https://jprokay.com/docs/api.md)
- [OpenAPI description](https://jprokay.com/openapi.json)
- [Agent skill index](https://jprokay.com/.well-known/agent-skills/index.json)

## Optional

- [Homepage](https://jprokay.com/): Personal website and blog
- [Blog Feed](https://jprokay.com/feed): Complete list of all blog posts
EOF

echo "llms.txt generated at $LLMS_FILE"
