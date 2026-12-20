# Crystal name sets the codegen checks before using a Smithy name as an
# identifier, and the naming rules built on them. Colliding names get `_`
# (keywords, class names) or `_v` (method names).
module AWS::Codegen::Render::Naming
  # Crystal keywords: not valid as a parameter or property name (`@for : T`).
  CRYSTAL_KEYWORDS = Set{
    "abstract", "alias", "annotation", "as", "asm", "begin",
    "break", "case", "class", "def", "do", "else", "elsif",
    "end", "ensure", "enum", "extend", "false", "for", "fun",
    "if", "in", "include", "lib", "macro", "module", "next",
    "nil", "of", "out", "pointerof", "private", "protected",
    "require", "rescue", "return", "select", "self", "sizeof",
    "struct", "super", "then", "true", "type", "typeof",
    "union", "unless", "until", "when", "while", "with",
    "yield",
  }

  # Methods every object already has; a member accessor or union factory with
  # one of these names would shadow it.
  OBJECT_METHODS = Set{
    "to_s", "hash", "inspect", "dup", "clone", "class", "object_id",
    "tap", "itself", "==", "!=",
  }

  # Pseudo-methods, which cannot be redefined. Only the public accessor gets
  # the `_v` suffix; the ivar and wire key keep the raw name.
  PSEUDO_METHODS = Set{
    "is_a", "nil", "responds_to", "as",
  }

  # Built-in class names a union variant class (`nil` → `Nil`) would shadow.
  BUILTIN_CLASS_NAMES = Set{
    "Nil", "Self", "Class", "Object", "Value", "Reference",
    "Bool", "Int", "Int8", "Int16", "Int32", "Int64",
    "UInt8", "UInt16", "UInt32", "UInt64",
    "Float", "Float32", "Float64", "String", "Symbol",
    "Array", "Hash", "Set", "Tuple", "NamedTuple", "Range",
    "Proc", "Time", "Slice", "Bytes", "Regex", "Char",
  }

  # Class name of a union variant (`Variants::<Name>`): `String#camelcase`
  # (`lakeFormation` → `LakeFormation`) plus `_` on a built-in class name.
  # Every writer that emits or references variant classes must use this.
  def self.variant_class_name(member : String) : String
    class_name = member.camelcase
    class_name = "#{class_name}_" if BUILTIN_CLASS_NAMES.includes?(class_name)
    class_name
  end

  # Ivar / storage name for a member: snake_case, with `_` on keyword
  # collisions (`type` → `type_`).
  def self.property_name(member : String) : String
    snake = member.underscore
    CRYSTAL_KEYWORDS.includes?(snake) ? "#{snake}_" : snake
  end

  # Methods generated on every shape struct. A member accessor with the same
  # name would be silently replaced by a later `def` (a member named
  # `validate`), so the accessor gets the `_v` suffix.
  CODEGEN_EMITTED_METHODS = Set{
    "validate", "make_headers", "make_params",
    "correct_required_defaults", "to_json", "from_json",
    "from_xml", "from_response", "to_protocol_test_form",
    "context_params",
    # Defined by `AWS::Core::ShapeDSL` and the operation macros.
    "make_path", "apply_http_response", "encode_query_into",
    "refresh_idempotency_tokens",
    # A member named `initialize` would replace the constructor.
    "initialize",
  }

  # Public accessor name: `property_name`, with `_v` on a collision with an
  # Object method, pseudo-method or generated method. The ivar keeps
  # `property_name`.
  PSEUDO_ACCESSOR_COLLISIONS = OBJECT_METHODS + PSEUDO_METHODS + CODEGEN_EMITTED_METHODS

  def self.accessor_name(member : String) : String
    base = property_name(member)
    PSEUDO_ACCESSOR_COLLISIONS.includes?(base) ? "#{base}_v" : base
  end

  # Constant name for a Smithy enum member (`MyEnum::Standard`), following the
  # Go and Rust SDK rules:
  #
  #   1. Split on any non-alnum sequence.
  #   2. Split each segment into words (see `split_enum_words`).
  #   3. Title-case each word; acronyms collapse (`SQL` → `Sql`).
  #   4. Concatenate; prefix `_` if the result starts with a digit.
  #
  # Every site that names an enum constant must use this.
  def self.enum_member_name(member : String) : String
    words = [] of String
    member.split(/[^A-Za-z0-9]+/).each do |seg|
      split_enum_words(seg).each { |w| words << w }
    end
    ident = words.map { |w| title_word(w) }.join("")
    ident = "_#{ident}" if !ident.empty? && ident[0].ascii_number?
    ident
  end

  # Word boundaries within an alnum segment:
  #   * digit → upper (`x509Subject` → `x509|Subject`)
  #   * lower → upper, unless only capitals follow (`objectCreated` splits,
  #     `MySQL` stays one word)
  #   * upper → upper followed by lower (`SQLDatabase` → `SQL|Database`)
  private def self.split_enum_words(seg : String) : Array(String)
    return [] of String if seg.empty?
    chars = seg.chars
    boundaries = [] of Int32
    chars.each_with_index do |c, i|
      next if i == 0
      prev = chars[i - 1]
      nextc = chars[i + 1]?
      if prev.ascii_number? && c.ascii_uppercase?
        boundaries << i
      elsif prev.ascii_lowercase? && c.ascii_uppercase?
        boundaries << i if chars[i..].any?(&.ascii_lowercase?)
      elsif prev.ascii_uppercase? && c.ascii_uppercase? && nextc && nextc.ascii_lowercase?
        boundaries << i
      end
    end
    out = [] of String
    start = 0
    boundaries.each do |b|
      out << seg[start...b]
      start = b
    end
    out << seg[start..]
    out
  end

  private def self.title_word(word : String) : String
    return word if word.empty?
    down = word.downcase
    down[0].to_s.upcase + down[1..]
  end

  # Module names for services whose `sdkId` doesn't canonicalize well
  # (lowercase `fis`, `mq`, irregular `SESv2`), matching Ruby's names. Keyed on
  # the sdkId lowercased with whitespace collapsed.
  SERVICE_MODULE_NAME_OVERRIDES = {
    "codeartifact"              => "CodeArtifact",
    "billingconductor"          => "BillingConductor",
    "codestar notifications"    => "CodeStarNotifications",
    "ecr public"                => "ECRPublic",
    "elastic load balancing v2" => "ElasticLoadBalancingV2",
    "emr containers"            => "EMRContainers",
    "finspace data"             => "FinSpaceData",
    "fis"                       => "FIS",
    "identitystore"             => "IdentityStore",
    "iotdeviceadvisor"          => "IoTDeviceAdvisor",
    "ivs"                       => "IVS",
    "mq"                        => "MQ",
    "resiliencehub"             => "ResilienceHub",
    "savingsplans"              => "SavingsPlans",
    "sesv2"                     => "SESV2",
  }

  # PascalCase module name for a service's `sdkId`: the override map, else
  # `canonicalize_name`.
  def self.service_module_name(sdk_id : String) : String
    key = sdk_id.strip.downcase.gsub(/\s+/, " ")
    SERVICE_MODULE_NAME_OVERRIDES[key]? || AWS::Codegen::Render.canonicalize_name(sdk_id)
  end

  # Directory / file name for a service: the module name lowercased, as in
  # the Ruby, Rust and Go SDKs (`codeartifact`).
  def self.service_file_name(module_name : String) : String
    module_name.downcase
  end

  # `**Deprecated[ since X].** <message>` doc prefix for the raw `@deprecated`
  # trait body, for sites where an `@[Deprecated]` annotation can't be used.
  # Nil when the trait is absent.
  def self.deprecated_doc(trait : ::JSON::Any?) : String?
    return if trait.nil?
    parts = ["**Deprecated"]
    if trait.raw.is_a?(Hash)
      hash = trait.as_h
      if since = hash["since"]?.try(&.as_s?)
        parts << " since #{since}"
      end
    end
    parts << ".**"
    if trait.raw.is_a?(Hash)
      msg = trait.as_h["message"]?.try(&.as_s?)
      parts << " #{msg}" if msg && !msg.empty?
    end
    parts.join
  end

  # `@[Deprecated("msg")]` line for a `def` / `class` / `struct` / `module`;
  # nil when the trait is absent. The message defaults to "deprecated".
  def self.deprecated_annotation(trait : ::JSON::Any?) : String?
    return if trait.nil?
    message = "deprecated"
    if trait.raw.is_a?(Hash)
      hash = trait.as_h
      if raw_msg = hash["message"]?.try(&.as_s?)
        message = raw_msg unless raw_msg.empty?
      end
      if since = hash["since"]?.try(&.as_s?)
        message = "#{message} (since #{since})"
      end
    end
    "@[Deprecated(#{message.inspect})]"
  end
end
