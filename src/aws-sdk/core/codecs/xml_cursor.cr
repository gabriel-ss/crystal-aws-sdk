require "xml"
require "base64"
require "../forward_compat"

# Cursor helpers over `XML::Reader` for generated `from_xml` methods. A
# helper that consumes an element starts with the reader at its opening tag
# and leaves it just past its closing tag.
#
# `XML::Error.new(..., 0)`: the constructor requires a line number, which
# `XML::Reader` doesn't expose.
module AWS::Core::XML
  extend self

  # Yields the local name of each child element, with the reader at the
  # child's opening tag. The block must advance past the child (`read_text`,
  # `skip_element` or a nested `from_xml`); there is no automatic skip, since
  # a same-named next sibling is indistinguishable from an unconsumed child.
  # Returns early, with a debug log, on EOF.
  def each_child_element(reader : ::XML::Reader, & : String ->)
    if reader.empty_element?
      reader.read
      return
    end

    outer_depth = reader.depth
    unless reader.read
      ::AWS::Log.debug { "XML cursor: EOF inside <#{reader.name}> opening tag (truncated document?)" }
      return
    end

    until reader.node_type.end_element? && reader.depth == outer_depth
      if reader.node_type.element?
        # Local name: STS sends `<sts:ErrorResponse>` / `<sts:Code>`.
        yield local_name(reader)
      else
        unless reader.read
          ::AWS::Log.debug { "XML cursor: EOF mid-walk before reaching </#{reader.name}> close (truncated document?)" }
          return
        end
      end
    end

    reader.read
  end

  # The element's text content ("" for an empty element). Raises
  # `XML::Error` when the document ends inside the opening tag: libxml2 then
  # leaves the reader frozen there, and `each_child_element` would yield the
  # same element forever.
  def read_text(reader : ::XML::Reader) : String
    if reader.empty_element?
      reader.read
      return ""
    end

    outer_depth = reader.depth
    unless reader.read
      raise ::XML::Error.new("Truncated XML inside <#{reader.name}>", 0)
    end

    text = String.build do |io|
      until reader.node_type.end_element? && reader.depth == outer_depth
        case reader.node_type
        when .text?, .cdata?, .significant_whitespace?
          io << reader.value
        end
        # `.whitespace?` is excluded on purpose: libxml2 reports it only for
        # whitespace a DTD marks insignificant. Without a DTD (AWS responses
        # have none), whitespace arrives as `significant_whitespace`.
        break unless reader.read
      end
    end

    reader.read
    text
  end

  # Skips the current element and its subtree. Raises `XML::Error` on
  # truncation: libxml2 then leaves the reader frozen on the opening tag
  # (`next` returns false, node type and name unchanged), and a caller's
  # `each_child_element` would spin forever, blocking every fiber. At a
  # well-formed end of document `next` also returns false, but the node type
  # becomes NONE; awsQuery empty bodies rely on that not raising.
  def skip_element(reader : ::XML::Reader)
    name = reader.name
    was_element = reader.node_type.element?
    unless reader.next
      if was_element && reader.node_type.element? && reader.name == name
        raise ::XML::Error.new("Truncated XML: reader frozen on <#{name}> — unable to skip past unclosed element", 0)
      end
    end
  end

  # Returns the named attribute on the current element, or `nil` if absent.
  def attribute?(reader : ::XML::Reader, name : String) : String?
    reader[name]?
  end

  # Returns the named attribute on the current element. Raises `KeyError`
  # if the attribute is absent.
  def attribute(reader : ::XML::Reader, name : String) : String
    reader[name]
  end

  # The current element's name without any `<prefix>:` namespace.
  def local_name(reader : ::XML::Reader) : String
    name = reader.name
    idx = name.index(':')
    idx.nil? ? name : name[idx + 1..]
  end

  # Advances to the root element and yields there. Raises `XML::Error` if the
  # root's local name isn't `name` or the document has no element.
  def at_root(reader : ::XML::Reader, name : String, &)
    loop do
      raise ::XML::Error.new("Expected <#{name}> root element, reached end of document", 0) unless reader.read
      break if reader.node_type.element?
    end

    unless local_name(reader) == name
      raise ::XML::Error.new("Expected <#{name}> root element, got <#{reader.name}>", 0)
    end

    yield
  end

  # Yields the reader at the document's root element, whatever its name.
  def parse_root(body : String, & : ::XML::Reader -> T) : T forall T
    reader = ::XML::Reader.new(body)
    loop do
      raise ::XML::Error.new("Empty XML document", 0) unless reader.read
      break if reader.node_type.element?
    end
    yield reader
  end

  # Primitive readers for text-only elements; empty or malformed text raises.

  def read_bool(reader : ::XML::Reader) : Bool
    # Stripped: `read_text` keeps surrounding whitespace. The numeric
    # `to_iN` / `to_fN` below already tolerate it.
    case text = read_text(reader).strip
    when "true"  then true
    when "false" then false
    else              raise ArgumentError.new("Invalid Bool value: #{text.inspect}")
    end
  end

  {% for type, suffix in {
                           Int8    => "i8",
                           Int16   => "i16",
                           Int32   => "i32",
                           Int64   => "i64",
                           Int128  => "i128",
                           UInt8   => "u8",
                           UInt16  => "u16",
                           UInt32  => "u32",
                           UInt64  => "u64",
                           UInt128 => "u128",
                           Float32 => "f32",
                           Float64 => "f64",
                         } %}
    def read_{{ suffix.id }}(reader : ::XML::Reader) : {{ type }}
      read_text(reader).to_{{ suffix.id }}
    end
  {% end %}

  def read_time(reader : ::XML::Reader) : Time
    Time.parse_iso8601(read_text(reader).strip)
  end

  # Non-default `@timestampFormat` forms.
  def read_epoch_seconds(reader : ::XML::Reader) : Time
    raw = read_text(reader)
    Time.unix_ms((raw.to_f64 * 1000).round.to_i64)
  end

  def read_http_date(reader : ::XML::Reader) : Time
    Time::Format::HTTP_DATE.parse(read_text(reader).strip)
  end

  def read_bytes(reader : ::XML::Reader) : Bytes
    # Stripped: `Base64.decode` rejects surrounding whitespace.
    Base64.decode(read_text(reader).strip)
  end

  # A wrapped list: the block reads each child element and must advance past it.
  def read_array(reader : ::XML::Reader, & : ::XML::Reader -> T) : Array(T) forall T
    array = [] of T
    each_child_element(reader) do |_|
      array << yield reader
    end
    array
  end

  # A wrapped map, `<entry><key>K</key><value>V</value></entry>` by default
  # (https://smithy.io/2.0/aws/protocols/aws-query-protocol.html); `key_name`
  # and `value_name` carry `@xmlName`. Key and value readers are procs
  # supplied by generated code.
  def read_map(
    reader : ::XML::Reader,
    *,
    key_name : String = "key",
    value_name : String = "value",
    read_key : ::XML::Reader -> K,
    read_value : ::XML::Reader -> V,
  ) : Hash(K, V) forall K, V
    hash = {} of K => V
    each_child_element(reader) do |_entry|
      read_map_entry(reader, hash, key_name: key_name, value_name: value_name, read_key: read_key, read_value: read_value)
    end
    hash
  end

  # Reads one map entry from the current element into `hash`. Generated code
  # calls it once per sibling for `@xmlFlattened` maps, which have no wrapper.
  def read_map_entry(
    reader : ::XML::Reader,
    hash : Hash(K, V),
    *,
    key_name : String = "key",
    value_name : String = "value",
    read_key : ::XML::Reader -> K,
    read_value : ::XML::Reader -> V,
  ) : Nil forall K, V
    k = nil
    v = nil
    each_child_element(reader) do |inner|
      case inner
      when key_name   then k = read_key.call(reader)
      when value_name then v = read_value.call(reader)
      else                 skip_element(reader)
      end
    end
    # An entry without a key is dropped. A nil value is kept when `V` is
    # nilable (`@sparse` maps).
    next_key = k
    return if next_key.nil?
    # A missing value in a non-sparse map is an `XML::Error`, not a
    # `TypeCastError` from `as(V)`.
    if v.nil? && !v.is_a?(V)
      raise ::XML::Error.new("map entry missing required `<#{value_name}>` for key #{next_key.inspect}", 0)
    end
    hash[next_key] = v.as(V)
  end

  # An enum member read from element text, or the raw text for a value
  # this SDK's enum doesn't know yet.
  def read_enum(reader : ::XML::Reader, type : E.class) forall E
    raw = read_text(reader)
    E.parse?(raw) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(E, raw)
  end

  # Every child of the current element, each read by the block.
  def read_list(reader : ::XML::Reader, type : E.class, & : -> E) : Array(E) forall E
    ([] of E).tap { |arr| each_child_element(reader) { arr << yield } }
  end
end
