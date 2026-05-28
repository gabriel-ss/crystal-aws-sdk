require "../../spec_helper"
require "json"
require "../../support/jmespath/interpreter"

# Runs the jmespath.test compliance corpus (`vendor/jmespath-compliance/*.json`)
# through the parser and interpreter, printing the cases run per file. A case
# expecting an `error` passes on a `SyntaxError` or `RuntimeError`; any
# other exception is an implementation bug. Every non-skipped case must pass.

private record ComplianceCase, expression : String, expected_result : JSON::Any?, expects_error : Bool

# jmespath-community proposals beyond classic JMESPath (arithmetic, ternary,
# `let`, `$`, `group_by`, extra string functions, legacy backtick literals).
# AWS waiters don't use them, so they aren't gated on.
SKIPPED_FIXTURE_FILES = {
  "arithmetic.json",
  "ternary.json",
  "letexpr.json",
  "function_group_by.json",
  "root_node.json",
  "legacy-literal.json",
  "functions_strings.json",
  "benchmarks.json",
}

# Cases where we follow classic JMESPath instead of jmespath-community.
SKIPPED_CASES = {
  # Multi-select on a piped `null` short-circuits to null, as go-jmespath and
  # jmespath.py do.
  {"pipe.json", "`null`|[@]"},
  {"pipe.json", "`null`|{foo: @}"},
  # Classic raw strings treat `\\` as two characters; community unescapes it.
  {"literal.json", "'\\\\'"},
  # We reverse codepoints, not grapheme clusters (no stdlib grapheme iterator).
  {"unicode.json", "reverse('xẽy')"},
}

private def load_corpus
  files = ::Dir["vendor/jmespath-compliance/*.json"]
  cases = [] of {String, JSON::Any, ComplianceCase}
  files.each do |path|
    next if SKIPPED_FIXTURE_FILES.includes?(::File.basename(path))
    fixtures = JSON.parse(::File.read(path)).as_a
    fixtures.each do |fixture|
      given = fixture["given"]
      fixture["cases"].as_a.each do |c|
        expression = c["expression"].as_s
        next if SKIPPED_CASES.includes?({::File.basename(path), expression})
        cases << {path, given, ComplianceCase.new(expression, c["result"]?, !c["error"]?.nil?)}
      end
    end
  end
  cases
end

private def compare_values(actual : JSON::Any, expected : JSON::Any?) : Bool
  return actual.raw.nil? if expected.nil?
  jmes_equal?(actual.raw, expected.raw)
end

# JMESPath treats 1 and 1.0 as equal; `JSON::Any#==` compares raw types.
private def jmes_equal?(left, right) : Bool
  if (left.is_a?(Int64) || left.is_a?(Int32) || left.is_a?(Float64)) &&
     (right.is_a?(Int64) || right.is_a?(Int32) || right.is_a?(Float64))
    l = case left
        when Int64, Int32 then left.to_f
        when Float64      then left
        else                   return false
        end
    r = case right
        when Int64, Int32 then right.to_f
        when Float64      then right
        else                   return false
        end
    return l == r
  end
  if left.is_a?(Array) && right.is_a?(Array)
    return false unless left.size == right.size
    left.zip(right).all? { |(a, b)| jmes_equal?(a.raw, b.raw) }
  elsif left.is_a?(Hash) && right.is_a?(Hash)
    return false unless left.size == right.size
    left.all? { |k, v| right.has_key?(k) && jmes_equal?(v.raw, right[k].raw) }
  else
    left == right
  end
end

describe "JMESPath compliance" do
  it "runs the official jmespath.test corpus" do
    cases = load_corpus
    cases.size.should be > 0

    totals = Hash(String, Int32).new(0)
    failures = [] of String
    cases.each do |path, given, c|
      file = ::File.basename(path)
      totals[file] += 1
      outcome = begin
        actual = AWS::JMESPath.search(c.expression, given)
        if c.expects_error
          "expected an error, got #{actual.to_json}"
        elsif !compare_values(actual, c.expected_result)
          "expected #{c.expected_result.to_json}, got #{actual.to_json}"
        end
      rescue ex : AWS::JMESPath::SyntaxError | AWS::JMESPath::RuntimeError
        "raised #{ex.message}" unless c.expects_error
      rescue ex
        "raised #{ex.class.name}: #{ex.message}"
      end
      failures << "#{file}: #{c.expression.inspect} #{outcome}" if outcome
    end

    puts "", "JMESPath compliance — cases per file:"
    totals.to_a.sort_by!(&.[0]).each { |file, count| puts "  #{file.ljust(22)} #{count}" }
    puts "  #{"TOTAL".ljust(22)} #{cases.size}"

    failures.should eq([] of String)
  end
end
