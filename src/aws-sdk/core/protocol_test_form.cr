require "json"

# Lifts a generated structure into the `::JSON::Any` form the
# protocol-test runner compares with a test's `params`. Walks every ivar,
# including those `to_json` skips (`ignore_serialize: true` HTTP bindings).
# Keys come from `TestKey`, then `JSON::Field`, then `ShapeField`, then
# the ivar name.
module AWS::Core::ProtocolTestForm
  # Protocol-test `params` are keyed by Smithy member name, not the wire
  # name `@jsonName` / `@xmlName` may set. Codegen emits this annotation
  # when the two differ.
  annotation TestKey
  end

  # `verbatim` defers the ivar walk until the def is typed, when
  # `@type.instance_vars` is populated (as in `JSON::Serializable`).
  macro included
    def to_protocol_test_form : ::JSON::Any
      {% verbatim do %}
        result = {} of ::String => ::JSON::Any
        {% for ivar in @type.instance_vars %}
          {% test_ann = ivar.annotation(::AWS::Core::ProtocolTestForm::TestKey) %}
          {% json_ann = ivar.annotation(::JSON::Field) %}
          {% field_ann = ivar.annotation(::AWS::Core::ShapeField) %}
          {% key = if test_ann && test_ann[:name]
                     test_ann[:name]
                   elsif json_ann && json_ann[:key]
                     json_ann[:key]
                   elsif field_ann && field_ann[:key]
                     field_ann[:key]
                   else
                     ivar.name.stringify
                   end %}
          result[{{ key }}] = ::AWS::Core::ProtocolTestForm.convert(@{{ ivar.id }})
        {% end %}
        ::JSON::Any.new(result)
      {% end %}
    end
  end

  def self.convert(value : Nil) : ::JSON::Any
    ::JSON::Any.new(nil)
  end

  def self.convert(value : ::Bool) : ::JSON::Any
    ::JSON::Any.new(value)
  end

  def self.convert(value : ::Int) : ::JSON::Any
    ::JSON::Any.new(value.to_i64)
  end

  # Fixtures write non-finite floats as `"NaN"` / `"Infinity"` /
  # `"-Infinity"`. Float32 goes through `to_s` so `1.1_f32` lifts as
  # `1.1`, not `1.10000002384...`.
  def self.convert(value : ::Float32) : ::JSON::Any
    case
    when value.nan?      then ::JSON::Any.new("NaN")
    when value.infinite? then ::JSON::Any.new(value > 0 ? "Infinity" : "-Infinity")
    else                      ::JSON::Any.new(value.to_s.to_f64)
    end
  end

  def self.convert(value : ::Float64) : ::JSON::Any
    case
    when value.nan?      then ::JSON::Any.new("NaN")
    when value.infinite? then ::JSON::Any.new(value > 0 ? "Infinity" : "-Infinity")
    else                      ::JSON::Any.new(value)
    end
  end

  def self.convert(value : ::String) : ::JSON::Any
    ::JSON::Any.new(value)
  end

  # Fixtures give timestamps as epoch seconds whatever the wire format:
  # an integer, or a float when there are fractional seconds.
  def self.convert(value : ::Time) : ::JSON::Any
    f = value.to_unix_f
    if f == f.to_i64.to_f
      ::JSON::Any.new(f.to_i64)
    else
      ::JSON::Any.new(f)
    end
  end

  # Fixtures give blobs as decoded strings (all ASCII in the published
  # tests).
  def self.convert(value : ::Bytes) : ::JSON::Any
    ::JSON::Any.new(::String.new(value))
  end

  def self.convert(value : ::Array) : ::JSON::Any
    ::JSON::Any.new(value.map { |element| convert(element).as(::JSON::Any) })
  end

  def self.convert(value : ::Hash) : ::JSON::Any
    h = {} of ::String => ::JSON::Any
    value.each { |k, v| h[k.to_s] = convert(v) }
    ::JSON::Any.new(h)
  end

  # Enums lift as their wire string.
  def self.convert(value : ::Enum) : ::JSON::Any
    ::JSON::Any.new(value.to_s)
  end

  def self.convert(value : ::JSON::Any) : ::JSON::Any
    value
  end

  # `to_any` raises on a number no machine type holds exactly; no
  # published fixture has one.
  def self.convert(value : ::AWS::Document) : ::JSON::Any
    value.to_any
  end

  # Nested structures and unions; anything else is stringified so the
  # comparator reports it as a mismatch.
  def self.convert(value)
    if value.responds_to?(:to_protocol_test_form)
      value.to_protocol_test_form
    else
      ::JSON::Any.new(value.to_s)
    end
  end
end
