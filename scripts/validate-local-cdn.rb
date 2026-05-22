require "date"
require "set"
require "yaml"

root = File.expand_path("..", __dir__)
base_url = "https://cdn.itisuniqueofficial.com"
data_dir = File.join(root, "_data")

entries = YAML.safe_load_file(File.join(data_dir, "cdns.yml"), permitted_classes: [Date])
categories = YAML.safe_load_file(File.join(data_dir, "categories.yml"))
versions = YAML.safe_load_file(File.join(data_dir, "versions.yml")) || {}

category_slugs = categories.map { |category| category.fetch("slug") }.to_set
valid_statuses = Set["active", "deprecated", "experimental"]
valid_types = Set["css", "js", "font", "utility", "ui", "analytics"]
valid_file_types = Set["css", "js", "font"]
required_fields = %w[name slug category type version status description local_base local_url original_source license icon tags files usage fallback_note]
required_pages = %w[index.html search.html status.html robots.txt sitemap.xml README.md CDN-MAPPING.md]
errors = []
seen = {}

def blank?(value)
  value.nil? || (value.respond_to?(:empty?) && value.empty?)
end

required_pages.each do |path|
  errors << "Missing required project file: #{path}" unless File.file?(File.join(root, path))
end

entries.each do |entry|
  name = entry["name"] || "Unnamed entry"
  required_fields.each do |field|
    errors << "#{name}: missing required field #{field}" if blank?(entry[field])
  end

  slug = entry.fetch("slug", "").to_s
  version = entry.fetch("version", "").to_s
  category = entry.fetch("category", "").to_s
  type = entry.fetch("type", "").to_s
  status = entry.fetch("status", "").to_s
  local_base = entry.fetch("local_base", "").to_s
  local_url = entry.fetch("local_url", "").to_s
  files = Array(entry["files"])
  usage = entry["usage"] || {}

  key = "#{slug}:#{version}"
  errors << "Duplicate slug/version: #{key}" if seen[key]
  seen[key] = true

  errors << "#{name}: invalid category #{category}" unless category_slugs.include?(category)
  errors << "#{name}: invalid type #{type}" unless valid_types.include?(type)
  errors << "#{name}: invalid status #{status}" unless valid_statuses.include?(status)
  errors << "#{name}: local_base must start with /cdn/#{slug}/#{version}/" unless local_base.start_with?("/cdn/#{slug}/#{version}/")
  errors << "#{name}: local_url must start with #{base_url}/cdn/#{slug}/#{version}/" unless local_url.start_with?("#{base_url}/cdn/#{slug}/#{version}/")
  errors << "#{name}: versions.yml is missing #{slug} #{version}" unless Array(versions[slug]).map(&:to_s).include?(version)
  errors << "#{name}: tags must be a non-empty array" unless entry["tags"].is_a?(Array) && entry["tags"].any?
  errors << "#{name}: usage.html is required" if blank?(usage["html"])

  file_paths = files.map { |file| file.is_a?(Hash) ? file["path"] : nil }.compact
  errors << "#{name}: local_url must point to a listed local file" unless file_paths.any? { |path| base_url + path == local_url }

  files.each do |file|
    unless file.is_a?(Hash)
      errors << "#{name}: each file entry must be an object with path/type/size"
      next
    end

    path = file["path"].to_s
    file_type = file["type"].to_s
    errors << "#{name}: file path must start with #{local_base}: #{path}" unless path.start_with?(local_base)
    errors << "#{name}: invalid file type #{file_type} for #{path}" unless valid_file_types.include?(file_type)
    errors << "#{name}: file #{path} must include size" if blank?(file["size"])

    disk_path = File.join(root, path.sub(%r{^/}, ""))
    errors << "#{name}: missing local file #{path}" unless File.file?(disk_path)
  end

  usage.each do |usage_type, snippet|
    next if blank?(snippet)

    errors << "#{name}: usage.#{usage_type} must not reference third-party CDN URLs" if snippet.match?(%r{https?://(?!cdn\.itisuniqueofficial\.com)})
    errors << "#{name}: usage.#{usage_type} must reference #{base_url}" unless snippet.include?(base_url)
  end

  errors << "#{name}: deprecated entries must include a fallback note" if status == "deprecated" && blank?(entry["fallback_note"])
end

if errors.any?
  warn errors.sort.join("\n")
  exit 1
end

puts "Local CDN validation passed: #{entries.size} entries, #{category_slugs.size} categories."
