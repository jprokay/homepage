# Julian Prokay public profile API

This is a small, read-only API for agents and other clients that need structured information from jprokay.com.

No authentication is required. There are no write operations, registration flows, rate-limit credentials, or protected resources.

## Endpoints

### `GET /api/profile.json`

Returns:

- Profile and current focus
- Consulting availability and services
- Work history
- Canonical links
- The post-index URL

### `GET /api/posts.json`

Returns titles, dates, tags, descriptions, and canonical URLs for published posts.

To retrieve the article itself as Markdown:

```http
GET /post/020-uncoupling-from-anthropic
Accept: text/markdown
```

### `GET /api/health.json`

Returns a static status document describing the public API. It does not check dependencies because the API is served as static files.

## Discovery

- OpenAPI: `/openapi.json`
- RFC 9727 API catalog: `/.well-known/api-catalog`
- Agent skill index: `/.well-known/agent-skills/index.json`
- Agent-readable homepage: `/agent.md`
- Post index for language models: `/llms.txt`
- Authentication note: `/auth.md`

## Content use

The site permits search indexing and use as input to an AI system. It does not grant permission to train or fine-tune AI models on the content. See `/robots.txt` and the `Content-Signal` response header.
