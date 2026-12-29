require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppMesh
  # An object that represents the access logging information for a virtual
  # node.
  module AccessLog
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::AppMesh::FileAccessLog},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The file object to send virtual node access logs to.
      class File
        getter value : AWS::AppMesh::FileAccessLog

        def initialize(@value : AWS::AppMesh::FileAccessLog)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::FileAccessLog)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::FileAccessLog.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Unknown

    define_variant_factories(
      {file, File, AWS::AppMesh::FileAccessLog},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "file" then Variants::File.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AccessLog",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AccessLog",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::File then "file"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::AccessLog::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::AccessLog.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::AccessLog.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::AccessLog.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::AccessLog.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the Cloud Map attribute information for your
  # virtual node.
  #
  # **Note:**
  #
  # Cloud Map is not available in the eu-south-1 Region.
  class AwsCloudMapInstanceAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an Cloud Map service instance attribute key. Any Cloud Map
    # service instance that contains the specified key and value is
    # returned.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of an Cloud Map service instance attribute key. Any Cloud
    # Map service instance that contains the specified key and value is
    # returned.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # An object that represents the Cloud Map service discovery information
  # for your virtual node.
  #
  # **Note:**
  #
  # Cloud Map is not available in the eu-south-1 Region.
  class AwsCloudMapServiceDiscovery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Cloud Map namespace to use.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The name of the Cloud Map service to use.
    member service_name : ::String, "serviceName", required: true

    # A string map that contains attributes with values that you can use to
    # filter instances by any custom attribute that you specified when you
    # registered the instance. Only instances that match all of the
    # specified key/value pairs will be returned.
    member attributes : ::Array(AWS::AppMesh::AwsCloudMapInstanceAttribute), "attributes"

    # The preferred IP version that this virtual node uses. Setting the IP
    # preference on the virtual node only overrides the IP preference set
    # for the mesh on this specific node.
    member ip_preference : (AWS::AppMesh::IpPreference | ::String), "ipPreference", converter: AWS::AppMesh::Converters::IpPreference

    define_shape_methods
  end

  # An object that represents the backends that a virtual node is expected to
  # send outbound traffic to.
  module Backend
    module Readers
      define_variant_readers(
        {as_virtual_service, Variants::VirtualService, AWS::AppMesh::VirtualServiceBackend},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies a virtual service to use as a backend.
      class VirtualService
        getter value : AWS::AppMesh::VirtualServiceBackend

        def initialize(@value : AWS::AppMesh::VirtualServiceBackend)
        end

        include Readers
        override_variant_reader(as_virtual_service, AWS::AppMesh::VirtualServiceBackend)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualServiceBackend.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VirtualService | Unknown

    define_variant_factories(
      {virtual_service, VirtualService, AWS::AppMesh::VirtualServiceBackend},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "virtualService" then Variants::VirtualService.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Backend",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Backend",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::VirtualService then "virtualService"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::Backend::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::Backend.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::Backend.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::Backend.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::Backend.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the default properties for a backend.
  class BackendDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A reference to an object that represents a client policy.
    member client_policy : AWS::AppMesh::ClientPolicy, "clientPolicy"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request syntax was malformed. Check your request syntax and try
  # again.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents a client policy.
  class ClientPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A reference to an object that represents a Transport Layer Security
    # (TLS) client policy.
    member tls : AWS::AppMesh::ClientPolicyTls, "tls"

    define_shape_methods
  end

  # A reference to an object that represents a Transport Layer Security
  # (TLS) client policy.
  class ClientPolicyTls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to an object that represents a TLS validation context.
    member validation : AWS::AppMesh::TlsValidationContext, "validation", required: true

    # Whether the policy is enforced. The default is `True`, if a value
    # isn't specified.
    member enforce : ::Bool, "enforce"

    # One or more ports that the policy is enforced for.
    member ports : ::Array(::Int32), "ports"

    # A reference to an object that represents a client's TLS certificate.
    member certificate : AWS::AppMesh::ClientTlsCertificate::Type, "certificate", converter: AWS::AppMesh::ClientTlsCertificate

    define_shape_methods
  end

  # An object that represents the client's certificate.
  module ClientTlsCertificate
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::AppMesh::ListenerTlsFileCertificate},
        {as_sds, Variants::Sds, AWS::AppMesh::ListenerTlsSdsCertificate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents a local file certificate. The certificate
      # must meet specific requirements and you must have proxy authorization
      # enabled. For more information, see [Transport Layer Security
      # (TLS)](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html).
      class File
        getter value : AWS::AppMesh::ListenerTlsFileCertificate

        def initialize(@value : AWS::AppMesh::ListenerTlsFileCertificate)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::ListenerTlsFileCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::ListenerTlsFileCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a client's TLS Secret
      # Discovery Service certificate.
      class Sds
        getter value : AWS::AppMesh::ListenerTlsSdsCertificate

        def initialize(@value : AWS::AppMesh::ListenerTlsSdsCertificate)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::ListenerTlsSdsCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::ListenerTlsSdsCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {file, File, AWS::AppMesh::ListenerTlsFileCertificate},
      {sds, Sds, AWS::AppMesh::ListenerTlsSdsCertificate},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ClientTlsCertificate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ClientTlsCertificate",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::ClientTlsCertificate::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::ClientTlsCertificate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::ClientTlsCertificate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::ClientTlsCertificate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::ClientTlsCertificate.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request contains a client token that was used for a previous update
  # resource call with different specifications. Try the request again with
  # a new client token.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateGatewayRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the gateway route.
    member gateway_route_name : ::String, "gatewayRouteName", required: true

    # **Required.**
    # The name of the service mesh to create the gateway route in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual gateway to associate the gateway route with.
    # If the virtual gateway is in a shared mesh, then you must be the owner
    # of the virtual gateway resource.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # **Required.**
    # The gateway route specification to apply.
    member spec : AWS::AppMesh::GatewayRouteSpec, "spec", required: true

    # Optional metadata that you can apply to the gateway route to assist
    # with categorization and organization. Each tag consists of a key and
    # an optional value, both of which you define. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then the account that you specify must
    # share the mesh with your account before you can create the resource in
    # the service mesh. For more information about mesh sharing, see
    # [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateGatewayRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your gateway route following the create call.
    member gateway_route : AWS::AppMesh::GatewayRouteData, "gatewayRoute", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "gatewayRoute"}

    define_shape_methods
  end

  class CreateMeshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the service mesh.
    member mesh_name : ::String, "meshName", required: true

    # The service mesh specification to apply.
    member spec : AWS::AppMesh::MeshSpec, "spec"

    # Optional metadata that you can apply to the service mesh to assist
    # with categorization and organization. Each tag consists of a key and
    # an optional value, both of which you define. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMeshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your service mesh following the create call.
    member mesh : AWS::AppMesh::MeshData, "mesh", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "mesh"}

    define_shape_methods
  end

  class CreateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the route.
    member route_name : ::String, "routeName", required: true

    # **Required.**
    # The name of the service mesh to create the route in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual router in which to create the route. If the
    # virtual router is in a shared mesh, then you must be the owner of the
    # virtual router resource.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # **Required.**
    # The route specification to apply.
    member spec : AWS::AppMesh::RouteSpec, "spec", required: true

    # Optional metadata that you can apply to the route to assist with
    # categorization and organization. Each tag consists of a key and an
    # optional value, both of which you define. Tag keys can have a maximum
    # character length of 128 characters, and tag values can have a maximum
    # length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then the account that you specify must
    # share the mesh with your account before you can create the resource in
    # the service mesh. For more information about mesh sharing, see
    # [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your mesh following the create call.
    member route : AWS::AppMesh::RouteData, "route", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "route"}

    define_shape_methods
  end

  class CreateVirtualGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the virtual gateway.
    member virtual_gateway_name : ::String, "virtualGatewayName", required: true

    # **Required.**
    # The name of the service mesh to create the virtual gateway in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The virtual gateway specification to apply.
    member spec : AWS::AppMesh::VirtualGatewaySpec, "spec", required: true

    # Optional metadata that you can apply to the virtual gateway to assist
    # with categorization and organization. Each tag consists of a key and
    # an optional value, both of which you define. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then the account that you specify must
    # share the mesh with your account before you can create the resource in
    # the service mesh. For more information about mesh sharing, see
    # [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVirtualGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual gateway following the create
    # call.
    member virtual_gateway : AWS::AppMesh::VirtualGatewayData, "virtualGateway", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualGateway"}

    define_shape_methods
  end

  class CreateVirtualNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the virtual node.
    member virtual_node_name : ::String, "virtualNodeName", required: true

    # **Required.**
    # The name of the service mesh to create the virtual node in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The virtual node specification to apply.
    member spec : AWS::AppMesh::VirtualNodeSpec, "spec", required: true

    # Optional metadata that you can apply to the virtual node to assist
    # with categorization and organization. Each tag consists of a key and
    # an optional value, both of which you define. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then the account that you specify must
    # share the mesh with your account before you can create the resource in
    # the service mesh. For more information about mesh sharing, see
    # [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVirtualNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual node following the create call.
    member virtual_node : AWS::AppMesh::VirtualNodeData, "virtualNode", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualNode"}

    define_shape_methods
  end

  class CreateVirtualRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the virtual router.
    member virtual_router_name : ::String, "virtualRouterName", required: true

    # **Required.**
    # The name of the service mesh to create the virtual router in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The virtual router specification to apply.
    member spec : AWS::AppMesh::VirtualRouterSpec, "spec", required: true

    # Optional metadata that you can apply to the virtual router to assist
    # with categorization and organization. Each tag consists of a key and
    # an optional value, both of which you define. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then the account that you specify must
    # share the mesh with your account before you can create the resource in
    # the service mesh. For more information about mesh sharing, see
    # [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVirtualRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual router following the create call.
    member virtual_router : AWS::AppMesh::VirtualRouterData, "virtualRouter", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualRouter"}

    define_shape_methods
  end

  class CreateVirtualServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the virtual service.
    member virtual_service_name : ::String, "virtualServiceName", required: true

    # **Required.**
    # The name of the service mesh to create the virtual service in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The virtual service specification to apply.
    member spec : AWS::AppMesh::VirtualServiceSpec, "spec", required: true

    # Optional metadata that you can apply to the virtual service to assist
    # with categorization and organization. Each tag consists of a key and
    # an optional value, both of which you define. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then the account that you specify must
    # share the mesh with your account before you can create the resource in
    # the service mesh. For more information about mesh sharing, see
    # [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVirtualServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual service following the create
    # call.
    member virtual_service : AWS::AppMesh::VirtualServiceData, "virtualService", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualService"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::DefaultGatewayRouteRewrite, DefaultGatewayRouteRewrite,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class DeleteGatewayRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the gateway route to delete.
    member gateway_route_name : ::String, "gatewayRouteName", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayRouteName"}

    # **Required.**
    # The name of the service mesh to delete the gateway route from.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual gateway to delete the route from.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DeleteGatewayRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The gateway route that was deleted.
    member gateway_route : AWS::AppMesh::GatewayRouteData, "gatewayRoute", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "gatewayRoute"}

    define_shape_methods
  end

  class DeleteMeshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to delete.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    define_shape_methods
  end

  class DeleteMeshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The service mesh that was deleted.
    member mesh : AWS::AppMesh::MeshData, "mesh", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "mesh"}

    define_shape_methods
  end

  class DeleteRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route to delete.
    member route_name : ::String, "routeName", ignore_serialize: true, required: true, http: {location: :label, wire: "routeName"}

    # **Required.**
    # The name of the service mesh to delete the route in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual router to delete the route in.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DeleteRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The route that was deleted.
    member route : AWS::AppMesh::RouteData, "route", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "route"}

    define_shape_methods
  end

  class DeleteVirtualGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual gateway to delete.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # **Required.**
    # The name of the service mesh to delete the virtual gateway from.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DeleteVirtualGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The virtual gateway that was deleted.
    member virtual_gateway : AWS::AppMesh::VirtualGatewayData, "virtualGateway", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualGateway"}

    define_shape_methods
  end

  # Deletes a virtual node input.
  class DeleteVirtualNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual node to delete.
    member virtual_node_name : ::String, "virtualNodeName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualNodeName"}

    # **Required.**
    # The name of the service mesh to delete the virtual node in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DeleteVirtualNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The virtual node that was deleted.
    member virtual_node : AWS::AppMesh::VirtualNodeData, "virtualNode", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualNode"}

    define_shape_methods
  end

  class DeleteVirtualRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual router to delete.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # **Required.**
    # The name of the service mesh to delete the virtual router in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DeleteVirtualRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The virtual router that was deleted.
    member virtual_router : AWS::AppMesh::VirtualRouterData, "virtualRouter", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualRouter"}

    define_shape_methods
  end

  class DeleteVirtualServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual service to delete.
    member virtual_service_name : ::String, "virtualServiceName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualServiceName"}

    # **Required.**
    # The name of the service mesh to delete the virtual service in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DeleteVirtualServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The virtual service that was deleted.
    member virtual_service : AWS::AppMesh::VirtualServiceData, "virtualService", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualService"}

    define_shape_methods
  end

  class DescribeGatewayRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the gateway route to describe.
    member gateway_route_name : ::String, "gatewayRouteName", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayRouteName"}

    # **Required.**
    # The name of the service mesh that the gateway route resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual gateway that the gateway route is associated
    # with.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeGatewayRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your gateway route.
    member gateway_route : AWS::AppMesh::GatewayRouteData, "gatewayRoute", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "gatewayRoute"}

    define_shape_methods
  end

  class DescribeMeshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to describe.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeMeshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your service mesh.
    member mesh : AWS::AppMesh::MeshData, "mesh", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "mesh"}

    define_shape_methods
  end

  class DescribeRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route to describe.
    member route_name : ::String, "routeName", ignore_serialize: true, required: true, http: {location: :label, wire: "routeName"}

    # **Required.**
    # The name of the service mesh that the route resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual router that the route is associated with.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your route.
    member route : AWS::AppMesh::RouteData, "route", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "route"}

    define_shape_methods
  end

  class DescribeVirtualGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual gateway to describe.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # **Required.**
    # The name of the service mesh that the gateway route resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeVirtualGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual gateway.
    member virtual_gateway : AWS::AppMesh::VirtualGatewayData, "virtualGateway", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualGateway"}

    define_shape_methods
  end

  class DescribeVirtualNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual node to describe.
    member virtual_node_name : ::String, "virtualNodeName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualNodeName"}

    # **Required.**
    # The name of the service mesh that the virtual node resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeVirtualNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual node.
    member virtual_node : AWS::AppMesh::VirtualNodeData, "virtualNode", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualNode"}

    define_shape_methods
  end

  class DescribeVirtualRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual router to describe.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # **Required.**
    # The name of the service mesh that the virtual router resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeVirtualRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual router.
    member virtual_router : AWS::AppMesh::VirtualRouterData, "virtualRouter", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualRouter"}

    define_shape_methods
  end

  class DescribeVirtualServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual service to describe.
    member virtual_service_name : ::String, "virtualServiceName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualServiceName"}

    # **Required.**
    # The name of the service mesh that the virtual service resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class DescribeVirtualServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full description of your virtual service.
    member virtual_service : AWS::AppMesh::VirtualServiceData, "virtualService", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualService"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::DnsResponseType, DnsResponseType,
    {Loadbalancer, "LOADBALANCER", ""},
    {Endpoints, "ENDPOINTS", ""},
  )

  # An object that represents the DNS service discovery information for your
  # virtual node.
  class DnsServiceDiscovery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the DNS service discovery hostname for the virtual node.
    member hostname : ::String, "hostname", required: true

    # Specifies the DNS response type for the virtual node.
    member response_type : (AWS::AppMesh::DnsResponseType | ::String), "responseType", converter: AWS::AppMesh::Converters::DnsResponseType

    # The preferred IP version that this virtual node uses. Setting the IP
    # preference on the virtual node only overrides the IP preference set
    # for the mesh on this specific node.
    member ip_preference : (AWS::AppMesh::IpPreference | ::String), "ipPreference", converter: AWS::AppMesh::Converters::IpPreference

    define_shape_methods
  end

  # An object that represents a duration of time.
  class Duration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A number of time units.
    member value : ::Int64, "value"

    # A unit of time.
    member unit : (AWS::AppMesh::DurationUnit | ::String), "unit", converter: AWS::AppMesh::Converters::DurationUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::DurationUnit, DurationUnit,
    {S, "s", ""},
    {Ms, "ms", ""},
  )

  # An object that represents the egress filter rules for a service mesh.
  class EgressFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The egress filter type. By default, the type is `DROP_ALL`, which
    # allows egress only from virtual nodes to other defined resources in
    # the service mesh (and any traffic to `*.amazonaws.com` for Amazon Web
    # Services API calls). You can set the egress filter type to `ALLOW_ALL`
    # to allow egress to any endpoint inside or outside of the service mesh.
    member type_ : (AWS::AppMesh::EgressFilterType | ::String), "type", converter: AWS::AppMesh::Converters::EgressFilterType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::EgressFilterType, EgressFilterType,
    {AllowAll, "ALLOW_ALL", ""},
    {DropAll, "DROP_ALL", ""},
  )

  # An object that represents an access log file.
  class FileAccessLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file path to write access logs to. You can use `/dev/stdout` to
    # send access logs to standard out and configure your Envoy container to
    # use a log driver, such as `awslogs`, to export the access logs to a
    # log storage service such as Amazon CloudWatch Logs. You can also
    # specify a path in the Envoy container's file system to write the files
    # to disk.
    #
    # **Note:**
    #
    # The Envoy process must have write permissions to the path that you
    # specify here. Otherwise, Envoy fails to bootstrap properly.
    member path : ::String, "path", required: true

    # The specified format for the logs. The format is either `json_format`
    # or `text_format`.
    member format : AWS::AppMesh::LoggingFormat::Type, "format", converter: AWS::AppMesh::LoggingFormat

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permissions to perform this action.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents a gateway route returned by a describe
  # operation.
  class GatewayRouteData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the resource resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the gateway route.
    member gateway_route_name : ::String, "gatewayRouteName", required: true

    # **Required.**
    # The virtual gateway that the gateway route is associated with.
    member virtual_gateway_name : ::String, "virtualGatewayName", required: true

    # **Required.**
    # The specifications of the gateway route.
    member spec : AWS::AppMesh::GatewayRouteSpec, "spec", required: true

    # **Required.**
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The status of the gateway route.
    member status : AWS::AppMesh::GatewayRouteStatus, "status", required: true

    define_shape_methods
  end

  # An object representing the gateway route host name to match.
  class GatewayRouteHostnameMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exact host name to match on.
    member exact : ::String, "exact"

    # The specified ending characters of the host name to match on.
    member suffix : ::String, "suffix"

    define_shape_methods
  end

  # An object representing the gateway route host name to rewrite.
  class GatewayRouteHostnameRewrite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default target host name to write to.
    member default_target_hostname : (AWS::AppMesh::DefaultGatewayRouteRewrite | ::String), "defaultTargetHostname", converter: AWS::AppMesh::Converters::DefaultGatewayRouteRewrite

    define_shape_methods
  end

  # An object that represents a gateway route returned by a list operation.
  class GatewayRouteRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the resource resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the gateway route.
    member gateway_route_name : ::String, "gatewayRouteName", required: true

    # **Required.**
    # The virtual gateway that the gateway route is associated with.
    member virtual_gateway_name : ::String, "virtualGatewayName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) for the gateway route.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents a gateway route specification. Specify one
  # gateway route type.
  class GatewayRouteSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ordering of the gateway routes spec.
    member priority : ::Int32, "priority"

    # An object that represents the specification of an HTTP gateway route.
    member http_route : AWS::AppMesh::HttpGatewayRoute, "httpRoute"

    # An object that represents the specification of an HTTP/2 gateway
    # route.
    member http2_route : AWS::AppMesh::HttpGatewayRoute, "http2Route"

    # An object that represents the specification of a gRPC gateway route.
    member grpc_route : AWS::AppMesh::GrpcGatewayRoute, "grpcRoute"

    define_shape_methods
  end

  # An object that represents the current status of a gateway route.
  class GatewayRouteStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status for the gateway route.
    member status : (AWS::AppMesh::GatewayRouteStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::GatewayRouteStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::GatewayRouteStatusCode, GatewayRouteStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # An object that represents a gateway route target.
  class GatewayRouteTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents a virtual service gateway route target.
    member virtual_service : AWS::AppMesh::GatewayRouteVirtualService, "virtualService", required: true

    # The port number of the gateway route target.
    member port : ::Int32, "port"

    define_shape_methods
  end

  # An object that represents the virtual service that traffic is routed to.
  class GatewayRouteVirtualService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual service that traffic is routed to.
    member virtual_service_name : ::String, "virtualServiceName", required: true

    define_shape_methods
  end

  # An object that represents a gRPC gateway route.
  class GrpcGatewayRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the criteria for determining a request
    # match.
    member match : AWS::AppMesh::GrpcGatewayRouteMatch, "match", required: true

    # **Required.**
    # An object that represents the action to take if a match is determined.
    member action : AWS::AppMesh::GrpcGatewayRouteAction, "action", required: true

    define_shape_methods
  end

  # An object that represents the action to take if a match is determined.
  class GrpcGatewayRouteAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the target that traffic is routed to when a
    # request matches the gateway route.
    member target : AWS::AppMesh::GatewayRouteTarget, "target", required: true

    # The gateway route action to rewrite.
    member rewrite : AWS::AppMesh::GrpcGatewayRouteRewrite, "rewrite"

    define_shape_methods
  end

  # An object that represents the criteria for determining a request match.
  class GrpcGatewayRouteMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The fully qualified domain name for the service to match from the
    # request.
    member service_name : ::String, "serviceName"

    # The gateway route host name to be matched on.
    member hostname : AWS::AppMesh::GatewayRouteHostnameMatch, "hostname"

    # The gateway route metadata to be matched on.
    member metadata : ::Array(AWS::AppMesh::GrpcGatewayRouteMetadata), "metadata"

    # The gateway route port to be matched on.
    member port : ::Int32, "port"

    define_shape_methods
  end

  # An object representing the metadata of the gateway route.
  class GrpcGatewayRouteMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the gateway route metadata.
    member name : ::String, "name", required: true

    # Specify `True` to match anything except the match criteria. The
    # default value is `False`.
    member invert : ::Bool, "invert"

    # The criteria for determining a metadata match.
    member match : AWS::AppMesh::GrpcMetadataMatchMethod::Type, "match", converter: AWS::AppMesh::GrpcMetadataMatchMethod

    define_shape_methods
  end

  # An object that represents the gateway route to rewrite.
  class GrpcGatewayRouteRewrite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The host name of the gateway route to rewrite.
    member hostname : AWS::AppMesh::GatewayRouteHostnameRewrite, "hostname"

    define_shape_methods
  end

  # An object representing the method header to be matched.
  module GrpcMetadataMatchMethod
    module Readers
      define_variant_readers(
        {as_exact, Variants::Exact, ::String},
        {as_regex, Variants::Regex_, ::String},
        {as_range, Variants::Range_, AWS::AppMesh::MatchRange},
        {as_prefix, Variants::Prefix, ::String},
        {as_suffix, Variants::Suffix, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The exact method header to be matched on.
      class Exact
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_exact, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The regex used to match the method header.
      class Regex_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_regex, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Range_
        getter value : AWS::AppMesh::MatchRange

        def initialize(@value : AWS::AppMesh::MatchRange)
        end

        include Readers
        override_variant_reader(as_range, AWS::AppMesh::MatchRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::MatchRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified beginning characters of the method header to be matched
      # on.
      class Prefix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_prefix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified ending characters of the method header to match on.
      class Suffix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_suffix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Exact | Variants::Regex_ | Variants::Range_ | Variants::Prefix | Variants::Suffix | Unknown

    define_variant_factories(
      {exact, Exact, ::String},
      {regex, Regex_, ::String},
      {range, Range_, AWS::AppMesh::MatchRange},
      {prefix, Prefix, ::String},
      {suffix, Suffix, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "exact"  then Variants::Exact.new(pull)
                 when "regex"  then Variants::Regex_.new(pull)
                 when "range"  then Variants::Range_.new(pull)
                 when "prefix" then Variants::Prefix.new(pull)
                 when "suffix" then Variants::Suffix.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GrpcMetadataMatchMethod",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GrpcMetadataMatchMethod",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Exact  then "exact"
              in Variants::Regex_ then "regex"
              in Variants::Range_ then "range"
              in Variants::Prefix then "prefix"
              in Variants::Suffix then "suffix"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::GrpcMetadataMatchMethod::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::GrpcMetadataMatchMethod.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::GrpcMetadataMatchMethod.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::GrpcMetadataMatchMethod.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::GrpcMetadataMatchMethod.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents a retry policy. Specify at least one value for
  # at least one of the types of `RetryEvents`, a value for `maxRetries`,
  # and a value for `perRetryTimeout`. Both `server-error` and
  # `gateway-error` under `httpRetryEvents` include the Envoy `reset`
  # policy. For more information on the `reset` policy, see the [Envoy
  # documentation](https://www.envoyproxy.io/docs/envoy/latest/configuration/http/http_filters/router_filter#x-envoy-retry-on).
  class GrpcRetryPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The timeout for each retry attempt.
    member per_retry_timeout : AWS::AppMesh::Duration, "perRetryTimeout", required: true

    # **Required.**
    # The maximum number of retry attempts.
    member max_retries : ::Int64, "maxRetries", required: true

    # Specify at least one of the following values.
    #
    # - **server-error** – HTTP status codes 500, 501, 502, 503, 504, 505,
    #   506, 507, 508, 510, and 511
    # - **gateway-error** – HTTP status codes 502, 503, and 504
    # - **client-error** – HTTP status code 409
    # - **stream-error** – Retry on refused stream
    member http_retry_events : ::Array(::String), "httpRetryEvents"

    # Specify a valid value. The event occurs before any processing of a
    # request has started and is encountered when the upstream is
    # temporarily or permanently unavailable.
    member tcp_retry_events : ::Array((AWS::AppMesh::TcpRetryPolicyEvent | ::String)), "tcpRetryEvents", converter: ::JSON::ArrayConverter(AWS::AppMesh::Converters::TcpRetryPolicyEvent)

    # Specify at least one of the valid values.
    member grpc_retry_events : ::Array((AWS::AppMesh::GrpcRetryPolicyEvent | ::String)), "grpcRetryEvents", converter: ::JSON::ArrayConverter(AWS::AppMesh::Converters::GrpcRetryPolicyEvent)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::GrpcRetryPolicyEvent, GrpcRetryPolicyEvent,
    {Cancelled, "cancelled", ""},
    {DeadlineExceeded, "deadline-exceeded", ""},
    {Internal, "internal", ""},
    {ResourceExhausted, "resource-exhausted", ""},
    {Unavailable, "unavailable", ""},
  )

  # An object that represents a gRPC route type.
  class GrpcRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the action to take if a match is determined.
    member action : AWS::AppMesh::GrpcRouteAction, "action", required: true

    # **Required.**
    # An object that represents the criteria for determining a request
    # match.
    member match : AWS::AppMesh::GrpcRouteMatch, "match", required: true

    # An object that represents a retry policy.
    member retry_policy : AWS::AppMesh::GrpcRetryPolicy, "retryPolicy"

    # An object that represents types of timeouts.
    member timeout : AWS::AppMesh::GrpcTimeout, "timeout"

    define_shape_methods
  end

  # An object that represents the action to take if a match is determined.
  class GrpcRouteAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the targets that traffic is routed to when a
    # request matches the route.
    member weighted_targets : ::Array(AWS::AppMesh::WeightedTarget), "weightedTargets", required: true

    define_shape_methods
  end

  # An object that represents the criteria for determining a request match.
  class GrpcRouteMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The fully qualified domain name for the service to match from the
    # request.
    member service_name : ::String, "serviceName"

    # The method name to match from the request. If you specify a name, you
    # must also specify a `serviceName`.
    member method_name : ::String, "methodName"

    # An object that represents the data to match from the request.
    member metadata : ::Array(AWS::AppMesh::GrpcRouteMetadata), "metadata"

    # The port number to match on.
    member port : ::Int32, "port"

    define_shape_methods
  end

  # An object that represents the match metadata for the route.
  class GrpcRouteMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route.
    member name : ::String, "name", required: true

    # Specify `True` to match anything except the match criteria. The
    # default value is `False`.
    member invert : ::Bool, "invert"

    # An object that represents the data to match from the request.
    member match : AWS::AppMesh::GrpcRouteMetadataMatchMethod::Type, "match", converter: AWS::AppMesh::GrpcRouteMetadataMatchMethod

    define_shape_methods
  end

  # An object that represents the match method. Specify one of the match
  # values.
  module GrpcRouteMetadataMatchMethod
    module Readers
      define_variant_readers(
        {as_exact, Variants::Exact, ::String},
        {as_regex, Variants::Regex_, ::String},
        {as_range, Variants::Range_, AWS::AppMesh::MatchRange},
        {as_prefix, Variants::Prefix, ::String},
        {as_suffix, Variants::Suffix, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The value sent by the client must match the specified value exactly.
      class Exact
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_exact, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value sent by the client must include the specified characters.
      class Regex_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_regex, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents the range of values to match on.
      class Range_
        getter value : AWS::AppMesh::MatchRange

        def initialize(@value : AWS::AppMesh::MatchRange)
        end

        include Readers
        override_variant_reader(as_range, AWS::AppMesh::MatchRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::MatchRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value sent by the client must begin with the specified characters.
      class Prefix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_prefix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value sent by the client must end with the specified characters.
      class Suffix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_suffix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Exact | Variants::Regex_ | Variants::Range_ | Variants::Prefix | Variants::Suffix | Unknown

    define_variant_factories(
      {exact, Exact, ::String},
      {regex, Regex_, ::String},
      {range, Range_, AWS::AppMesh::MatchRange},
      {prefix, Prefix, ::String},
      {suffix, Suffix, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "exact"  then Variants::Exact.new(pull)
                 when "regex"  then Variants::Regex_.new(pull)
                 when "range"  then Variants::Range_.new(pull)
                 when "prefix" then Variants::Prefix.new(pull)
                 when "suffix" then Variants::Suffix.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GrpcRouteMetadataMatchMethod",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GrpcRouteMetadataMatchMethod",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Exact  then "exact"
              in Variants::Regex_ then "regex"
              in Variants::Range_ then "range"
              in Variants::Prefix then "prefix"
              in Variants::Suffix then "suffix"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::GrpcRouteMetadataMatchMethod::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::GrpcRouteMetadataMatchMethod.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::GrpcRouteMetadataMatchMethod.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::GrpcRouteMetadataMatchMethod.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::GrpcRouteMetadataMatchMethod.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents types of timeouts.
  class GrpcTimeout
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that represents a per request timeout. The default value is
    # 15 seconds. If you set a higher timeout, then make sure that the
    # higher value is set for each App Mesh resource in a conversation. For
    # example, if a virtual node backend uses a virtual router provider to
    # route to another virtual node, then the timeout should be greater than
    # 15 seconds for the source and destination virtual node and the route.
    member per_request : AWS::AppMesh::Duration, "perRequest"

    # An object that represents an idle timeout. An idle timeout bounds the
    # amount of time that a connection may be idle. The default value is
    # none.
    member idle : AWS::AppMesh::Duration, "idle"

    define_shape_methods
  end

  # An object that represents the method and value to match with the header
  # value sent in a request. Specify one match method.
  module HeaderMatchMethod
    module Readers
      define_variant_readers(
        {as_exact, Variants::Exact, ::String},
        {as_regex, Variants::Regex_, ::String},
        {as_range, Variants::Range_, AWS::AppMesh::MatchRange},
        {as_prefix, Variants::Prefix, ::String},
        {as_suffix, Variants::Suffix, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The value sent by the client must match the specified value exactly.
      class Exact
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_exact, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value sent by the client must include the specified characters.
      class Regex_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_regex, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents the range of values to match on.
      class Range_
        getter value : AWS::AppMesh::MatchRange

        def initialize(@value : AWS::AppMesh::MatchRange)
        end

        include Readers
        override_variant_reader(as_range, AWS::AppMesh::MatchRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::MatchRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value sent by the client must begin with the specified characters.
      class Prefix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_prefix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value sent by the client must end with the specified characters.
      class Suffix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_suffix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Exact | Variants::Regex_ | Variants::Range_ | Variants::Prefix | Variants::Suffix | Unknown

    define_variant_factories(
      {exact, Exact, ::String},
      {regex, Regex_, ::String},
      {range, Range_, AWS::AppMesh::MatchRange},
      {prefix, Prefix, ::String},
      {suffix, Suffix, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "exact"  then Variants::Exact.new(pull)
                 when "regex"  then Variants::Regex_.new(pull)
                 when "range"  then Variants::Range_.new(pull)
                 when "prefix" then Variants::Prefix.new(pull)
                 when "suffix" then Variants::Suffix.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HeaderMatchMethod",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HeaderMatchMethod",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Exact  then "exact"
              in Variants::Regex_ then "regex"
              in Variants::Range_ then "range"
              in Variants::Prefix then "prefix"
              in Variants::Suffix then "suffix"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::HeaderMatchMethod::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::HeaderMatchMethod.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::HeaderMatchMethod.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::HeaderMatchMethod.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::HeaderMatchMethod.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the health check policy for a virtual node's
  # listener.
  class HealthCheckPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The amount of time to wait when receiving a response from the health
    # check, in milliseconds.
    member timeout_millis : ::Int64, "timeoutMillis", required: true

    # **Required.**
    # The time period in milliseconds between each health check execution.
    member interval_millis : ::Int64, "intervalMillis", required: true

    # **Required.**
    # The protocol for the health check request. If you specify `grpc`, then
    # your service must conform to the [GRPC Health Checking
    # Protocol](https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
    member protocol : (AWS::AppMesh::PortProtocol | ::String), "protocol", converter: AWS::AppMesh::Converters::PortProtocol, required: true

    # **Required.**
    # The number of consecutive successful health checks that must occur
    # before declaring listener healthy.
    member healthy_threshold : ::Int32, "healthyThreshold", required: true

    # **Required.**
    # The number of consecutive failed health checks that must occur before
    # declaring a virtual node unhealthy.
    member unhealthy_threshold : ::Int32, "unhealthyThreshold", required: true

    # The destination port for the health check request. This port must
    # match the port defined in the PortMapping for the listener.
    member port : ::Int32, "port"

    # The destination path for the health check request. This value is only
    # used if the specified protocol is HTTP or HTTP/2. For any other
    # protocol, this value is ignored.
    member path : ::String, "path"

    define_shape_methods
  end

  # An object that represents an HTTP gateway route.
  class HttpGatewayRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the criteria for determining a request
    # match.
    member match : AWS::AppMesh::HttpGatewayRouteMatch, "match", required: true

    # **Required.**
    # An object that represents the action to take if a match is determined.
    member action : AWS::AppMesh::HttpGatewayRouteAction, "action", required: true

    define_shape_methods
  end

  # An object that represents the action to take if a match is determined.
  class HttpGatewayRouteAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the target that traffic is routed to when a
    # request matches the gateway route.
    member target : AWS::AppMesh::GatewayRouteTarget, "target", required: true

    # The gateway route action to rewrite.
    member rewrite : AWS::AppMesh::HttpGatewayRouteRewrite, "rewrite"

    define_shape_methods
  end

  # An object that represents the HTTP header in the gateway route.
  class HttpGatewayRouteHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the HTTP header in the gateway route that will be matched
    # on.
    member name : ::String, "name", required: true

    # Specify `True` to match anything except the match criteria. The
    # default value is `False`.
    member invert : ::Bool, "invert"

    # An object that represents the method and value to match with the
    # header value sent in a request. Specify one match method.
    member match : AWS::AppMesh::HeaderMatchMethod::Type, "match", converter: AWS::AppMesh::HeaderMatchMethod

    define_shape_methods
  end

  # An object that represents the criteria for determining a request match.
  class HttpGatewayRouteMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the path to match requests with. This parameter must always
    # start with `/`, which by itself matches all requests to the virtual
    # service name. You can also match for path-based routing of requests.
    # For example, if your virtual service name is `my-service.local` and
    # you want the route to match requests to `my-service.local/metrics`,
    # your prefix should be `/metrics`.
    member prefix : ::String, "prefix"

    # The path to match on.
    member path : AWS::AppMesh::HttpPathMatch, "path"

    # The query parameter to match on.
    member query_parameters : ::Array(AWS::AppMesh::HttpQueryParameter), "queryParameters"

    # The method to match on.
    member method : (AWS::AppMesh::HttpMethod | ::String), "method", converter: AWS::AppMesh::Converters::HttpMethod

    # The host name to match on.
    member hostname : AWS::AppMesh::GatewayRouteHostnameMatch, "hostname"

    # The client request headers to match on.
    member headers : ::Array(AWS::AppMesh::HttpGatewayRouteHeader), "headers"

    # The port number to match on.
    member port : ::Int32, "port"

    define_shape_methods
  end

  # An object that represents the path to rewrite.
  class HttpGatewayRoutePathRewrite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exact path to rewrite.
    member exact : ::String, "exact"

    define_shape_methods
  end

  # An object representing the beginning characters of the route to rewrite.
  class HttpGatewayRoutePrefixRewrite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default prefix used to replace the incoming route prefix when
    # rewritten.
    member default_prefix : (AWS::AppMesh::DefaultGatewayRouteRewrite | ::String), "defaultPrefix", converter: AWS::AppMesh::Converters::DefaultGatewayRouteRewrite

    # The value used to replace the incoming route prefix when rewritten.
    member value : ::String, "value"

    define_shape_methods
  end

  # An object representing the gateway route to rewrite.
  class HttpGatewayRouteRewrite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The specified beginning characters to rewrite.
    member prefix : AWS::AppMesh::HttpGatewayRoutePrefixRewrite, "prefix"

    # The path to rewrite.
    member path : AWS::AppMesh::HttpGatewayRoutePathRewrite, "path"

    # The host name to rewrite.
    member hostname : AWS::AppMesh::GatewayRouteHostnameRewrite, "hostname"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::HttpMethod, HttpMethod,
    {Get, "GET", ""},
    {Head, "HEAD", ""},
    {Post, "POST", ""},
    {Put, "PUT", ""},
    {Delete, "DELETE", ""},
    {Connect, "CONNECT", ""},
    {Options, "OPTIONS", ""},
    {Trace, "TRACE", ""},
    {Patch, "PATCH", ""},
  )

  # An object representing the path to match in the request.
  class HttpPathMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exact path to match on.
    member exact : ::String, "exact"

    # The regex used to match the path.
    member regex : ::String, "regex"

    define_shape_methods
  end

  # An object that represents the query parameter in the request.
  class HttpQueryParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the query parameter that will be matched on.
    member name : ::String, "name", required: true

    # The query parameter to match on.
    member match : AWS::AppMesh::QueryParameterMatch, "match"

    define_shape_methods
  end

  # An object that represents a retry policy. Specify at least one value for
  # at least one of the types of `RetryEvents`, a value for `maxRetries`,
  # and a value for `perRetryTimeout`. Both `server-error` and
  # `gateway-error` under `httpRetryEvents` include the Envoy `reset`
  # policy. For more information on the `reset` policy, see the [Envoy
  # documentation](https://www.envoyproxy.io/docs/envoy/latest/configuration/http/http_filters/router_filter#x-envoy-retry-on).
  class HttpRetryPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The timeout for each retry attempt.
    member per_retry_timeout : AWS::AppMesh::Duration, "perRetryTimeout", required: true

    # **Required.**
    # The maximum number of retry attempts.
    member max_retries : ::Int64, "maxRetries", required: true

    # Specify at least one of the following values.
    #
    # - **server-error** – HTTP status codes 500, 501, 502, 503, 504, 505,
    #   506, 507, 508, 510, and 511
    # - **gateway-error** – HTTP status codes 502, 503, and 504
    # - **client-error** – HTTP status code 409
    # - **stream-error** – Retry on refused stream
    member http_retry_events : ::Array(::String), "httpRetryEvents"

    # Specify a valid value. The event occurs before any processing of a
    # request has started and is encountered when the upstream is
    # temporarily or permanently unavailable.
    member tcp_retry_events : ::Array((AWS::AppMesh::TcpRetryPolicyEvent | ::String)), "tcpRetryEvents", converter: ::JSON::ArrayConverter(AWS::AppMesh::Converters::TcpRetryPolicyEvent)

    define_shape_methods
  end

  # An object that represents an HTTP or HTTP/2 route type.
  class HttpRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the criteria for determining a request
    # match.
    member match : AWS::AppMesh::HttpRouteMatch, "match", required: true

    # **Required.**
    # An object that represents the action to take if a match is determined.
    member action : AWS::AppMesh::HttpRouteAction, "action", required: true

    # An object that represents a retry policy.
    member retry_policy : AWS::AppMesh::HttpRetryPolicy, "retryPolicy"

    # An object that represents types of timeouts.
    member timeout : AWS::AppMesh::HttpTimeout, "timeout"

    define_shape_methods
  end

  # An object that represents the action to take if a match is determined.
  class HttpRouteAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the targets that traffic is routed to when a
    # request matches the route.
    member weighted_targets : ::Array(AWS::AppMesh::WeightedTarget), "weightedTargets", required: true

    define_shape_methods
  end

  # An object that represents the HTTP header in the request.
  class HttpRouteHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the HTTP header in the client request that will be matched
    # on.
    member name : ::String, "name", required: true

    # Specify `True` to match anything except the match criteria. The
    # default value is `False`.
    member invert : ::Bool, "invert"

    # The `HeaderMatchMethod` object.
    member match : AWS::AppMesh::HeaderMatchMethod::Type, "match", converter: AWS::AppMesh::HeaderMatchMethod

    define_shape_methods
  end

  # An object that represents the requirements for a route to match HTTP
  # requests for a virtual router.
  class HttpRouteMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the path to match requests with. This parameter must always
    # start with `/`, which by itself matches all requests to the virtual
    # service name. You can also match for path-based routing of requests.
    # For example, if your virtual service name is `my-service.local` and
    # you want the route to match requests to `my-service.local/metrics`,
    # your prefix should be `/metrics`.
    member prefix : ::String, "prefix"

    # The client request path to match on.
    member path : AWS::AppMesh::HttpPathMatch, "path"

    # The client request query parameters to match on.
    member query_parameters : ::Array(AWS::AppMesh::HttpQueryParameter), "queryParameters"

    # The client request method to match on. Specify only one.
    member method : (AWS::AppMesh::HttpMethod | ::String), "method", converter: AWS::AppMesh::Converters::HttpMethod

    # The client request scheme to match on. Specify only one. Applicable
    # only for HTTP2 routes.
    member scheme : (AWS::AppMesh::HttpScheme | ::String), "scheme", converter: AWS::AppMesh::Converters::HttpScheme

    # The client request headers to match on.
    member headers : ::Array(AWS::AppMesh::HttpRouteHeader), "headers"

    # The port number to match on.
    member port : ::Int32, "port"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::HttpScheme, HttpScheme,
    {Http, "http", ""},
    {Https, "https", ""},
  )

  # An object that represents types of timeouts.
  class HttpTimeout
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that represents a per request timeout. The default value is
    # 15 seconds. If you set a higher timeout, then make sure that the
    # higher value is set for each App Mesh resource in a conversation. For
    # example, if a virtual node backend uses a virtual router provider to
    # route to another virtual node, then the timeout should be greater than
    # 15 seconds for the source and destination virtual node and the route.
    member per_request : AWS::AppMesh::Duration, "perRequest"

    # An object that represents an idle timeout. An idle timeout bounds the
    # amount of time that a connection may be idle. The default value is
    # none.
    member idle : AWS::AppMesh::Duration, "idle"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::IpPreference, IpPreference,
    {IPv6Preferred, "IPv6_PREFERRED", ""},
    {IPv4Preferred, "IPv4_PREFERRED", ""},
    {IPv4Only, "IPv4_ONLY", ""},
    {IPv6Only, "IPv6_ONLY", ""},
  )

  # An object that represents the key value pairs for the JSON.
  class JsonFormatRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified key for the JSON.
    member key : ::String, "key", required: true

    # **Required.**
    # The specified value for the JSON.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded a service limit for your account. For more
  # information, see [Service
  # Limits](https://docs.aws.amazon.com/app-mesh/latest/userguide/service-quotas.html)
  # in the *App Mesh User Guide*.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListGatewayRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to list gateway routes in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual gateway to list gateway routes in.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # The `nextToken` value returned from a previous paginated
    # `ListGatewayRoutes` request where `limit` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListGatewayRoutes` in
    # paginated output. When you use this parameter, `ListGatewayRoutes`
    # returns only `limit` results in a single page along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another `ListGatewayRoutes` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # you don't use this parameter, `ListGatewayRoutes` returns up to 100
    # results and a `nextToken` value if applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class ListGatewayRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing gateway routes for the specified service mesh and
    # virtual gateway.
    member gateway_routes : ::Array(AWS::AppMesh::GatewayRouteRef), "gatewayRoutes", required: true

    # The `nextToken` value to include in a future `ListGatewayRoutes`
    # request. When the results of a `ListGatewayRoutes` request exceed
    # `limit`, you can use this value to retrieve the next page of results.
    # This value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMeshesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `nextToken` value returned from a previous paginated `ListMeshes`
    # request where `limit` was used and the results exceeded the value of
    # that parameter. Pagination continues from the end of the previous
    # results that returned the `nextToken` value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListMeshes` in paginated
    # output. When you use this parameter, `ListMeshes` returns only `limit`
    # results in a single page along with a `nextToken` response element.
    # You can see the remaining results of the initial request by sending
    # another `ListMeshes` request with the returned `nextToken` value. This
    # value can be between 1 and 100. If you don't use this parameter,
    # `ListMeshes` returns up to 100 results and a `nextToken` value if
    # applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  class ListMeshesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing service meshes.
    member meshes : ::Array(AWS::AppMesh::MeshRef), "meshes", required: true

    # The `nextToken` value to include in a future `ListMeshes` request.
    # When the results of a `ListMeshes` request exceed `limit`, you can use
    # this value to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to list routes in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual router to list routes in.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # The `nextToken` value returned from a previous paginated `ListRoutes`
    # request where `limit` was used and the results exceeded the value of
    # that parameter. Pagination continues from the end of the previous
    # results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListRoutes` in paginated
    # output. When you use this parameter, `ListRoutes` returns only `limit`
    # results in a single page along with a `nextToken` response element.
    # You can see the remaining results of the initial request by sending
    # another `ListRoutes` request with the returned `nextToken` value. This
    # value can be between 1 and 100. If you don't use this parameter,
    # `ListRoutes` returns up to 100 results and a `nextToken` value if
    # applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class ListRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing routes for the specified service mesh and virtual
    # router.
    member routes : ::Array(AWS::AppMesh::RouteRef), "routes", required: true

    # The `nextToken` value to include in a future `ListRoutes` request.
    # When the results of a `ListRoutes` request exceed `limit`, you can use
    # this value to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # The `nextToken` value returned from a previous paginated
    # `ListTagsForResource` request where `limit` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of tag results returned by `ListTagsForResource` in
    # paginated output. When this parameter is used, `ListTagsForResource`
    # returns only `limit` results in a single page along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another `ListTagsForResource` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # you don't use this parameter, `ListTagsForResource` returns up to 100
    # results and a `nextToken` value if applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags for the resource.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags", required: true

    # The `nextToken` value to include in a future `ListTagsForResource`
    # request. When the results of a `ListTagsForResource` request exceed
    # `limit`, you can use this value to retrieve the next page of results.
    # This value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to list virtual gateways in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The `nextToken` value returned from a previous paginated
    # `ListVirtualGateways` request where `limit` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListVirtualGateways` in
    # paginated output. When you use this parameter, `ListVirtualGateways`
    # returns only `limit` results in a single page along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another `ListVirtualGateways` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # you don't use this parameter, `ListVirtualGateways` returns up to 100
    # results and a `nextToken` value if applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class ListVirtualGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing virtual gateways for the specified service mesh.
    member virtual_gateways : ::Array(AWS::AppMesh::VirtualGatewayRef), "virtualGateways", required: true

    # The `nextToken` value to include in a future `ListVirtualGateways`
    # request. When the results of a `ListVirtualGateways` request exceed
    # `limit`, you can use this value to retrieve the next page of results.
    # This value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to list virtual nodes in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The `nextToken` value returned from a previous paginated
    # `ListVirtualNodes` request where `limit` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListVirtualNodes` in
    # paginated output. When you use this parameter, `ListVirtualNodes`
    # returns only `limit` results in a single page along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another `ListVirtualNodes` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # you don't use this parameter, `ListVirtualNodes` returns up to 100
    # results and a `nextToken` value if applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class ListVirtualNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing virtual nodes for the specified service mesh.
    member virtual_nodes : ::Array(AWS::AppMesh::VirtualNodeRef), "virtualNodes", required: true

    # The `nextToken` value to include in a future `ListVirtualNodes`
    # request. When the results of a `ListVirtualNodes` request exceed
    # `limit`, you can use this value to retrieve the next page of results.
    # This value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualRoutersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to list virtual routers in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The `nextToken` value returned from a previous paginated
    # `ListVirtualRouters` request where `limit` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListVirtualRouters` in
    # paginated output. When you use this parameter, `ListVirtualRouters`
    # returns only `limit` results in a single page along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another `ListVirtualRouters` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # you don't use this parameter, `ListVirtualRouters` returns up to 100
    # results and a `nextToken` value if applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class ListVirtualRoutersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing virtual routers for the specified service mesh.
    member virtual_routers : ::Array(AWS::AppMesh::VirtualRouterRef), "virtualRouters", required: true

    # The `nextToken` value to include in a future `ListVirtualRouters`
    # request. When the results of a `ListVirtualRouters` request exceed
    # `limit`, you can use this value to retrieve the next page of results.
    # This value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to list virtual services in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The `nextToken` value returned from a previous paginated
    # `ListVirtualServices` request where `limit` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned by `ListVirtualServices` in
    # paginated output. When you use this parameter, `ListVirtualServices`
    # returns only `limit` results in a single page along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another `ListVirtualServices` request with the
    # returned `nextToken` value. This value can be between 1 and 100. If
    # you don't use this parameter, `ListVirtualServices` returns up to 100
    # results and a `nextToken` value if applicable.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods
  end

  class ListVirtualServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of existing virtual services for the specified service mesh.
    member virtual_services : ::Array(AWS::AppMesh::VirtualServiceRef), "virtualServices", required: true

    # The `nextToken` value to include in a future `ListVirtualServices`
    # request. When the results of a `ListVirtualServices` request exceed
    # `limit`, you can use this value to retrieve the next page of results.
    # This value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # An object that represents a listener for a virtual node.
  class Listener
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port mapping information for the listener.
    member port_mapping : AWS::AppMesh::PortMapping, "portMapping", required: true

    # A reference to an object that represents the Transport Layer Security
    # (TLS) properties for a listener.
    member tls : AWS::AppMesh::ListenerTls, "tls"

    # The health check information for the listener.
    member health_check : AWS::AppMesh::HealthCheckPolicy, "healthCheck"

    # An object that represents timeouts for different protocols.
    member timeout : AWS::AppMesh::ListenerTimeout::Type, "timeout", converter: AWS::AppMesh::ListenerTimeout

    # The outlier detection information for the listener.
    member outlier_detection : AWS::AppMesh::OutlierDetection, "outlierDetection"

    # The connection pool information for the listener.
    member connection_pool : AWS::AppMesh::VirtualNodeConnectionPool::Type, "connectionPool", converter: AWS::AppMesh::VirtualNodeConnectionPool

    define_shape_methods
  end

  # An object that represents timeouts for different protocols.
  module ListenerTimeout
    module Readers
      define_variant_readers(
        {as_tcp, Variants::Tcp, AWS::AppMesh::TcpTimeout},
        {as_http, Variants::Http, AWS::AppMesh::HttpTimeout},
        {as_http2, Variants::Http2, AWS::AppMesh::HttpTimeout},
        {as_grpc, Variants::Grpc, AWS::AppMesh::GrpcTimeout},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents types of timeouts.
      class Tcp
        getter value : AWS::AppMesh::TcpTimeout

        def initialize(@value : AWS::AppMesh::TcpTimeout)
        end

        include Readers
        override_variant_reader(as_tcp, AWS::AppMesh::TcpTimeout)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::TcpTimeout.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents types of timeouts.
      class Http
        getter value : AWS::AppMesh::HttpTimeout

        def initialize(@value : AWS::AppMesh::HttpTimeout)
        end

        include Readers
        override_variant_reader(as_http, AWS::AppMesh::HttpTimeout)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::HttpTimeout.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents types of timeouts.
      class Http2
        getter value : AWS::AppMesh::HttpTimeout

        def initialize(@value : AWS::AppMesh::HttpTimeout)
        end

        include Readers
        override_variant_reader(as_http2, AWS::AppMesh::HttpTimeout)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::HttpTimeout.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents types of timeouts.
      class Grpc
        getter value : AWS::AppMesh::GrpcTimeout

        def initialize(@value : AWS::AppMesh::GrpcTimeout)
        end

        include Readers
        override_variant_reader(as_grpc, AWS::AppMesh::GrpcTimeout)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::GrpcTimeout.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tcp | Variants::Http | Variants::Http2 | Variants::Grpc | Unknown

    define_variant_factories(
      {tcp, Tcp, AWS::AppMesh::TcpTimeout},
      {http, Http, AWS::AppMesh::HttpTimeout},
      {http2, Http2, AWS::AppMesh::HttpTimeout},
      {grpc, Grpc, AWS::AppMesh::GrpcTimeout},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "tcp"   then Variants::Tcp.new(pull)
                 when "http"  then Variants::Http.new(pull)
                 when "http2" then Variants::Http2.new(pull)
                 when "grpc"  then Variants::Grpc.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListenerTimeout",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListenerTimeout",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Tcp   then "tcp"
              in Variants::Http  then "http"
              in Variants::Http2 then "http2"
              in Variants::Grpc  then "grpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::ListenerTimeout::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::ListenerTimeout.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::ListenerTimeout.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::ListenerTimeout.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::ListenerTimeout.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the Transport Layer Security (TLS) properties
  # for a listener.
  class ListenerTls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify one of the following modes.
    #
    # - STRICT – Listener only accepts connections with TLS enabled.
    # - PERMISSIVE – Listener accepts connections with or without TLS
    #   enabled.
    # - DISABLED – Listener only accepts connections without TLS.
    member mode : (AWS::AppMesh::ListenerTlsMode | ::String), "mode", converter: AWS::AppMesh::Converters::ListenerTlsMode, required: true

    # **Required.**
    # A reference to an object that represents a listener's Transport Layer
    # Security (TLS) certificate.
    member certificate : AWS::AppMesh::ListenerTlsCertificate::Type, "certificate", converter: AWS::AppMesh::ListenerTlsCertificate, required: true

    # A reference to an object that represents a listener's Transport Layer
    # Security (TLS) validation context.
    member validation : AWS::AppMesh::ListenerTlsValidationContext, "validation"

    define_shape_methods
  end

  # An object that represents an Certificate Manager certificate.
  class ListenerTlsAcmCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the certificate. The certificate
    # must meet specific requirements and you must have proxy authorization
    # enabled. For more information, see [Transport Layer Security
    # (TLS)](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html#virtual-node-tls-prerequisites).
    member certificate_arn : ::String, "certificateArn", required: true

    define_shape_methods
  end

  # An object that represents a listener's Transport Layer Security (TLS)
  # certificate.
  module ListenerTlsCertificate
    module Readers
      define_variant_readers(
        {as_acm, Variants::Acm, AWS::AppMesh::ListenerTlsAcmCertificate},
        {as_file, Variants::File, AWS::AppMesh::ListenerTlsFileCertificate},
        {as_sds, Variants::Sds, AWS::AppMesh::ListenerTlsSdsCertificate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A reference to an object that represents an Certificate Manager
      # certificate.
      class Acm
        getter value : AWS::AppMesh::ListenerTlsAcmCertificate

        def initialize(@value : AWS::AppMesh::ListenerTlsAcmCertificate)
        end

        include Readers
        override_variant_reader(as_acm, AWS::AppMesh::ListenerTlsAcmCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::ListenerTlsAcmCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a local file certificate.
      class File
        getter value : AWS::AppMesh::ListenerTlsFileCertificate

        def initialize(@value : AWS::AppMesh::ListenerTlsFileCertificate)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::ListenerTlsFileCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::ListenerTlsFileCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a listener's Secret Discovery
      # Service certificate.
      class Sds
        getter value : AWS::AppMesh::ListenerTlsSdsCertificate

        def initialize(@value : AWS::AppMesh::ListenerTlsSdsCertificate)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::ListenerTlsSdsCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::ListenerTlsSdsCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Acm | Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {acm, Acm, AWS::AppMesh::ListenerTlsAcmCertificate},
      {file, File, AWS::AppMesh::ListenerTlsFileCertificate},
      {sds, Sds, AWS::AppMesh::ListenerTlsSdsCertificate},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "acm"  then Variants::Acm.new(pull)
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListenerTlsCertificate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListenerTlsCertificate",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Acm  then "acm"
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::ListenerTlsCertificate::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::ListenerTlsCertificate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::ListenerTlsCertificate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::ListenerTlsCertificate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::ListenerTlsCertificate.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents a local file certificate. The certificate must
  # meet specific requirements and you must have proxy authorization
  # enabled. For more information, see [Transport Layer Security
  # (TLS)](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html#virtual-node-tls-prerequisites).
  class ListenerTlsFileCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate chain for the certificate.
    member certificate_chain : ::String, "certificateChain", required: true

    # **Required.**
    # The private key for a certificate stored on the file system of the
    # virtual node that the proxy is running on.
    member private_key : ::String, "privateKey", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::ListenerTlsMode, ListenerTlsMode,
    {Strict, "STRICT", ""},
    {Permissive, "PERMISSIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  # An object that represents the listener's Secret Discovery Service
  # certificate. The proxy must be configured with a local SDS provider via
  # a Unix Domain Socket. See App Mesh [TLS
  # documentation](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html)
  # for more info.
  class ListenerTlsSdsCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to an object that represents the name of the secret
    # requested from the Secret Discovery Service provider representing
    # Transport Layer Security (TLS) materials like a certificate or
    # certificate chain.
    member secret_name : ::String, "secretName", required: true

    define_shape_methods
  end

  # An object that represents a listener's Transport Layer Security (TLS)
  # validation context.
  class ListenerTlsValidationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to where to retrieve the trust chain when validating a
    # peer’s Transport Layer Security (TLS) certificate.
    member trust : AWS::AppMesh::ListenerTlsValidationContextTrust::Type, "trust", converter: AWS::AppMesh::ListenerTlsValidationContextTrust, required: true

    # A reference to an object that represents the SANs for a listener's
    # Transport Layer Security (TLS) validation context.
    member subject_alternative_names : AWS::AppMesh::SubjectAlternativeNames, "subjectAlternativeNames"

    define_shape_methods
  end

  # An object that represents a listener's Transport Layer Security (TLS)
  # validation context trust.
  module ListenerTlsValidationContextTrust
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::AppMesh::TlsValidationContextFileTrust},
        {as_sds, Variants::Sds, AWS::AppMesh::TlsValidationContextSdsTrust},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents a Transport Layer Security (TLS) validation
      # context trust for a local file.
      class File
        getter value : AWS::AppMesh::TlsValidationContextFileTrust

        def initialize(@value : AWS::AppMesh::TlsValidationContextFileTrust)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::TlsValidationContextFileTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::TlsValidationContextFileTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a listener's Transport Layer
      # Security (TLS) Secret Discovery Service validation context trust.
      class Sds
        getter value : AWS::AppMesh::TlsValidationContextSdsTrust

        def initialize(@value : AWS::AppMesh::TlsValidationContextSdsTrust)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::TlsValidationContextSdsTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::TlsValidationContextSdsTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {file, File, AWS::AppMesh::TlsValidationContextFileTrust},
      {sds, Sds, AWS::AppMesh::TlsValidationContextSdsTrust},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListenerTlsValidationContextTrust",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListenerTlsValidationContextTrust",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::ListenerTlsValidationContextTrust::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::ListenerTlsValidationContextTrust.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::ListenerTlsValidationContextTrust.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::ListenerTlsValidationContextTrust.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::ListenerTlsValidationContextTrust.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the logging information for a virtual node.
  class Logging
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The access log configuration for a virtual node.
    member access_log : AWS::AppMesh::AccessLog::Type, "accessLog", converter: AWS::AppMesh::AccessLog

    define_shape_methods
  end

  # An object that represents the format for the logs.
  module LoggingFormat
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_json, Variants::Json, ::Array(AWS::AppMesh::JsonFormatRef)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Json
        getter value : ::Array(AWS::AppMesh::JsonFormatRef)

        def initialize(@value : ::Array(AWS::AppMesh::JsonFormatRef))
        end

        include Readers
        override_variant_reader(as_json, ::Array(AWS::AppMesh::JsonFormatRef))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::AppMesh::JsonFormatRef
          pull.read_array { arr << AWS::AppMesh::JsonFormatRef.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Json | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {json, Json, ::Array(AWS::AppMesh::JsonFormatRef)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "text" then Variants::Text.new(pull)
                 when "json" then Variants::Json.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LoggingFormat",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LoggingFormat",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Text then "text"
              in Variants::Json then "json"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::LoggingFormat::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::LoggingFormat.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::LoggingFormat.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::LoggingFormat.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::LoggingFormat.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the range of values to match on. The first
  # character of the range is included in the range, though the last
  # character is not. For example, if the range specified were 1-100, only
  # values 1-99 would be matched.
  class MatchRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the range.
    member start : ::Int64, "start", required: true

    # **Required.**
    # The end of the range.
    member end_ : ::Int64, "end", required: true

    define_shape_methods
  end

  # An object that represents a service mesh returned by a describe
  # operation.
  class MeshData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The associated specification for the service mesh.
    member spec : AWS::AppMesh::MeshSpec, "spec", required: true

    # **Required.**
    # The associated metadata for the service mesh.
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The status of the service mesh.
    member status : AWS::AppMesh::MeshStatus, "status", required: true

    define_shape_methods
  end

  # An object that represents a service mesh returned by a list operation.
  class MeshRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) of the service mesh.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents the service discovery information for a
  # service mesh.
  class MeshServiceDiscovery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IP version to use to control traffic within the mesh.
    member ip_preference : (AWS::AppMesh::IpPreference | ::String), "ipPreference", converter: AWS::AppMesh::Converters::IpPreference

    define_shape_methods
  end

  # An object that represents the specification of a service mesh.
  class MeshSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The egress filter rules for the service mesh.
    member egress_filter : AWS::AppMesh::EgressFilter, "egressFilter"

    member service_discovery : AWS::AppMesh::MeshServiceDiscovery, "serviceDiscovery"

    define_shape_methods
  end

  # An object that represents the status of a service mesh.
  class MeshStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current mesh status.
    member status : (AWS::AppMesh::MeshStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::MeshStatusCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::MeshStatusCode, MeshStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource doesn't exist. Check your request syntax and try
  # again.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents the outlier detection for a virtual node's
  # listener.
  class OutlierDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Number of consecutive `5xx` errors required for ejection.
    member max_server_errors : ::Int64, "maxServerErrors", required: true

    # **Required.**
    # The time interval between ejection sweep analysis.
    member interval : AWS::AppMesh::Duration, "interval", required: true

    # **Required.**
    # The base amount of time for which a host is ejected.
    member base_ejection_duration : AWS::AppMesh::Duration, "baseEjectionDuration", required: true

    # **Required.**
    # Maximum percentage of hosts in load balancing pool for upstream
    # service that can be ejected. Will eject at least one host regardless
    # of the value.
    member max_ejection_percent : ::Int32, "maxEjectionPercent", required: true

    define_shape_methods
  end

  # An object that represents a port mapping.
  class PortMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port used for the port mapping.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The protocol used for the port mapping. Specify one protocol.
    member protocol : (AWS::AppMesh::PortProtocol | ::String), "protocol", converter: AWS::AppMesh::Converters::PortProtocol, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::PortProtocol, PortProtocol,
    {Http, "http", ""},
    {Tcp, "tcp", ""},
    {Http2, "http2", ""},
    {Grpc, "grpc", ""},
  )

  # An object representing the query parameter to match.
  class QueryParameterMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exact query parameter to match on.
    member exact : ::String, "exact"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You can't delete the specified resource because it's in use or required
  # by another resource.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents metadata for a resource.
  class ResourceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full Amazon Resource Name (ARN) for the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The unique identifier for the resource.
    member uid : ::String, "uid", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    define_shape_methods
  end

  # An object that represents a route returned by a describe operation.
  class RouteData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the route resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The virtual router that the route is associated with.
    member virtual_router_name : ::String, "virtualRouterName", required: true

    # **Required.**
    # The name of the route.
    member route_name : ::String, "routeName", required: true

    # **Required.**
    # The specifications of the route.
    member spec : AWS::AppMesh::RouteSpec, "spec", required: true

    # **Required.**
    # The associated metadata for the route.
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The status of the route.
    member status : AWS::AppMesh::RouteStatus, "status", required: true

    define_shape_methods
  end

  # An object that represents a route returned by a list operation.
  class RouteRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the route resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The virtual router that the route is associated with.
    member virtual_router_name : ::String, "virtualRouterName", required: true

    # **Required.**
    # The name of the route.
    member route_name : ::String, "routeName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) for the route.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents a route specification. Specify one route type.
  class RouteSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The priority for the route. Routes are matched based on the specified
    # value, where 0 is the highest priority.
    member priority : ::Int32, "priority"

    # An object that represents the specification of an HTTP route.
    member http_route : AWS::AppMesh::HttpRoute, "httpRoute"

    # An object that represents the specification of a TCP route.
    member tcp_route : AWS::AppMesh::TcpRoute, "tcpRoute"

    # An object that represents the specification of an HTTP/2 route.
    member http2_route : AWS::AppMesh::HttpRoute, "http2Route"

    # An object that represents the specification of a gRPC route.
    member grpc_route : AWS::AppMesh::GrpcRoute, "grpcRoute"

    define_shape_methods
  end

  # An object that represents the current status of a route.
  class RouteStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status for the route.
    member status : (AWS::AppMesh::RouteStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::RouteStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::RouteStatusCode, RouteStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # An object that represents the service discovery information for a virtual
  # node.
  module ServiceDiscovery
    module Readers
      define_variant_readers(
        {as_dns, Variants::Dns, AWS::AppMesh::DnsServiceDiscovery},
        {as_aws_cloud_map, Variants::AwsCloudMap, AWS::AppMesh::AwsCloudMapServiceDiscovery},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the DNS information for the virtual node.
      class Dns
        getter value : AWS::AppMesh::DnsServiceDiscovery

        def initialize(@value : AWS::AppMesh::DnsServiceDiscovery)
        end

        include Readers
        override_variant_reader(as_dns, AWS::AppMesh::DnsServiceDiscovery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::DnsServiceDiscovery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies any Cloud Map information for the virtual node.
      class AwsCloudMap
        getter value : AWS::AppMesh::AwsCloudMapServiceDiscovery

        def initialize(@value : AWS::AppMesh::AwsCloudMapServiceDiscovery)
        end

        include Readers
        override_variant_reader(as_aws_cloud_map, AWS::AppMesh::AwsCloudMapServiceDiscovery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::AwsCloudMapServiceDiscovery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Dns | Variants::AwsCloudMap | Unknown

    define_variant_factories(
      {dns, Dns, AWS::AppMesh::DnsServiceDiscovery},
      {aws_cloud_map, AwsCloudMap, AWS::AppMesh::AwsCloudMapServiceDiscovery},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "dns"         then Variants::Dns.new(pull)
                 when "awsCloudMap" then Variants::AwsCloudMap.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceDiscovery",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceDiscovery",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Dns         then "dns"
              in Variants::AwsCloudMap then "awsCloudMap"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::ServiceDiscovery::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::ServiceDiscovery.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::ServiceDiscovery.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::ServiceDiscovery.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::ServiceDiscovery.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request has failed due to a temporary failure of the service.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents the methods by which a subject alternative
  # name on a peer Transport Layer Security (TLS) certificate can be
  # matched.
  class SubjectAlternativeNameMatchers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The values sent must match the specified values exactly.
    member exact : ::Array(::String), "exact", required: true

    define_shape_methods
  end

  # An object that represents the subject alternative names secured by the
  # certificate.
  class SubjectAlternativeNames
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the criteria for determining a SANs match.
    member match : AWS::AppMesh::SubjectAlternativeNameMatchers, "match", required: true

    define_shape_methods
  end

  # Optional metadata that you apply to a resource to assist with
  # categorization and organization. Each tag consists of a key and an
  # optional value, both of which you define. Tag keys can have a maximum
  # character length of 128 characters, and tag values can have a maximum
  # length of 256 characters.
  class TagRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # One part of a key-value pair that make up a tag. A `key` is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "key", required: true

    # **Required.**
    # The optional part of a key-value pair that make up a tag. A `value`
    # acts as a descriptor within a tag category (key).
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource. A tag is an array of key-value pairs.
    # Tag keys can have a maximum character length of 128 characters, and
    # tag values can have a maximum length of 256 characters.
    member tags : ::Array(AWS::AppMesh::TagRef), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::TcpRetryPolicyEvent, TcpRetryPolicyEvent,
    {ConnectionError, "connection-error", ""},
  )

  # An object that represents a TCP route type.
  class TcpRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to take if a match is determined.
    member action : AWS::AppMesh::TcpRouteAction, "action", required: true

    # An object that represents types of timeouts.
    member timeout : AWS::AppMesh::TcpTimeout, "timeout"

    # An object that represents the criteria for determining a request
    # match.
    member match : AWS::AppMesh::TcpRouteMatch, "match"

    define_shape_methods
  end

  # An object that represents the action to take if a match is determined.
  class TcpRouteAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that represents the targets that traffic is routed to when a
    # request matches the route.
    member weighted_targets : ::Array(AWS::AppMesh::WeightedTarget), "weightedTargets", required: true

    define_shape_methods
  end

  # An object representing the TCP route to match.
  class TcpRouteMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The port number to match on.
    member port : ::Int32, "port"

    define_shape_methods
  end

  # An object that represents types of timeouts.
  class TcpTimeout
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that represents an idle timeout. An idle timeout bounds the
    # amount of time that a connection may be idle. The default value is
    # none.
    member idle : AWS::AppMesh::Duration, "idle"

    define_shape_methods
  end

  # An object that represents how the proxy will validate its peer during
  # Transport Layer Security (TLS) negotiation.
  class TlsValidationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to where to retrieve the trust chain when validating a
    # peer’s Transport Layer Security (TLS) certificate.
    member trust : AWS::AppMesh::TlsValidationContextTrust::Type, "trust", converter: AWS::AppMesh::TlsValidationContextTrust, required: true

    # A reference to an object that represents the SANs for a Transport
    # Layer Security (TLS) validation context. If you don't specify SANs on
    # the *terminating* mesh endpoint, the Envoy proxy for that node doesn't
    # verify the SAN on a peer client certificate. If you don't specify SANs
    # on the *originating* mesh endpoint, the SAN on the certificate
    # provided by the terminating endpoint must match the mesh endpoint
    # service discovery configuration. Since SPIRE vended certificates have
    # a SPIFFE ID as a name, you must set the SAN since the name doesn't
    # match the service discovery name.
    member subject_alternative_names : AWS::AppMesh::SubjectAlternativeNames, "subjectAlternativeNames"

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) validation
  # context trust for an Certificate Manager certificate.
  class TlsValidationContextAcmTrust
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # One or more ACM Amazon Resource Name (ARN)s.
    member certificate_authority_arns : ::Array(::String), "certificateAuthorityArns", required: true

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) validation
  # context trust for a local file.
  class TlsValidationContextFileTrust
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate trust chain for a certificate stored on the file
    # system of the virtual node that the proxy is running on.
    member certificate_chain : ::String, "certificateChain", required: true

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) Secret
  # Discovery Service validation context trust. The proxy must be configured
  # with a local SDS provider via a Unix Domain Socket. See App Mesh [TLS
  # documentation](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html)
  # for more info.
  class TlsValidationContextSdsTrust
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to an object that represents the name of the secret for a
    # Transport Layer Security (TLS) Secret Discovery Service validation
    # context trust.
    member secret_name : ::String, "secretName", required: true

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) validation
  # context trust.
  module TlsValidationContextTrust
    module Readers
      define_variant_readers(
        {as_acm, Variants::Acm, AWS::AppMesh::TlsValidationContextAcmTrust},
        {as_file, Variants::File, AWS::AppMesh::TlsValidationContextFileTrust},
        {as_sds, Variants::Sds, AWS::AppMesh::TlsValidationContextSdsTrust},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A reference to an object that represents a Transport Layer Security
      # (TLS) validation context trust for an Certificate Manager certificate.
      class Acm
        getter value : AWS::AppMesh::TlsValidationContextAcmTrust

        def initialize(@value : AWS::AppMesh::TlsValidationContextAcmTrust)
        end

        include Readers
        override_variant_reader(as_acm, AWS::AppMesh::TlsValidationContextAcmTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::TlsValidationContextAcmTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a Transport Layer Security (TLS) validation
      # context trust for a local file.
      class File
        getter value : AWS::AppMesh::TlsValidationContextFileTrust

        def initialize(@value : AWS::AppMesh::TlsValidationContextFileTrust)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::TlsValidationContextFileTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::TlsValidationContextFileTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a Transport Layer Security
      # (TLS) Secret Discovery Service validation context trust.
      class Sds
        getter value : AWS::AppMesh::TlsValidationContextSdsTrust

        def initialize(@value : AWS::AppMesh::TlsValidationContextSdsTrust)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::TlsValidationContextSdsTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::TlsValidationContextSdsTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Acm | Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {acm, Acm, AWS::AppMesh::TlsValidationContextAcmTrust},
      {file, File, AWS::AppMesh::TlsValidationContextFileTrust},
      {sds, Sds, AWS::AppMesh::TlsValidationContextSdsTrust},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "acm"  then Variants::Acm.new(pull)
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TlsValidationContextTrust",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TlsValidationContextTrust",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Acm  then "acm"
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::TlsValidationContextTrust::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::TlsValidationContextTrust.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::TlsValidationContextTrust.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::TlsValidationContextTrust.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::TlsValidationContextTrust.to_json(__v, json) } }
        end
      end
    end
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum request rate permitted by the App Mesh APIs has been
  # exceeded for your account. For best results, use an increasing or
  # variable sleep interval between requests.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds the maximum allowed number of tags allowed per
  # resource. The current limit is 50 user tags per resource. You must
  # reduce the number of tags in the request. None of the tags in this
  # request were applied.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to delete tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGatewayRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the gateway route to update.
    member gateway_route_name : ::String, "gatewayRouteName", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayRouteName"}

    # **Required.**
    # The name of the service mesh that the gateway route resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual gateway that the gateway route is associated
    # with.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # **Required.**
    # The new gateway route specification to apply. This overwrites the
    # existing data.
    member spec : AWS::AppMesh::GatewayRouteSpec, "spec", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateGatewayRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A full description of the gateway route that was updated.
    member gateway_route : AWS::AppMesh::GatewayRouteData, "gatewayRoute", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "gatewayRoute"}

    define_shape_methods
  end

  class UpdateMeshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service mesh to update.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # The service mesh specification to apply.
    member spec : AWS::AppMesh::MeshSpec, "spec"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateMeshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member mesh : AWS::AppMesh::MeshData, "mesh", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "mesh"}

    define_shape_methods
  end

  class UpdateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route to update.
    member route_name : ::String, "routeName", ignore_serialize: true, required: true, http: {location: :label, wire: "routeName"}

    # **Required.**
    # The name of the service mesh that the route resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The name of the virtual router that the route is associated with.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # **Required.**
    # The new route specification to apply. This overwrites the existing
    # data.
    member spec : AWS::AppMesh::RouteSpec, "spec", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A full description of the route that was updated.
    member route : AWS::AppMesh::RouteData, "route", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "route"}

    define_shape_methods
  end

  class UpdateVirtualGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual gateway to update.
    member virtual_gateway_name : ::String, "virtualGatewayName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualGatewayName"}

    # **Required.**
    # The name of the service mesh that the virtual gateway resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The new virtual gateway specification to apply. This overwrites the
    # existing data.
    member spec : AWS::AppMesh::VirtualGatewaySpec, "spec", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateVirtualGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A full description of the virtual gateway that was updated.
    member virtual_gateway : AWS::AppMesh::VirtualGatewayData, "virtualGateway", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualGateway"}

    define_shape_methods
  end

  class UpdateVirtualNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual node to update.
    member virtual_node_name : ::String, "virtualNodeName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualNodeName"}

    # **Required.**
    # The name of the service mesh that the virtual node resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The new virtual node specification to apply. This overwrites the
    # existing data.
    member spec : AWS::AppMesh::VirtualNodeSpec, "spec", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateVirtualNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A full description of the virtual node that was updated.
    member virtual_node : AWS::AppMesh::VirtualNodeData, "virtualNode", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualNode"}

    define_shape_methods
  end

  class UpdateVirtualRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual router to update.
    member virtual_router_name : ::String, "virtualRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualRouterName"}

    # **Required.**
    # The name of the service mesh that the virtual router resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The new virtual router specification to apply. This overwrites the
    # existing data.
    member spec : AWS::AppMesh::VirtualRouterSpec, "spec", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateVirtualRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A full description of the virtual router that was updated.
    member virtual_router : AWS::AppMesh::VirtualRouterData, "virtualRouter", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualRouter"}

    define_shape_methods
  end

  class UpdateVirtualServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual service to update.
    member virtual_service_name : ::String, "virtualServiceName", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualServiceName"}

    # **Required.**
    # The name of the service mesh that the virtual service resides in.
    member mesh_name : ::String, "meshName", ignore_serialize: true, required: true, http: {location: :label, wire: "meshName"}

    # **Required.**
    # The new virtual service specification to apply. This overwrites the
    # existing data.
    member spec : AWS::AppMesh::VirtualServiceSpec, "spec", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Up to 36 letters, numbers, hyphens, and
    # underscores are allowed.
    member client_token : ::String, "clientToken"

    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", ignore_serialize: true, http: {location: :query, wire: "meshOwner"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateVirtualServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A full description of the virtual service that was updated.
    member virtual_service : AWS::AppMesh::VirtualServiceData, "virtualService", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "virtualService"}

    define_shape_methods
  end

  # The access log configuration for a virtual gateway.
  module VirtualGatewayAccessLog
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::AppMesh::VirtualGatewayFileAccessLog},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The file object to send virtual gateway access logs to.
      class File
        getter value : AWS::AppMesh::VirtualGatewayFileAccessLog

        def initialize(@value : AWS::AppMesh::VirtualGatewayFileAccessLog)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::VirtualGatewayFileAccessLog)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayFileAccessLog.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Unknown

    define_variant_factories(
      {file, File, AWS::AppMesh::VirtualGatewayFileAccessLog},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "file" then Variants::File.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualGatewayAccessLog",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualGatewayAccessLog",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::File then "file"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualGatewayAccessLog::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualGatewayAccessLog.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualGatewayAccessLog.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualGatewayAccessLog.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualGatewayAccessLog.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the default properties for a backend.
  class VirtualGatewayBackendDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A reference to an object that represents a client policy.
    member client_policy : AWS::AppMesh::VirtualGatewayClientPolicy, "clientPolicy"

    define_shape_methods
  end

  # An object that represents a client policy.
  class VirtualGatewayClientPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A reference to an object that represents a Transport Layer Security
    # (TLS) client policy.
    member tls : AWS::AppMesh::VirtualGatewayClientPolicyTls, "tls"

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) client
  # policy.
  class VirtualGatewayClientPolicyTls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to an object that represents a Transport Layer Security
    # (TLS) validation context.
    member validation : AWS::AppMesh::VirtualGatewayTlsValidationContext, "validation", required: true

    # Whether the policy is enforced. The default is `True`, if a value
    # isn't specified.
    member enforce : ::Bool, "enforce"

    # One or more ports that the policy is enforced for.
    member ports : ::Array(::Int32), "ports"

    # A reference to an object that represents a virtual gateway's client's
    # Transport Layer Security (TLS) certificate.
    member certificate : AWS::AppMesh::VirtualGatewayClientTlsCertificate::Type, "certificate", converter: AWS::AppMesh::VirtualGatewayClientTlsCertificate

    define_shape_methods
  end

  # An object that represents the virtual gateway's client's Transport Layer
  # Security (TLS) certificate.
  module VirtualGatewayClientTlsCertificate
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate},
        {as_sds, Variants::Sds, AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents a local file certificate. The certificate
      # must meet specific requirements and you must have proxy authorization
      # enabled. For more information, see [Transport Layer Security
      # (TLS)](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html).
      class File
        getter value : AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate

        def initialize(@value : AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a virtual gateway's client's
      # Secret Discovery Service certificate.
      class Sds
        getter value : AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate

        def initialize(@value : AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {file, File, AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate},
      {sds, Sds, AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualGatewayClientTlsCertificate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualGatewayClientTlsCertificate",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualGatewayClientTlsCertificate::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualGatewayClientTlsCertificate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualGatewayClientTlsCertificate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualGatewayClientTlsCertificate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualGatewayClientTlsCertificate.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the type of virtual gateway connection pool.
  #
  # Only one protocol is used at a time and should be the same protocol as the
  # one chosen under port mapping.
  #
  # If not present the default value for `maxPendingRequests` is `2147483647`.
  module VirtualGatewayConnectionPool
    module Readers
      define_variant_readers(
        {as_http, Variants::Http, AWS::AppMesh::VirtualGatewayHttpConnectionPool},
        {as_http2, Variants::Http2, AWS::AppMesh::VirtualGatewayHttp2ConnectionPool},
        {as_grpc, Variants::Grpc, AWS::AppMesh::VirtualGatewayGrpcConnectionPool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents a type of connection pool.
      class Http
        getter value : AWS::AppMesh::VirtualGatewayHttpConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualGatewayHttpConnectionPool)
        end

        include Readers
        override_variant_reader(as_http, AWS::AppMesh::VirtualGatewayHttpConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayHttpConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a type of connection pool.
      class Http2
        getter value : AWS::AppMesh::VirtualGatewayHttp2ConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualGatewayHttp2ConnectionPool)
        end

        include Readers
        override_variant_reader(as_http2, AWS::AppMesh::VirtualGatewayHttp2ConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayHttp2ConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a type of connection pool.
      class Grpc
        getter value : AWS::AppMesh::VirtualGatewayGrpcConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualGatewayGrpcConnectionPool)
        end

        include Readers
        override_variant_reader(as_grpc, AWS::AppMesh::VirtualGatewayGrpcConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayGrpcConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Http | Variants::Http2 | Variants::Grpc | Unknown

    define_variant_factories(
      {http, Http, AWS::AppMesh::VirtualGatewayHttpConnectionPool},
      {http2, Http2, AWS::AppMesh::VirtualGatewayHttp2ConnectionPool},
      {grpc, Grpc, AWS::AppMesh::VirtualGatewayGrpcConnectionPool},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "http"  then Variants::Http.new(pull)
                 when "http2" then Variants::Http2.new(pull)
                 when "grpc"  then Variants::Grpc.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualGatewayConnectionPool",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualGatewayConnectionPool",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Http  then "http"
              in Variants::Http2 then "http2"
              in Variants::Grpc  then "grpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualGatewayConnectionPool::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualGatewayConnectionPool.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualGatewayConnectionPool.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualGatewayConnectionPool.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualGatewayConnectionPool.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents a virtual gateway returned by a describe
  # operation.
  class VirtualGatewayData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual gateway resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual gateway.
    member virtual_gateway_name : ::String, "virtualGatewayName", required: true

    # **Required.**
    # The specifications of the virtual gateway.
    member spec : AWS::AppMesh::VirtualGatewaySpec, "spec", required: true

    # **Required.**
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The current status of the virtual gateway.
    member status : AWS::AppMesh::VirtualGatewayStatus, "status", required: true

    define_shape_methods
  end

  # An object that represents an access log file.
  class VirtualGatewayFileAccessLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file path to write access logs to. You can use `/dev/stdout` to
    # send access logs to standard out and configure your Envoy container to
    # use a log driver, such as `awslogs`, to export the access logs to a
    # log storage service such as Amazon CloudWatch Logs. You can also
    # specify a path in the Envoy container's file system to write the files
    # to disk.
    member path : ::String, "path", required: true

    # The specified format for the virtual gateway access logs. It can be
    # either `json_format` or `text_format`.
    member format : AWS::AppMesh::LoggingFormat::Type, "format", converter: AWS::AppMesh::LoggingFormat

    define_shape_methods
  end

  # An object that represents a type of connection pool.
  class VirtualGatewayGrpcConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of inflight requests Envoy can concurrently support
    # across hosts in upstream cluster.
    member max_requests : ::Int32, "maxRequests", required: true

    define_shape_methods
  end

  # An object that represents the health check policy for a virtual
  # gateway's listener.
  class VirtualGatewayHealthCheckPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The amount of time to wait when receiving a response from the health
    # check, in milliseconds.
    member timeout_millis : ::Int64, "timeoutMillis", required: true

    # **Required.**
    # The time period in milliseconds between each health check execution.
    member interval_millis : ::Int64, "intervalMillis", required: true

    # **Required.**
    # The protocol for the health check request. If you specify `grpc`, then
    # your service must conform to the [GRPC Health Checking
    # Protocol](https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
    member protocol : (AWS::AppMesh::VirtualGatewayPortProtocol | ::String), "protocol", converter: AWS::AppMesh::Converters::VirtualGatewayPortProtocol, required: true

    # **Required.**
    # The number of consecutive successful health checks that must occur
    # before declaring the listener healthy.
    member healthy_threshold : ::Int32, "healthyThreshold", required: true

    # **Required.**
    # The number of consecutive failed health checks that must occur before
    # declaring a virtual gateway unhealthy.
    member unhealthy_threshold : ::Int32, "unhealthyThreshold", required: true

    # The destination port for the health check request. This port must
    # match the port defined in the PortMapping for the listener.
    member port : ::Int32, "port"

    # The destination path for the health check request. This value is only
    # used if the specified protocol is HTTP or HTTP/2. For any other
    # protocol, this value is ignored.
    member path : ::String, "path"

    define_shape_methods
  end

  # An object that represents a type of connection pool.
  class VirtualGatewayHttp2ConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of inflight requests Envoy can concurrently support
    # across hosts in upstream cluster.
    member max_requests : ::Int32, "maxRequests", required: true

    define_shape_methods
  end

  # An object that represents a type of connection pool.
  class VirtualGatewayHttpConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of outbound TCP connections Envoy can establish
    # concurrently with all hosts in upstream cluster.
    member max_connections : ::Int32, "maxConnections", required: true

    # Number of overflowing requests after `max_connections` Envoy will
    # queue to upstream cluster.
    member max_pending_requests : ::Int32, "maxPendingRequests"

    define_shape_methods
  end

  # An object that represents a listener for a virtual gateway.
  class VirtualGatewayListener
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port mapping information for the listener.
    member port_mapping : AWS::AppMesh::VirtualGatewayPortMapping, "portMapping", required: true

    # The health check information for the listener.
    member health_check : AWS::AppMesh::VirtualGatewayHealthCheckPolicy, "healthCheck"

    # A reference to an object that represents the Transport Layer Security
    # (TLS) properties for the listener.
    member tls : AWS::AppMesh::VirtualGatewayListenerTls, "tls"

    # The connection pool information for the virtual gateway listener.
    member connection_pool : AWS::AppMesh::VirtualGatewayConnectionPool::Type, "connectionPool", converter: AWS::AppMesh::VirtualGatewayConnectionPool

    define_shape_methods
  end

  # An object that represents the Transport Layer Security (TLS) properties
  # for a listener.
  class VirtualGatewayListenerTls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify one of the following modes.
    #
    # - STRICT – Listener only accepts connections with TLS enabled.
    # - PERMISSIVE – Listener accepts connections with or without TLS
    #   enabled.
    # - DISABLED – Listener only accepts connections without TLS.
    member mode : (AWS::AppMesh::VirtualGatewayListenerTlsMode | ::String), "mode", converter: AWS::AppMesh::Converters::VirtualGatewayListenerTlsMode, required: true

    # **Required.**
    # An object that represents a Transport Layer Security (TLS)
    # certificate.
    member certificate : AWS::AppMesh::VirtualGatewayListenerTlsCertificate::Type, "certificate", converter: AWS::AppMesh::VirtualGatewayListenerTlsCertificate, required: true

    # A reference to an object that represents a virtual gateway's
    # listener's Transport Layer Security (TLS) validation context.
    member validation : AWS::AppMesh::VirtualGatewayListenerTlsValidationContext, "validation"

    define_shape_methods
  end

  # An object that represents an Certificate Manager certificate.
  class VirtualGatewayListenerTlsAcmCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the certificate. The certificate
    # must meet specific requirements and you must have proxy authorization
    # enabled. For more information, see [Transport Layer Security
    # (TLS)](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html#virtual-node-tls-prerequisites).
    member certificate_arn : ::String, "certificateArn", required: true

    define_shape_methods
  end

  # An object that represents a listener's Transport Layer Security (TLS)
  # certificate.
  module VirtualGatewayListenerTlsCertificate
    module Readers
      define_variant_readers(
        {as_acm, Variants::Acm, AWS::AppMesh::VirtualGatewayListenerTlsAcmCertificate},
        {as_file, Variants::File, AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate},
        {as_sds, Variants::Sds, AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A reference to an object that represents an Certificate Manager
      # certificate.
      class Acm
        getter value : AWS::AppMesh::VirtualGatewayListenerTlsAcmCertificate

        def initialize(@value : AWS::AppMesh::VirtualGatewayListenerTlsAcmCertificate)
        end

        include Readers
        override_variant_reader(as_acm, AWS::AppMesh::VirtualGatewayListenerTlsAcmCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayListenerTlsAcmCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a local file certificate.
      class File
        getter value : AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate

        def initialize(@value : AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a virtual gateway's
      # listener's Secret Discovery Service certificate.
      class Sds
        getter value : AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate

        def initialize(@value : AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Acm | Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {acm, Acm, AWS::AppMesh::VirtualGatewayListenerTlsAcmCertificate},
      {file, File, AWS::AppMesh::VirtualGatewayListenerTlsFileCertificate},
      {sds, Sds, AWS::AppMesh::VirtualGatewayListenerTlsSdsCertificate},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "acm"  then Variants::Acm.new(pull)
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualGatewayListenerTlsCertificate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualGatewayListenerTlsCertificate",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Acm  then "acm"
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualGatewayListenerTlsCertificate::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualGatewayListenerTlsCertificate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualGatewayListenerTlsCertificate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualGatewayListenerTlsCertificate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualGatewayListenerTlsCertificate.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents a local file certificate. The certificate must
  # meet specific requirements and you must have proxy authorization
  # enabled. For more information, see [Transport Layer Security
  # (TLS)](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html#virtual-node-tls-prerequisites).
  class VirtualGatewayListenerTlsFileCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate chain for the certificate.
    member certificate_chain : ::String, "certificateChain", required: true

    # **Required.**
    # The private key for a certificate stored on the file system of the
    # mesh endpoint that the proxy is running on.
    member private_key : ::String, "privateKey", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::VirtualGatewayListenerTlsMode, VirtualGatewayListenerTlsMode,
    {Strict, "STRICT", ""},
    {Permissive, "PERMISSIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  # An object that represents the virtual gateway's listener's Secret
  # Discovery Service certificate.The proxy must be configured with a local
  # SDS provider via a Unix Domain Socket. See App Mesh[TLS
  # documentation](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html)
  # for more info.
  class VirtualGatewayListenerTlsSdsCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to an object that represents the name of the secret secret
    # requested from the Secret Discovery Service provider representing
    # Transport Layer Security (TLS) materials like a certificate or
    # certificate chain.
    member secret_name : ::String, "secretName", required: true

    define_shape_methods
  end

  # An object that represents a virtual gateway's listener's Transport Layer
  # Security (TLS) validation context.
  class VirtualGatewayListenerTlsValidationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to where to retrieve the trust chain when validating a
    # peer’s Transport Layer Security (TLS) certificate.
    member trust : AWS::AppMesh::VirtualGatewayListenerTlsValidationContextTrust::Type, "trust", converter: AWS::AppMesh::VirtualGatewayListenerTlsValidationContextTrust, required: true

    # A reference to an object that represents the SANs for a virtual
    # gateway listener's Transport Layer Security (TLS) validation context.
    member subject_alternative_names : AWS::AppMesh::SubjectAlternativeNames, "subjectAlternativeNames"

    define_shape_methods
  end

  # An object that represents a virtual gateway's listener's Transport Layer
  # Security (TLS) validation context trust.
  module VirtualGatewayListenerTlsValidationContextTrust
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust},
        {as_sds, Variants::Sds, AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents a Transport Layer Security (TLS) validation
      # context trust for a local file.
      class File
        getter value : AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust

        def initialize(@value : AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a virtual gateway's
      # listener's Transport Layer Security (TLS) Secret Discovery Service
      # validation context trust.
      class Sds
        getter value : AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust

        def initialize(@value : AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {file, File, AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust},
      {sds, Sds, AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualGatewayListenerTlsValidationContextTrust",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualGatewayListenerTlsValidationContextTrust",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualGatewayListenerTlsValidationContextTrust::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualGatewayListenerTlsValidationContextTrust.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualGatewayListenerTlsValidationContextTrust.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualGatewayListenerTlsValidationContextTrust.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualGatewayListenerTlsValidationContextTrust.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents logging information.
  class VirtualGatewayLogging
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The access log configuration.
    member access_log : AWS::AppMesh::VirtualGatewayAccessLog::Type, "accessLog", converter: AWS::AppMesh::VirtualGatewayAccessLog

    define_shape_methods
  end

  # An object that represents a port mapping.
  class VirtualGatewayPortMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port used for the port mapping. Specify one protocol.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The protocol used for the port mapping.
    member protocol : (AWS::AppMesh::VirtualGatewayPortProtocol | ::String), "protocol", converter: AWS::AppMesh::Converters::VirtualGatewayPortProtocol, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::VirtualGatewayPortProtocol, VirtualGatewayPortProtocol,
    {Http, "http", ""},
    {Http2, "http2", ""},
    {Grpc, "grpc", ""},
  )

  # An object that represents a virtual gateway returned by a list
  # operation.
  class VirtualGatewayRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the resource resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the resource.
    member virtual_gateway_name : ::String, "virtualGatewayName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) for the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents the specification of a service mesh resource.
  class VirtualGatewaySpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The listeners that the mesh endpoint is expected to receive inbound
    # traffic from. You can specify one listener.
    member listeners : ::Array(AWS::AppMesh::VirtualGatewayListener), "listeners", required: true

    # A reference to an object that represents the defaults for backends.
    member backend_defaults : AWS::AppMesh::VirtualGatewayBackendDefaults, "backendDefaults"

    member logging : AWS::AppMesh::VirtualGatewayLogging, "logging"

    define_shape_methods
  end

  # An object that represents the status of the mesh resource.
  class VirtualGatewayStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status.
    member status : (AWS::AppMesh::VirtualGatewayStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::VirtualGatewayStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::VirtualGatewayStatusCode, VirtualGatewayStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # An object that represents a Transport Layer Security (TLS) validation
  # context.
  class VirtualGatewayTlsValidationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to where to retrieve the trust chain when validating a
    # peer’s Transport Layer Security (TLS) certificate.
    member trust : AWS::AppMesh::VirtualGatewayTlsValidationContextTrust::Type, "trust", converter: AWS::AppMesh::VirtualGatewayTlsValidationContextTrust, required: true

    # A reference to an object that represents the SANs for a virtual
    # gateway's listener's Transport Layer Security (TLS) validation
    # context.
    member subject_alternative_names : AWS::AppMesh::SubjectAlternativeNames, "subjectAlternativeNames"

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) validation
  # context trust for an Certificate Manager certificate.
  class VirtualGatewayTlsValidationContextAcmTrust
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # One or more ACM Amazon Resource Name (ARN)s.
    member certificate_authority_arns : ::Array(::String), "certificateAuthorityArns", required: true

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) validation
  # context trust for a local file.
  class VirtualGatewayTlsValidationContextFileTrust
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate trust chain for a certificate stored on the file
    # system of the virtual node that the proxy is running on.
    member certificate_chain : ::String, "certificateChain", required: true

    define_shape_methods
  end

  # An object that represents a virtual gateway's listener's Transport Layer
  # Security (TLS) Secret Discovery Service validation context trust. The
  # proxy must be configured with a local SDS provider via a Unix Domain
  # Socket. See App Mesh [TLS
  # documentation](https://docs.aws.amazon.com/app-mesh/latest/userguide/tls.html)
  # for more info.
  class VirtualGatewayTlsValidationContextSdsTrust
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to an object that represents the name of the secret for a
    # virtual gateway's Transport Layer Security (TLS) Secret Discovery
    # Service validation context trust.
    member secret_name : ::String, "secretName", required: true

    define_shape_methods
  end

  # An object that represents a Transport Layer Security (TLS) validation
  # context trust.
  module VirtualGatewayTlsValidationContextTrust
    module Readers
      define_variant_readers(
        {as_acm, Variants::Acm, AWS::AppMesh::VirtualGatewayTlsValidationContextAcmTrust},
        {as_file, Variants::File, AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust},
        {as_sds, Variants::Sds, AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A reference to an object that represents a Transport Layer Security
      # (TLS) validation context trust for an Certificate Manager certificate.
      class Acm
        getter value : AWS::AppMesh::VirtualGatewayTlsValidationContextAcmTrust

        def initialize(@value : AWS::AppMesh::VirtualGatewayTlsValidationContextAcmTrust)
        end

        include Readers
        override_variant_reader(as_acm, AWS::AppMesh::VirtualGatewayTlsValidationContextAcmTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayTlsValidationContextAcmTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a Transport Layer Security (TLS) validation
      # context trust for a local file.
      class File
        getter value : AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust

        def initialize(@value : AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust)
        end

        include Readers
        override_variant_reader(as_file, AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A reference to an object that represents a virtual gateway's Transport
      # Layer Security (TLS) Secret Discovery Service validation context
      # trust.
      class Sds
        getter value : AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust

        def initialize(@value : AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust)
        end

        include Readers
        override_variant_reader(as_sds, AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Acm | Variants::File | Variants::Sds | Unknown

    define_variant_factories(
      {acm, Acm, AWS::AppMesh::VirtualGatewayTlsValidationContextAcmTrust},
      {file, File, AWS::AppMesh::VirtualGatewayTlsValidationContextFileTrust},
      {sds, Sds, AWS::AppMesh::VirtualGatewayTlsValidationContextSdsTrust},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "acm"  then Variants::Acm.new(pull)
                 when "file" then Variants::File.new(pull)
                 when "sds"  then Variants::Sds.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualGatewayTlsValidationContextTrust",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualGatewayTlsValidationContextTrust",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Acm  then "acm"
              in Variants::File then "file"
              in Variants::Sds  then "sds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualGatewayTlsValidationContextTrust::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualGatewayTlsValidationContextTrust.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualGatewayTlsValidationContextTrust.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualGatewayTlsValidationContextTrust.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualGatewayTlsValidationContextTrust.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the type of virtual node connection pool.
  #
  # Only one protocol is used at a time and should be the same protocol as the
  # one chosen under port mapping.
  #
  # If not present the default value for `maxPendingRequests` is `2147483647`.
  module VirtualNodeConnectionPool
    module Readers
      define_variant_readers(
        {as_tcp, Variants::Tcp, AWS::AppMesh::VirtualNodeTcpConnectionPool},
        {as_http, Variants::Http, AWS::AppMesh::VirtualNodeHttpConnectionPool},
        {as_http2, Variants::Http2, AWS::AppMesh::VirtualNodeHttp2ConnectionPool},
        {as_grpc, Variants::Grpc, AWS::AppMesh::VirtualNodeGrpcConnectionPool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that represents a type of connection pool.
      class Tcp
        getter value : AWS::AppMesh::VirtualNodeTcpConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualNodeTcpConnectionPool)
        end

        include Readers
        override_variant_reader(as_tcp, AWS::AppMesh::VirtualNodeTcpConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualNodeTcpConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a type of connection pool.
      class Http
        getter value : AWS::AppMesh::VirtualNodeHttpConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualNodeHttpConnectionPool)
        end

        include Readers
        override_variant_reader(as_http, AWS::AppMesh::VirtualNodeHttpConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualNodeHttpConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a type of connection pool.
      class Http2
        getter value : AWS::AppMesh::VirtualNodeHttp2ConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualNodeHttp2ConnectionPool)
        end

        include Readers
        override_variant_reader(as_http2, AWS::AppMesh::VirtualNodeHttp2ConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualNodeHttp2ConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that represents a type of connection pool.
      class Grpc
        getter value : AWS::AppMesh::VirtualNodeGrpcConnectionPool

        def initialize(@value : AWS::AppMesh::VirtualNodeGrpcConnectionPool)
        end

        include Readers
        override_variant_reader(as_grpc, AWS::AppMesh::VirtualNodeGrpcConnectionPool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualNodeGrpcConnectionPool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tcp | Variants::Http | Variants::Http2 | Variants::Grpc | Unknown

    define_variant_factories(
      {tcp, Tcp, AWS::AppMesh::VirtualNodeTcpConnectionPool},
      {http, Http, AWS::AppMesh::VirtualNodeHttpConnectionPool},
      {http2, Http2, AWS::AppMesh::VirtualNodeHttp2ConnectionPool},
      {grpc, Grpc, AWS::AppMesh::VirtualNodeGrpcConnectionPool},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "tcp"   then Variants::Tcp.new(pull)
                 when "http"  then Variants::Http.new(pull)
                 when "http2" then Variants::Http2.new(pull)
                 when "grpc"  then Variants::Grpc.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualNodeConnectionPool",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualNodeConnectionPool",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Tcp   then "tcp"
              in Variants::Http  then "http"
              in Variants::Http2 then "http2"
              in Variants::Grpc  then "grpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualNodeConnectionPool::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualNodeConnectionPool.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualNodeConnectionPool.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualNodeConnectionPool.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualNodeConnectionPool.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents a virtual node returned by a describe
  # operation.
  class VirtualNodeData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual node resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual node.
    member virtual_node_name : ::String, "virtualNodeName", required: true

    # **Required.**
    # The specifications of the virtual node.
    member spec : AWS::AppMesh::VirtualNodeSpec, "spec", required: true

    # **Required.**
    # The associated metadata for the virtual node.
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The current status for the virtual node.
    member status : AWS::AppMesh::VirtualNodeStatus, "status", required: true

    define_shape_methods
  end

  # An object that represents a type of connection pool.
  class VirtualNodeGrpcConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of inflight requests Envoy can concurrently support
    # across hosts in upstream cluster.
    member max_requests : ::Int32, "maxRequests", required: true

    define_shape_methods
  end

  # An object that represents a type of connection pool.
  class VirtualNodeHttp2ConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of inflight requests Envoy can concurrently support
    # across hosts in upstream cluster.
    member max_requests : ::Int32, "maxRequests", required: true

    define_shape_methods
  end

  # An object that represents a type of connection pool.
  class VirtualNodeHttpConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of outbound TCP connections Envoy can establish
    # concurrently with all hosts in upstream cluster.
    member max_connections : ::Int32, "maxConnections", required: true

    # Number of overflowing requests after `max_connections` Envoy will
    # queue to upstream cluster.
    member max_pending_requests : ::Int32, "maxPendingRequests"

    define_shape_methods
  end

  # An object that represents a virtual node returned by a list operation.
  class VirtualNodeRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual node resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual node.
    member virtual_node_name : ::String, "virtualNodeName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) for the virtual node.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents a virtual node service provider.
  class VirtualNodeServiceProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual node that is acting as a service provider.
    member virtual_node_name : ::String, "virtualNodeName", required: true

    define_shape_methods
  end

  # An object that represents the specification of a virtual node.
  class VirtualNodeSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The service discovery information for the virtual node. If your
    # virtual node does not expect ingress traffic, you can omit this
    # parameter. If you specify a `listener`, then you must specify service
    # discovery information.
    member service_discovery : AWS::AppMesh::ServiceDiscovery::Type, "serviceDiscovery", converter: AWS::AppMesh::ServiceDiscovery

    # The listener that the virtual node is expected to receive inbound
    # traffic from. You can specify one listener.
    member listeners : ::Array(AWS::AppMesh::Listener), "listeners"

    # The backends that the virtual node is expected to send outbound
    # traffic to.
    member backends : ::Array(AWS::AppMesh::Backend::Type), "backends", converter: AWS::AppMesh::Backend::JSONArrayConverter

    # A reference to an object that represents the defaults for backends.
    member backend_defaults : AWS::AppMesh::BackendDefaults, "backendDefaults"

    # The inbound and outbound access logging information for the virtual
    # node.
    member logging : AWS::AppMesh::Logging, "logging"

    define_shape_methods
  end

  # An object that represents the current status of the virtual node.
  class VirtualNodeStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the virtual node.
    member status : (AWS::AppMesh::VirtualNodeStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::VirtualNodeStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::VirtualNodeStatusCode, VirtualNodeStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # An object that represents a type of connection pool.
  class VirtualNodeTcpConnectionPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of outbound TCP connections Envoy can establish
    # concurrently with all hosts in upstream cluster.
    member max_connections : ::Int32, "maxConnections", required: true

    define_shape_methods
  end

  # An object that represents a virtual router returned by a describe
  # operation.
  class VirtualRouterData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual router resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual router.
    member virtual_router_name : ::String, "virtualRouterName", required: true

    # **Required.**
    # The specifications of the virtual router.
    member spec : AWS::AppMesh::VirtualRouterSpec, "spec", required: true

    # **Required.**
    # The associated metadata for the virtual router.
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The current status of the virtual router.
    member status : AWS::AppMesh::VirtualRouterStatus, "status", required: true

    define_shape_methods
  end

  # An object that represents a virtual router listener.
  class VirtualRouterListener
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member port_mapping : AWS::AppMesh::PortMapping, "portMapping", required: true

    define_shape_methods
  end

  # An object that represents a virtual router returned by a list operation.
  class VirtualRouterRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual router resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual router.
    member virtual_router_name : ::String, "virtualRouterName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) for the virtual router.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents a virtual node service provider.
  class VirtualRouterServiceProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual router that is acting as a service provider.
    member virtual_router_name : ::String, "virtualRouterName", required: true

    define_shape_methods
  end

  # An object that represents the specification of a virtual router.
  class VirtualRouterSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The listeners that the virtual router is expected to receive inbound
    # traffic from. You can specify one listener.
    member listeners : ::Array(AWS::AppMesh::VirtualRouterListener), "listeners"

    define_shape_methods
  end

  # An object that represents the status of a virtual router.
  class VirtualRouterStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the virtual router.
    member status : (AWS::AppMesh::VirtualRouterStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::VirtualRouterStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::VirtualRouterStatusCode, VirtualRouterStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # An object that represents a virtual service backend for a virtual node.
  class VirtualServiceBackend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the virtual service that is acting as a virtual node
    # backend.
    member virtual_service_name : ::String, "virtualServiceName", required: true

    # A reference to an object that represents the client policy for a
    # backend.
    member client_policy : AWS::AppMesh::ClientPolicy, "clientPolicy"

    define_shape_methods
  end

  # An object that represents a virtual service returned by a describe
  # operation.
  class VirtualServiceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual service resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual service.
    member virtual_service_name : ::String, "virtualServiceName", required: true

    # **Required.**
    # The specifications of the virtual service.
    member spec : AWS::AppMesh::VirtualServiceSpec, "spec", required: true

    # **Required.**
    member metadata : AWS::AppMesh::ResourceMetadata, "metadata", required: true

    # **Required.**
    # The current status of the virtual service.
    member status : AWS::AppMesh::VirtualServiceStatus, "status", required: true

    define_shape_methods
  end

  # An object that represents the provider for a virtual service.
  module VirtualServiceProvider
    module Readers
      define_variant_readers(
        {as_virtual_node, Variants::VirtualNode, AWS::AppMesh::VirtualNodeServiceProvider},
        {as_virtual_router, Variants::VirtualRouter, AWS::AppMesh::VirtualRouterServiceProvider},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The virtual node associated with a virtual service.
      class VirtualNode
        getter value : AWS::AppMesh::VirtualNodeServiceProvider

        def initialize(@value : AWS::AppMesh::VirtualNodeServiceProvider)
        end

        include Readers
        override_variant_reader(as_virtual_node, AWS::AppMesh::VirtualNodeServiceProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualNodeServiceProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The virtual router associated with a virtual service.
      class VirtualRouter
        getter value : AWS::AppMesh::VirtualRouterServiceProvider

        def initialize(@value : AWS::AppMesh::VirtualRouterServiceProvider)
        end

        include Readers
        override_variant_reader(as_virtual_router, AWS::AppMesh::VirtualRouterServiceProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMesh::VirtualRouterServiceProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VirtualNode | Variants::VirtualRouter | Unknown

    define_variant_factories(
      {virtual_node, VirtualNode, AWS::AppMesh::VirtualNodeServiceProvider},
      {virtual_router, VirtualRouter, AWS::AppMesh::VirtualRouterServiceProvider},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "virtualNode"   then Variants::VirtualNode.new(pull)
                 when "virtualRouter" then Variants::VirtualRouter.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VirtualServiceProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VirtualServiceProvider",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::VirtualNode   then "virtualNode"
              in Variants::VirtualRouter then "virtualRouter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMesh::VirtualServiceProvider::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AppMesh::VirtualServiceProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMesh::VirtualServiceProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMesh::VirtualServiceProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMesh::VirtualServiceProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents a virtual service returned by a list
  # operation.
  class VirtualServiceRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service mesh that the virtual service resides in.
    member mesh_name : ::String, "meshName", required: true

    # **Required.**
    # The name of the virtual service.
    member virtual_service_name : ::String, "virtualServiceName", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the service mesh owner. If
    # the account ID is not your own, then it's the ID of the account that
    # shared the mesh with your account. For more information about mesh
    # sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member mesh_owner : ::String, "meshOwner", required: true

    # **Required.**
    # The Amazon Web Services IAM account ID of the resource owner. If the
    # account ID is not your own, then it's the ID of the mesh owner or of
    # another account that the mesh is shared with. For more information
    # about mesh sharing, see [Working with shared
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/sharing.html).
    member resource_owner : ::String, "resourceOwner", required: true

    # **Required.**
    # The full Amazon Resource Name (ARN) for the virtual service.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the resource. Resources are created at version 1, and
    # this version is incremented each time that they're updated.
    member version : ::Int64, "version", required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix epoch timestamp in seconds for when the resource was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents the specification of a virtual service.
  class VirtualServiceSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The App Mesh object that is acting as the provider for a virtual
    # service. You can specify a single virtual node or virtual router.
    member provider : AWS::AppMesh::VirtualServiceProvider::Type, "provider", converter: AWS::AppMesh::VirtualServiceProvider

    define_shape_methods
  end

  # An object that represents the status of a virtual service.
  class VirtualServiceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the virtual service.
    member status : (AWS::AppMesh::VirtualServiceStatusCode | ::String), "status", converter: AWS::AppMesh::Converters::VirtualServiceStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppMesh::VirtualServiceStatusCode, VirtualServiceStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # An object that represents a target and its relative weight. Traffic is
  # distributed across targets according to their relative weight. For
  # example, a weighted target with a relative weight of 50 receives five
  # times as much traffic as one with a relative weight of 10. The total
  # weight for all targets combined must be less than or equal to 100.
  class WeightedTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The virtual node to associate with the weighted target.
    member virtual_node : ::String, "virtualNode", required: true

    # **Required.**
    # The relative weight of the weighted target.
    member weight : ::Int32, "weight", default: 0, required: true

    # The targeted port of the weighted object.
    member port : ::Int32, "port"

    define_shape_methods
  end
end
