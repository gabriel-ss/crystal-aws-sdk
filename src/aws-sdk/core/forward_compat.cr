# Hooks that fire when the SDK meets an enum value or union variant it
# doesn't model (the raw wire value is preserved). Both default to `nil`
# (off); set them once at startup to log or count such values.
#
# Example:
#
# ```
# AWS::Core::ForwardCompat.on_unknown_enum_value = ->(enum_class : String, raw : String) {
#   Log.warn { "AWS returned unknown enum value #{raw.inspect} for #{enum_class} — SDK likely out of date" }
# }
# ```
module AWS::Core::ForwardCompat
  # Fires when an enum parse falls back to the raw `String` arm of
  # `Union(EnumType, String)`. Args: the enum's qualified name (e.g.
  # `"AWS::S3::StorageClass"`) and the raw wire value.
  class_property on_unknown_enum_value : Proc(String, String, Nil)? = nil

  # Fires with the union's class name when a `TaggedUnion::UnknownMember`
  # is asked to serialize itself, just before that raises.
  class_property on_unknown_union_serialize : Proc(String, Nil)? = nil

  # Called by generated enum parsing; fires the hook and returns `raw`.
  # Empty strings skip the hook: they are absent values or documented
  # sentinels (S3 `GetBucketLocation` returns an empty
  # `LocationConstraint` for us-east-1), not unmodeled variants.
  def self.unknown_enum_fallback(enum_class : Class, raw : String) : String
    return raw if raw.empty?
    if hook = @@on_unknown_enum_value
      hook.call(enum_class.to_s, raw)
    end
    raw
  end
end
