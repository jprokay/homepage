# jprokay.com Homepage
Dead simple HTML website

## Agent-facing resources

The site publishes a public, read-only profile API and Markdown representations without adding a JavaScript application:

- `/agent.md` — agent-readable homepage and consulting information
- `/api/profile.json` — profile, work history, links, and consulting
- `/api/posts.json` — post metadata
- `/.well-known/api-catalog` — RFC 9727 API catalog
- `/.well-known/agent-skills/index.json` — Agent Skills discovery
- `/openapi.json` — OpenAPI 3.1 description

Requests to `/`, `/about`, `/feed`, and clean `/post/*` routes with `Accept: text/markdown` receive Markdown. See `docs/agent-readiness.md` for the external DNS-AID follow-up and the discovery features that are deliberately not advertised.

## Structured data

Posts emit Schema.org `BlogPosting` JSON-LD, and `/about` emits a `ProfilePage` with a stable `Person` identifier.

Post frontmatter follows `site/schemas/blog-post.schema.json`, also served at `/schemas/blog-post.schema.json`. Add `updated` only after a meaningful human edit. `image` and `image_alt` are optional, but must be provided together and should describe an image that represents the article.

With the site running locally:

```bash
ruby scripts/validate-post-metadata.rb
BASE_URL=http://127.0.0.1:2019 scripts/validate-structured-data.sh
```

The same metadata and rendered-output checks run in GitHub Actions.
