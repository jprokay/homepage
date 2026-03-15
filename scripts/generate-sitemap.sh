#!/bin/bash

# Generate sitemap.xml from posts directory
# Outputs clean URLs only (no .md variants — those redirect via Caddy)

POSTS_DIR="site/posts"
SITEMAP="site/public/sitemap.xml"
DOMAIN="https://jprokay.com"
TODAY=$(date +%Y-%m-%d)

# Find the most recent post date for the homepage lastmod
LATEST_POST_DATE=""
for post in "$POSTS_DIR"/*.md; do
    if [ -f "$post" ]; then
        date=$(grep -m1 "^date:" "$post" | sed 's/date: //')
        if [ -z "$LATEST_POST_DATE" ] || [[ "$date" > "$LATEST_POST_DATE" ]]; then
            LATEST_POST_DATE="$date"
        fi
    fi
done

# Start sitemap
cat > "$SITEMAP" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>${DOMAIN}/</loc>
    <lastmod>${LATEST_POST_DATE}</lastmod>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
  </url>
  <url>
    <loc>${DOMAIN}/about</loc>
    <lastmod>${TODAY}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>${DOMAIN}/feed</loc>
    <lastmod>${LATEST_POST_DATE}</lastmod>
    <changefreq>weekly</changefreq>
    <priority>0.7</priority>
  </url>
EOF

# Process each post — clean URLs only
for post in "$POSTS_DIR"/*.md; do
    if [ -f "$post" ]; then
        filename=$(basename "$post" .md)
        date=$(grep -m1 "^date:" "$post" | sed 's/date: //')

        cat >> "$SITEMAP" << EOF
  <url>
    <loc>${DOMAIN}/post/${filename}</loc>
    <lastmod>${date}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.7</priority>
  </url>
EOF
    fi
done

# Close sitemap
echo "</urlset>" >> "$SITEMAP"

# Also copy to root so /sitemap.xml and /public/sitemap.xml serve the same content
cp "$SITEMAP" "site/sitemap.xml"

echo "Sitemap generated at $SITEMAP with $(grep -c '<loc>' "$SITEMAP") URLs"
