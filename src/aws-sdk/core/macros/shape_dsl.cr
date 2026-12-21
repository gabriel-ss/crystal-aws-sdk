require "./field_accessors"
require "../codecs/http_payload"
require "../codecs/xml_cursor"
require "../codecs/cbor_values"

module AWS::Core
  # Per-field metadata of the macro form, read back by the generic
  # shape methods: validation flags (`ShapeDSL::Lazy`) and the member's
  # wire key (`ShapeDSL::CborCoding`). `member` emits it when a reader
  # needs it, always with `key`.
  annotation ShapeField
  end

  # Where an HTTP-bound member travels (REST protocols), from
  # `member`'s `http:` group: `location` is `:header`,
  # `:prefix_headers`, `:query`, `:query_params`, `:label`, `:status`
  # or `:payload`; `wire` is the header / query / label name or the
  # header prefix.
  annotation HttpBinding
  end

  # awsQuery / ec2Query request encoding of a member, from `member`'s
  # `query:` group: `key` is its query name; `kind` is `:scalar`,
  # `:list`, `:map` or `:nested`.
  annotation QueryBinding
  end

  # XML response decoding of a member, from `member`'s `xml_read:`
  # group: `name` is its element name and `kind` how its content is
  # read (a `AWS::Core::XML.read_*` reader name, `:enum`, `:struct`,
  # `:list` with an `elem` reader, or `:expr` with an explicit `expr`);
  # `flattened` members repeat at this level, each read by `elem`.
  annotation XmlRead
  end

  # Declarative form of a generated structure: one `member` call per
  # field declares its storage, JSON mapping and accessors, and a
  # closing `define_shape_methods` call derives the constructor and the
  # validation / default-correction methods from those declarations.
  #
  # Include `ShapeDSL::Lazy` (plus the wire modules a protocol needs:
  # `Http`, `XmlDecoding`, `QueryEncoding`), not this
  # module.
  module ShapeDSL
    macro member(decl, key, default = nil, converter = nil, ignore = false, ignore_serialize = false, accessor = nil, test_key = nil, required = false, host_label = false, nonblank = false, skip_validate = false, http = nil, query = nil, xml_read = nil)
      {% AWS_SHAPE_FIELDS << {decl.var, decl.type, default, required, host_label, nonblank, skip_validate} %}
      # Each annotation only where something reads it: `JSON::Field`
      # for `JSON::Serializable`, `ShapeField` for validation flags and
      # for `CborCoding`'s member keys. The type's `include` lines come
      # before its members, so `@type` already reflects them.
      {% if @type < ::JSON::Serializable %}
        @[::JSON::Field(key: {{ key }}{% if ignore %}, ignore: true{% elsif ignore_serialize %}, ignore_serialize: true{% end %}{% if converter %}, converter: {{ converter }}{% end %})]
      {% end %}
      {% if test_key %}
        @[::AWS::Core::ProtocolTestForm::TestKey(name: {{ test_key }})]
      {% end %}
      {% if required || host_label || nonblank || @type < ::AWS::Core::ShapeDSL::CborCoding %}
        @[::AWS::Core::ShapeField(key: {{ key }}, required: {{ required }}, host_label: {{ host_label }}, nonblank: {{ nonblank }}, skip_validate: {{ skip_validate }})]
      {% end %}
      {% if http %}
        @[::AWS::Core::HttpBinding({{ http.double_splat }}, accessor: {{ (accessor || decl.var).stringify }})]
      {% end %}
      {% if query %}
        @[::AWS::Core::QueryBinding({{ query.double_splat }})]
      {% end %}
      {% if xml_read %}
        @[::AWS::Core::XmlRead({{ xml_read.double_splat }}, default: {{ default }})]
      {% end %}
      @{{ decl.var }} : {{ decl.type }}? = {{ default }}
      {% name = (accessor || decl.var).id %}
      def {{ name }} : {{ decl.type }}?
        @{{ decl.var }}
      end

      def {{ name }}! : {{ decl.type }}
        v = @{{ decl.var }}
        raise ::AWS::MissingRequiredFieldError.new(self.class.name.split("::").last, {{ decl.var.stringify }}) if v.nil?
        v
      end

      def {{ name }}=(value : {{ decl.type }}?)
        @{{ decl.var }} = value
      end
      {% if xml_read && xml_read[:kind] == :expr %}
        # Defined in the shape so the reader's unqualified service type
        # names resolve here, not from the DSL module. Placed after the ivar,
        # which the annotations above must attach to.
        def self.__xml_read_{{ decl.var }}(reader : ::XML::Reader)
          {{ xml_read[:expr] }}
        end
      {% end %}
    end

    # Constructor over every declared field, in declaration order.
    macro define_shape_initialize
      def initialize(
        {% for f in AWS_SHAPE_FIELDS %}
          @{{ f[0].id }} : {{ f[1] }}? = {{ f[2] }},
        {% end %}
      )
      end
    end

    # Recurses into nested structures, collections and union variants,
    # calling `validate!` on every structure reached.
    def self.deep_validate(v : Array) : Nil
      v.each { |e| deep_validate(e) }
    end

    def self.deep_validate(v : Hash) : Nil
      v.each_value { |e| deep_validate(e) }
    end

    def self.deep_validate(v) : Nil
      if v.responds_to?(:validate!)
        v.validate!
      elsif v.responds_to?(:value) && !v.is_a?(Enum)
        deep_validate(v.value)
      end
    end

    # Smithy client error correction for an omitted required output
    # member: the type's zero value where one is supported, else nil.
    {% for t in %w(Int8 Int16 Int32 Int64 Int128 UInt8 UInt16 UInt32 UInt64 UInt128 Float32 Float64) %}
      def self.zero_default(t : ::{{ t.id }}.class) : ::{{ t.id }}
        ::{{ t.id }}.zero
      end
    {% end %}

    def self.zero_default(t : ::String.class) : ::String
      ""
    end

    def self.zero_default(t : ::Bool.class) : ::Bool
      false
    end

    def self.zero_default(t : ::Time.class) : ::Time
      ::Time.unix(0)
    end

    def self.zero_default(t : ::Bytes.class) : ::Bytes
      ::Bytes.empty
    end

    def self.zero_default(t : ::Array(T).class) : ::Array(T) forall T
      t.new
    end

    def self.zero_default(t : ::Hash(K, V).class) : ::Hash(K, V) forall K, V
      t.new
    end

    def self.zero_default(t) : Nil
      nil
    end

    # Reads one XML value in a generated `from_xml`: `kind` is a
    # `AWS::Core::XML.read_*` reader name, `:enum` or `:struct`.
    macro read_xml_value(kind, type)
      {% if kind == :struct %}
        {{ type }}.from_xml(reader)
      {% elsif kind == :enum %}
        ::AWS::Core::XML.read_enum(reader, {{ type }})
      {% else %}
        ::AWS::Core::XML.{{ kind.id }}(reader)
      {% end %}
    end

    # Generic methods over the declared fields, expanded only for the
    # structures a program uses (as `JSON::Serializable` does). The
    # constructor comes from `define_shape_methods`: a method's parameter
    # list can't be derived inside its own body.
    module Lazy
      macro included
        AWS_SHAPE_FIELDS = [] of Nil
        include ::AWS::Core::ShapeDSL
      end

      macro define_shape_methods
        define_shape_initialize
      end

      def validate! : Nil
        {% begin %}
          {%
            fields = @type.instance_vars.map { |iv| {ivar: iv, ann: iv.annotation(::AWS::Core::ShapeField)} }
            shape = @type.name.split("::").last
          %}
          {% for f in fields %}
            {% if f[:ann] && f[:ann][:required] && !f[:ann][:skip_validate] %}
              raise ::AWS::MissingRequiredFieldError.new({{ shape }}, {{ f[:ivar].name.stringify }}) if @{{ f[:ivar].name }}.nil?
            {% end %}
          {% end %}
          {% for f in fields %}
            {% if f[:ann] && f[:ann][:host_label] %}
              raise ::AWS::MissingRequiredFieldError.new({{ shape }}, {{ f[:ivar].name.stringify }}) if @{{ f[:ivar].name }} == ""
            {% end %}
          {% end %}
          {% for f in fields %}
            {% if f[:ann] && f[:ann][:nonblank] %}
              raise ::AWS::MissingRequiredFieldError.new({{ shape }}, {{ f[:ivar].name.stringify }}) if @{{ f[:ivar].name }}.try(&.blank?)
            {% end %}
          {% end %}
          {% for f in fields %}
            ::AWS::Core::ShapeDSL.deep_validate(@{{ f[:ivar].name }})
          {% end %}
        {% end %}
      end

      def correct_required_defaults! : Nil
        {% for ivar in @type.instance_vars %}
          {% ann = ivar.annotation(::AWS::Core::ShapeField) %}
          {% types = ivar.type.union_types.reject { |t| t == Nil } %}
          {% if ann && ann[:required] && types.size == 1 %}
            @{{ ivar.name }} = ::AWS::Core::ShapeDSL.zero_default({{ types.first }}) if @{{ ivar.name }}.nil?
          {% end %}
        {% end %}
      end
    end

    # REST HTTP bindings: request headers, query and path, and decoding
    # of a response's body, headers, status and payload.
    module Http
      # One line per including type; `from_response` itself is parsed
      # once (see `XmlDecoding`).
      macro included
        extend ::AWS::Core::ShapeDSL::Http::ClassMethods
      end

      module ClassMethods
        # Body fields decode from the JSON or XML body (unless a payload
        # member owns the body); HTTP-bound fields come from the
        # response's headers, status and body.
        def from_response(response : ::HTTP::Client::Response)
          {% begin %}
            {%
              bindings = @type.instance.instance_vars.map(&.annotation(::AWS::Core::HttpBinding))
              has_payload = bindings.any? { |b| b && b[:location] == :payload }
              has_body = bindings.any? { |b| b.nil? || ![:payload, :status, :header, :prefix_headers].includes?(b[:location]) }
            %}
            {% if has_payload || !has_body %}
              result = new
            {% else %}
              result = ::AWS::Core::HttpPayload.json_body(response, self)
            {% end %}
            result.apply_http_response(response)
            result
          {% end %}
        end
      end

      # Header-bound members (in declaration order), then prefix-header
      # maps, which never override an explicit header.
      def make_headers
        headers = ::HTTP::Headers.new
        {% for ivar in @type.instance_vars %}
          {% b = ivar.annotation(::AWS::Core::HttpBinding) %}
          {% if b && b[:location] == :header %}
            @{{ ivar.name }}.try do |__value|
              {% if b[:list] %}
                headers.add({{ b[:wire] }}, ::AWS::Core::HttpField.join_header_list(__value{% if b[:list_format] %}, format: {{ b[:list_format] }}{% end %}))
              {% elsif b[:base64] %}
                headers.add({{ b[:wire] }}, ::Base64.strict_encode(__value))
              {% else %}
                headers.add({{ b[:wire] }}, ::AWS::Core::HttpField.to_header(__value{% if b[:format] %}, format: {{ b[:format] }}{% end %}))
              {% end %}
            end
          {% end %}
        {% end %}
        {% for ivar in @type.instance_vars %}
          {% b = ivar.annotation(::AWS::Core::HttpBinding) %}
          {% if b && b[:location] == :prefix_headers %}
            @{{ ivar.name }}.try &.each do |__key, __value|
              next if headers.has_key?({{ b[:wire] }} + __key)
              {% if b[:list_values] %}
                headers.add({{ b[:wire] }} + __key, ::AWS::Core::HttpField.join_header_list(__value))
              {% else %}
                headers.add({{ b[:wire] }} + __key, ::AWS::Core::HttpField.to_header(__value))
              {% end %}
            end
          {% end %}
        {% end %}
        headers
      end

      # Query-bound members, then query maps (which never override a
      # modeled query member); nil when the structure has neither.
      def make_params
        {% begin %}
          {%
            query = @type.instance_vars.select { |iv| iv.annotation(::AWS::Core::HttpBinding) && iv.annotation(::AWS::Core::HttpBinding)[:location] == :query }
            query_maps = @type.instance_vars.select { |iv| iv.annotation(::AWS::Core::HttpBinding) && iv.annotation(::AWS::Core::HttpBinding)[:location] == :query_params }
            reserved = query.map { |iv| iv.annotation(::AWS::Core::HttpBinding)[:wire] }
          %}
          {% if query.empty? && query_maps.empty? %}
            nil
          {% else %}
            params = ::URI::Params.new
            {% for ivar in query %}
              {% b = ivar.annotation(::AWS::Core::HttpBinding) %}
              {% if b[:list] %}
                @{{ ivar.name }}.try &.each do |__elem|
                  params.add({{ b[:wire] }}, ::AWS::Core::HttpField.to_query(__elem{% if b[:list_format] %}, format: {{ b[:list_format] }}{% end %}))
                end
              {% else %}
                @{{ ivar.name }}.try { |__value| params.add({{ b[:wire] }}, ::AWS::Core::HttpField.to_query(__value{% if b[:format] %}, format: {{ b[:format] }}{% end %})) }
              {% end %}
            {% end %}
            {% unless query_maps.empty? || reserved.empty? %}
              reserved_query_keys = ::Set{ {{ reserved.splat }} }
            {% end %}
            {% for ivar in query_maps %}
              @{{ ivar.name }}.try &.each do |__key, __value|
                {% unless reserved.empty? %}
                  next if reserved_query_keys.includes?(__key)
                {% end %}
                {% if ivar.annotation(::AWS::Core::HttpBinding)[:list_values] %}
                  __value.each { |__elem| params.add(__key, ::AWS::Core::HttpField.to_query(__elem)) }
                {% else %}
                  params.add(__key, ::AWS::Core::HttpField.to_query(__value))
                {% end %}
              end
            {% end %}
            params
          {% end %}
        {% end %}
      end

      # Expands `{Label}` / `{Label+}` placeholders of a URI template in
      # template order; `shape` names the input in the error raised for
      # an unset label.
      def make_path(template : String, shape : String) : String
        String.build do |io|
          pos = 0
          template.scan(/\{([^}]+)\}/) do |m|
            io << template[pos...m.begin]
            raw = m[1]
            greedy = raw.ends_with?('+')
            value = uri_label_value(greedy ? raw[0..-2] : raw, shape)
            io << (greedy ? ::URI.encode_path(value) : ::URI.encode_path_segment(value))
            pos = m.end
          end
          io << template[pos..]
        end
      end

      # The string value of the member bound to URI label `label`.
      private def uri_label_value(label : String, shape : String) : String
        {% for ivar in @type.instance_vars %}
          {% b = ivar.annotation(::AWS::Core::HttpBinding) %}
          {% if b && b[:location] == :label %}
            if label == {{ b[:wire] }}
              {% if b[:label_default] %}
                return ::AWS::Core::HttpField.to_label((@{{ ivar.name }}.presence || {{ b[:label_default] }}){% if b[:format] %}, format: {{ b[:format] }}{% end %})
              {% else %}
                return ::AWS::Core::HttpField.to_label(::AWS.required_field!(@{{ ivar.name }}, shape, {{ b[:accessor] }}){% if b[:format] %}, format: {{ b[:format] }}{% end %})
              {% end %}
            end
          {% end %}
        {% end %}
        raise ::ArgumentError.new("URI template label {#{label}} has no bound member")
      end

      # Fills the HTTP-bound fields from `response`, in declaration
      # order. Also applied by modeled errors to their payload.
      def apply_http_response(response : ::HTTP::Client::Response) : Nil
        {% begin %}
          {% for ivar in @type.instance_vars %}
            {% b = ivar.annotation(::AWS::Core::HttpBinding) %}
            {% if b %}
              {%
                types = ivar.type.union_types.reject { |u| u == Nil }
                type = types.size == 1 ? types.first : "(#{types.join(" | ").id})".id
                kind = b[:payload]
              %}
              {% if b[:location] == :status %}
                @{{ ivar.name }} = response.status_code
              {% elsif b[:location] == :header && b[:list] %}
                @{{ ivar.name }} = ::AWS::Core::HttpField.from_header_list(response.headers[{{ b[:wire] }}]?, {{ type }}{% if b[:list_format] %}, format: {{ b[:list_format] }}{% end %})
              {% elsif b[:location] == :header %}
                @{{ ivar.name }} = ::AWS::Core::HttpField.from_header(response.headers[{{ b[:wire] }}]?, {{ type }}{% if b[:format] %}, format: {{ b[:format] }}{% end %}{% if b[:base64] %}, base64: true{% end %})
              {% elsif b[:location] == :prefix_headers %}
                @{{ ivar.name }} = ::AWS::Core::HttpField.{{ (b[:list_values] ? "prefix_header_lists" : "prefix_headers").id }}(response.headers, {{ b[:wire] }})
              {% elsif b[:location] == :payload && kind == :blob %}
                @{{ ivar.name }} = ::AWS::Core::HttpPayload.bytes(response, required: {{ !!b[:payload_required] }})
              {% elsif b[:location] == :payload && (kind == :stream || kind == :string) %}
                @{{ ivar.name }} = ::AWS::Core::HttpPayload.{{ kind.id }}(response, required: {{ !!b[:payload_required] }})
              {% elsif b[:location] == :payload && kind == :enum %}
                @{{ ivar.name }} = ::AWS::Core::HttpPayload.enum_value(response, {{ types.find { |u| u != String } }}, required: {{ !!b[:payload_required] }})
              {% elsif b[:location] == :payload %}
                {% target = kind == :union ? b[:union_module].id : (kind == :document ? "::AWS::Document".id : type) %}
                @{{ ivar.name }} = ::AWS::Core::HttpPayload.json(response, {{ target }}, required: {{ !!b[:payload_required] }}, shape: {{ @type.name.split("::").last }}, member: {{ b[:member_name] || "" }})
              {% end %}
            {% end %}
          {% end %}
        {% end %}
      end
    end

    # XML response decoding (awsQuery / ec2Query).
    module XmlDecoding
      # Kept to a constructor call: an included hook is expanded and
      # parsed again for every type that includes the module, while
      # the decoding below is parsed once and expanded only for the
      # types a program decodes (`JSON::Serializable`'s arrangement).
      macro included
        def self.from_xml(reader : ::XML::Reader) : self
          instance = allocate
          instance.initialize(__xml_reader: reader)
          ::GC.add_finalizer(instance) if instance.responds_to?(:finalize)
          instance
        end
      end

      # XML decoding (awsQuery / ec2Query responses): elements are
      # matched by name, unknown ones skipped, and each field takes its
      # model default where its element was absent.
      def initialize(*, __xml_reader reader : ::XML::Reader)
        {% begin %}
          {%
            fields = [] of Nil
            @type.instance_vars.each do |ivar|
              x = ivar.annotation(::AWS::Core::XmlRead)
              if x
                inner = ivar.type.union_types.reject { |u| u == Nil }.first
                collection = x[:flattened] || x[:kind] == :list
                elem = collection ? inner.type_vars.first : inner
                kind = collection ? x[:elem] : x[:kind]
                read_type = kind == :enum ? (collection ? elem.union_types : ivar.type.union_types).find { |u| u != String && u != Nil } : elem
                if x[:kind] == :expr
                  mode = :expr
                elsif x[:flattened]
                  mode = :flattened
                elsif x[:kind] == :list
                  mode = :list
                else
                  mode = :value
                end
                fields << {ivar: ivar, name: x[:name], mode: mode, kind: kind, type: read_type, inner: inner, elem: elem}
              end
            end
          %}
          {% for ivar in @type.instance_vars %}
            __var_{{ ivar.name }} : {{ ivar.type }} = nil
          {% end %}
          ::AWS::Core::XML.each_child_element(reader) do |__name|
            {% for f in fields %}
              if __name == {{ f[:name] }}
                {% if f[:mode] == :expr %}
                  __var_{{ f[:ivar].name }} = {{ @type }}.__xml_read_{{ f[:ivar].name }}(reader)
                {% elsif f[:mode] == :flattened %}
                  (__var_{{ f[:ivar].name }} ||= {{ f[:inner] }}.new) << read_xml_value({{ f[:kind] }}, {{ f[:type] }})
                {% elsif f[:mode] == :list %}
                  __var_{{ f[:ivar].name }} = ::AWS::Core::XML.read_list(reader, {{ f[:elem] }}) { read_xml_value({{ f[:kind] }}, {{ f[:type] }}) }
                {% else %}
                  __var_{{ f[:ivar].name }} = read_xml_value({{ f[:kind] }}, {{ f[:type] }})
                {% end %}
                next
              end
            {% end %}
            ::AWS::Core::XML.skip_element(reader)
          end
          {% for ivar in @type.instance_vars %}
            {% x = ivar.annotation(::AWS::Core::XmlRead) %}
            {% if x && x[:default] != nil %}
              @{{ ivar.name }} = __var_{{ ivar.name }}.nil? ? ({{ x[:default] }}) : __var_{{ ivar.name }}
            {% else %}
              @{{ ivar.name }} = __var_{{ ivar.name }}
            {% end %}
          {% end %}
        {% end %}
      end
    end

    # Smithy RPC v2 CBOR bodies: a structure is a map from member name
    # (each member's `ShapeField` key) to value, null members left
    # out. Arranged like `XmlDecoding`: the hook only defines
    # `from_cbor`, the decoding is an `initialize` overload parsed once.
    module CborCoding
      macro included
        def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : self
          instance = allocate
          instance.initialize(__cbor_decoder: decoder)
          ::GC.add_finalizer(instance) if instance.responds_to?(:finalize)
          instance
        end

        def self.from_cbor(body : ::String | ::Bytes) : self
          from_cbor(::AWS::Core::CBOR::Decoder.new(body))
        end
      end

      def initialize(*, __cbor_decoder decoder : ::AWS::Core::CBOR::Decoder)
        {% begin %}
          {% fields = [] of Nil %}
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(::AWS::Core::ShapeField) %}
            {% if ann %}
              {% types = ivar.type.union_types.reject(&.nilable?) %}
              {% fields << {ivar: ivar, key: ann[:key], read: types.size == 1 ? types.first : ivar.type} %}
            {% end %}
          {% end %}
          {% for f in fields %}
            __var_{{ f[:ivar].name }} : {{ f[:ivar].type }} = nil
          {% end %}
          decoder.read_map do |__key|
            next if decoder.null?
            {% for f in fields %}
              if __key == {{ f[:key] }}
                __var_{{ f[:ivar].name }} = ::AWS::Core::CBOR.read_value(decoder, {{ f[:read] }})
                next
              end
            {% end %}
            decoder.skip
          end
          {% for ivar in @type.instance_vars %}
            {% if fields.any? { |f| f[:ivar].name == ivar.name } %}
              {% if ivar.has_default_value? && !ivar.default_value.is_a?(NilLiteral) %}
                @{{ ivar.name }} = __var_{{ ivar.name }}.nil? ? ({{ ivar.default_value }}) : __var_{{ ivar.name }}
              {% else %}
                @{{ ivar.name }} = __var_{{ ivar.name }}
              {% end %}
            {% elsif ivar.has_default_value? %}
              @{{ ivar.name }} = {{ ivar.default_value }}
            {% else %}
              @{{ ivar.name }} = nil
            {% end %}
          {% end %}
        {% end %}
      end

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        {% begin %}
          {% fields = [] of Nil %}
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(::AWS::Core::ShapeField) %}
            {% if ann %}
              {% fields << {ivar: ivar, key: ann[:key]} %}
            {% end %}
          {% end %}
          __size = 0
          {% for f in fields %}
            __size += 1 unless @{{ f[:ivar].name }}.nil?
          {% end %}
          encoder.write_map_start(__size)
          {% for f in fields %}
            unless (__value = @{{ f[:ivar].name }}).nil?
              encoder.write({{ f[:key] }})
              ::AWS::Core::CBOR.write_value(encoder, __value)
            end
          {% end %}
        {% end %}
      end

      def to_cbor : ::Bytes
        io = ::IO::Memory.new
        to_cbor(::AWS::Core::CBOR::Encoder.new(io))
        io.to_slice
      end
    end

    # awsQuery / ec2Query request encoding.
    module QueryEncoding
      # awsQuery / ec2Query form encoding of every member, under
      # `key_path`.
      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        {% for ivar in @type.instance_vars %}
          {% q = ivar.annotation(::AWS::Core::QueryBinding) %}
          {% if q %}
            @{{ ivar.name }}.try do |__value|
              {% if q[:kind] == :list %}
                ::AWS::Core::QueryEncoder.encode_list(__value, params, [*key_path, {{ q[:key] }}]{% if q[:member_name] %}, member_name: {{ q[:member_name] }}{% end %}{% if q[:flattened] %}, flattened: true{% end %}{% if q[:format] %}, format: {{ q[:format] }}{% end %})
              {% elsif q[:kind] == :map %}
                ::AWS::Core::QueryEncoder.encode_map(__value, params, [*key_path, {{ q[:key] }}]{% if q[:key_name] %}, key_name: {{ q[:key_name] }}{% end %}{% if q[:value_name] %}, value_name: {{ q[:value_name] }}{% end %}{% if q[:flattened] %}, flattened: true{% end %}{% if q[:value_format] %}, value_format: {{ q[:value_format] }}{% end %})
              {% elsif q[:kind] == :nested %}
                __value.encode_query_into(params, [*key_path, {{ q[:key] }}])
              {% else %}
                ::AWS::Core::QueryEncoder.encode(__value, params, [*key_path, {{ q[:key] }}]{% if q[:format] %}, format: {{ q[:format] }}{% end %})
              {% end %}
            end
          {% end %}
        {% end %}
      end
    end
  end
end
