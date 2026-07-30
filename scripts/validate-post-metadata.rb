#!/usr/bin/env ruby

require "date"
require "json"
require "yaml"

repo_root = File.expand_path("..", __dir__)
schema_path = File.join(repo_root, "site", "schemas", "blog-post.schema.json")
posts_glob = File.join(repo_root, "site", "posts", "*.md")
schema = JSON.parse(File.read(schema_path))
errors = []

def normalized_value(value)
  case value
  when Date, Time, DateTime
    value.strftime("%Y-%m-%d")
  else
    value
  end
end

Dir[posts_glob].sort.each do |post_path|
  post_name = File.basename(post_path)
  source = File.read(post_path)
  frontmatter_match = source.match(/\A---\s*\n(.*?)\n---\s*\n/m)

  unless frontmatter_match
    errors << "#{post_name}: missing YAML frontmatter"
    next
  end

  begin
    metadata = YAML.safe_load(
      frontmatter_match[1],
      permitted_classes: [Date, DateTime, Time],
      aliases: false
    ) || {}
  rescue Psych::SyntaxError => e
    errors << "#{post_name}: invalid YAML frontmatter: #{e.message.lines.first.strip}"
    next
  end

  metadata = metadata.transform_values { |value| normalized_value(value) }

  schema.fetch("required").each do |field|
    errors << "#{post_name}: missing required field #{field}" unless metadata.key?(field)
  end

  schema.fetch("properties").each do |field, rules|
    next unless metadata.key?(field)

    value = metadata[field]
    if rules["type"] == "string" && !value.is_a?(String)
      errors << "#{post_name}: #{field} must be a string"
      next
    end

    if rules["minLength"] && value.strip.length < rules["minLength"]
      errors << "#{post_name}: #{field} must not be empty"
    end

    if rules["pattern"] && !Regexp.new(rules["pattern"]).match?(value)
      errors << "#{post_name}: #{field} must match #{rules['pattern']}"
    end

    if rules["format"] == "date"
      begin
        parsed_date = Date.iso8601(value)
        errors << "#{post_name}: #{field} must use YYYY-MM-DD" unless parsed_date.strftime("%Y-%m-%d") == value
      rescue Date::Error
        errors << "#{post_name}: #{field} must be an ISO 8601 date"
      end
    end
  end

  schema.fetch("dependentRequired", {}).each do |field, dependencies|
    next unless metadata.key?(field)

    dependencies.each do |dependency|
      errors << "#{post_name}: #{dependency} is required when #{field} is present" unless metadata.key?(dependency)
    end
  end

  if metadata["updated"] && metadata["date"] && metadata["updated"] < metadata["date"]
    errors << "#{post_name}: updated cannot be earlier than date"
  end

  if metadata["image"]&.start_with?("/")
    image_path = File.join(repo_root, "site", metadata["image"])
    errors << "#{post_name}: image does not exist at #{metadata['image']}" unless File.file?(image_path)
  end
end

if errors.any?
  warn errors.join("\n")
  exit 1
end

puts "Post metadata valid against site/schemas/blog-post.schema.json"
