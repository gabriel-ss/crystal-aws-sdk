# Defines `with(*, ...) : self`, a copy with the given fields replaced,
# from the type's `initialize` arguments; each defaults to its `@ivar`.
# Keyword-only, so a positional value cannot silently replace the first
# field. Skips the `JSON::Serializable` pull-parser initializer.
macro define_with_copy
  macro finished
    \{% init = @type.methods.find { |m|
          m.name == "initialize" &&
            !(m.args.size == 1 &&
              (r = m.args[0].restriction) &&
              r.stringify =~ /JSON::PullParser/)
        } %}
    def with(
      *,
      \{% for arg in init.args %}
        \{{arg.name}} : \{{arg.restriction}} = @\{{arg.name}},
      \{% end %}
    ) : self
      \{{@type}}.new(
        \{% for arg in init.args %}
          \{{arg.name}}: \{{arg.name}},
        \{% end %}
      )
    end
  end
end
