# Summarizes an api-models-aws update as Markdown, for the release
# notes that scripts/refresh_models.sh writes.
#
#   crystal run scripts/model_changes.cr -- CHANGES OLD_DIR NEW_DIR DIFF_DIR
#
# CHANGES is `git diff --name-status` output for the model files; OLD_DIR
# holds the previous version of every modified or deleted file (same
# relative paths); NEW_DIR is the updated api-models-aws checkout;
# DIFF_DIR holds one `smithy diff --format csv` report per modified file,
# named after the file. A service without a usable report is listed as
# unchecked.
require "csv"
require "json"

# Only changes to the generated Crystal API count: code written against
# the previous version may stop compiling or start failing validation.
# Not counted:
#   * member and enum value order (members are passed by keyword, enum
#     values matched by name);
#   * traits that only shape the wire, which the regenerated client
#     follows (HTTP bindings, XML/JSON names, timestamp formats, the
#     input/output markers);
#   * length / range / pattern constraints, which AWS enforces on its
#     side whichever SDK version the caller uses.
IGNORED_FINDINGS = {"ChangedMemberOrder", "ChangedEnumTrait.OrderChanged", "ChangedLengthTrait", "ChangedRangeTrait", "ChangedPatternTrait"}
WIRE_TRAITS      = %w[http httpLabel httpQuery httpQueryParams httpHeader httpPrefixHeaders httpPayload httpResponseCode
  jsonName xmlName xmlAttribute xmlFlattened xmlNamespace timestampFormat hostLabel endpoint input output].map { |t| "smithy.api##{t}" }.to_set
SHOWN_PER_SERVICE = 10

changes_file, old_dir, new_dir, diff_dir = ARGV

def service_of(path : String) : String
  path.split('/')[1]
end

def operations(shapes : Hash(String, JSON::Any)) : Set(String)
  shapes.select { |_, shape| shape["type"]? == "operation" }.keys.map(&.split('#').last).to_set
end

# `TraitBreakingChange.<Add|Remove|Update>.<trait id>`
def ignored?(id : String) : Bool
  IGNORED_FINDINGS.any? { |prefix| id == prefix || id.starts_with?("#{prefix}.") } ||
    (id.starts_with?("TraitBreakingChange.") && WIRE_TRAITS.includes?(id.split('.', 3)[2]?))
end

added = [] of String
removed = [] of String
updated = {} of String => {Int32, Int32}
breaking = {} of String => Array(String)
unchecked = [] of String

# The findings in a `smithy diff` CSV report, or nil when it shows the
# check didn't run: no report, no header (Smithy writes one even when
# it finds nothing), or a model it couldn't load (id `Model`).
def report_findings(report : String) : Array({String, String, String})?
  return unless File.exists?(report)
  csv = CSV.new(File.read(report), headers: true)
  return unless {"severity", "id", "message"}.all? { |column| csv.headers.includes?(column) }
  findings = [] of {String, String, String}
  csv.each { findings << {csv["severity"], csv["id"], csv["message"]} }
  findings.any? { |_, id, _| id == "Model" } ? nil : findings
rescue CSV::MalformedCSVError
  nil
end

File.each_line(changes_file) do |line|
  status, path = line.split('\t', 2)
  next unless path.ends_with?(".json")
  service = service_of(path)
  case status
  when "A" then added << service
  when "D" then removed << service
  else
    before = operations(JSON.parse(File.read(File.join(old_dir, path)))["shapes"].as_h)
    after = operations(JSON.parse(File.read(File.join(new_dir, path)))["shapes"].as_h)
    updated[service] = {(after - before).size, (before - after).size}
    report = report_findings(File.join(diff_dir, File.basename(path) + ".csv"))
    if report.nil?
      unchecked << service
      next
    end
    findings = report.compact_map do |severity, id, message|
      next if severity != "ERROR" || ignored?(id)
      # GitHub reads a bare `@default` as a mention of that user, notifies them
      # and lists them as a contributor to the release.
      message = message.gsub(/`[^`]*`|@[\w.#-]+/) { |match| match.starts_with?('`') ? match : "`#{match}`" }
      "#{id}: #{message}"
    end
    breaking[service] = findings unless findings.empty?
  end
end

puts "#### New services (#{added.size})\n\n#{added.sort.map { |s| "`#{s}`" }.join(", ")}\n\n" unless added.empty?
puts "#### Removed services (#{removed.size})\n\n#{removed.sort.map { |s| "`#{s}`" }.join(", ")}\n\n" unless removed.empty?
unless updated.empty?
  puts "#### Updated services (#{updated.size})\n"
  updated.keys.sort!.each do |service|
    plus, minus = updated[service]
    counts = [plus > 0 ? "+#{plus} operations" : nil, minus > 0 ? "−#{minus} operations" : nil].compact
    puts "- `#{service}`#{counts.empty? ? "" : " (#{counts.join(", ")})"}"
  end
  puts
end
puts "#### Removed or changed\n"
unless unchecked.empty?
  puts "**`smithy diff` couldn't check #{unchecked.size} service(s); review them by hand** (the refresh log has its output): #{unchecked.sort.map { |service| "`#{service}`" }.join(", ")}\n"
end
if breaking.empty?
  puts unchecked.empty? ? "`smithy diff` reports no backward-incompatible changes.\n" : "`smithy diff` reports no backward-incompatible changes in the services it checked.\n"
else
  puts "Backward-incompatible changes, as `smithy diff` reports them:\n"
  breaking.keys.sort!.each do |service|
    findings = breaking[service]
    puts "- `#{service}`"
    findings.first(SHOWN_PER_SERVICE).each { |finding| puts "  - #{finding}" }
    puts "  - … and #{findings.size - SHOWN_PER_SERVICE} more" if findings.size > SHOWN_PER_SERVICE
  end
  puts
end
