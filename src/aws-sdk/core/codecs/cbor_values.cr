require "./cbor"
require "../forward_compat"

# Model-typed values to and from CBOR, for the generated shapes of
# Smithy RPC v2 CBOR services: what each Smithy type looks like on the
# wire is in the protocol's shape serialization table
# (https://smithy.io/2.0/additional-specs/protocols/smithy-rpc-v2-cbor.html#shape-serialization).
module AWS::Core::CBOR
  # Enums carry their wire value in `to_s`; structures and union
  # variants write themselves. A sparse collection's nil elements are
  # written as null; dense collections hold none. One method with a
  # `case` rather than overloads: an untyped catch-all overload would
  # take a whole union argument (an enum-or-string member) itself.
  def self.write_value(encoder : Encoder, value) : Nil
    case value
    when ::Nil, ::Bool, ::Int, ::Float32, ::Float64, ::String, ::Bytes, ::Time
      encoder.write(value)
    when ::Enum
      encoder.write(value.to_s)
    when ::Array
      encoder.write_array_start(value.size)
      value.each { |element| write_value(encoder, element) }
    when ::Hash
      encoder.write_map_start(value.size)
      value.each do |key, element|
        encoder.write(key.to_s)
        write_value(encoder, element)
      end
    else
      value.to_cbor(encoder)
    end
  end

  # Reads a value of model type `type`, which is never nilable: the
  # caller has already consumed a null. A dense collection drops null
  # elements; a sparse one (element type nilable) keeps them.
  def self.read_value(decoder : Decoder, type : T.class) forall T
    {% if T == ::String %}
      decoder.read_string
    {% elsif T == ::Bool %}
      decoder.read_bool
    {% elsif T == ::Int8 || T == ::Int16 || T == ::Int32 || T == ::Int64 %}
      int = decoder.read_int
      begin
        {{ T }}.new(int)
      rescue OverflowError
        raise Error.new("CBOR: integer #{int} out of range for {{ T }}")
      end
    {% elsif T == ::Float32 %}
      decoder.read_float.to_f32
    {% elsif T == ::Float64 %}
      decoder.read_float
    {% elsif T == ::Bytes %}
      decoder.read_bytes
    {% elsif T == ::Time %}
      decoder.read_time
    {% elsif T < ::Array %}
      {% element = T.type_vars.first %}
      array = {{ T }}.new
      decoder.read_array do
        if decoder.null?
          {% if element.nilable? %}
            array << nil
          {% end %}
        else
          array << read_value(decoder, {{ element.union_types.reject(&.nilable?).size == 1 ? element.union_types.reject(&.nilable?).first : element }})
        end
      end
      array
    {% elsif T < ::Hash %}
      {% element = T.type_vars[1] %}
      hash = {{ T }}.new
      decoder.read_map do |key|
        if decoder.null?
          {% if element.nilable? %}
            hash[key] = nil
          {% end %}
        else
          hash[key] = read_value(decoder, {{ element.union_types.reject(&.nilable?).size == 1 ? element.union_types.reject(&.nilable?).first : element }})
        end
      end
      hash
    {% elsif T.union? %}
      {% enum_type = T.union_types.find { |t| t < ::Enum } %}
      {% variant = T.union_types.find(&.name.includes?("::Variants::")) %}
      {% if enum_type %}
        # A string enum: the known member, or the raw string for a
        # value this SDK version doesn't know.
        raw = decoder.read_string
        {{ enum_type }}.parse?(raw) || ::AWS::Core::ForwardCompat.unknown_enum_fallback({{ enum_type }}, raw)
      {% elsif variant %}
        # A union shape (`<Union>::Type`, the union of its variant
        # classes): its module decodes it.
        {{ variant.name.split("::Variants::")[0].id }}.from_cbor(decoder)
      {% else %}
        {% raise "AWS::Core::CBOR.read_value: no CBOR reading for #{T}" %}
      {% end %}
    {% else %}
      {{ T }}.from_cbor(decoder)
    {% end %}
  end
end
