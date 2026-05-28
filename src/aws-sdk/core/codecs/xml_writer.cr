require "xml"
require "base64"
require "./timestamps"

# Value formatters for generated `to_xml(builder)` methods (timestamps,
# blobs, booleans). Generated restXml `make_body` wraps the root `to_xml` in
# `start_document` / `end_document`.
module AWS::Core::XMLWriter
  extend self

  # Every formatter takes an optional timestamp format so generated
  # serializers can call any of them the same way; only `format_time`
  # uses it.
  def format_bool(value : Bool, format : String? = nil) : String
    value ? "true" : "false"
  end

  # Element text of a value without a dedicated formatter (strings,
  # numbers, enums).
  def format_text(value, format : String? = nil) : String
    value.to_s
  end

  # restXml timestamps default to `date-time`; `@timestampFormat` overrides.
  def format_time(value : Time, format : String? = nil) : String
    case format
    when "epoch-seconds" then AWS::Core::Timestamps.format_epoch_seconds(value)
    when "http-date"     then Time::Format::HTTP_DATE.format(value)
    else                      AWS::Core::Timestamps.format_date_time(value)
    end
  end

  def format_blob(value : Bytes, format : String? = nil) : String
    Base64.strict_encode(value)
  end

  def format_blob(value : String, format : String? = nil) : String
    # A Blob member's `@default("")` is generated as a String literal.
    Base64.strict_encode(value.to_slice)
  end

  # A list member: the items under a wrapper element named `name`, or,
  # when `flattened`, each item directly as a `name` element. The block
  # writes one item under the element name it's given.
  def write_list(builder : ::XML::Builder, list : Array(T), name : String, attrs : Hash(String, String)?, item_name : String, *, flattened : Bool, & : T, String ->) : Nil forall T
    if flattened
      list.each { |item| yield item, name }
    elsif attrs
      builder.element(name, attrs) { list.each { |item| yield item, item_name } }
    else
      builder.element(name) { list.each { |item| yield item, item_name } }
    end
  end
end
