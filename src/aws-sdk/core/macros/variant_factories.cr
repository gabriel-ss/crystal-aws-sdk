# Defines one factory per union variant, each returning the union alias
# `Type`, so `{"pk" => Mod.s("u1"), "age" => Mod.n("42")}` infers
# `Hash(String, Type)` rather than a hash of the variant classes (Crystal
# collections are invariant).
#
# `specs`: `{factory_method, variant_class, payload_type}` tuples; a
# `::Nil` payload (Unit variant) gives a zero-argument factory.
macro define_variant_factories(*specs)
  {% for spec in specs %}
    {% method_name = spec[0] %}
    {% variant_class = spec[1] %}
    {% payload_type = spec[2] %}

    {% if payload_type.stringify == "::Nil" %}
      # `.as(Type)`: a return type restriction alone does not widen the
      # inferred type.
      def self.{{ method_name.id }} : Type
        Variants::{{ variant_class.id }}.new(nil).as(Type)
      end
    {% else %}
      def self.{{ method_name.id }}(value : {{ payload_type.id }}) : Type
        Variants::{{ variant_class.id }}.new(value).as(Type)
      end
    {% end %}
  {% end %}
end
