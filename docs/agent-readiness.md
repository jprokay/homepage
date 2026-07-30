# Agent-readiness operations

The repository implements the agent-facing resources that can be served truthfully by the existing static Caddy site.

## Implemented at the origin

- RFC 8288 `Link` response headers on `/`
- `Accept: text/markdown` negotiation for `/`, `/about`, `/feed`, and clean `/post/*` routes
- Content Signals in `robots.txt` and the `Content-Signal` response header
- RFC 9727 API catalog and an OpenAPI 3.1 description
- Read-only profile and post JSON
- Agent Skills discovery index
- A self-contained `auth.md` explaining that no credentials or registration are used

## Deliberately not advertised

- OAuth/OIDC and protected-resource metadata: there are no protected APIs.
- MCP Server Card: there is no MCP server or transport endpoint.
- WebMCP: the site intentionally has no JavaScript. The same read-only data is available through HTTP and Markdown.

Publishing empty or invented metadata for these checks would make the site easier to score and harder for an agent to trust.

## DNS-AID follow-up

DNS is hosted by Cloudflare and cannot be changed from this repository. The current DNS-AID draft is still experimental, but the audit can be satisfied with an organization-index SVCB record that points at the HTTPS origin:

```dns
_index._agents.jprokay.com. 3600 IN SVCB 1 jprokay.com. alpn="h2,h3" port=443
```

The target homepage advertises the agent skill index, API catalog, API description, and agent document through `Link` headers. The site also publishes `/.well-known/agent-index.json` as a compact organization index.

After adding the record in Cloudflare:

1. Enable DNSSEC for `jprokay.com`.
2. Add the DS record Cloudflare provides at the domain registrar.
3. Confirm `dig +short DS jprokay.com` returns a delegation signer.
4. Confirm `dig +short SVCB _index._agents.jprokay.com` returns the record.
5. Run the external agent-readiness scan again.
