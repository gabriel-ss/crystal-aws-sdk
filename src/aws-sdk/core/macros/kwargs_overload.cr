# Defines a keyword-argument overload of an operation, mirroring its input
# struct's `initialize`:
#
#     client.put_object(bucket: "b", key: "k", body: io)
#
# instead of:
#
#     client.put_object(AWS::S3::PutObjectRequest.new(bucket: "b", key: "k", body: io))
#
# The initializer is found through `methods`, since `instance_vars` is not
# available where these macros expand. The `JSON::PullParser` filter is
# duplicated in `with_copy.cr`: macros cannot share it.

macro define_kwargs_overload(method_name, input_class, return_type)
  # `input_class` may be defined after the client, hence `macro finished`.
  macro finished
    # Skips the `JSON::Serializable` pull-parser initializer.
    \{% init = {{ input_class }}.resolve.methods.find { |m|
         m.name == "initialize" &&
         !(m.args.size == 1 &&
           (r = m.args[0].restriction) &&
           r.stringify =~ /JSON::PullParser/)
       } %}
    \{% if init.args.empty? %}
      # Empty input struct (zero members) — emit a zero-arg
      # overload so the caller can write `client.<op>` instead
      # of `client.<op>({{ input_class }}.new)`. Crystal forbids
      # `*,` followed by no kwargs, so the kwargs syntax isn't
      # available here.
      def \{{ {{ method_name }}.id }} : {{ return_type }}
        \{{ {{ method_name }}.id }}({{ input_class }}.new)
      end
    \{% else %}
      def \{{ {{ method_name }}.id }}(
        *,
        \{% for arg in init.args %}
          \{{arg.name}} : \{{arg.restriction}}\{% unless arg.default_value.is_a?(Nop) %} = \{{arg.default_value}}\{% end %},
        \{% end %}
      ) : {{ return_type }}
        \{{ {{ method_name }}.id }}({{ input_class }}.new(
          \{% for arg in init.args %}
            \{{arg.name}}: \{{arg.name}},
          \{% end %}
        ))
      end
    \{% end %}
  end
end

macro define_kwargs_overload_for_waiter(method_name, input_class, return_type)
  # Keyword overload of `wait_until_<name>(input, max_attempts, *, max_wait)`,
  # e.g. `wait_until_bucket_exists(bucket: "b", max_wait: 5.minutes)`. An
  # input member named `max_attempts` or `max_wait` would fail to compile.
  macro finished
    \{% init = {{ input_class }}.resolve.methods.find { |m|
         m.name == "initialize" &&
         !(m.args.size == 1 &&
           (r = m.args[0].restriction) &&
           r.stringify =~ /JSON::PullParser/)
       } %}
    \{% unless init.args.empty? %}
      def \{{ {{ method_name }}.id }}(
        *,
        \{% for arg in init.args %}
          \{{arg.name}} : \{{arg.restriction}}\{% unless arg.default_value.is_a?(Nop) %} = \{{arg.default_value}}\{% end %},
        \{% end %}
        max_attempts : ::Int32 = ::Int32::MAX,
        max_wait : ::Time::Span,
      ) : {{ return_type }}
        \{{ {{ method_name }}.id }}(
          {{ input_class }}.new(
            \{% for arg in init.args %}
              \{{arg.name}}: \{{arg.name}},
            \{% end %}
          ),
          max_attempts,
          max_wait: max_wait,
        )
      end
    \{% end %}
  end
end

macro define_kwargs_overload_with_block(method_name, input_class, return_type)
  macro finished
    # Skips the `JSON::Serializable` pull-parser initializer.
    \{% init = {{ input_class }}.resolve.methods.find { |m|
         m.name == "initialize" &&
         !(m.args.size == 1 &&
           (r = m.args[0].restriction) &&
           r.stringify =~ /JSON::PullParser/)
       } %}
    \{% if init.args.empty? %}
      def \{{ {{ method_name }}.id }}(&__user_block : {{ return_type }} ->) : Nil
        \{{ {{ method_name }}.id }}({{ input_class }}.new, &__user_block)
      end
    \{% else %}
      def \{{ {{ method_name }}.id }}(
        *,
        \{% for arg in init.args %}
          \{{arg.name}} : \{{arg.restriction}}\{% unless arg.default_value.is_a?(Nop) %} = \{{arg.default_value}}\{% end %},
        \{% end %}
        &__user_block : {{ return_type }} ->
      ) : Nil
        \{{ {{ method_name }}.id }}({{ input_class }}.new(
          \{% for arg in init.args %}
            \{{arg.name}}: \{{arg.name}},
          \{% end %}
        ), &__user_block)
      end
    \{% end %}
  end
end
