require "yaml"
require "date"

root = File.expand_path("..", __dir__)
entries = YAML.safe_load_file(File.join(root, "_data", "cdns.yml"), permitted_classes: [Date])
base_url = "https://cdn.itisuniqueofficial.com"
errors = []
seen = {}

entries.each do |entry|
  slug = entry.fetch("slug")
  version = entry.fetch("version").to_s
  key = "#{slug}:#{version}"
  errors << "Duplicate slug/version: #{key}" if seen[key]
  seen[key] = true

  files = Array(entry.fetch("files")).map { |file| file.fetch("path") }
  errors << "#{entry.fetch("name")}: local_url must use #{base_url}" unless entry.fetch("local_url").start_with?(base_url)
  errors << "#{entry.fetch("name")}: local_url must point to a listed file" unless files.any? { |path| base_url + path == entry.fetch("local_url") }

  files.each do |path|
    disk_path = File.join(root, path.sub(%r{^/}, ""))
    errors << "#{entry.fetch("name")}: missing #{path}" unless File.file?(disk_path)
  end
end

if errors.any?
  warn errors.join("\n")
  exit 1
end

puts "Local CDN mapping valid: #{entries.size} entries checked."
