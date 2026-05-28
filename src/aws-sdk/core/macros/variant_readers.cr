# Union variant readers, after `JSON::Any`:
#
#   item["name"].as_s     # String — raises TypeCastError if not S
#   item["name"].as_s?    # String? — nil if not S
#
# `define_variant_readers(*specs)` (on `Variants::Readers`) defines both
# forms, with `as_<name>?` returning nil; `override_variant_reader` in a
# variant class makes its own `as_<name>?` return `@value`.
#
# `specs`: `{accessor_name, variant_class, payload_type}` per non-Unit variant.

macro define_variant_readers(*specs)
  {% for spec in specs %}
    {% accessor = spec[0] %}
    {% variant_class = spec[1] %}
    {% payload_type = spec[2] %}

    def {{ accessor.id }}? : {{ payload_type.id }}?
      nil
    end

    def {{ accessor.id }} : {{ payload_type.id }}
      # `nil?`, not `||`: `false` is a real value.
      value = {{ accessor.id }}?
      if value.nil?
        raise ::TypeCastError.new(
          "expected #{{{ variant_class }}}, got #{self.class}"
        )
      else
        value
      end
    end
  {% end %}
end

macro override_variant_reader(accessor, payload_type)
  def {{ accessor.id }}? : {{ payload_type.id }}?
    @value
  end
end
