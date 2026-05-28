require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/xml_cursor"

private def reader_at_first_element(xml : String) : ::XML::Reader
  reader = ::XML::Reader.new(xml)
  loop do
    raise "no element in fixture" unless reader.read
    break if reader.node_type.element?
  end
  reader
end

describe AWS::Core::XML do
  describe ".each_child_element" do
    it "yields each direct child's name" do
      reader = reader_at_first_element(<<-XML)
        <root>
          <a>1</a>
          <b>2</b>
        </root>
        XML

      names = [] of String
      AWS::Core::XML.each_child_element(reader) do |name|
        names << name
        AWS::Core::XML.read_text(reader)
      end

      names.should eq(["a", "b"])
    end

    it "does not yield for an empty parent" do
      reader = reader_at_first_element("<root/>")

      called = 0
      AWS::Core::XML.each_child_element(reader) { |_| called += 1 }

      called.should eq(0)
    end

    it "does not descend into nested children" do
      reader = reader_at_first_element(<<-XML)
        <root>
          <a>
            <inner>x</inner>
          </a>
          <b>y</b>
        </root>
        XML

      names = [] of String
      AWS::Core::XML.each_child_element(reader) do |name|
        names << name
        AWS::Core::XML.skip_element(reader)
      end

      names.should eq(["a", "b"])
    end

    it "iterates same-name siblings in tight XML without dropping any" do
      # Tight XML (no whitespace between same-named siblings): after `read_text`
      # the reader sits on the next <item> opening, which must not be skipped.
      reader = reader_at_first_element("<items><item>a</item><item>b</item><item>c</item></items>")

      seen = [] of String
      AWS::Core::XML.each_child_element(reader) do |name|
        seen << "#{name}=#{AWS::Core::XML.read_text(reader)}"
      end

      seen.should eq(["item=a", "item=b", "item=c"])
    end

    it "leaves the reader positioned past the parent's closing tag" do
      reader = reader_at_first_element(<<-XML)
        <doc>
          <root>
            <a>1</a>
          </root>
          <sibling>x</sibling>
        </doc>
        XML
      seen = [] of String
      AWS::Core::XML.each_child_element(reader) do |name|
        seen << name
        if name == "root"
          AWS::Core::XML.each_child_element(reader) { |_| AWS::Core::XML.read_text(reader) }
        else
          seen << AWS::Core::XML.read_text(reader)
        end
      end
      seen.should eq(["root", "sibling", "x"])
    end
  end

  describe ".read_text" do
    it "reads simple text content" do
      reader = reader_at_first_element("<el>hello</el>")
      AWS::Core::XML.read_text(reader).should eq("hello")
    end

    it "returns empty string for self-closing element" do
      reader = reader_at_first_element("<el/>")
      AWS::Core::XML.read_text(reader).should eq("")
    end

    it "returns empty string for empty open/close element" do
      reader = reader_at_first_element("<el></el>")
      AWS::Core::XML.read_text(reader).should eq("")
    end

    it "concatenates CDATA content" do
      reader = reader_at_first_element("<el><![CDATA[raw <stuff>]]></el>")
      AWS::Core::XML.read_text(reader).should eq("raw <stuff>")
    end
  end

  describe "truncated input" do
    # On a buffer that ends mid-element, libxml2's `read` returns false and the
    # reader stays on the same node, so walkers would loop forever. `read_text`
    # raises `XML::Error` instead.
    it ".read_text raises when the open tag has no content past it" do
      reader = reader_at_first_element("<Root><Code>")
      AWS::Core::XML.each_child_element(reader) do |_name|
        expect_raises(::XML::Error, /Truncated XML inside <Code>/) do
          AWS::Core::XML.read_text(reader)
        end
        break
      end
    end

    it ".read_text raises when text appears but the close tag is truncated" do
      reader = reader_at_first_element("<Root><Code>partial")
      AWS::Core::XML.each_child_element(reader) do |_name|
        expect_raises(::XML::Error) do
          # Whether or not "partial" is consumed, traversal must end in an error.
          AWS::Core::XML.read_text(reader)
        end
        break
      end
    end
  end

  describe ".skip_element" do
    it "skips an element and its subtree" do
      reader = reader_at_first_element(<<-XML)
        <root>
          <skipme>
            <deeply>
              <nested>x</nested>
            </deeply>
          </skipme>
          <after>y</after>
        </root>
        XML

      names = [] of String
      AWS::Core::XML.each_child_element(reader) do |name|
        names << name
        AWS::Core::XML.skip_element(reader)
      end

      names.should eq(["skipme", "after"])
    end

    # libxml2 freezes on `<Foo>` with nothing after it. A loop re-yielding it
    # never yields the fiber, which would wedge the whole process.
    it "raises XML::Error on truncated input (avoiding tight-loop hang)" do
      reader = ::XML::Reader.new("<Error><Foo>")
      reader.read # position at <Error>
      reader.read # position at <Foo>

      expect_raises(::XML::Error, /Truncated XML/) do
        AWS::Core::XML.skip_element(reader)
      end
    end
  end

  describe ".attribute? / .attribute" do
    it "returns nil for missing attribute" do
      reader = reader_at_first_element("<el/>")
      AWS::Core::XML.attribute?(reader, "missing").should be_nil
    end

    it "returns attribute value when present" do
      reader = reader_at_first_element(%(<el foo="bar"/>))
      AWS::Core::XML.attribute?(reader, "foo").should eq("bar")
      AWS::Core::XML.attribute(reader, "foo").should eq("bar")
    end

    it "raises on missing attribute via attribute" do
      reader = reader_at_first_element("<el/>")
      expect_raises(KeyError) { AWS::Core::XML.attribute(reader, "missing") }
    end
  end

  describe "primitive readers" do
    it "reads booleans" do
      AWS::Core::XML.read_bool(reader_at_first_element("<b>true</b>")).should be_true
      AWS::Core::XML.read_bool(reader_at_first_element("<b>false</b>")).should be_false
      expect_raises(ArgumentError) { AWS::Core::XML.read_bool(reader_at_first_element("<b>yes</b>")) }
    end

    it "reads integers" do
      AWS::Core::XML.read_i32(reader_at_first_element("<n>42</n>")).should eq(42)
      AWS::Core::XML.read_i64(reader_at_first_element("<n>9000000000</n>")).should eq(9_000_000_000_i64)
    end

    it "reads floats" do
      AWS::Core::XML.read_f64(reader_at_first_element("<n>3.14</n>")).should eq(3.14)
    end

    it "reads ISO8601 times" do
      AWS::Core::XML.read_time(reader_at_first_element("<t>2024-05-01T12:34:56Z</t>"))
        .should eq(Time.utc(2024, 5, 1, 12, 34, 56))
    end

    it "tolerates whitespace around ISO8601 times" do
      # `Time.parse_iso8601` rejects surrounding whitespace; `read_text` returns
      # text verbatim, and `read_bool` strips too.
      AWS::Core::XML.read_time(reader_at_first_element("<t>  2024-05-01T12:34:56Z  </t>"))
        .should eq(Time.utc(2024, 5, 1, 12, 34, 56))
    end

    it "tolerates whitespace around HTTP-date times" do
      # `Time::Format::HTTP_DATE.parse` is whitespace-sensitive too.
      AWS::Core::XML.read_http_date(reader_at_first_element("<t>  Wed, 21 Oct 2015 07:28:00 GMT  </t>"))
        .should eq(Time.utc(2015, 10, 21, 7, 28, 0))
    end

    it "reads base64-encoded bytes" do
      AWS::Core::XML.read_bytes(reader_at_first_element("<b>aGVsbG8=</b>"))
        .should eq("hello".to_slice)
    end

    it "tolerates whitespace around base64-encoded bytes" do
      # Pretty-printers may wrap blobs; `Base64.decode` rejects the whitespace.
      AWS::Core::XML.read_bytes(reader_at_first_element("<b>\n  aGVsbG8=\n</b>"))
        .should eq("hello".to_slice)
    end
  end

  describe ".read_array" do
    it "reads a list of wrapped string entries" do
      reader = reader_at_first_element(<<-XML)
        <PolicyArns>
          <member>arn:1</member>
          <member>arn:2</member>
          <member>arn:3</member>
        </PolicyArns>
        XML

      arns = AWS::Core::XML.read_array(reader) { |inner| AWS::Core::XML.read_text(inner) }
      arns.should eq(["arn:1", "arn:2", "arn:3"])
    end

    it "returns an empty array for an empty wrapper" do
      reader = reader_at_first_element("<PolicyArns/>")
      arns = AWS::Core::XML.read_array(reader) { |inner| AWS::Core::XML.read_text(inner) }
      arns.should be_empty
    end
  end

  describe ".read_map_entry" do
    it "merges a single flattened entry into the caller's hash" do
      reader = reader_at_first_element(<<-XML)
        <root>
          <Tag><key>Env</key><value>prod</value></Tag>
          <Tag><key>Owner</key><value>team</value></Tag>
        </root>
        XML

      hash = {} of String => String
      AWS::Core::XML.each_child_element(reader) do |_|
        AWS::Core::XML.read_map_entry(reader, hash,
          read_key: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
          read_value: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
        )
      end

      hash.should eq({"Env" => "prod", "Owner" => "team"})
    end

    it "preserves nil values for @sparse maps" do
      # Smithy `@sparse` maps keep null values: an entry with no `<value>` lands
      # as key => nil.
      reader = reader_at_first_element(<<-XML)
        <root>
          <Tag><key>Env</key><value>prod</value></Tag>
          <Tag><key>Owner</key></Tag>
        </root>
        XML

      hash = {} of String => String?
      sparse_read_value = ->(r : ::XML::Reader) : String? {
        text = AWS::Core::XML.read_text(r)
        text.empty? ? nil : text
      }
      AWS::Core::XML.each_child_element(reader) do |_|
        AWS::Core::XML.read_map_entry(reader, hash,
          read_key: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
          read_value: sparse_read_value,
        )
      end

      hash.size.should eq(2)
      hash["Env"].should eq("prod")
      hash.has_key?("Owner").should be_true
      hash["Owner"].should be_nil
    end

    it "drops entries with a missing key element regardless of value" do
      # An entry with no `<key>` is dropped, whatever its value.
      reader = reader_at_first_element(<<-XML)
        <root>
          <Tag><value>orphan</value></Tag>
        </root>
        XML

      hash = {} of String => String
      AWS::Core::XML.each_child_element(reader) do |_|
        AWS::Core::XML.read_map_entry(reader, hash,
          read_key: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
          read_value: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
        )
      end

      hash.should be_empty
    end

    it "raises XML::Error when a non-sparse entry is missing <value>" do
      # The typed error names the missing field and the key, instead of a
      # `TypeCastError` from `v.as(V)`.
      reader = reader_at_first_element(<<-XML)
        <root>
          <Tag><key>Env</key></Tag>
        </root>
        XML

      hash = {} of String => String
      expect_raises(::XML::Error, /missing required `<value>` for key "Env"/) do
        AWS::Core::XML.each_child_element(reader) do |_|
          AWS::Core::XML.read_map_entry(reader, hash,
            read_key: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
            read_value: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
          )
        end
      end
    end

    it "honors renamed inner tags via key_name / value_name" do
      reader = reader_at_first_element(<<-XML)
        <root>
          <Tag><Name>Env</Name><Setting>prod</Setting></Tag>
        </root>
        XML

      hash = {} of String => String
      AWS::Core::XML.each_child_element(reader) do |_|
        AWS::Core::XML.read_map_entry(reader, hash,
          key_name: "Name", value_name: "Setting",
          read_key: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
          read_value: ->(r : ::XML::Reader) { AWS::Core::XML.read_text(r) },
        )
      end

      hash.should eq({"Env" => "prod"})
    end
  end

  describe ".at_root" do
    it "yields when root matches" do
      reader = ::XML::Reader.new("<wanted/>")

      yielded = false
      AWS::Core::XML.at_root(reader, "wanted") { yielded = true }

      yielded.should be_true
    end

    it "skips whitespace and comments before the root" do
      reader = ::XML::Reader.new(<<-XML)
        <?xml version="1.0"?>
        <!-- preamble -->
        <wanted>ok</wanted>
        XML

      AWS::Core::XML.at_root(reader, "wanted") do
        AWS::Core::XML.read_text(reader).should eq("ok")
      end
    end

    it "raises when the root name does not match" do
      reader = ::XML::Reader.new("<other/>")
      expect_raises(::XML::Error, /Expected <wanted>/) do
        AWS::Core::XML.at_root(reader, "wanted") { }
      end
    end
  end
end
