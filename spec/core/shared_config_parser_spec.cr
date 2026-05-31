require "../spec_helper"

describe AWS::SharedConfigParser do
  it "parses a plain profile" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      region = us-east-1
      output = json
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
    parsed["default"]["output"].should eq("json")
  end

  it "lowercases keys (case-insensitive)" do
    # As botocore does.
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      Region = us-east-1
      OUTPUT = json
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
    parsed["default"]["output"].should eq("json")
  end

  # `aws configure set default.s3.endpoint_url` writes an `s3 =` block. Its
  # values are kept as `<block>.<key>` (Go keeps them per service ID) and
  # never hoisted, so a bare `endpoint_url` lookup finds only the profile's.
  it "preserves nested block values as `<block>.<subkey>` (does not hoist to parent)" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      region = us-east-1
      s3 =
        endpoint_url = https://s3-mock.local
        addressing_style = virtual
      dynamodb =
        endpoint_url = https://dynamo-mock.local
      max_attempts = 3
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
    parsed["default"]["max_attempts"].should eq("3")
    parsed["default"]["endpoint_url"]?.should be_nil
    parsed["default"]["addressing_style"]?.should be_nil
    # Block headers are kept with an empty value, as botocore does.
    parsed["default"]["s3"].should eq("")
    parsed["default"]["dynamodb"].should eq("")
    parsed["default"]["s3.endpoint_url"].should eq("https://s3-mock.local")
    parsed["default"]["s3.addressing_style"].should eq("virtual")
    parsed["default"]["dynamodb.endpoint_url"].should eq("https://dynamo-mock.local")
  end

  it "raises a typed error naming the file and line on a malformed line" do
    ex = expect_raises(AWS::SharedConfigParser::SharedConfigParseError, /:3: malformed/) do
      AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
        [default]
        region = us-east-1
        garbage-no-equals-sign
        INI
      ), "/etc/aws/config")
    end
    ex.line_no.should eq(3)
    ex.path.should eq("/etc/aws/config")
  end

  it "raises on a key/value outside any section" do
    expect_raises(AWS::SharedConfigParser::SharedConfigParseError, /outside any section/) do
      AWS::SharedConfigParser.parse(IO::Memory.new("region = us-east-1\n"))
    end
  end

  it "merges duplicate sections and applies last-write-wins per key" do
    # As Go's `handleProfile`: a repeated section header reopens the section,
    # so a later `[default]` cannot erase earlier credentials (which would
    # fall through to the host's ECS/EC2 identity).
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      region = us-east-1
      output = json

      [default]
      region = eu-west-1
      INI
    ))
    parsed["default"]["region"].should eq("eu-west-1")
    parsed["default"]["output"].should eq("json")
  end

  it "supports comments starting with # and ;" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      # top-level comment
      [default]
      ; leading semicolon
      region = us-east-1
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
  end

  it "handles CRLF line endings" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new("[default]\r\nregion = us-east-1\r\n"))
    parsed["default"]["region"].should eq("us-east-1")
  end

  # A whitespace-preceded inline comment is stripped from section headers
  # and values.
  it "strips a trailing comment on a section header" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default] # main profile
      region = us-east-1
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
  end

  it "strips an inline #/; comment on a value (whitespace-preceded)" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      region = us-east-1 # prod
      output = json ; short form
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
    parsed["default"]["output"].should eq("json")
  end

  # As botocore's `ConfigParser`: an indented line without `=` joins the
  # previous value with a newline (inline PEM, wrapped policies).
  it "concatenates indented continuation lines onto the previous value" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [profile p]
      role_session_name = base-name
        with-continuation-suffix
      output = json
      INI
    ))
    parsed["profile p"]["role_session_name"].should eq("base-name\nwith-continuation-suffix")
    parsed["profile p"]["output"].should eq("json")
  end

  # Subkeys nest one level only, as Go's `handleSubProperty` and botocore:
  # deeper indentation and blank-valued subkeys (`aws configure set
  # default.s3.addressing_style ""`) do not extend the prefix.
  it "flat single-level nesting: blank-value subkey leaves siblings under the parent" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [profile p]
      s3 =
        addressing_style =
        endpoint_url = https://s3-mock.local
      INI
    ))
    parsed["profile p"]["s3"].should eq("")
    parsed["profile p"]["s3.addressing_style"].should eq("")
    parsed["profile p"]["s3.endpoint_url"].should eq("https://s3-mock.local")
    parsed["profile p"]["s3.addressing_style.endpoint_url"]?.should be_nil
  end

  it "3+ deep indents still flatten to a single level under the parent" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      s3 =
        regional =
          endpoint_url = https://regional-mock.local
      INI
    ))
    # The extra indent is ignored, as in Go and botocore.
    parsed["default"]["s3"].should eq("")
    parsed["default"]["s3.regional"].should eq("")
    parsed["default"]["s3.endpoint_url"].should eq("https://regional-mock.local")
    parsed["default"]["s3.regional.endpoint_url"]?.should be_nil
  end

  # Indented `key = value` lines outside a block are ordinary keys, as in
  # Go's parser; dropping them would empty an indented `[default]` and sign
  # with the host identity instead.
  it "promotes indented `key = value` lines to real keys on the current section" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
        aws_access_key_id = AKIA_EXAMPLE
        aws_secret_access_key = secret-example
        region = us-east-1
      INI
    ))
    parsed["default"]["aws_access_key_id"].should eq("AKIA_EXAMPLE")
    parsed["default"]["aws_secret_access_key"].should eq("secret-example")
    parsed["default"]["region"].should eq("us-east-1")
  end

  it "accepts colon as an alternate key/value separator (Go legacy compat)" do
    # Go's `splitProperty` also accepts `key : value`.
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      region : us-east-1
      aws_access_key_id: AKIA_COLON
      INI
    ))
    parsed["default"]["region"].should eq("us-east-1")
    parsed["default"]["aws_access_key_id"].should eq("AKIA_COLON")
  end

  it "does NOT strip #/; inside a value when unpreceded by whitespace" do
    # As Go: comments only after whitespace, so URL fragments and
    # `;` in values survive.
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [default]
      endpoint_url = https://example.com/path#frag
      pk = a;b;c
      INI
    ))
    parsed["default"]["endpoint_url"].should eq("https://example.com/path#frag")
    parsed["default"]["pk"].should eq("a;b;c")
  end

  # Runs of whitespace after a section prefix collapse to one space, so
  # `[profile  prod]` matches the `"profile <name>"` lookup key instead of
  # falling through to the host identity.
  it "collapses a multi-space run in [profile  <name>] to the canonical single-space form" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(<<-INI
      [profile  prod]
      region = us-east-1
      INI
    ))
    parsed.has_key?("profile prod").should be_true
    parsed["profile prod"]["region"].should eq("us-east-1")
  end

  it "normalizes a tab between `profile` and the profile name" do
    parsed = AWS::SharedConfigParser.parse(IO::Memory.new(
      "[profile\tprod]\nregion = us-west-2\n"
    ))
    parsed.has_key?("profile prod").should be_true
    parsed["profile prod"]["region"].should eq("us-west-2")
  end
end
