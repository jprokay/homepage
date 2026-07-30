#!/bin/sh

set -eu

BASE_URL="${BASE_URL:-http://127.0.0.1:2019}"
REPO_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
VALIDATOR_TMP_DIR=$(mktemp -d)
trap 'rm -rf "$VALIDATOR_TMP_DIR"' EXIT

ruby "$REPO_ROOT/scripts/validate-post-metadata.rb"

extract_json_ld() {
  document_id=$1
  ruby -e '
    document_id = ARGV.fetch(0)
    html = STDIN.read
    pattern = %r{<script[^>]*id="#{Regexp.escape(document_id)}"[^>]*>(.*?)</script>}m
    match = html.match(pattern)
    exit 1 unless match
    print match[1]
  ' "$document_id"
}

post_count=0
for post_file in "$REPO_ROOT"/site/posts/*.md; do
  post_slug=$(basename "$post_file" .md)
  json_file="$VALIDATOR_TMP_DIR/$post_slug.json"

  if ! curl --fail --silent --show-error "$BASE_URL/post/$post_slug" |
    extract_json_ld post-structured-data >"$json_file"; then
    printf '%s\n' "$post_slug: post structured data not found" >&2
    exit 1
  fi

  jq -e '
    .["@context"] == "https://schema.org" and
    .["@type"] == "BlogPosting" and
    (.headline | type == "string" and length > 0) and
    (.description | type == "string" and length > 0) and
    (.datePublished | test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$")) and
    (.author["@type"] == "Person") and
    (.author.name == "Julian Prokay") and
    (.author.url == "https://jprokay.com/about") and
    (.mainEntityOfPage["@id"] == .url)
  ' "$json_file" >/dev/null

  if grep -q '^updated:' "$post_file"; then
    jq -e '.dateModified | test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$")' "$json_file" >/dev/null
  else
    jq -e 'has("dateModified") | not' "$json_file" >/dev/null
  fi

  if grep -q '^image:' "$post_file"; then
    jq -e '
      .image["@type"] == "ImageObject" and
      (.image.url | startswith("https://")) and
      (.image.caption | type == "string" and length > 0)
    ' "$json_file" >/dev/null
  else
    jq -e 'has("image") | not' "$json_file" >/dev/null
  fi

  post_count=$((post_count + 1))
done

profile_json="$VALIDATOR_TMP_DIR/profile.json"
curl --fail --silent --show-error "$BASE_URL/about" |
  extract_json_ld profile-structured-data >"$profile_json"

jq -e '
  .["@context"] == "https://schema.org" and
  .["@type"] == "ProfilePage" and
  (.mainEntity["@type"] == "Person") and
  (.mainEntity["@id"] == "https://jprokay.com/about#person") and
  (.mainEntity.name == "Julian Prokay") and
  (.mainEntity.sameAs | length >= 2)
' "$profile_json" >/dev/null

printf 'Structured data valid for %s posts and the profile page\n' "$post_count"
