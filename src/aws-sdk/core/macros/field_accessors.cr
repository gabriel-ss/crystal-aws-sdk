# Accessors for a generated struct field stored as `T?`, whatever its
# Smithy traits (`@required` is not a deserialization guarantee):
#
#   | Method   | Returns | On nil                                 |
#   |----------|---------|----------------------------------------|
#   | `field`  | `T?`    | returns nil                            |
#   | `field!` | `T`     | raises `AWS::MissingRequiredFieldError`|
#   | `field=` | takes `T?` — setter accepts nil       |
#
# Only methods are emitted, not the ivar: stdlib's `getter!` would
# redeclare the ivar and drop its `@[JSON::Field(converter: …)]` annotation.
macro define_field_accessors(name, type)
  def {{ name.id }} : {{ type.id }}?
    @{{ name.id }}
  end

  def {{ name.id }}! : {{ type.id }}
    # `nil?`, not `||`: a `false` Bool is present.
    v = @{{ name.id }}
    # Short shape name, as `validate!` reports it.
    raise ::AWS::MissingRequiredFieldError.new(self.class.name.split("::").last, {{ name.stringify }}) if v.nil?
    v
  end

  def {{ name.id }}=(value : {{ type.id }}?)
    @{{ name.id }} = value
  end
end
