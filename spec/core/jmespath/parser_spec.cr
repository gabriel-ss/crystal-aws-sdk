require "../../spec_helper"
require "json"
require "../../support/jmespath/interpreter"

# Lexer and parser behaviors the compliance corpus doesn't pin down.
describe "JMESPath parsing" do
  describe "UTF-8 in expressions and data" do
    # The lexer tracks byte offsets, so slicing must be byte-based too; otherwise
    # multi-byte characters shift later tokens, giving wrong results or an
    # `IndexError` instead of `SyntaxError` / `RuntimeError`.
    it "compares a raw-string literal against multi-byte UTF-8 data correctly" do
      given = JSON.parse(%({"foo": "é", "bar": true}))
      AWS::JMESPath.search("foo == 'é' && bar", given).raw.should be_true
    end

    it "handles a UTF-8 codepoint inside a filter expression" do
      given = JSON.parse(%([{"b": "✓", "c": 1}, {"b": "x", "c": 2}]))
      # `✓` is 3 bytes.
      result = AWS::JMESPath.search("[?b == '✓'].c", given).raw
      result.should eq([1_i64])
    end
  end

  describe "integer bounds on index/slice expressions" do
    it "raises SyntaxError (not ArgumentError) on an Int32-overflow slice bound" do
      # `String#to_i`'s `ArgumentError` is wrapped as `SyntaxError`.
      expect_raises(AWS::JMESPath::SyntaxError, /out of range for Int32/) do
        AWS::JMESPath.search("foo[9999999999999]", JSON::Any.new(nil))
      end
    end

    it "raises SyntaxError on an Int32-overflow slice-column bound" do
      expect_raises(AWS::JMESPath::SyntaxError, /out of range for Int32/) do
        AWS::JMESPath.search("foo[9999999999999::-1]", JSON::Any.new(nil))
      end
    end
  end

  describe "non-projection dot-function call (`foo.function(@)`)" do
    # The grammar allows a function call after `.` in both the projection
    # (`foo[].keys(@)`) and plain (`foo.keys(@)`) forms.
    it "parses `foo.keys(@)` (dot-function on a plain identifier)" do
      given = JSON.parse(%({"foo": {"a": 1, "b": 2}}))
      result = AWS::JMESPath.search("foo.keys(@)", given).raw.as(Array)
      result.map(&.as_s).sort!.should eq(["a", "b"])
    end

    it "parses `foo.bar.length(@)` (dot-function after a chain)" do
      given = JSON.parse(%({"foo": {"bar": [1, 2, 3, 4]}}))
      AWS::JMESPath.search("foo.bar.length(@)", given).raw.should eq(4_i64)
    end
  end
end
