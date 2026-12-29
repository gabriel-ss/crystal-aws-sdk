require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudExtensions
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A human-readable description of why the request was denied.
    member message : ::String, "message"

    define_shape_methods
  end

  # The caller does not have permission to perform the operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The level of filesystem access.
  ::AWS::Core.define_aws_enum(::AWS::CloudExtensions::AccessModeType, AccessModeType,
    {ReadOnly, "READ_ONLY", "The extension can read but not modify files."},
    {ReadWrite, "READ_WRITE", "The extension can both read and write files."},
  )

  # Specification for an array-typed setting. The element type is described
  # in the itemDefinition.
  class ArraySetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The definition for each element in the array.
    member item_definition : AWS::CloudExtensions::SettingDefinition::Type, "itemDefinition", converter: AWS::CloudExtensions::SettingDefinition, required: true

    # The fewest items the array may hold.
    member min_length : ::Int32, "minLength"

    # The most items the array may hold, between 1 and 100. Must be at least
    # minLength.
    member max_length : ::Int32, "maxLength"

    define_shape_methods
  end

  # Controls how clients identify themselves when interacting with an
  # extension.
  module Authentication
    module Readers
      define_variant_readers(
        {as_none, Variants::None, ::Bool},
        {as_runtime_credentials, Variants::RuntimeCredentials, AWS::CloudExtensions::RuntimeCredentials},
        {as_extension_key, Variants::ExtensionKey, AWS::CloudExtensions::ExtensionKey},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Whether clients may interact with the extension interface without
      # authenticating.
      class None
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_none, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Clients sign requests with SigV4 using the AWS credentials the Cloud
      # Extensions Runtime gets from its environment.
      class RuntimeCredentials
        getter value : AWS::CloudExtensions::RuntimeCredentials

        def initialize(@value : AWS::CloudExtensions::RuntimeCredentials)
        end

        include Readers
        override_variant_reader(as_runtime_credentials, AWS::CloudExtensions::RuntimeCredentials)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::RuntimeCredentials.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Clients sign requests with SigV4 using a key the service issues.
      class ExtensionKey
        getter value : AWS::CloudExtensions::ExtensionKey

        def initialize(@value : AWS::CloudExtensions::ExtensionKey)
        end

        include Readers
        override_variant_reader(as_extension_key, AWS::CloudExtensions::ExtensionKey)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::ExtensionKey.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::None | Variants::RuntimeCredentials | Variants::ExtensionKey | Unknown

    define_variant_factories(
      {none, None, ::Bool},
      {runtime_credentials, RuntimeCredentials, AWS::CloudExtensions::RuntimeCredentials},
      {extension_key, ExtensionKey, AWS::CloudExtensions::ExtensionKey},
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
                 when "none"               then Variants::None.new(pull)
                 when "runtimeCredentials" then Variants::RuntimeCredentials.new(pull)
                 when "extensionKey"       then Variants::ExtensionKey.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Authentication",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Authentication",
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
              in Variants::None               then "none"
              in Variants::RuntimeCredentials then "runtimeCredentials"
              in Variants::ExtensionKey       then "extensionKey"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::Authentication::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::Authentication.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::Authentication.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::Authentication.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::Authentication.to_json(__v, json) } }
        end
      end
    end
  end

  # Requests permission to call AWS service APIs.
  class AwsServiceCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A map of AWS service names to the list of API operations the extension
    # is allowed to invoke.
    member services : ::Hash(::String, ::Array(::String)), "services", required: true

    define_shape_methods
  end

  # Specification for a boolean-typed setting.
  class BooleanSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value used when the deployer does not provide one.
    member default : ::Bool, "default"

    define_shape_methods
  end

  # Declares a host capability that an extension requires. Capabilities must
  # be explicitly approved by the deployer before the extension can use
  # them.
  class Capability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this capability within the extension's
    # configuration.
    member id : ::String, "id", required: true

    # **Required.**
    # A description of why the extension needs this capability and how it
    # will be used.
    member purpose : ::String, "purpose", required: true

    # **Required.**
    # The type-specific details of the requested capability.
    member definition : AWS::CloudExtensions::CapabilityDefinition::Type, "definition", converter: AWS::CloudExtensions::CapabilityDefinition, required: true

    # Whether this capability is mandatory for the extension to function.
    # Defaults to false.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # The definition for a requested capability. Exactly one member must be set,
  # indicating the capability type.
  module CapabilityDefinition
    module Readers
      define_variant_readers(
        {as_filesystem, Variants::Filesystem, AWS::CloudExtensions::FileSystemCapability},
        {as_aws, Variants::Aws, AWS::CloudExtensions::AwsServiceCapability},
        {as_exec, Variants::Exec, AWS::CloudExtensions::ExecCapability},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Access to the host filesystem.
      class Filesystem
        getter value : AWS::CloudExtensions::FileSystemCapability

        def initialize(@value : AWS::CloudExtensions::FileSystemCapability)
        end

        include Readers
        override_variant_reader(as_filesystem, AWS::CloudExtensions::FileSystemCapability)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::FileSystemCapability.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Permission to call AWS service APIs.
      class Aws
        getter value : AWS::CloudExtensions::AwsServiceCapability

        def initialize(@value : AWS::CloudExtensions::AwsServiceCapability)
        end

        include Readers
        override_variant_reader(as_aws, AWS::CloudExtensions::AwsServiceCapability)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::AwsServiceCapability.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Permission to execute a host command.
      class Exec
        getter value : AWS::CloudExtensions::ExecCapability

        def initialize(@value : AWS::CloudExtensions::ExecCapability)
        end

        include Readers
        override_variant_reader(as_exec, AWS::CloudExtensions::ExecCapability)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::ExecCapability.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Filesystem | Variants::Aws | Variants::Exec | Unknown

    define_variant_factories(
      {filesystem, Filesystem, AWS::CloudExtensions::FileSystemCapability},
      {aws, Aws, AWS::CloudExtensions::AwsServiceCapability},
      {exec, Exec, AWS::CloudExtensions::ExecCapability},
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
                 when "filesystem" then Variants::Filesystem.new(pull)
                 when "aws"        then Variants::Aws.new(pull)
                 when "exec"       then Variants::Exec.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CapabilityDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CapabilityDefinition",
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
              in Variants::Filesystem then "filesystem"
              in Variants::Aws        then "aws"
              in Variants::Exec       then "exec"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::CapabilityDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::CapabilityDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::CapabilityDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::CapabilityDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::CapabilityDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # What a request conflicts with. Exactly one member is set.
  module Conflict
    module Readers
      define_variant_readers(
        {as_duplicate_value, Variants::DuplicateValue, AWS::CloudExtensions::DuplicateValueConflict},
        {as_resource_state, Variants::ResourceState, AWS::CloudExtensions::ResourceStateConflict},
        {as_dependency_state, Variants::DependencyState, AWS::CloudExtensions::DependencyStateConflict},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Another resource already has the value the request gives a field that
      # must be unique, such as a profile's name.
      class DuplicateValue
        getter value : AWS::CloudExtensions::DuplicateValueConflict

        def initialize(@value : AWS::CloudExtensions::DuplicateValueConflict)
        end

        include Readers
        override_variant_reader(as_duplicate_value, AWS::CloudExtensions::DuplicateValueConflict)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::DuplicateValueConflict.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The target resource's state doesn't allow the request.
      class ResourceState
        getter value : AWS::CloudExtensions::ResourceStateConflict

        def initialize(@value : AWS::CloudExtensions::ResourceStateConflict)
        end

        include Readers
        override_variant_reader(as_resource_state, AWS::CloudExtensions::ResourceStateConflict)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::ResourceStateConflict.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A resource the request depends on is in a state that doesn't allow the
      # request, such as a draft revised after the caller read its
      # draftRevision.
      class DependencyState
        getter value : AWS::CloudExtensions::DependencyStateConflict

        def initialize(@value : AWS::CloudExtensions::DependencyStateConflict)
        end

        include Readers
        override_variant_reader(as_dependency_state, AWS::CloudExtensions::DependencyStateConflict)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::DependencyStateConflict.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DuplicateValue | Variants::ResourceState | Variants::DependencyState | Unknown

    define_variant_factories(
      {duplicate_value, DuplicateValue, AWS::CloudExtensions::DuplicateValueConflict},
      {resource_state, ResourceState, AWS::CloudExtensions::ResourceStateConflict},
      {dependency_state, DependencyState, AWS::CloudExtensions::DependencyStateConflict},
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
                 when "duplicateValue"  then Variants::DuplicateValue.new(pull)
                 when "resourceState"   then Variants::ResourceState.new(pull)
                 when "dependencyState" then Variants::DependencyState.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Conflict",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Conflict",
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
              in Variants::DuplicateValue  then "duplicateValue"
              in Variants::ResourceState   then "resourceState"
              in Variants::DependencyState then "dependencyState"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::Conflict::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::Conflict.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::Conflict.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::Conflict.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::Conflict.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short summary that is the same for every ConflictException. Read
    # conflict for the details.
    member message : ::String, "message"

    # The details of the conflict.
    member conflict : AWS::CloudExtensions::Conflict::Type, "conflict", converter: AWS::CloudExtensions::Conflict

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Controls the visibility of files created by an extension.
  ::AWS::Core.define_aws_enum(::AWS::CloudExtensions::CreateModeType, CreateModeType,
    {Private, "PRIVATE", "Created files are only visible to the user in effect when the file is\ncreated."},
    {Public, "PUBLIC", "Created files are visible to any user on the host system."},
  )

  # The profile, extension, and configuration for the new entry.
  class CreateProfileEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (id or name) of the profile to bind the extension to.
    member profile_identifier : ::String, "profileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "profileIdentifier"}

    member client_token : ::String, "clientToken"

    # **Required.**
    # The id of the extension to bind, such as aws:secretsmanager.
    member extension_identifier : ::String, "extensionIdentifier", required: true

    # The entry's name, unique within the profile. Defaults to the name in
    # the extension's id.
    member name : ::String, "name"

    # A description of the entry's purpose.
    member description : ::String, "description"

    # Per-interface options, keyed by the id of an interface the extension
    # declares.
    member interfaces : ::Hash(::String, AWS::CloudExtensions::InterfaceOptions::Type), "interfaces", converter: AWS::CloudExtensions::InterfaceOptions::JSONHashValueConverter

    # The IAM role an extension assumes when calling AWS services. The role
    # must be assumable by the Cloud Extensions Runtime's principal.
    member execution_role : ::String, "executionRole"

    # Controls which extension version this entry tracks and how it adopts
    # new releases.
    member version_policy : AWS::CloudExtensions::VersionPolicy, "versionPolicy"

    # The setting values to use for this extension, as free-form JSON. Keys
    # are the extension's setting ids and the values are validated against
    # the extension's settings definitions. A setting that is omitted or
    # null takes its default, if it has one. A null inside an array is
    # rejected.
    member settings : ::AWS::Document, "settings"

    # A list of capability paths to approve. Each path must correspond to a
    # capability instance declared by the extension.
    member approve : ::Array(::String), "approve"

    # Tags to assign to the profile entry.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_identifier="
      @profile_identifier.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", extension_identifier="
      @extension_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", interfaces="
      io << "[REDACTED]"
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", version_policy="
      @version_policy.inspect(io)
      io << ", settings="
      io << "[REDACTED]"
      io << ", approve="
      @approve.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # A profile entry binds an extension to a profile, defining which version
  # to track and how the extension is configured for that deployment
  # context. Each profile can have one entry per extension.
  class CreateProfileEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile entry.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile entry, unique within the profile. Defaults to
    # the name in the extension's id.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile entry.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The id of the profile this entry belongs to.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # The name of the profile this entry belongs to.
    member profile_name : ::String, "profileName", required: true

    # **Required.**
    # The id of the extension this entry references, such as
    # aws:secretsmanager.
    member extension_id : ::String, "extensionId", required: true

    # **Required.**
    # The display name of the extension this entry references.
    member extension_display_name : ::String, "extensionDisplayName", required: true

    # **Required.**
    # When the profile entry was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile entry was last updated. Equal to createdAt until the
    # first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Controls which extension version this entry tracks and how it adopts
    # new releases.
    member version_policy : AWS::CloudExtensions::VersionPolicy, "versionPolicy"

    # The extension version the entry's version policy selects, which the
    # Cloud Extensions Runtime runs.
    member resolved_version : ::String, "resolvedVersion"

    # The extension's latest released version, whether or not the entry's
    # version policy selects it.
    member latest_version : ::String, "latestVersion"

    # The IAM role an extension assumes when calling AWS services. The role
    # must be assumable by the Cloud Extensions Runtime's principal.
    member execution_role : ::String, "executionRole"

    # A description of the entry's purpose.
    member description : ::String, "description"

    # The setting values to use for this extension, including any applied
    # default values. The settings will be validated against the extension's
    # settings' definitions.
    member effective_settings : ::AWS::Document, "effectiveSettings"

    # A map of capability paths to their approved specifications.
    # Capabilities must be explicitly approved before the extension can use
    # them.
    member approved_capabilities : ::Hash(::String, AWS::CloudExtensions::CapabilityDefinition::Type), "approvedCapabilities", converter: AWS::CloudExtensions::CapabilityDefinition::JSONHashValueConverter

    # The profile's extension defaults. An option set in an entry's
    # interfaces overrides the same option in the inherited
    # interfaceDefaults.
    member inherited : AWS::CloudExtensions::ExtensionDefaults, "inherited"

    # Per-interface options for this entry, keyed by the id of an interface
    # the extension declares.
    member interfaces : ::Hash(::String, AWS::CloudExtensions::InterfaceOptions::Type), "interfaces", converter: AWS::CloudExtensions::InterfaceOptions::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", profile_id="
      @profile_id.inspect(io)
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", extension_id="
      @extension_id.inspect(io)
      io << ", extension_display_name="
      @extension_display_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version_policy="
      @version_policy.inspect(io)
      io << ", resolved_version="
      @resolved_version.inspect(io)
      io << ", latest_version="
      @latest_version.inspect(io)
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", effective_settings="
      io << "[REDACTED]"
      io << ", approved_capabilities="
      @approved_capabilities.inspect(io)
      io << ", inherited="
      io << "[REDACTED]"
      io << ", interfaces="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The properties for the new profile.
  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the profile. Must be unique within the account.
    member name : ::String, "name", required: true

    # A human-readable description of the profile's purpose or target
    # environment.
    member description : ::String, "description"

    # Default values used by the extensions in this profile. These can be
    # overridden at the profile entry level.
    member extension_defaults : AWS::CloudExtensions::ExtensionDefaults, "extensionDefaults"

    # Tags to assign to the profile.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", extension_defaults="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # A profile represents a deployment target — the configuration context
  # in which extensions run. Profiles own profile entries that bind specific
  # extensions to the profile's execution environment.
  class CreateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The number of entries in this profile.
    member entry_count : ::Int32, "entryCount", required: true

    # **Required.**
    # When the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile was last updated. Equal to createdAt until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A human-readable description of this profile's purpose or target
    # environment.
    member description : ::String, "description"

    # Default values used by the extensions in this profile. These can be
    # overridden at the profile entry level.
    member extension_defaults : AWS::CloudExtensions::ExtensionDefaults, "extensionDefaults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", entry_count="
      @entry_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", extension_defaults="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies the profile entry to delete.
  class DeleteProfileEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the profile entry.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # **Required.**
    # The identifier of the owning profile.
    member profile_identifier : ::String, "profileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "profileIdentifier"}

    define_shape_methods
  end

  # Identifies the profile to delete.
  class DeleteProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (id or name) of the profile to delete.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  # A resource the request depends on is in a state that doesn't allow the
  # request.
  class DependencyStateConflict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dependency causing the conflict.
    member dependency : ::String, "dependency"

    # An identifier for the conflicting dependency.
    member identifier : ::String, "identifier"

    # The state of the dependency that conflicts with the request.
    member state : ::String, "state"

    # The problem caused by the dependency's state.
    member problem : ::String, "problem"

    define_shape_methods
  end

  # A field that must be unique has a value another resource already uses.
  class DuplicateValueConflict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field causing a conflict.
    member field : ::String, "field", required: true

    # **Required.**
    # The value of the conflicting field.
    member value : ::String, "value", required: true

    # The identifier of the conflicting item.
    member conflicts_with : ::String, "conflictsWith"

    define_shape_methods
  end

  # Requests permission to execute a host command.
  class ExecCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The command to execute.
    member command : ::String, "command", required: true

    # Arguments passed to the command.
    member args : ::Array(::String), "args"

    # Maximum time in seconds the command is allowed to run before being
    # terminated.
    member timeout_in_seconds : ::Int32, "timeoutInSeconds"

    define_shape_methods
  end

  # The configuration schema declared by an extension, defining settings the
  # deployer can customize and capabilities the extension requires from the
  # host environment.
  class ExtensionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configurable settings exposed by this extension.
    member settings : ::Array(AWS::CloudExtensions::Setting), "settings"

    # The host capabilities this extension requires to function (filesystem
    # access, AWS service calls, exec permissions).
    member capabilities : ::Array(AWS::CloudExtensions::Capability), "capabilities"

    # The interfaces this extension serves to clients.
    member interfaces : ::Array(AWS::CloudExtensions::Interface), "interfaces"

    define_shape_methods
  end

  # Default runtime settings for the profile entries in this profile.
  class ExtensionDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IAM role an extension should assume when calling AWS services.
    # This role must be assumable by the Cloud Extensions Runtime's
    # principal. On update, an empty string removes the default role.
    member execution_role : ::String, "executionRole"

    # Default options for the interfaces of the extensions in this profile,
    # by interface type.
    member interface_defaults : AWS::CloudExtensions::InterfaceDefaults, "interfaceDefaults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_role="
      @execution_role.inspect(io)
      io << ", interface_defaults="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A SigV4 key clients use to interact with an extension interface.
  class ExtensionKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The service-generated SigV4 access key id. Set by the service; a value
    # supplied in a request is ignored.
    member access_key_id : ::String, "accessKeyId"

    # The SigV4 secret key, supplied inline or by reference to a Secrets
    # Manager secret. If omitted, the service generates a literal; an update
    # that supplies no secret key rotates it.
    member secret_key : AWS::CloudExtensions::SecretKey::Type, "secretKey", converter: AWS::CloudExtensions::SecretKey

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      @access_key_id.inspect(io)
      io << ", secret_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary view of a released extension, returned in list operations.
  class ExtensionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The extension's id, in the form namespace:name, such as
    # aws:secretsmanager.
    member id : ::String, "id", required: true

    # **Required.**
    # The extension's display name.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the extension.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The semantic version of this release.
    member version : ::String, "version", required: true

    # **Required.**
    # The timestamp when this version was released.
    member released_at : ::Time, "releasedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A short summary of what the extension does, suitable for a catalog
    # listing.
    member overview : ::String, "overview"

    # A link to external documentation for this extension.
    member documentation_link : ::String, "documentationLink"

    # Author-provided notes describing what changed in this release.
    member release_notes : ::String, "releaseNotes"

    define_shape_methods
  end

  # A field whose value failed a constraint.
  class FieldConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the field that failed validation, with nested members
    # joined by dots, such as `versionPolicy.versionSelector`.
    member field : ::String, "field"

    # The value the constraint evaluated: the field's value, or its length
    # when the constraint is len.
    member value : ::String, "value"

    # The reason why the field's value is invalid.
    member constraint : ::String, "constraint"

    # Where each of the constraint's values came from, when any was read
    # from another field. Each entry is the path of that field, or a {label}
    # such as {account.maxExtensionSize} for a value the caller doesn't set.
    member constraint_values_from : ::Array(::String), "constraintValuesFrom"

    define_shape_methods
  end

  # Requests access to the host filesystem. The extension can read from or
  # write to specified paths.
  class FileSystemCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The level of filesystem access requested.
    member access_mode : (AWS::CloudExtensions::AccessModeType | ::String), "accessMode", converter: AWS::CloudExtensions::Converters::AccessModeType, required: true

    # A base directory path. If provided, grants access to this directory
    # and its contents.
    member directory : ::String, "directory"

    # Specific file paths to grant access to. Use when access to individual
    # files is needed rather than an entire directory.
    member paths : ::Array(::String), "paths"

    # Controls the visibility of files created by the extension. Required
    # when accessMode is READ_WRITE.
    member create_mode : (AWS::CloudExtensions::CreateModeType | ::String), "createMode", converter: AWS::CloudExtensions::Converters::CreateModeType

    define_shape_methods
  end

  # Specification for a floating-point-typed setting.
  class FloatSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value used when the deployer does not provide one.
    member default : ::Float64, "default", converter: AWS::JSON::Float64Converter

    # The smallest allowed value, inclusive.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The largest allowed value, inclusive. Must be at least min.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Named format constraints for string settings.
  ::AWS::Core.define_aws_enum(::AWS::CloudExtensions::FormatType, FormatType,
    {Arn, "arn", "The value must be a valid Amazon Resource Name."},
    {Filepath, "filepath", "The value must be a valid file path."},
  )

  # Identifies the extension and optionally a specific version to retrieve.
  class GetExtensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the extension, such as aws:secretsmanager.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # The version to retrieve. Omit it to retrieve the latest release.
    member extension_version : ::String, "extensionVersion", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  # A released, immutable extension package. Represents a versioned unit of
  # compute that can be deployed to profiles via profile entries. Each
  # extension version is a published snapshot of an extension draft.
  class GetExtensionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The extension's id, in the form namespace:name, such as
    # aws:secretsmanager.
    member id : ::String, "id", required: true

    # **Required.**
    # The extension's display name.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the extension.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The semantic version of this release.
    member version : ::String, "version", required: true

    # **Required.**
    # The timestamp when this version was released.
    member released_at : ::Time, "releasedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A short summary of what the extension does, suitable for a catalog
    # listing.
    member overview : ::String, "overview"

    # A link to external documentation for this extension.
    member documentation_link : ::String, "documentationLink"

    # Author-provided notes describing what changed in this release.
    member release_notes : ::String, "releaseNotes"

    # A full description of the extension's purpose and functionality.
    member description : ::String, "description"

    # The settings, capabilities and interfaces declared by this extension
    # version.
    member configuration : AWS::CloudExtensions::ExtensionConfiguration, "configuration"

    define_shape_methods
  end

  # Identifies the profile entry to retrieve.
  class GetProfileEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (id or name) of the profile entry.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # **Required.**
    # The identifier of the owning profile.
    member profile_identifier : ::String, "profileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "profileIdentifier"}

    define_shape_methods
  end

  # A profile entry binds an extension to a profile, defining which version
  # to track and how the extension is configured for that deployment
  # context. Each profile can have one entry per extension.
  class GetProfileEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile entry.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile entry, unique within the profile. Defaults to
    # the name in the extension's id.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile entry.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The id of the profile this entry belongs to.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # The name of the profile this entry belongs to.
    member profile_name : ::String, "profileName", required: true

    # **Required.**
    # The id of the extension this entry references, such as
    # aws:secretsmanager.
    member extension_id : ::String, "extensionId", required: true

    # **Required.**
    # The display name of the extension this entry references.
    member extension_display_name : ::String, "extensionDisplayName", required: true

    # **Required.**
    # When the profile entry was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile entry was last updated. Equal to createdAt until the
    # first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Controls which extension version this entry tracks and how it adopts
    # new releases.
    member version_policy : AWS::CloudExtensions::VersionPolicy, "versionPolicy"

    # The extension version the entry's version policy selects, which the
    # Cloud Extensions Runtime runs.
    member resolved_version : ::String, "resolvedVersion"

    # The extension's latest released version, whether or not the entry's
    # version policy selects it.
    member latest_version : ::String, "latestVersion"

    # The IAM role an extension assumes when calling AWS services. The role
    # must be assumable by the Cloud Extensions Runtime's principal.
    member execution_role : ::String, "executionRole"

    # A description of the entry's purpose.
    member description : ::String, "description"

    # The setting values to use for this extension, including any applied
    # default values. The settings will be validated against the extension's
    # settings' definitions.
    member effective_settings : ::AWS::Document, "effectiveSettings"

    # A map of capability paths to their approved specifications.
    # Capabilities must be explicitly approved before the extension can use
    # them.
    member approved_capabilities : ::Hash(::String, AWS::CloudExtensions::CapabilityDefinition::Type), "approvedCapabilities", converter: AWS::CloudExtensions::CapabilityDefinition::JSONHashValueConverter

    # The profile's extension defaults. An option set in an entry's
    # interfaces overrides the same option in the inherited
    # interfaceDefaults.
    member inherited : AWS::CloudExtensions::ExtensionDefaults, "inherited"

    # Per-interface options for this entry, keyed by the id of an interface
    # the extension declares.
    member interfaces : ::Hash(::String, AWS::CloudExtensions::InterfaceOptions::Type), "interfaces", converter: AWS::CloudExtensions::InterfaceOptions::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", profile_id="
      @profile_id.inspect(io)
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", extension_id="
      @extension_id.inspect(io)
      io << ", extension_display_name="
      @extension_display_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version_policy="
      @version_policy.inspect(io)
      io << ", resolved_version="
      @resolved_version.inspect(io)
      io << ", latest_version="
      @latest_version.inspect(io)
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", effective_settings="
      io << "[REDACTED]"
      io << ", approved_capabilities="
      @approved_capabilities.inspect(io)
      io << ", inherited="
      io << "[REDACTED]"
      io << ", interfaces="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies the profile to retrieve.
  class GetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (id or name) of the profile.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  # A profile represents a deployment target — the configuration context
  # in which extensions run. Profiles own profile entries that bind specific
  # extensions to the profile's execution environment.
  class GetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The number of entries in this profile.
    member entry_count : ::Int32, "entryCount", required: true

    # **Required.**
    # When the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile was last updated. Equal to createdAt until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A human-readable description of this profile's purpose or target
    # environment.
    member description : ::String, "description"

    # Default values used by the extensions in this profile. These can be
    # overridden at the profile entry level.
    member extension_defaults : AWS::CloudExtensions::ExtensionDefaults, "extensionDefaults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", entry_count="
      @entry_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", extension_defaults="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specification for a group-typed setting. A group is a nested
  # configuration block containing its own settings and optional
  # capabilities, enabling hierarchical configuration.
  class GroupSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The settings within this group.
    member settings : ::Array(AWS::CloudExtensions::Setting), "settings", required: true

    # Optional capabilities scoped to this group.
    member capabilities : ::Array(AWS::CloudExtensions::Capability), "capabilities"

    define_shape_methods
  end

  # Default options for the HTTP interfaces of the extensions in this
  # profile.
  class HttpInterfaceDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default authentication for clients calling an HTTP interface.
    # Applies unless the profile entry sets authentication in that
    # interface's options.
    member authentication : AWS::CloudExtensions::Authentication::Type, "authentication", converter: AWS::CloudExtensions::Authentication

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for an HTTP interface of an extension.
  class HttpInterfaceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How clients authenticate when calling this interface. Overrides the
    # authentication in the profile's interfaceDefaults.
    member authentication : AWS::CloudExtensions::Authentication::Type, "authentication", converter: AWS::CloudExtensions::Authentication

    # The path prefix under which this interface is served. Set by the
    # service; a request that sets it is rejected.
    member base_path : ::String, "basePath"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication="
      io << "[REDACTED]"
      io << ", base_path="
      @base_path.inspect(io)
      io << ">"
    end
  end

  # Specification for an integer-typed setting.
  class IntegerSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value used when the deployer does not provide one.
    member default : ::Int64, "default"

    # The smallest allowed value, inclusive.
    member min : ::Int64, "min"

    # The largest allowed value, inclusive. Must be at least min.
    member max : ::Int64, "max"

    define_shape_methods
  end

  # Declares an HTTP interface that an extension serves to clients.
  class Interface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this interface within the extension's
    # configuration.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Default interface options, with one member per interface type. Each
  # member applies to every interface of that type unless the profile entry
  # sets the same option in that interface's options.
  class InterfaceDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Default options for HTTP interfaces.
    member http : AWS::CloudExtensions::HttpInterfaceDefaults, "http"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " http="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for one interface of an extension. Exactly one member must be set.
  module InterfaceOptions
    module Readers
      define_variant_readers(
        {as_http, Variants::Http, AWS::CloudExtensions::HttpInterfaceOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Options for an HTTP interface.
      class Http
        getter value : AWS::CloudExtensions::HttpInterfaceOptions

        def initialize(@value : AWS::CloudExtensions::HttpInterfaceOptions)
        end

        include Readers
        override_variant_reader(as_http, AWS::CloudExtensions::HttpInterfaceOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::HttpInterfaceOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Http | Unknown

    define_variant_factories(
      {http, Http, AWS::CloudExtensions::HttpInterfaceOptions},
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
                 when "http" then Variants::Http.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InterfaceOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InterfaceOptions",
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
              in Variants::Http then "http"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::InterfaceOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::InterfaceOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::InterfaceOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::InterfaceOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::InterfaceOptions.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A short summary that is the same for every InternalServerException.
    member message : ::String, "message"

    # When present, the number of seconds to wait before retrying, from the
    # Retry-After header.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The service couldn't process the request because of an internal error.
  # Retry with capped exponential backoff and jitter.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # The extension whose versions to list, with an optional filter and
  # pagination parameters.
  class ListExtensionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the extension whose versions to list.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # Optional selector that limits the results to matching versions, such
    # as `1.x.x`.
    member version_selector : ::String, "versionSelector", ignore_serialize: true, http: {location: :query, wire: "versionSelector"}

    # The maximum number of versions to return in one page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to retrieve the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # A page of extension versions.
  class ListExtensionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The versions in this page of results, newest first.
    member items : ::Array(AWS::CloudExtensions::ExtensionSummary), "items", required: true

    # A token to retrieve the next page of results. Absent when there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Pagination parameters.
  class ListExtensionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of extensions to return in one page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to retrieve the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # A page of extensions.
  class ListExtensionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The latest version of each extension in this page of results.
    member items : ::Array(AWS::CloudExtensions::ExtensionSummary), "items", required: true

    # A token to retrieve the next page of results. Absent when there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The profile whose entries to list, with pagination parameters.
  class ListProfileEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the profile whose entries to list.
    member profile_identifier : ::String, "profileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "profileIdentifier"}

    # The maximum number of profile entries to return in one page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to retrieve the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # A page of profile entries.
  class ListProfileEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The profile entries in this page of results.
    member items : ::Array(AWS::CloudExtensions::ProfileEntrySummary), "items", required: true

    # A token to retrieve the next page of results. Absent when there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Optional filters and pagination parameters.
  class ListProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional filter to match profiles by name.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The maximum number of profiles to return in one page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to retrieve the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # A page of profiles.
  class ListProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The profiles in this page of results.
    member items : ::Array(AWS::CloudExtensions::ProfileSummary), "items", required: true

    # A token to retrieve the next page of results. Absent when there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the profile or profile entry whose tags to list.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource's tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A summary view of a profile entry.
  class ProfileEntrySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile entry.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile entry, unique within the profile. Defaults to
    # the name in the extension's id.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile entry.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The id of the profile this entry belongs to.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # The name of the profile this entry belongs to.
    member profile_name : ::String, "profileName", required: true

    # **Required.**
    # The id of the extension this entry references, such as
    # aws:secretsmanager.
    member extension_id : ::String, "extensionId", required: true

    # **Required.**
    # The display name of the extension this entry references.
    member extension_display_name : ::String, "extensionDisplayName", required: true

    # **Required.**
    # When the profile entry was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile entry was last updated. Equal to createdAt until the
    # first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Controls which extension version this entry tracks and how it adopts
    # new releases.
    member version_policy : AWS::CloudExtensions::VersionPolicy, "versionPolicy"

    # The extension version the entry's version policy selects, which the
    # Cloud Extensions Runtime runs.
    member resolved_version : ::String, "resolvedVersion"

    # The extension's latest released version, whether or not the entry's
    # version policy selects it.
    member latest_version : ::String, "latestVersion"

    define_shape_methods
  end

  # A summary view of a profile, returned in list operations.
  class ProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The number of entries in this profile.
    member entry_count : ::Int32, "entryCount", required: true

    # **Required.**
    # When the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile was last updated. Equal to createdAt until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short summary that is the same for every ResourceNotFoundException.
    # Read resourceType and identifier for the details.
    member message : ::String, "message"

    # The type of resource that was not found.
    member resource_type : ::String, "resourceType"

    # The identifier that was used in the lookup.
    member identifier : ::String, "identifier"

    define_shape_methods
  end

  # The specified resource does not exist or the caller does not have
  # permission to access it.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The target resource's state doesn't allow the request.
  class ResourceStateConflict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the resource that conflicts with the request.
    member state : ::String, "state"

    # The problem caused by the resource's state.
    member problem : ::String, "problem"

    define_shape_methods
  end

  # Verifies clients against the Cloud Extensions Runtime's own AWS
  # credentials. Works only when the credential source returns the same
  # credentials to every process that reads it, such as an instance profile,
  # an ECS task role, a Lambda function's environment, or static keys in a
  # shared credentials file. Credentials minted separately for each reader,
  # such as from an assumed-role, IAM Identity Center, or web identity
  # profile, can't be verified.
  class RuntimeCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A SigV4 secret key, supplied inline or by reference to a Secrets Manager
  # secret. Exactly one member must be set.
  module SecretKey
    module Readers
      define_variant_readers(
        {as_literal, Variants::Literal, ::String},
        {as_reference, Variants::Reference_, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The secret key value supplied inline. Returned unmasked only in the
      # create or update response that sets or rotates it; masked everywhere
      # else.
      class Literal
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_literal, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ARN of a Secrets Manager secret holding the secret key.
      class Reference_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_reference, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Literal | Variants::Reference_ | Unknown

    define_variant_factories(
      {literal, Literal, ::String},
      {reference, Reference_, ::String},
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
                 when "literal"   then Variants::Literal.new(pull)
                 when "reference" then Variants::Reference_.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SecretKey",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SecretKey",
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
              in Variants::Literal    then "literal"
              in Variants::Reference_ then "reference"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::SecretKey::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::SecretKey.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::SecretKey.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::SecretKey.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::SecretKey.to_json(__v, json) } }
        end
      end
    end
  end

  # A problem with the request that a single field constraint doesn't
  # describe.
  class SemanticError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An uppercase code naming the problem, such as `UNKNOWN_CAPABILITY` or
    # `REQUIRES_EXACTLY_ONE_MEMBER`.
    member problem : ::String, "problem", required: true

    # The field or item the problem applies to, such as `approve` or
    # `nextToken`.
    member item : ::String, "item"

    # The value that caused the problem, when there is one.
    member value : ::String, "value"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short summary that is the same for every
    # ServiceQuotaExceededException. Read resourceType and resourceId for
    # the details.
    member message : ::String, "message"

    # The type of resource whose quota would be exceeded, such as the
    # account that holds a set of profiles.
    member resource_type : ::String, "resourceType"

    # The identifier of the resource whose quota would be exceeded.
    member resource_id : ::String, "resourceId"

    # The service code for quota lookup.
    member service_code : ::String, "serviceCode"

    # The quota code that would be exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would exceed a service quota for the account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Defines a configurable setting that an extension exposes to deployers.
  # Settings are part of an extension's declared configuration schema.
  class Setting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this setting within the extension's
    # configuration.
    member id : ::String, "id", required: true

    # **Required.**
    # A short, human-readable label for this setting, suitable for display
    # in a UI.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # A description of what this setting controls and how it affects the
    # extension's behavior.
    member description : ::String, "description", required: true

    # **Required.**
    # The type and constraints for this setting's value.
    member definition : AWS::CloudExtensions::SettingDefinition::Type, "definition", converter: AWS::CloudExtensions::SettingDefinition, required: true

    # Whether the deployer must provide a value for this setting. Defaults
    # to false.
    member required : ::Bool, "required"

    # A conditional expression referencing another setting's id. When
    # specified, this setting is only active (visible and applicable) when
    # the referenced condition is met.
    member active_when : ::String, "activeWhen"

    define_shape_methods
  end

  # Defines the data type and validation constraints for a setting value.
  # Exactly one member must be set.
  module SettingDefinition
    module Readers
      define_variant_readers(
        {as_string, Variants::String_, AWS::CloudExtensions::StringSetting},
        {as_integer, Variants::Integer, AWS::CloudExtensions::IntegerSetting},
        {as_float, Variants::Float_, AWS::CloudExtensions::FloatSetting},
        {as_boolean, Variants::Boolean, AWS::CloudExtensions::BooleanSetting},
        {as_array, Variants::Array_, AWS::CloudExtensions::ArraySetting},
        {as_group, Variants::Group, AWS::CloudExtensions::GroupSetting},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The setting's value is a string.
      class String_
        getter value : AWS::CloudExtensions::StringSetting

        def initialize(@value : AWS::CloudExtensions::StringSetting)
        end

        include Readers
        override_variant_reader(as_string, AWS::CloudExtensions::StringSetting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::StringSetting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The setting's value is a whole number.
      class Integer
        getter value : AWS::CloudExtensions::IntegerSetting

        def initialize(@value : AWS::CloudExtensions::IntegerSetting)
        end

        include Readers
        override_variant_reader(as_integer, AWS::CloudExtensions::IntegerSetting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::IntegerSetting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The setting's value is a number that may have a fractional part.
      class Float_
        getter value : AWS::CloudExtensions::FloatSetting

        def initialize(@value : AWS::CloudExtensions::FloatSetting)
        end

        include Readers
        override_variant_reader(as_float, AWS::CloudExtensions::FloatSetting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::FloatSetting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The setting's value is true or false.
      class Boolean
        getter value : AWS::CloudExtensions::BooleanSetting

        def initialize(@value : AWS::CloudExtensions::BooleanSetting)
        end

        include Readers
        override_variant_reader(as_boolean, AWS::CloudExtensions::BooleanSetting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::BooleanSetting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The setting's value is a JSON array whose items share one definition.
      class Array_
        getter value : AWS::CloudExtensions::ArraySetting

        def initialize(@value : AWS::CloudExtensions::ArraySetting)
        end

        include Readers
        override_variant_reader(as_array, AWS::CloudExtensions::ArraySetting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::ArraySetting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The setting's value is a JSON object holding a nested set of settings.
      class Group
        getter value : AWS::CloudExtensions::GroupSetting

        def initialize(@value : AWS::CloudExtensions::GroupSetting)
        end

        include Readers
        override_variant_reader(as_group, AWS::CloudExtensions::GroupSetting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::GroupSetting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::String_ | Variants::Integer | Variants::Float_ | Variants::Boolean | Variants::Array_ | Variants::Group | Unknown

    define_variant_factories(
      {string, String_, AWS::CloudExtensions::StringSetting},
      {integer, Integer, AWS::CloudExtensions::IntegerSetting},
      {float, Float_, AWS::CloudExtensions::FloatSetting},
      {boolean, Boolean, AWS::CloudExtensions::BooleanSetting},
      {array, Array_, AWS::CloudExtensions::ArraySetting},
      {group, Group, AWS::CloudExtensions::GroupSetting},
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
                 when "string"  then Variants::String_.new(pull)
                 when "integer" then Variants::Integer.new(pull)
                 when "float"   then Variants::Float_.new(pull)
                 when "boolean" then Variants::Boolean.new(pull)
                 when "array"   then Variants::Array_.new(pull)
                 when "group"   then Variants::Group.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SettingDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SettingDefinition",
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
              in Variants::String_ then "string"
              in Variants::Integer then "integer"
              in Variants::Float_  then "float"
              in Variants::Boolean then "boolean"
              in Variants::Array_  then "array"
              in Variants::Group   then "group"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::SettingDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::SettingDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::SettingDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::SettingDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::SettingDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # Specification for a string-typed setting.
  class StringSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value used when the deployer does not provide one.
    member default : ::String, "default"

    # A named format constraint that implies additional validation (e.g.
    # 'arn' or 'filepath').
    member format : (AWS::CloudExtensions::FormatType | ::String), "format", converter: AWS::CloudExtensions::Converters::FormatType

    # A regular expression the value must match.
    member pattern : ::String, "pattern"

    # An explicit list of allowed values. The deployer must choose from this
    # set.
    member enum_ : ::Array(::String), "enum"

    # The shortest length the value may have.
    member min_length : ::Int32, "minLength"

    # The longest length the value may have. Must be greater than 0 and at
    # least minLength.
    member max_length : ::Int32, "maxLength"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the profile or profile entry to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add or replace.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable description of the error.
    member message : ::String, "message"

    # When present, the number of seconds to wait before retrying, from the
    # Retry-After header.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request rate exceeded a limit. Retry with capped exponential backoff
  # and jitter.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the profile or profile entry to remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The identifier of the profile entry to update and the fields to change.
  class UpdateProfileEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the profile entry
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # **Required.**
    # The identifier of the owning profile.
    member profile_identifier : ::String, "profileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "profileIdentifier"}

    # A new name for the entry, unique within the profile.
    member name : ::String, "name"

    # A new description of the entry's purpose. An empty string removes the
    # description.
    member description : ::String, "description"

    # Per-interface options, keyed by the id of an interface the extension
    # declares.
    member interfaces : ::Hash(::String, AWS::CloudExtensions::InterfaceOptions::Type), "interfaces", converter: AWS::CloudExtensions::InterfaceOptions::JSONHashValueConverter

    # The IAM role an extension assumes when calling AWS services. The role
    # must be assumable by the Cloud Extensions Runtime's principal. An
    # empty string removes the entry's role, so the profile's default
    # applies.
    member execution_role : ::String, "executionRole"

    # Controls which extension version this entry tracks and how it adopts
    # new releases.
    member version_policy : AWS::CloudExtensions::VersionPolicy, "versionPolicy"

    # Changes to the entry's setting values, applied as a JSON merge patch
    # (RFC 7396). An omitted setting is unchanged, null removes a setting so
    # it takes its default if it has one, an object merges into a group's
    # stored values, and any other value replaces the stored one. An array
    # replaces the whole stored array, and a null inside an array is
    # rejected. Keys are the extension's setting ids and the merged values
    # are validated against the extension's settings definitions.
    member settings : ::AWS::Document, "settings"

    # The complete list of capability paths to approve, replacing the
    # entry's current approvals. A capability left out of the list is no
    # longer approved. Omit approve to keep the current approvals.
    member approve : ::Array(::String), "approve"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", profile_identifier="
      @profile_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", interfaces="
      io << "[REDACTED]"
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", version_policy="
      @version_policy.inspect(io)
      io << ", settings="
      io << "[REDACTED]"
      io << ", approve="
      @approve.inspect(io)
      io << ">"
    end
  end

  # A profile entry binds an extension to a profile, defining which version
  # to track and how the extension is configured for that deployment
  # context. Each profile can have one entry per extension.
  class UpdateProfileEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile entry.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile entry, unique within the profile. Defaults to
    # the name in the extension's id.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile entry.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The id of the profile this entry belongs to.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # The name of the profile this entry belongs to.
    member profile_name : ::String, "profileName", required: true

    # **Required.**
    # The id of the extension this entry references, such as
    # aws:secretsmanager.
    member extension_id : ::String, "extensionId", required: true

    # **Required.**
    # The display name of the extension this entry references.
    member extension_display_name : ::String, "extensionDisplayName", required: true

    # **Required.**
    # When the profile entry was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile entry was last updated. Equal to createdAt until the
    # first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Controls which extension version this entry tracks and how it adopts
    # new releases.
    member version_policy : AWS::CloudExtensions::VersionPolicy, "versionPolicy"

    # The extension version the entry's version policy selects, which the
    # Cloud Extensions Runtime runs.
    member resolved_version : ::String, "resolvedVersion"

    # The extension's latest released version, whether or not the entry's
    # version policy selects it.
    member latest_version : ::String, "latestVersion"

    # The IAM role an extension assumes when calling AWS services. The role
    # must be assumable by the Cloud Extensions Runtime's principal.
    member execution_role : ::String, "executionRole"

    # A description of the entry's purpose.
    member description : ::String, "description"

    # The setting values to use for this extension, including any applied
    # default values. The settings will be validated against the extension's
    # settings' definitions.
    member effective_settings : ::AWS::Document, "effectiveSettings"

    # A map of capability paths to their approved specifications.
    # Capabilities must be explicitly approved before the extension can use
    # them.
    member approved_capabilities : ::Hash(::String, AWS::CloudExtensions::CapabilityDefinition::Type), "approvedCapabilities", converter: AWS::CloudExtensions::CapabilityDefinition::JSONHashValueConverter

    # The profile's extension defaults. An option set in an entry's
    # interfaces overrides the same option in the inherited
    # interfaceDefaults.
    member inherited : AWS::CloudExtensions::ExtensionDefaults, "inherited"

    # Per-interface options for this entry, keyed by the id of an interface
    # the extension declares.
    member interfaces : ::Hash(::String, AWS::CloudExtensions::InterfaceOptions::Type), "interfaces", converter: AWS::CloudExtensions::InterfaceOptions::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", profile_id="
      @profile_id.inspect(io)
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", extension_id="
      @extension_id.inspect(io)
      io << ", extension_display_name="
      @extension_display_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version_policy="
      @version_policy.inspect(io)
      io << ", resolved_version="
      @resolved_version.inspect(io)
      io << ", latest_version="
      @latest_version.inspect(io)
      io << ", execution_role="
      @execution_role.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", effective_settings="
      io << "[REDACTED]"
      io << ", approved_capabilities="
      @approved_capabilities.inspect(io)
      io << ", inherited="
      io << "[REDACTED]"
      io << ", interfaces="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The identifier of the profile to update and the fields to change.
  class UpdateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (id or name) of the profile to update.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # The new name of the profile. Must be unique within the account.
    member name : ::String, "name"

    # A human-readable description of the profile's purpose or target
    # environment. An empty string removes the description.
    member description : ::String, "description"

    # Default values used by the extensions in this profile. These can be
    # overridden at the profile entry level.
    member extension_defaults : AWS::CloudExtensions::ExtensionDefaults, "extensionDefaults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", extension_defaults="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A profile represents a deployment target — the configuration context
  # in which extensions run. Profiles own profile entries that bind specific
  # extensions to the profile's execution environment.
  class UpdateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the profile.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The number of entries in this profile.
    member entry_count : ::Int32, "entryCount", required: true

    # **Required.**
    # When the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the profile was last updated. Equal to createdAt until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A human-readable description of this profile's purpose or target
    # environment.
    member description : ::String, "description"

    # Default values used by the extensions in this profile. These can be
    # overridden at the profile entry level.
    member extension_defaults : AWS::CloudExtensions::ExtensionDefaults, "extensionDefaults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", entry_count="
      @entry_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", extension_defaults="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Controls how a profile entry tracks new extension releases.
  ::AWS::Core.define_aws_enum(::AWS::CloudExtensions::UpdateStrategy, UpdateStrategy,
    {Automatic, "AUTOMATIC", "Automatically update to newer versions that match the versionSelector."},
    {Manual, "MANUAL", "Do not apply any automatic updates. The version is explicitly set by the\nuser."},
  )

  # One reason a request failed validation. Exactly one member is set.
  module ValidationError
    module Readers
      define_variant_readers(
        {as_field_constraint, Variants::FieldConstraint, AWS::CloudExtensions::FieldConstraint},
        {as_semantic_error, Variants::SemanticError, AWS::CloudExtensions::SemanticError},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A field's value failed a constraint, such as a length limit or a
      # pattern.
      class FieldConstraint
        getter value : AWS::CloudExtensions::FieldConstraint

        def initialize(@value : AWS::CloudExtensions::FieldConstraint)
        end

        include Readers
        override_variant_reader(as_field_constraint, AWS::CloudExtensions::FieldConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::FieldConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request has a problem that a single constraint doesn't describe,
      # such as an approve entry that names no capability, or an expired
      # nextToken.
      class SemanticError
        getter value : AWS::CloudExtensions::SemanticError

        def initialize(@value : AWS::CloudExtensions::SemanticError)
        end

        include Readers
        override_variant_reader(as_semantic_error, AWS::CloudExtensions::SemanticError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudExtensions::SemanticError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldConstraint | Variants::SemanticError | Unknown

    define_variant_factories(
      {field_constraint, FieldConstraint, AWS::CloudExtensions::FieldConstraint},
      {semantic_error, SemanticError, AWS::CloudExtensions::SemanticError},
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
                 when "fieldConstraint" then Variants::FieldConstraint.new(pull)
                 when "semanticError"   then Variants::SemanticError.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ValidationError",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ValidationError",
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
              in Variants::FieldConstraint then "fieldConstraint"
              in Variants::SemanticError   then "semanticError"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudExtensions::ValidationError::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudExtensions::ValidationError.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudExtensions::ValidationError.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudExtensions::ValidationError.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudExtensions::ValidationError.to_json(__v, json) } }
        end
      end
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short summary that is the same for every ValidationException. Read
    # reason and errors for the details.
    member message : ::String, "message"

    # **Required.**
    # A machine-readable classification of the validation failure.
    member reason : (AWS::CloudExtensions::ValidationExceptionReason | ::String), "reason", converter: AWS::CloudExtensions::Converters::ValidationExceptionReason

    # A list of specific field-level validation errors, when available.
    member errors : ::Array(AWS::CloudExtensions::ValidationError::Type), "errors", converter: AWS::CloudExtensions::ValidationError::JSONArrayConverter

    define_shape_methods
  end

  # The request was malformed or contained invalid parameter values.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Why a request failed validation.
  ::AWS::Core.define_aws_enum(::AWS::CloudExtensions::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", "One or more input fields failed validation."},
    {UnknownOperation, "UNKNOWN_OPERATION", "The requested operation does not exist."},
    {CannotParse, "CANNOT_PARSE", "The request body could not be parsed, or doesn't have the shape the\noperation expects."},
  )

  # Specifies how a profile entry selects which extension version to use.
  class VersionPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The update strategy to use when a new extension version is available.
    member update_strategy : (AWS::CloudExtensions::UpdateStrategy | ::String), "updateStrategy", converter: AWS::CloudExtensions::Converters::UpdateStrategy

    # An optional version selector that constrains which versions are
    # eligible. If the strategy is AUTOMATIC, this allows limiting updates
    # to patches within a minor version. When MANUAL, the value must
    # correspond to a specific Extension version
    member version_selector : ::String, "versionSelector"

    define_shape_methods
  end
end
