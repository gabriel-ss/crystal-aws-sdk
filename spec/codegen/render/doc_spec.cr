require "spec"
require "../../../src/codegen/render/doc"

private alias Doc = AWS::Codegen::Render::Doc

describe AWS::Codegen::Render::Doc do
  it "returns empty string for nil" do
    Doc.format(nil).should eq("")
  end

  it "returns empty string for whitespace-only HTML" do
    Doc.format("   \n   ").should eq("")
    Doc.format("<p></p>").should eq("")
  end

  it "prefixes every line with `# `" do
    out = Doc.format("<p>Hello world.</p>")
    out.should eq("# Hello world.\n")
  end

  it "honors the indent argument so nested decls line up" do
    out = Doc.format("<p>Hello.</p>", indent: "  ")
    out.should eq("  # Hello.\n")
  end

  it "decodes HTML entities" do
    out = Doc.format("<p>5 &lt; 7 &amp; 7 &gt; 5</p>")
    out.should eq("# 5 < 7 & 7 > 5\n")
  end

  it "converts <code> to backticks" do
    out = Doc.format("<p>Use <code>AssumeRole</code> here.</p>")
    out.should eq("# Use `AssumeRole` here.\n")
  end

  it "converts <a href> to markdown link" do
    out = Doc.format(%q(<p>See <a href="https://x/y">docs</a>.</p>))
    out.should eq("# See [docs](https://x/y).\n")
  end

  it "converts <b> and <i> to bold and italic" do
    out = Doc.format("<p>This is <b>bold</b> and <i>italic</i>.</p>")
    out.should eq("# This is **bold** and *italic*.\n")
  end

  it "renders <ul><li> as bullets" do
    out = Doc.format("<p>Items:</p><ul><li>one</li><li>two</li></ul>")
    out.should eq("# Items:\n#\n# - one\n# - two\n")
  end

  it "renders <note> as a bolded label preceding the inner block" do
    out = Doc.format("<p>hi</p><note><p>watch out</p></note>")
    out.should contain("# **Note:**")
    out.should contain("# watch out")
  end

  it "preserves nested bullets inside <note>" do
    out = Doc.format("<note><ul><li>one</li><li>two</li></ul></note>")
    out.should contain("# **Note:**")
    out.should contain("# - one")
    out.should contain("# - two")
  end

  it "preserves paragraph separation as blank `#` lines" do
    out = Doc.format("<p>First paragraph.</p><p>Second paragraph.</p>")
    out.should eq("# First paragraph.\n#\n# Second paragraph.\n")
  end

  it "wraps long single-line text to ~76 cols including the `# ` prefix" do
    long = "word " * 40
    out = Doc.format("<p>#{long.strip}</p>")
    out.each_line do |line|
      next if line.strip == "#"
      # Allow occasional over-width when a single token exceeds the limit
      # (e.g. URLs), but a stream of `word`s should wrap cleanly.
      line.rstrip.size.should be <= 76
    end
  end

  it "leaves long URLs intact on their own line rather than splitting" do
    url = "https://example.com/" + "x" * 100
    out = Doc.format(%(<p>See <a href="#{url}">docs</a> for more.</p>))
    out.includes?(url).should be_true
  end

  it "collapses interior whitespace inside list items" do
    out = Doc.format("<ul><li>one\n  two\n  three</li></ul>")
    out.should contain("- one two three")
  end

  it "renders <pre> as a fenced code block" do
    out = Doc.format("<p>Run:</p><pre>aws s3 ls</pre>")
    # Every doc line still carries the `# ` prefix — Crystal's doc
    # comment grammar requires it, so the fence and contents inherit
    # it just like every other line.
    out.should contain("# ```\n# aws s3 ls\n# ```\n")
  end

  it "survives unknown tags by stripping them" do
    out = Doc.format("<p>Hello <span class='x'>world</span>.</p>")
    out.should eq("# Hello world.\n")
  end

  describe ".format_with_deprecation" do
    it "returns the plain-doc formatting when no deprecation is present" do
      Doc.format_with_deprecation(nil, "<p>hi</p>").should eq("# hi\n")
    end

    it "prepends a `**Deprecated.**` note and separator when documentation is present" do
      trait = ::JSON::Any.new({"message" => ::JSON::Any.new("use Bar")} of ::String => ::JSON::Any)
      out = Doc.format_with_deprecation(trait, "<p>Old.</p>")
      out.should eq("# **Deprecated.** use Bar\n#\n# Old.\n")
    end

    it "emits just the deprecation note when no documentation is present" do
      trait = ::JSON::Any.new({} of ::String => ::JSON::Any)
      Doc.format_with_deprecation(trait, nil).should eq("# **Deprecated.**\n")
    end

    it "includes `since` when the trait carries it alongside `message`" do
      trait = ::JSON::Any.new({
        "message" => ::JSON::Any.new("obsolete"),
        "since"   => ::JSON::Any.new("2024-01"),
      } of ::String => ::JSON::Any)
      out = Doc.format_with_deprecation(trait, nil)
      out.should eq("# **Deprecated since 2024-01.** obsolete\n")
    end
  end

  describe ".emit_docs_with_deprecation" do
    it "emits doc + `@[Deprecated]` annotation on its own line" do
      trait = ::JSON::Any.new({"message" => ::JSON::Any.new("gone")} of ::String => ::JSON::Any)
      io = IO::Memory.new
      Doc.emit_docs_with_deprecation(io, trait, "<p>Do not use.</p>", indent: "  ")
      io.to_s.should eq(
        "  # **Deprecated.** gone\n" \
        "  #\n" \
        "  # Do not use.\n" \
        "  @[Deprecated(\"gone\")]\n"
      )
    end

    it "omits the annotation when the trait is nil" do
      io = IO::Memory.new
      Doc.emit_docs_with_deprecation(io, nil, "<p>fine</p>", indent: "  ")
      io.to_s.should eq("  # fine\n")
    end
  end
end
