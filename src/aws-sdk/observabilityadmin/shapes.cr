require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ObservabilityAdmin
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # Indicates you don't have permissions to perform the requested operation.
  # The user or role that is making the request must have at least one IAM
  # permissions policy attached that grants the required permissions. For
  # more information, see [Access management for Amazon Web Services
  # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
  # in the IAM user guide.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message", http: true
  end

  # Enumeration of WAF actions that can be matched in filter conditions.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::Action, Action,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
    {Count, "COUNT", ""},
    {Captcha, "CAPTCHA", ""},
    {Challenge, "CHALLENGE", ""},
    {ExcludedAsCount, "EXCLUDED_AS_COUNT", ""},
  )

  # Condition that matches based on the specific WAF action taken on the
  # request.
  class ActionCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The WAF action to match against (ALLOW, BLOCK, COUNT, CAPTCHA,
    # CHALLENGE, EXCLUDED_AS_COUNT).
    member action : (AWS::ObservabilityAdmin::Action | ::String), "Action", converter: AWS::ObservabilityAdmin::Converters::Action

    define_shape_methods
  end

  # Advanced event selectors let you create fine-grained selectors for
  # management, data, and network activity events.
  class AdvancedEventSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains all selector statements in an advanced event selector.
    member field_selectors : ::Array(AWS::ObservabilityAdmin::AdvancedFieldSelector), "FieldSelectors", required: true

    # An optional, descriptive name for an advanced event selector, such as
    # "Log data events for only two S3 buckets".
    member name : ::String, "Name"

    define_shape_methods
  end

  # Defines criteria for selecting resources based on field values.
  class AdvancedFieldSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for selection.
    member field : ::String, "Field", required: true

    # Matches if the field value equals the specified value.
    member equals : ::Array(::String), "Equals"

    # Matches if the field value starts with the specified value.
    member starts_with : ::Array(::String), "StartsWith"

    # Matches if the field value ends with the specified value.
    member ends_with : ::Array(::String), "EndsWith"

    # Matches if the field value does not equal the specified value.
    member not_equals : ::Array(::String), "NotEquals"

    # Matches if the field value does not start with the specified value.
    member not_starts_with : ::Array(::String), "NotStartsWith"

    # Matches if the field value does not end with the specified value.
    member not_ends_with : ::Array(::String), "NotEndsWith"

    define_shape_methods
  end

  # Selects every Azure subscription that Azure role-based access control
  # (Azure RBAC) allows the connector to read. Subscriptions that the
  # connector can read later are included automatically.
  class AllSubscriptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Configuration for Flow Log Storage Accounts that the setup creates, one
  # in each Region that ingests Flow Logs.
  class AzureAwsManagedFlowLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of days that the created Storage Accounts keep Flow Logs.
    member retention_days : ::Int32, "RetentionDays", required: true

    define_shape_methods
  end

  # The configuration of a connector to Microsoft Azure.
  class AzureConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Microsoft Entra ID tenant.
    member tenant_identifier : ::String, "TenantIdentifier", required: true

    # **Required.**
    # The application (client) ID of the Azure app registration. The app
    # registration must have a federated identity credential that trusts the
    # Amazon Web Services OpenID Connect (OIDC) issuer for your account.
    member client_identifier : ::String, "ClientIdentifier", required: true

    define_shape_methods
  end

  # The type of Azure resource to list. Specify one type.
  module AzureConnectorQuery
    module Readers
      define_variant_readers(
        {as_management_groups, Variants::ManagementGroups, AWS::ObservabilityAdmin::AzureManagementGroupsQuery},
        {as_subscriptions, Variants::Subscriptions, AWS::ObservabilityAdmin::AzureSubscriptionsQuery},
        {as_resource_types, Variants::ResourceTypes, AWS::ObservabilityAdmin::AzureResourceTypesQuery},
        {as_regions, Variants::Regions, AWS::ObservabilityAdmin::AzureRegionsQuery},
        {as_resource_ids, Variants::ResourceIds, AWS::ObservabilityAdmin::AzureResourceIdsQuery},
        {as_event_hubs, Variants::EventHubs, AWS::ObservabilityAdmin::AzureEventHubsQuery},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Lists Azure management groups.
      class ManagementGroups
        getter value : AWS::ObservabilityAdmin::AzureManagementGroupsQuery

        def initialize(@value : AWS::ObservabilityAdmin::AzureManagementGroupsQuery)
        end

        include Readers
        override_variant_reader(as_management_groups, AWS::ObservabilityAdmin::AzureManagementGroupsQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureManagementGroupsQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Lists Azure subscriptions.
      class Subscriptions
        getter value : AWS::ObservabilityAdmin::AzureSubscriptionsQuery

        def initialize(@value : AWS::ObservabilityAdmin::AzureSubscriptionsQuery)
        end

        include Readers
        override_variant_reader(as_subscriptions, AWS::ObservabilityAdmin::AzureSubscriptionsQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureSubscriptionsQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Lists the Azure resource types that have resources in scope.
      class ResourceTypes
        getter value : AWS::ObservabilityAdmin::AzureResourceTypesQuery

        def initialize(@value : AWS::ObservabilityAdmin::AzureResourceTypesQuery)
        end

        include Readers
        override_variant_reader(as_resource_types, AWS::ObservabilityAdmin::AzureResourceTypesQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureResourceTypesQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Lists the Azure Regions that have resources in scope.
      class Regions
        getter value : AWS::ObservabilityAdmin::AzureRegionsQuery

        def initialize(@value : AWS::ObservabilityAdmin::AzureRegionsQuery)
        end

        include Readers
        override_variant_reader(as_regions, AWS::ObservabilityAdmin::AzureRegionsQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureRegionsQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Lists Azure resources.
      class ResourceIds
        getter value : AWS::ObservabilityAdmin::AzureResourceIdsQuery

        def initialize(@value : AWS::ObservabilityAdmin::AzureResourceIdsQuery)
        end

        include Readers
        override_variant_reader(as_resource_ids, AWS::ObservabilityAdmin::AzureResourceIdsQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureResourceIdsQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Lists Azure Event Hubs.
      class EventHubs
        getter value : AWS::ObservabilityAdmin::AzureEventHubsQuery

        def initialize(@value : AWS::ObservabilityAdmin::AzureEventHubsQuery)
        end

        include Readers
        override_variant_reader(as_event_hubs, AWS::ObservabilityAdmin::AzureEventHubsQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureEventHubsQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagementGroups | Variants::Subscriptions | Variants::ResourceTypes | Variants::Regions | Variants::ResourceIds | Variants::EventHubs | Unknown

    define_variant_factories(
      {management_groups, ManagementGroups, AWS::ObservabilityAdmin::AzureManagementGroupsQuery},
      {subscriptions, Subscriptions, AWS::ObservabilityAdmin::AzureSubscriptionsQuery},
      {resource_types, ResourceTypes, AWS::ObservabilityAdmin::AzureResourceTypesQuery},
      {regions, Regions, AWS::ObservabilityAdmin::AzureRegionsQuery},
      {resource_ids, ResourceIds, AWS::ObservabilityAdmin::AzureResourceIdsQuery},
      {event_hubs, EventHubs, AWS::ObservabilityAdmin::AzureEventHubsQuery},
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
                 when "ManagementGroups" then Variants::ManagementGroups.new(pull)
                 when "Subscriptions"    then Variants::Subscriptions.new(pull)
                 when "ResourceTypes"    then Variants::ResourceTypes.new(pull)
                 when "Regions"          then Variants::Regions.new(pull)
                 when "ResourceIds"      then Variants::ResourceIds.new(pull)
                 when "EventHubs"        then Variants::EventHubs.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AzureConnectorQuery",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AzureConnectorQuery",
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
              in Variants::ManagementGroups then "ManagementGroups"
              in Variants::Subscriptions    then "Subscriptions"
              in Variants::ResourceTypes    then "ResourceTypes"
              in Variants::Regions          then "Regions"
              in Variants::ResourceIds      then "ResourceIds"
              in Variants::EventHubs        then "EventHubs"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::AzureConnectorQuery::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::AzureConnectorQuery.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::AzureConnectorQuery.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::AzureConnectorQuery.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::AzureConnectorQuery.to_json(__v, json) } }
        end
      end
    end
  end

  # The results of an Azure discovery query. The populated member matches the
  # member of the query.
  module AzureConnectorQueryResults
    module Readers
      define_variant_readers(
        {as_management_groups, Variants::ManagementGroups, ::Array(AWS::ObservabilityAdmin::AzureManagementGroupSummary)},
        {as_subscriptions, Variants::Subscriptions, ::Array(AWS::ObservabilityAdmin::AzureSubscriptionSummary)},
        {as_resource_types, Variants::ResourceTypes, ::Array(::String)},
        {as_regions, Variants::Regions, ::Array(::String)},
        {as_resource_ids, Variants::ResourceIds, ::Array(AWS::ObservabilityAdmin::AzureResourceIdentifierSummary)},
        {as_event_hubs, Variants::EventHubs, ::Array(AWS::ObservabilityAdmin::AzureEventHubSummary)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Azure management groups.
      class ManagementGroups
        getter value : ::Array(AWS::ObservabilityAdmin::AzureManagementGroupSummary)

        def initialize(@value : ::Array(AWS::ObservabilityAdmin::AzureManagementGroupSummary))
        end

        include Readers
        override_variant_reader(as_management_groups, ::Array(AWS::ObservabilityAdmin::AzureManagementGroupSummary))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ObservabilityAdmin::AzureManagementGroupSummary
          pull.read_array { arr << AWS::ObservabilityAdmin::AzureManagementGroupSummary.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure subscriptions.
      class Subscriptions
        getter value : ::Array(AWS::ObservabilityAdmin::AzureSubscriptionSummary)

        def initialize(@value : ::Array(AWS::ObservabilityAdmin::AzureSubscriptionSummary))
        end

        include Readers
        override_variant_reader(as_subscriptions, ::Array(AWS::ObservabilityAdmin::AzureSubscriptionSummary))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ObservabilityAdmin::AzureSubscriptionSummary
          pull.read_array { arr << AWS::ObservabilityAdmin::AzureSubscriptionSummary.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure resource types.
      class ResourceTypes
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_resource_types, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure Regions.
      class Regions
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_regions, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure resources.
      class ResourceIds
        getter value : ::Array(AWS::ObservabilityAdmin::AzureResourceIdentifierSummary)

        def initialize(@value : ::Array(AWS::ObservabilityAdmin::AzureResourceIdentifierSummary))
        end

        include Readers
        override_variant_reader(as_resource_ids, ::Array(AWS::ObservabilityAdmin::AzureResourceIdentifierSummary))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ObservabilityAdmin::AzureResourceIdentifierSummary
          pull.read_array { arr << AWS::ObservabilityAdmin::AzureResourceIdentifierSummary.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure Event Hubs.
      class EventHubs
        getter value : ::Array(AWS::ObservabilityAdmin::AzureEventHubSummary)

        def initialize(@value : ::Array(AWS::ObservabilityAdmin::AzureEventHubSummary))
        end

        include Readers
        override_variant_reader(as_event_hubs, ::Array(AWS::ObservabilityAdmin::AzureEventHubSummary))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ObservabilityAdmin::AzureEventHubSummary
          pull.read_array { arr << AWS::ObservabilityAdmin::AzureEventHubSummary.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagementGroups | Variants::Subscriptions | Variants::ResourceTypes | Variants::Regions | Variants::ResourceIds | Variants::EventHubs | Unknown

    define_variant_factories(
      {management_groups, ManagementGroups, ::Array(AWS::ObservabilityAdmin::AzureManagementGroupSummary)},
      {subscriptions, Subscriptions, ::Array(AWS::ObservabilityAdmin::AzureSubscriptionSummary)},
      {resource_types, ResourceTypes, ::Array(::String)},
      {regions, Regions, ::Array(::String)},
      {resource_ids, ResourceIds, ::Array(AWS::ObservabilityAdmin::AzureResourceIdentifierSummary)},
      {event_hubs, EventHubs, ::Array(AWS::ObservabilityAdmin::AzureEventHubSummary)},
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
                 when "ManagementGroups" then Variants::ManagementGroups.new(pull)
                 when "Subscriptions"    then Variants::Subscriptions.new(pull)
                 when "ResourceTypes"    then Variants::ResourceTypes.new(pull)
                 when "Regions"          then Variants::Regions.new(pull)
                 when "ResourceIds"      then Variants::ResourceIds.new(pull)
                 when "EventHubs"        then Variants::EventHubs.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AzureConnectorQueryResults",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AzureConnectorQueryResults",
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
              in Variants::ManagementGroups then "ManagementGroups"
              in Variants::Subscriptions    then "Subscriptions"
              in Variants::ResourceTypes    then "ResourceTypes"
              in Variants::Regions          then "Regions"
              in Variants::ResourceIds      then "ResourceIds"
              in Variants::EventHubs        then "EventHubs"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::AzureConnectorQueryResults::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::AzureConnectorQueryResults.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::AzureConnectorQueryResults.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::AzureConnectorQueryResults.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::AzureConnectorQueryResults.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for existing Azure Storage Accounts that already receive
  # your Flow Logs.
  class AzureCustomerManagedFlowLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Storage Accounts that store your Flow Logs, listed by Azure
    # Region. Each Region can appear only once, and each Storage Account can
    # appear only once across all Regions.
    member storage_accounts : ::Array(AWS::ObservabilityAdmin::AzureFlowLogStorageAccountScope), "StorageAccounts", required: true

    define_shape_methods
  end

  # Configuration of the Azure Event Hubs that the setup creates to deliver
  # resource logs.
  class AzureEventHubConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Event Hubs namespace tier.
    member tier : (AWS::ObservabilityAdmin::AzureEventHubTier | ::String), "Tier", converter: AWS::ObservabilityAdmin::Converters::AzureEventHubTier, required: true

    # **Required.**
    # The number of partitions in each Event Hub. The Standard tier allows
    # 1–32 partitions and the Premium tier allows 1–100. On the Standard
    # tier, you can't change this value after the setup creates the Event
    # Hub.
    member partition_count : ::Int32, "PartitionCount", required: true

    define_shape_methods
  end

  # Information about an Azure Event Hub.
  class AzureEventHubSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Azure Resource Manager ID of the Event Hub.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The name of the Event Hub.
    member event_hub_name : ::String, "EventHubName", required: true

    # **Required.**
    # The name of the Event Hubs namespace that contains the Event Hub.
    member namespace_name : ::String, "NamespaceName", required: true

    # **Required.**
    # The fully qualified host name of the Event Hubs namespace, for example
    # `.servicebus.windows.net`. The suffix differs in sovereign clouds.
    member fully_qualified_namespace : ::String, "FullyQualifiedNamespace", required: true

    # The Azure Region of the Event Hub, for example `eastus`.
    member region : ::String, "Region"

    # The Azure subscription that contains the Event Hub.
    member subscription_id : ::String, "SubscriptionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::AzureEventHubTier, AzureEventHubTier,
    {Standard, "Standard", ""},
    {Premium, "Premium", ""},
  )

  # A query that lists Azure Event Hubs.
  class AzureEventHubsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the query to a management group or to specific subscriptions.
    member scope : AWS::ObservabilityAdmin::AzureQueryScope, "Scope"

    # Limits the results to Event Hubs in this namespace.
    member namespace_name : ::String, "NamespaceName"

    # Limits the results to one Azure Region, for example `eastus`.
    member region : ::String, "Region"

    define_shape_methods
  end

  # The Azure Storage Accounts in one Azure Region that store Flow Logs.
  class AzureFlowLogStorageAccountScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Azure Region of the Storage Accounts, for example `eastus`.
    member region : ::String, "Region", required: true

    # **Required.**
    # The Azure Resource Manager IDs of the Storage Accounts.
    member storage_account_ids : ::Array(::String), "StorageAccountIds", required: true

    define_shape_methods
  end

  # The location of your Flow Logs: your existing Storage Accounts, or Storage
  # Accounts that the setup creates. Specify one.
  module AzureFlowLogsInfrastructure
    module Readers
      define_variant_readers(
        {as_customer_managed, Variants::CustomerManaged, AWS::ObservabilityAdmin::AzureCustomerManagedFlowLogs},
        {as_aws_managed, Variants::AwsManaged, AWS::ObservabilityAdmin::AzureAwsManagedFlowLogs},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Use your existing Storage Accounts that already store Flow Logs.
      class CustomerManaged
        getter value : AWS::ObservabilityAdmin::AzureCustomerManagedFlowLogs

        def initialize(@value : AWS::ObservabilityAdmin::AzureCustomerManagedFlowLogs)
        end

        include Readers
        override_variant_reader(as_customer_managed, AWS::ObservabilityAdmin::AzureCustomerManagedFlowLogs)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureCustomerManagedFlowLogs.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Create one Storage Account in each Azure Region that ingests Flow
      # Logs, in the subscription specified by `SubscriptionId`.
      class AwsManaged
        getter value : AWS::ObservabilityAdmin::AzureAwsManagedFlowLogs

        def initialize(@value : AWS::ObservabilityAdmin::AzureAwsManagedFlowLogs)
        end

        include Readers
        override_variant_reader(as_aws_managed, AWS::ObservabilityAdmin::AzureAwsManagedFlowLogs)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureAwsManagedFlowLogs.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerManaged | Variants::AwsManaged | Unknown

    define_variant_factories(
      {customer_managed, CustomerManaged, AWS::ObservabilityAdmin::AzureCustomerManagedFlowLogs},
      {aws_managed, AwsManaged, AWS::ObservabilityAdmin::AzureAwsManagedFlowLogs},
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
                 when "CustomerManaged" then Variants::CustomerManaged.new(pull)
                 when "AwsManaged"      then Variants::AwsManaged.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AzureFlowLogsInfrastructure",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AzureFlowLogsInfrastructure",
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
              in Variants::CustomerManaged then "CustomerManaged"
              in Variants::AwsManaged      then "AwsManaged"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::AzureFlowLogsInfrastructure::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::AzureFlowLogsInfrastructure.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::AzureFlowLogsInfrastructure.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::AzureFlowLogsInfrastructure.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::AzureFlowLogsInfrastructure.to_json(__v, json) } }
        end
      end
    end
  end

  # The choices for the Azure infrastructure that the setup creates.
  class AzureInfrastructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Azure subscription in which the setup creates the Event Hubs
    # namespaces and, for `AwsManaged` Flow Logs, the Storage Accounts. You
    # must specify this value if an `AzureScopeItem` collects
    # `ResourceLogs`, or if you specify `EventHubs` or `AwsManaged` Flow
    # Logs.
    member subscription_id : ::String, "SubscriptionId"

    # The Event Hubs configuration. Specify exactly one entry, which applies
    # to the Event Hubs in every Azure Region. This value applies only if an
    # `AzureScopeItem` collects `ResourceLogs`. If you omit it, the setup
    # uses default settings.
    member event_hubs : ::Array(AWS::ObservabilityAdmin::AzureEventHubConfiguration), "EventHubs"

    # The location of your Flow Logs. You must specify this value if an
    # `AzureScopeItem` collects `FlowLogs`, and you can specify it only in
    # that case.
    member flow_logs : AWS::ObservabilityAdmin::AzureFlowLogsInfrastructure::Type, "FlowLogs", converter: AWS::ObservabilityAdmin::AzureFlowLogsInfrastructure

    define_shape_methods
  end

  # Information about an Azure management group.
  class AzureManagementGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the management group.
    member id : ::String, "Id", required: true

    # The name of the management group.
    member name : ::String, "Name"

    # The display name of the management group.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  # A query that lists Azure management groups.
  class AzureManagementGroupsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lists the management groups under this management group. If you omit
    # this value, the query starts at the tenant root group.
    member parent_management_group_id : ::String, "ParentManagementGroupId"

    define_shape_methods
  end

  # Limits a query to a management group or to specific subscriptions.
  class AzureQueryScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the query to resources under this management group.
    member management_group_id : ::String, "ManagementGroupId"

    # Limits the query to these subscriptions. You can specify 1–1000
    # subscriptions.
    member subscription_ids : ::Array(::String), "SubscriptionIds"

    define_shape_methods
  end

  # A query that lists the Azure Regions that have resources in scope.
  class AzureRegionsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the query to a management group or to specific subscriptions.
    member scope : AWS::ObservabilityAdmin::AzureQueryScope, "Scope"

    define_shape_methods
  end

  # Azure resources in one Azure Region.
  class AzureResourceIdScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Azure Region of the resources, for example `eastus`. Required
    # because an Azure resource ID doesn't include the Region.
    member region : ::String, "Region", required: true

    # **Required.**
    # The Azure Resource Manager IDs of the resources.
    member resource_ids : ::Array(::String), "ResourceIds", required: true

    define_shape_methods
  end

  # Information about an Azure resource.
  class AzureResourceIdentifierSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Azure Resource Manager ID of the resource.
    member resource_id : ::String, "ResourceId", required: true

    # The Azure resource type, for example
    # `Microsoft.Compute/virtualMachines`.
    member resource_type : ::String, "ResourceType"

    # The Azure Region of the resource, for example `eastus`.
    member region : ::String, "Region"

    # The Azure subscription that contains the resource.
    member subscription_id : ::String, "SubscriptionId"

    # The tags on the resource. Absent if the resource has no tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A query that lists Azure resources.
  class AzureResourceIdsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the query to a management group or to specific subscriptions.
    member scope : AWS::ObservabilityAdmin::AzureQueryScope, "Scope"

    # Limits the results to one Azure resource type, for example
    # `Microsoft.Compute/virtualMachines`.
    member resource_type : ::String, "ResourceType"

    # Limits the results to one Azure Region, for example `eastus`.
    member region : ::String, "Region"

    # Limits the results to resources that have these tags. A resource must
    # match the filters for all tag keys, and any of the values for each
    # key. The service matches tag keys and values case-insensitively, as
    # Azure does.
    member tag_filters : ::Array(AWS::ObservabilityAdmin::TagFilter), "TagFilters"

    define_shape_methods
  end

  # A query that lists the Azure resource types that have resources in
  # scope.
  class AzureResourceTypesQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the query to a management group or to specific subscriptions.
    member scope : AWS::ObservabilityAdmin::AzureQueryScope, "Scope"

    define_shape_methods
  end

  # The Azure resources to collect telemetry from. These are the resources
  # found by `Subscriptions`, `Regions`, and `ResourceTypes`, optionally
  # narrowed by `TagFilters`, plus any resources listed in `Resources`. You
  # can specify:
  #
  # - `Subscriptions`, `Regions`, and `ResourceTypes` together
  # - `Resources`
  # - Both
  class AzureScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The subscriptions to find resources in: all subscriptions that the
    # connector can read, or a list of subscriptions. Required when you use
    # `Regions` and `ResourceTypes`.
    member subscriptions : AWS::ObservabilityAdmin::AzureSubscriptionScope::Type, "Subscriptions", converter: AWS::ObservabilityAdmin::AzureSubscriptionScope

    # The Azure Regions to find resources in. Required when you use
    # `Subscriptions` and `ResourceTypes`.
    member regions : ::Array(::String), "Regions"

    # The Azure resource types to find. Required when you use
    # `Subscriptions` and `Regions`.
    member resource_types : ::Array(::String), "ResourceTypes"

    # Limits the resources found by `Subscriptions`, `Regions`, and
    # `ResourceTypes` to those that have these tags. You can specify up to
    # 50 filters.
    member tag_filters : ::Array(AWS::ObservabilityAdmin::TagFilter), "TagFilters"

    # Specific Azure resources, listed by Azure Region.
    member resources : ::Array(AWS::ObservabilityAdmin::AzureResourceIdScope), "Resources"

    define_shape_methods
  end

  # The telemetry types to collect from a set of Azure resources.
  class AzureScopeItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The telemetry types to collect.
    member telemetry_types : ::Array((AWS::ObservabilityAdmin::AzureTelemetryType | ::String)), "TelemetryTypes", converter: ::JSON::ArrayConverter(AWS::ObservabilityAdmin::Converters::AzureTelemetryType), required: true

    # **Required.**
    # The Azure resources to collect telemetry from.
    member scope : AWS::ObservabilityAdmin::AzureScope, "Scope", required: true

    define_shape_methods
  end

  # The subscriptions to find resources in: all subscriptions that the
  # connector can read, or a list of subscriptions. Specify one.
  module AzureSubscriptionScope
    module Readers
      define_variant_readers(
        {as_all, Variants::All, AWS::ObservabilityAdmin::AllSubscriptions},
        {as_ids, Variants::Ids, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # All subscriptions that Azure role-based access control (Azure RBAC)
      # allows the connector to read. Subscriptions that the connector can
      # read later are included automatically.
      class All
        getter value : AWS::ObservabilityAdmin::AllSubscriptions

        def initialize(@value : AWS::ObservabilityAdmin::AllSubscriptions)
        end

        include Readers
        override_variant_reader(as_all, AWS::ObservabilityAdmin::AllSubscriptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AllSubscriptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of 1–1000 subscription IDs.
      class Ids
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_ids, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::All | Variants::Ids | Unknown

    define_variant_factories(
      {all, All, AWS::ObservabilityAdmin::AllSubscriptions},
      {ids, Ids, ::Array(::String)},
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
                 when "All" then Variants::All.new(pull)
                 when "Ids" then Variants::Ids.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AzureSubscriptionScope",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AzureSubscriptionScope",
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
              in Variants::All then "All"
              in Variants::Ids then "Ids"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::AzureSubscriptionScope::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::AzureSubscriptionScope.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::AzureSubscriptionScope.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::AzureSubscriptionScope.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::AzureSubscriptionScope.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about an Azure subscription.
  class AzureSubscriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the subscription.
    member subscription_id : ::String, "SubscriptionId", required: true

    # The display name of the subscription.
    member display_name : ::String, "DisplayName"

    # The state of the subscription in Azure, for example `Enabled`.
    member state : ::String, "State"

    # The ID of the management group that contains the subscription.
    member management_group_id : ::String, "ManagementGroupId"

    define_shape_methods
  end

  # A query that lists Azure subscriptions.
  class AzureSubscriptionsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the results to subscriptions under this management group.
    member management_group_id : ::String, "ManagementGroupId"

    define_shape_methods
  end

  # The Microsoft Azure source configuration for a third-party telemetry
  # enrichment.
  class AzureTelemetrySourceConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Config
    # connector for the Microsoft Azure tenant to collect resource metadata
    # from.
    member aws_config_connector_arn : ::String, "AwsConfigConnectorArn", required: true

    define_shape_methods
  end

  # The Microsoft Azure source configuration of a third-party telemetry
  # enrichment.
  class AzureTelemetrySourceConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services Config
    # connector that the enrichment uses.
    member aws_config_connector_arn : ::String, "AwsConfigConnectorArn"

    # The Amazon Resource Name (ARN) of the service-linked configuration
    # recorder that CloudWatch created in your account for the enrichment.
    member service_linked_recorder_arn : ::String, "ServiceLinkedRecorderArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::AzureTelemetryType, AzureTelemetryType,
    {ResourceLogs, "ResourceLogs", ""},
    {Metrics, "Metrics", ""},
    {FlowLogs, "FlowLogs", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::CentralizationFailureReason, CentralizationFailureReason,
    {TrustedAccessNotEnabled, "TRUSTED_ACCESS_NOT_ENABLED", ""},
    {DestinationAccountNotInOrganization, "DESTINATION_ACCOUNT_NOT_IN_ORGANIZATION", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Defines how telemetry data should be centralized across an Amazon Web
  # Services Organization, including source and destination configurations.
  class CentralizationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration determining the source of the telemetry data to be
    # centralized.
    member source : AWS::ObservabilityAdmin::CentralizationRuleSource, "Source", required: true

    # **Required.**
    # Configuration determining where the telemetry data should be
    # centralized, backed up, as well as encryption configuration for the
    # primary and backup destinations.
    member destination : AWS::ObservabilityAdmin::CentralizationRuleDestination, "Destination", required: true

    define_shape_methods
  end

  # Configuration specifying the primary destination for centralized
  # telemetry data.
  class CentralizationRuleDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The primary destination region to which telemetry data should be
    # centralized.
    member region : ::String, "Region", required: true

    # The destination account (within the organization) to which the
    # telemetry data should be centralized.
    member account : ::String, "Account"

    # Log specific configuration for centralization destination log groups.
    member destination_logs_configuration : AWS::ObservabilityAdmin::DestinationLogsConfiguration, "DestinationLogsConfiguration"

    # Metric specific configuration for centralization destination metrics.
    member destination_metrics_configuration : AWS::ObservabilityAdmin::DestinationMetricsConfiguration, "DestinationMetricsConfiguration"

    # Profile-specific configuration for centralization destination
    # profiles.
    member destination_profiles_configuration : AWS::ObservabilityAdmin::DestinationProfilesConfiguration, "DestinationProfilesConfiguration"

    define_shape_methods
  end

  # Configuration specifying the source of telemetry data to be centralized.
  class CentralizationRuleSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of source regions from which telemetry data should be
    # centralized.
    member regions : ::Array(::String), "Regions", required: true

    # The organizational scope from which telemetry data should be
    # centralized, specified using organization id, accounts or
    # organizational unit ids.
    member scope : ::String, "Scope"

    # Log specific configuration for centralization source log groups.
    member source_logs_configuration : AWS::ObservabilityAdmin::SourceLogsConfiguration, "SourceLogsConfiguration"

    # Metric specific configuration for centralization source metrics.
    member source_metrics_configuration : AWS::ObservabilityAdmin::SourceMetricsConfiguration, "SourceMetricsConfiguration"

    # Profile-specific configuration for centralization source profiles.
    member source_profiles_configuration : AWS::ObservabilityAdmin::SourceProfilesConfiguration, "SourceProfilesConfiguration"

    # Configuration that enables centralization of the context graph for the
    # selected sources. Including this configuration in a rule's source opts
    # the rule into centralizing the context graph for the selected sources.
    member source_context_graph_configuration : AWS::ObservabilityAdmin::SourceContextGraphConfiguration, "SourceContextGraphConfiguration"

    define_shape_methods
  end

  # A summary of a centralization rule's key properties and status.
  class CentralizationRuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the organization centralization rule.
    member rule_name : ::String, "RuleName"

    # The Amazon Resource Name (ARN) of the organization centralization
    # rule.
    member rule_arn : ::String, "RuleArn"

    # The Amazon Web Services Account that created the organization
    # centralization rule.
    member creator_account_id : ::String, "CreatorAccountId"

    # The timestamp when the organization centralization rule was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The Amazon Web Services region where the organization centralization
    # rule was created.
    member created_region : ::String, "CreatedRegion"

    # The timestamp when the organization centralization rule was last
    # updated.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The health status of the organization centralization rule.
    member rule_health : (AWS::ObservabilityAdmin::RuleHealth | ::String), "RuleHealth", converter: AWS::ObservabilityAdmin::Converters::RuleHealth

    # The reason why an organization centralization rule is marked
    # UNHEALTHY.
    member failure_reason : (AWS::ObservabilityAdmin::CentralizationFailureReason | ::String), "FailureReason", converter: AWS::ObservabilityAdmin::Converters::CentralizationFailureReason

    # The health status of tag propagation for this rule. This status is
    # independent of the overall `RuleHealth` for log delivery. Returns
    # `Healthy` when the most recent tag-propagation attempt succeeded, or
    # `Unhealthy` when the most recent attempt failed.
    member tag_propagation_status : (AWS::ObservabilityAdmin::TagPropagationStatus | ::String), "TagPropagationStatus", converter: AWS::ObservabilityAdmin::Converters::TagPropagationStatus

    # The reason tag propagation is unhealthy for this rule. Only present
    # when `TagPropagationStatus` is `Unhealthy`.
    member tag_propagation_failure_reason : (AWS::ObservabilityAdmin::TagPropagationFailureReason | ::String), "TagPropagationFailureReason", converter: AWS::ObservabilityAdmin::Converters::TagPropagationFailureReason

    # The status of context graph centralization for this rule. Returns
    # `Provisioning` while the context graph is being set up, `Healthy` once
    # it is active, or `Unhealthy` if provisioning failed. This status is
    # independent of the overall `RuleHealth` for log delivery.
    member context_graph_status : (AWS::ObservabilityAdmin::ContextGraphStatus | ::String), "ContextGraphStatus", converter: AWS::ObservabilityAdmin::Converters::ContextGraphStatus

    # The primary destination account of the organization centralization
    # rule.
    member destination_account_id : ::String, "DestinationAccountId"

    # The primary destination region of the organization centralization
    # rule.
    member destination_region : ::String, "DestinationRegion"

    define_shape_methods
  end

  # Specifies the data protection setting that a rule applies to the log
  # events that it centralizes. If you don't specify a value, the rule
  # centralizes the original log events. The following values are supported:
  #
  # - `ENABLED` – The rule centralizes masked log events.
  # - `DISABLED` – The rule centralizes the original log events.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::CentralizeWithDataProtection, CentralizeWithDataProtection,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Parameters specific to Amazon Web Services CloudTrail telemetry
  # configuration.
  class CloudtrailParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The advanced event selectors to use for filtering Amazon Web Services
    # CloudTrail events.
    member advanced_event_selectors : ::Array(AWS::ObservabilityAdmin::AdvancedEventSelector), "AdvancedEventSelectors", required: true

    define_shape_methods
  end

  # A single condition that can match based on WAF rule action or label
  # name.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Matches log records based on the WAF rule action taken (ALLOW, BLOCK,
    # COUNT, etc.).
    member action_condition : AWS::ObservabilityAdmin::ActionCondition, "ActionCondition"

    # Matches log records based on WAF rule labels applied to the request.
    member label_name_condition : AWS::ObservabilityAdmin::LabelNameCondition, "LabelNameCondition"

    define_shape_methods
  end

  # Provides a summary of pipeline configuration components including
  # sources, processors, and destinations.
  class ConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of data sources configured in the pipeline.
    member sources : ::Array(AWS::ObservabilityAdmin::Source), "Sources"

    # The list of data sources that provide telemetry data to the pipeline.
    member data_sources : ::Array(AWS::ObservabilityAdmin::DataSource), "DataSources"

    # The list of processors configured in the pipeline for data
    # transformation.
    member processors : ::Array(::String), "Processors"

    # The total number of processors configured in the pipeline.
    member processor_count : ::Int32, "ProcessorCount"

    # The list of destinations where processed data is sent.
    member sinks : ::Array(::String), "Sinks"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The identifier of the resource which is in conflict with the requested
    # operation.
    member resource_id : ::String, "ResourceId"

    # The type of the resource which is in conflict with the requested
    # operation.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The requested operation conflicts with the current state of the
  # specified resource or with another request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # A connector to a third-party cloud provider.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The cloud provider that the connector connects to.
    member provider : (AWS::ObservabilityAdmin::ConnectorProvider | ::String), "Provider", converter: AWS::ObservabilityAdmin::Converters::ConnectorProvider, required: true

    # **Required.**
    # The configuration for connecting to the third-party cloud provider.
    member connector_configuration : AWS::ObservabilityAdmin::ConnectorConfiguration::Type, "ConnectorConfiguration", converter: AWS::ObservabilityAdmin::ConnectorConfiguration, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Identity and
    # Access Management (IAM) role that CloudWatch assumes to obtain
    # credentials for the third-party cloud provider.
    member role_arn : ::String, "RoleArn", required: true

    # The name of the connector.
    member name : ::String, "Name"

    # The time when the connector was created, in milliseconds since the
    # Unix epoch.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    define_shape_methods
  end

  # The configuration for connecting to a third-party cloud provider. Specify
  # one provider.
  module ConnectorConfiguration
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::ObservabilityAdmin::AzureConnectorConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration of a connector to Microsoft Azure.
      class Azure
        getter value : AWS::ObservabilityAdmin::AzureConnectorConfiguration

        def initialize(@value : AWS::ObservabilityAdmin::AzureConnectorConfiguration)
        end

        include Readers
        override_variant_reader(as_azure, AWS::ObservabilityAdmin::AzureConnectorConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureConnectorConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, AWS::ObservabilityAdmin::AzureConnectorConfiguration},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConnectorConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConnectorConfiguration",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::ConnectorConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::ConnectorConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::ConnectorConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::ConnectorConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::ConnectorConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::ConnectorProvider, ConnectorProvider,
    {Azure, "AZURE", ""},
  )

  # What to list in a cloud provider. Specify one provider.
  module ConnectorQuery
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::ObservabilityAdmin::AzureConnectorQuery::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The type of Azure resource to list.
      class Azure
        getter value : AWS::ObservabilityAdmin::AzureConnectorQuery::Type

        def initialize(@value : AWS::ObservabilityAdmin::AzureConnectorQuery::Type)
        end

        include Readers
        override_variant_reader(as_azure, AWS::ObservabilityAdmin::AzureConnectorQuery::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureConnectorQuery.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ObservabilityAdmin::AzureConnectorQuery.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, AWS::ObservabilityAdmin::AzureConnectorQuery::Type},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConnectorQuery",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConnectorQuery",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::ConnectorQuery::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::ConnectorQuery.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::ConnectorQuery.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::ConnectorQuery.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::ConnectorQuery.to_json(__v, json) } }
        end
      end
    end
  end

  # The results of a query. The populated member matches the member of the
  # query.
  module ConnectorQueryResults
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::ObservabilityAdmin::AzureConnectorQueryResults::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The results of an Azure discovery query.
      class Azure
        getter value : AWS::ObservabilityAdmin::AzureConnectorQueryResults::Type

        def initialize(@value : AWS::ObservabilityAdmin::AzureConnectorQueryResults::Type)
        end

        include Readers
        override_variant_reader(as_azure, AWS::ObservabilityAdmin::AzureConnectorQueryResults::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureConnectorQueryResults.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ObservabilityAdmin::AzureConnectorQueryResults.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, AWS::ObservabilityAdmin::AzureConnectorQueryResults::Type},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConnectorQueryResults",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConnectorQueryResults",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::ConnectorQueryResults::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::ConnectorQueryResults.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::ConnectorQueryResults.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::ConnectorQueryResults.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::ConnectorQueryResults.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about a connector.
  class ConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The cloud provider that the connector connects to.
    member provider : (AWS::ObservabilityAdmin::ConnectorProvider | ::String), "Provider", converter: AWS::ObservabilityAdmin::Converters::ConnectorProvider, required: true

    # The name of the connector.
    member name : ::String, "Name"

    # The time when the connector was created, in milliseconds since the
    # Unix epoch.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    define_shape_methods
  end

  # The status of context graph centralization for a centralization rule.
  # This status is independent of the overall `RuleHealth` for log delivery.
  # Returns `Provisioning` while the context graph is being set up,
  # `Healthy` once it is active, or `Unhealthy` if provisioning failed.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::ContextGraphStatus, ContextGraphStatus,
    {Healthy, "Healthy", ""},
    {Unhealthy, "Unhealthy", ""},
    {Provisioning, "Provisioning", ""},
  )

  class CreateCentralizationRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the organization-wide centralization rule being
    # created.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The configuration details for the organization-wide centralization
    # rule, including the source configuration and the destination
    # configuration to centralize telemetry data across the organization.
    member rule : AWS::ObservabilityAdmin::CentralizationRule, "Rule", required: true

    # The key-value pairs to associate with the organization telemetry rule
    # resource for categorization and management purposes.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateCentralizationRuleForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created organization
    # centralization rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for connecting to the third-party cloud provider.
    member connector_configuration : AWS::ObservabilityAdmin::ConnectorConfiguration::Type, "ConnectorConfiguration", converter: AWS::ObservabilityAdmin::ConnectorConfiguration, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Identity and
    # Access Management (IAM) role that CloudWatch assumes to get
    # credentials for the third-party cloud provider. The role must trust
    # the Amazon CloudWatch Observability Admin service principal,
    # `observabilityadmin.amazonaws.com`. The role must also allow
    # `sts:GetWebIdentityToken` for the provider's token exchange audience.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The name of the connector. The name must be unique in the account and
    # Region (case-sensitive). If another connector already uses the name,
    # the request fails with a `ConflictException`.
    #
    # The name can contain letters, digits, hyphens (-), underscores (_) and
    # periods (.), and must start with a letter.
    member name : ::String, "Name", required: true

    # The tags that you want to apply to the connector.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # operation completes no more than one time. If you use an Amazon Web
    # Services SDK, the SDK generates this value and reuses it on retries.
    # If this token matches a previous request with the same parameters, the
    # service returns the connector from the first request without an error.
    # If you use the same token with different parameters, including
    # different tags, the service returns a `ValidationException`. This
    # operation is idempotent when you use the same token and parameters.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_configuration="
      @connector_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The connector that this request created.
    member connector : AWS::ObservabilityAdmin::Connector, "Connector", required: true

    define_shape_methods
  end

  class CreateDatasetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # CloudWatch permission to access the resources needed for the dataset
    # integration.
    member role_arn : ::String, "RoleArn", required: true

    # The key-value pairs to associate with the dataset integration resource
    # for categorization and management purposes.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDatasetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created dataset integration.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # dataset integration.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The timestamp when the dataset integration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the dataset integration was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateS3TableIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption configuration for the S3 Table integration, including
    # the encryption algorithm and KMS key settings.
    member encryption : AWS::ObservabilityAdmin::Encryption, "Encryption", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants permissions
    # for the S3 Table integration to access necessary resources.
    member role_arn : ::String, "RoleArn", required: true

    # The key-value pairs to associate with the S3 Table integration
    # resource for categorization and management purposes.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateS3TableIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created S3 Table integration.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class CreateTelemetryPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the telemetry pipeline to create. The name must be unique
    # within your account.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration that defines how the telemetry pipeline processes
    # data, including sources, processors, and destinations. For more
    # information about pipeline components, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/pipeline-components-reference.html)
    member configuration : AWS::ObservabilityAdmin::TelemetryPipelineConfiguration, "Configuration", required: true

    # The key-value pairs to associate with the telemetry pipeline resource
    # for categorization and management purposes.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateTelemetryPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created telemetry pipeline.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class CreateTelemetryRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the organization-wide telemetry rule being created.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The configuration details for the organization-wide telemetry rule,
    # including the resource type, telemetry type, destination
    # configuration, and selection criteria for which resources the rule
    # applies to across the organization.
    member rule : AWS::ObservabilityAdmin::TelemetryRule, "Rule", required: true

    # The key-value pairs to associate with the organization telemetry rule
    # resource for categorization and management purposes.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateTelemetryRuleForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created organization telemetry
    # rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  class CreateTelemetryRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the telemetry rule being created.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The configuration details for the telemetry rule, including the
    # resource type, telemetry type, destination configuration, and
    # selection criteria for which resources the rule applies to.
    member rule : AWS::ObservabilityAdmin::TelemetryRule, "Rule", required: true

    # The key-value pairs to associate with the telemetry rule resource for
    # categorization and management purposes.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateTelemetryRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created telemetry rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  # Information about a data source associated with the telemetry pipeline.
  # For CloudWatch Logs sources, this includes both a name and type
  # extracted from the log event metadata. For third-party sources (such as
  # S3), this includes only a name, with the type field left empty.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data source. For CloudWatch Logs sources, this
    # corresponds to the `data_source_name` from the log event metadata. For
    # third-party sources, this is either the configured `data_source_name`
    # or defaults to the plugin name if not specified.
    member name : ::String, "Name"

    # The type of the data source. For CloudWatch Logs sources, this
    # corresponds to the `data_source_type` from the log event metadata. For
    # third-party sources, this field is empty.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  # Contains summary information about a dataset integration, including its
  # ARN, associated IAM role, and creation and update timestamps, as
  # returned by `ListDatasetIntegrations`.
  class DatasetIntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset integration.
    member arn : ::String, "Arn", required: true

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # dataset integration.
    member role_arn : ::String, "RoleArn"

    # The timestamp when the dataset integration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the dataset integration was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteCentralizationRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the organization centralization rule
    # to delete.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector to delete. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the connector
    # - The ID of the connector
    member connector_identifier : ::String, "ConnectorIdentifier", required: true

    define_shape_methods
  end

  class DeleteConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDatasetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset integration to delete.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteS3TableIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 Table integration to delete.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteTelemetryPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the telemetry pipeline to delete.
    member pipeline_identifier : ::String, "PipelineIdentifier", required: true

    define_shape_methods
  end

  class DeleteTelemetryPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTelemetryRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the organization telemetry rule to
    # delete.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    define_shape_methods
  end

  class DeleteTelemetryRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the telemetry rule to delete.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    define_shape_methods
  end

  # Specifies the deletion protection setting that a rule applies to the log
  # groups that it creates. If you don't specify a value, the rule doesn't
  # enable deletion protection. The following value is supported:
  #
  # - `ENABLED` – The rule enables deletion protection on log groups that
  #   it creates.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::DeletionProtection, DeletionProtection,
    {Enabled, "ENABLED", ""},
  )

  # Configuration for centralization destination log groups, including
  # encryption and backup settings.
  class DestinationLogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The encryption configuration for centralization destination log
    # groups.
    member logs_encryption_configuration : AWS::ObservabilityAdmin::LogsEncryptionConfiguration, "LogsEncryptionConfiguration"

    # Configuration defining the backup region and an optional KMS key for
    # the backup destination.
    member backup_configuration : AWS::ObservabilityAdmin::LogsBackupConfiguration, "BackupConfiguration"

    # Configuration that specifies a naming pattern for destination log
    # groups created during centralization. The pattern supports static text
    # and dynamic variables that are replaced with source attributes when
    # log groups are created.
    member log_group_name_configuration : AWS::ObservabilityAdmin::LogGroupNameConfiguration, "LogGroupNameConfiguration"

    # Specifies the tag propagation configuration for this centralization
    # rule. When present, `LogGroupNameConfiguration` must use a
    # `LogGroupNamePattern` that contains `${source.logGroup}`,
    # `${source.accountId}`, and `${source.region}`.
    member tag_propagation_configuration : AWS::ObservabilityAdmin::TagPropagationConfiguration, "TagPropagationConfiguration"

    # Specifies whether this centralization rule enables deletion protection
    # on the destination log groups that it creates. If you don't specify
    # this setting, the rule doesn't enable deletion protection on the log
    # groups that it creates. If you specify a backup Region in
    # `BackupConfiguration`, the setting also applies to the log groups that
    # the rule creates in the backup Region.
    #
    # When you set this to `ENABLED`, the rule enables deletion protection
    # only on log groups that it creates after you enable the setting. It
    # does not add deletion protection to log groups the rule created before
    # you enabled the setting.
    #
    # If you remove this setting from the rule or delete the rule, deletion
    # protection stays enabled on log groups that already have it. To delete
    # one of these log groups, first disable deletion protection on the log
    # group in the destination account.
    member log_group_deletion_protection : (AWS::ObservabilityAdmin::DeletionProtection | ::String), "LogGroupDeletionProtection", converter: AWS::ObservabilityAdmin::Converters::DeletionProtection

    define_shape_methods
  end

  # Configuration for centralization destination metrics, including backup
  # settings.
  class DestinationMetricsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration defining the backup region for the metrics backup
    # destination.
    member backup_configuration : AWS::ObservabilityAdmin::MetricsBackupConfiguration, "BackupConfiguration"

    define_shape_methods
  end

  # Configuration for centralization destination profiles, including backup
  # settings.
  class DestinationProfilesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration that defines the backup Region for the profiles backup
    # destination.
    member backup_configuration : AWS::ObservabilityAdmin::ProfilesBackupConfiguration, "BackupConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::DestinationType, DestinationType,
    {CloudwatchLogs, "cloud-watch-logs", ""},
  )

  # Configuration parameters for ELB load balancer logging, including output
  # format and field delimiter settings.
  class ELBLoadBalancerLoggingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The format for ELB access log entries (plain text or JSON format).
    member output_format : (AWS::ObservabilityAdmin::OutputFormat | ::String), "OutputFormat", converter: AWS::ObservabilityAdmin::Converters::OutputFormat

    # The delimiter character used to separate fields in ELB access log
    # entries when using plain text format.
    member field_delimiter : ::String, "FieldDelimiter"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::EncryptedLogGroupStrategy, EncryptedLogGroupStrategy,
    {Allow, "ALLOW", ""},
    {Skip, "SKIP", ""},
  )

  # Defines the encryption configuration for S3 Table integrations,
  # including the encryption algorithm and KMS key settings.
  class Encryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The server-side encryption algorithm used for encrypting data in the
    # S3 Table integration.
    member sse_algorithm : (AWS::ObservabilityAdmin::SSEAlgorithm | ::String), "SseAlgorithm", converter: AWS::ObservabilityAdmin::Converters::SSEAlgorithm, required: true

    # The Amazon Resource Name (ARN) of the KMS key used for encryption when
    # using customer-managed keys.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::EncryptionConflictResolutionStrategy, EncryptionConflictResolutionStrategy,
    {Allow, "ALLOW", ""},
    {Skip, "SKIP", ""},
  )

  # Determines which newly created destination log groups are encrypted with
  # the configured KMS key.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::EncryptionScope, EncryptionScope,
    {EncryptedSourceOnly, "ENCRYPTED_SOURCE_ONLY", "Only destination log groups whose source log group is encrypted with a\ncustomer managed KMS key use the configured `KmsKeyArn`. This is the\ndefault behavior."},
    {NewDestinationLogGroups, "NEW_DESTINATION_LOG_GROUPS", "Every new destination log group created by this rule uses the configured\n`KmsKeyArn`, regardless of whether the source log group is encrypted with\na customer managed key or Amazon Web Services owned encryption."},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::EncryptionStrategy, EncryptionStrategy,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {AwsOwned, "AWS_OWNED", ""},
  )

  # Specifies a field in the request to redact from WAF logs, such as
  # headers, query parameters, or body content.
  class FieldToMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Redacts a specific header field by name from WAF logs.
    member single_header : AWS::ObservabilityAdmin::SingleHeader, "SingleHeader"

    # Redacts the URI path from WAF logs.
    member uri_path : ::String, "UriPath"

    # Redacts the entire query string from WAF logs.
    member query_string : ::String, "QueryString"

    # Redacts the HTTP method from WAF logs.
    member method : ::String, "Method"

    define_shape_methods
  end

  # A single filter condition that specifies behavior, requirement, and
  # matching conditions for WAF log records.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to take for log records matching this filter (KEEP or
    # DROP).
    member behavior : (AWS::ObservabilityAdmin::FilterBehavior | ::String), "Behavior", converter: AWS::ObservabilityAdmin::Converters::FilterBehavior

    # Whether the log record must meet all conditions (MEETS_ALL) or any
    # condition (MEETS_ANY) to match this filter.
    member requirement : (AWS::ObservabilityAdmin::FilterRequirement | ::String), "Requirement", converter: AWS::ObservabilityAdmin::Converters::FilterRequirement

    # The list of conditions that determine if a log record matches this
    # filter.
    member conditions : ::Array(AWS::ObservabilityAdmin::Condition), "Conditions"

    define_shape_methods
  end

  # Enumeration of filter actions: KEEP to include log records, DROP to
  # exclude them.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::FilterBehavior, FilterBehavior,
    {Keep, "KEEP", ""},
    {Drop, "DROP", ""},
  )

  # Enumeration of condition matching requirements: MEETS_ALL requires all
  # conditions to match, MEETS_ANY requires at least one.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::FilterRequirement, FilterRequirement,
    {MeetsAll, "MEETS_ALL", ""},
    {MeetsAny, "MEETS_ANY", ""},
  )

  class GetCentralizationRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the organization centralization rule
    # to retrieve.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    define_shape_methods
  end

  class GetCentralizationRuleForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the organization centralization rule.
    member rule_name : ::String, "RuleName"

    # The Amazon Resource Name (ARN) of the organization centralization
    # rule.
    member rule_arn : ::String, "RuleArn"

    # The Amazon Web Services Account that created the organization
    # centralization rule.
    member creator_account_id : ::String, "CreatorAccountId"

    # The timestamp when the organization centralization rule was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The Amazon Web Services region where the organization centralization
    # rule was created.
    member created_region : ::String, "CreatedRegion"

    # The timestamp when the organization centralization rule was last
    # updated.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The health status of the organization centralization rule.
    member rule_health : (AWS::ObservabilityAdmin::RuleHealth | ::String), "RuleHealth", converter: AWS::ObservabilityAdmin::Converters::RuleHealth

    # The reason why an organization centralization rule is marked
    # UNHEALTHY.
    member failure_reason : (AWS::ObservabilityAdmin::CentralizationFailureReason | ::String), "FailureReason", converter: AWS::ObservabilityAdmin::Converters::CentralizationFailureReason

    # The health status of tag propagation for this rule. This status is
    # independent of the overall `RuleHealth` for log delivery. Returns
    # `Healthy` when the most recent tag-propagation attempt succeeded, or
    # `Unhealthy` when the most recent attempt failed.
    member tag_propagation_status : (AWS::ObservabilityAdmin::TagPropagationStatus | ::String), "TagPropagationStatus", converter: AWS::ObservabilityAdmin::Converters::TagPropagationStatus

    # The reason tag propagation is unhealthy for this rule. Only present
    # when `TagPropagationStatus` is `Unhealthy`.
    member tag_propagation_failure_reason : (AWS::ObservabilityAdmin::TagPropagationFailureReason | ::String), "TagPropagationFailureReason", converter: AWS::ObservabilityAdmin::Converters::TagPropagationFailureReason

    # The status of context graph centralization for this rule. Returns
    # `Provisioning` while the context graph is being set up, `Healthy` once
    # it is active, or `Unhealthy` if provisioning failed. This status is
    # independent of the overall `RuleHealth` for log delivery.
    member context_graph_status : (AWS::ObservabilityAdmin::ContextGraphStatus | ::String), "ContextGraphStatus", converter: AWS::ObservabilityAdmin::Converters::ContextGraphStatus

    # The configuration details for the organization centralization rule.
    member centralization_rule : AWS::ObservabilityAdmin::CentralizationRule, "CentralizationRule"

    define_shape_methods
  end

  class GetConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the connector
    # - The ID of the connector
    member connector_identifier : ::String, "ConnectorIdentifier", required: true

    define_shape_methods
  end

  class GetConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The connector.
    member connector : AWS::ObservabilityAdmin::Connector, "Connector", required: true

    define_shape_methods
  end

  class GetConnectorTelemetryManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the connector
    # - The ID of the connector
    member connector_identifier : ::String, "ConnectorIdentifier", required: true

    define_shape_methods
  end

  class GetConnectorTelemetryManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The telemetry manifest.
    member manifest : AWS::ObservabilityAdmin::TelemetryManifest, "Manifest", required: true

    # **Required.**
    # The current version of the telemetry manifest. Pass this value as
    # `ExpectedVersion` when you next call `PutConnectorTelemetryManifest`.
    member version : ::Int64, "Version", required: true

    # The time when the telemetry manifest was last updated, in milliseconds
    # since the Unix epoch.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    define_shape_methods
  end

  class GetConnectorTelemetrySetupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector whose telemetry manifest you want to generate the setup
    # from. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the connector
    # - The ID of the connector
    member connector_identifier : ::String, "ConnectorIdentifier", required: true

    # The format of the setup artifacts. If you omit this value, the service
    # uses the default format for the connector's provider (`BICEP` for an
    # Azure connector). If the provider doesn't support the format, the
    # service returns a `ValidationException`.
    member format : (AWS::ObservabilityAdmin::SetupFormat | ::String), "Format", converter: AWS::ObservabilityAdmin::Converters::SetupFormat

    define_shape_methods
  end

  class GetConnectorTelemetrySetupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The setup artifacts to apply in your cloud provider.
    member artifacts : ::Array(AWS::ObservabilityAdmin::SetupArtifact), "Artifacts", required: true

    # **Required.**
    # The format of the setup artifacts.
    member format : (AWS::ObservabilityAdmin::SetupFormat | ::String), "Format", converter: AWS::ObservabilityAdmin::Converters::SetupFormat, required: true

    # The permissions or roles in your cloud provider that you need to apply
    # the artifacts, for example Azure Contributor and User Access
    # Administrator.
    member required_permissions_to_apply : ::Array(::String), "RequiredPermissionsToApply"

    # The cloud provider that the setup artifacts are for.
    member provider : (AWS::ObservabilityAdmin::ConnectorProvider | ::String), "Provider", converter: AWS::ObservabilityAdmin::Converters::ConnectorProvider

    # The version of the telemetry manifest that the service generated the
    # setup artifacts from.
    member manifest_version : ::Int64, "ManifestVersion"

    define_shape_methods
  end

  class GetDatasetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset integration to retrieve.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class GetDatasetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset integration.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # dataset integration.
    member role_arn : ::String, "RoleArn"

    # The timestamp when the dataset integration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the dataset integration was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetS3TableIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 Table integration to
    # retrieve.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class GetS3TableIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the S3 Table integration.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the IAM role used by the S3 Table
    # integration.
    member role_arn : ::String, "RoleArn"

    # The current status of the S3 Table integration.
    member status : (AWS::ObservabilityAdmin::IntegrationStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::IntegrationStatus

    # The encryption configuration for the S3 Table integration.
    member encryption : AWS::ObservabilityAdmin::Encryption, "Encryption"

    # The Amazon Resource Name (ARN) of the S3 bucket used as the
    # destination for the table data.
    member destination_table_bucket_arn : ::String, "DestinationTableBucketArn"

    # The timestamp when the S3 Table integration was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    define_shape_methods
  end

  class GetTelemetryEnrichmentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the resource tags for telemetry feature
    # (`Running`, `Stopped`, or `Impaired`).
    member status : (AWS::ObservabilityAdmin::TelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::TelemetryEnrichmentStatus

    # The Amazon Resource Name (ARN) of the Resource Explorer managed view
    # used for resource tags for telemetry, if the feature is enabled.
    member aws_resource_explorer_managed_view_arn : ::String, "AwsResourceExplorerManagedViewArn"

    define_shape_methods
  end

  class GetTelemetryEvaluationStatusForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The onboarding status of the telemetry config feature for the
    # organization.
    member status : (AWS::ObservabilityAdmin::Status | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::Status

    # This field describes the reason for the failure status. The field will
    # only be populated if `Status` is `FAILED_START` or `FAILED_STOP`.
    member failure_reason : ::String, "FailureReason"

    # The Amazon Web Services Region that is designated as the home region
    # for multi-region telemetry evaluation for the organization. The home
    # region is the single management point for all multi-region operations
    # on this organization. This field is only present when multi-region
    # telemetry evaluation is active.
    member home_region : ::String, "HomeRegion"

    # A list of per-region telemetry evaluation statuses for the
    # organization. Each entry indicates the evaluation status for a
    # specific spoke region included in the multi-region configuration. This
    # field is only present when multi-region telemetry evaluation is
    # active.
    member region_statuses : ::Array(AWS::ObservabilityAdmin::RegionStatus), "RegionStatuses"

    define_shape_methods
  end

  class GetTelemetryEvaluationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The onboarding status of the telemetry config feature.
    member status : (AWS::ObservabilityAdmin::Status | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::Status

    # Describes the reason for the failure status. The field will only be
    # populated if `Status` is `FAILED_START` or `FAILED_STOP`.
    member failure_reason : ::String, "FailureReason"

    # The Amazon Web Services Region that is designated as the home region
    # for multi-region telemetry evaluation. The home region is the single
    # management point for all multi-region operations on this account. This
    # field is only present when multi-region telemetry evaluation is
    # active.
    member home_region : ::String, "HomeRegion"

    # A list of per-region telemetry evaluation statuses. Each entry
    # indicates the evaluation status for a specific spoke region included
    # in the multi-region configuration. This field is only present when
    # multi-region telemetry evaluation is active.
    member region_statuses : ::Array(AWS::ObservabilityAdmin::RegionStatus), "RegionStatuses"

    define_shape_methods
  end

  class GetTelemetryPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the telemetry pipeline to retrieve.
    member pipeline_identifier : ::String, "PipelineIdentifier", required: true

    define_shape_methods
  end

  class GetTelemetryPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The complete telemetry pipeline resource information, including
    # configuration, status, and metadata.
    member pipeline : AWS::ObservabilityAdmin::TelemetryPipeline, "Pipeline"

    define_shape_methods
  end

  class GetTelemetryRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the organization telemetry rule to
    # retrieve.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    define_shape_methods
  end

  class GetTelemetryRuleForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the organization telemetry rule.
    member rule_name : ::String, "RuleName"

    # The Amazon Resource Name (ARN) of the organization telemetry rule.
    member rule_arn : ::String, "RuleArn"

    # The timestamp when the organization telemetry rule was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The timestamp when the organization telemetry rule was last updated.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The configuration details of the organization telemetry rule.
    member telemetry_rule : AWS::ObservabilityAdmin::TelemetryRule, "TelemetryRule"

    # The Amazon Web Services Region where the organization telemetry rule
    # was originally created. For replicated rules in spoke regions, this
    # indicates the region that manages the rule. For rules created without
    # multi-region scope, this field is not present.
    member home_region : ::String, "HomeRegion"

    # Indicates whether this organization telemetry rule is a replica that
    # was created in this region through multi-region fan-out from the home
    # region. Replicated rules cannot be directly updated or deleted in the
    # spoke region. To modify a replicated rule, make changes in the home
    # region.
    member is_replicated : ::Bool, "IsReplicated"

    # A list of per-region replication statuses for the organization
    # telemetry rule. Each entry indicates the replication status of the
    # rule in a specific spoke region. This field is only present for rules
    # created with multi-region scope.
    member region_statuses : ::Array(AWS::ObservabilityAdmin::RegionStatus), "RegionStatuses"

    define_shape_methods
  end

  class GetTelemetryRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the telemetry rule to retrieve.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    define_shape_methods
  end

  class GetTelemetryRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the telemetry rule.
    member rule_name : ::String, "RuleName"

    # The Amazon Resource Name (ARN) of the telemetry rule.
    member rule_arn : ::String, "RuleArn"

    # The timestamp when the telemetry rule was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The timestamp when the telemetry rule was last updated.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The configuration details of the telemetry rule.
    member telemetry_rule : AWS::ObservabilityAdmin::TelemetryRule, "TelemetryRule"

    # The Amazon Web Services Region where the telemetry rule was originally
    # created. For replicated rules in spoke regions, this indicates the
    # region that manages the rule. For rules created without multi-region
    # scope, this field is not present.
    member home_region : ::String, "HomeRegion"

    # Indicates whether this telemetry rule is a replica that was created in
    # this region through multi-region fan-out from the home region.
    # Replicated rules cannot be directly updated or deleted in the spoke
    # region. To modify a replicated rule, make changes in the home region.
    member is_replicated : ::Bool, "IsReplicated"

    # A list of per-region replication statuses for the telemetry rule. Each
    # entry indicates the replication status of the rule in a specific spoke
    # region. This field is only present for rules created with multi-region
    # scope.
    member region_statuses : ::Array(AWS::ObservabilityAdmin::RegionStatus), "RegionStatuses"

    define_shape_methods
  end

  class GetThirdPartyTelemetryEnrichmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the enrichment to return. You can specify one of the
    # following:
    #
    # - The name of the enrichment.
    # - The Amazon Resource Name (ARN) of the enrichment.
    member telemetry_enrichment_identifier : ::String, "TelemetryEnrichmentIdentifier", required: true

    define_shape_methods
  end

  class GetThirdPartyTelemetryEnrichmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enrichment.
    member name : ::String, "Name", required: true

    # **Required.**
    # The current status of the enrichment. Valid values:
    #
    # - `Initializing` - CloudWatch is setting up the enrichment. Some
    #   telemetry can be enriched before setup completes.
    # - `Running` - The enrichment is active.
    # - `Stopped` - The enrichment is stopped.
    # - `Impaired` - The enrichment has a problem. `StatusReason` describes
    #   the problem.
    member status : (AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetryEnrichmentStatus, required: true

    # **Required.**
    # The source configuration of the enrichment.
    member telemetry_source_configuration : AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput::Type, "TelemetrySourceConfiguration", converter: AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput, required: true

    # The Amazon Resource Name (ARN) of the enrichment.
    member arn : ::String, "Arn"

    # The reason for the current status. This field is present when the
    # status is `Impaired`.
    member status_reason : ::String, "StatusReason"

    # The tags associated with the enrichment.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::IntegrationStatus, IntegrationStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # Contains summary information about an S3 Table integration for listing
  # operations.
  class IntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the S3 Table integration.
    member arn : ::String, "Arn"

    # The current status of the S3 Table integration.
    member status : (AWS::ObservabilityAdmin::IntegrationStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::IntegrationStatus

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Indicates the request has failed to process because of an unknown server
  # error, exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message", http: true
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation cannot be completed on the specified resource in
  # the current state.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "Message"
  end

  # Condition that matches based on WAF rule labels, with label names
  # limited to 1024 characters.
  class LabelNameCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The label name to match, supporting alphanumeric characters,
    # underscores, hyphens, colons, and periods.
    member label_name : ::String, "LabelName"

    define_shape_methods
  end

  class ListCentralizationRulesForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string to filter organization centralization rules whose names begin
    # with the specified prefix.
    member rule_name_prefix : ::String, "RuleNamePrefix"

    # A flag determining whether to return organization centralization rules
    # from all regions or only the current region.
    member all_regions : ::Bool, "AllRegions"

    # The maximum number of organization centralization rules to return in a
    # single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCentralizationRulesForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of centralization rule summaries.
    member centralization_rule_summaries : ::Array(AWS::ObservabilityAdmin::CentralizationRuleSummary), "CentralizationRuleSummaries"

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of connectors to return in one call. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, returned by a previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The connectors in the account and Region.
    member connector_summaries : ::Array(AWS::ObservabilityAdmin::ConnectorSummary), "ConnectorSummaries", required: true

    # The token to use in the next call to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_summaries="
      @connector_summaries.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListDatasetIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDatasetIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dataset integrations in your account.
    member dataset_integration_summaries : ::Array(AWS::ObservabilityAdmin::DatasetIntegrationSummary), "DatasetIntegrationSummaries", required: true

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceTelemetryForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of Amazon Web Services accounts used to filter the resources to
    # those associated with the specified accounts.
    member account_identifiers : ::Array(::String), "AccountIdentifiers"

    # A string used to filter resources in the organization which have a
    # `ResourceIdentifier` starting with the `ResourceIdentifierPrefix`.
    member resource_identifier_prefix : ::String, "ResourceIdentifierPrefix"

    # A list of resource types used to filter resources in the organization.
    # If this parameter is provided, the service returns the resources in
    # the same order as specified in the request. Currently supported
    # resource types for discovery are:
    #
    # - `AWS::EC2::Instance`
    # - `AWS::EC2::VPC`
    # - `AWS::Lambda::Function`
    # - `AWS::EKS::Cluster`
    # - `AWS::WAFv2::WebACL`
    # - `AWS::ElasticLoadBalancingV2::LoadBalancer` (Network Load Balancers
    #   only)
    member resource_types : ::Array((AWS::ObservabilityAdmin::ResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::ObservabilityAdmin::Converters::ResourceType)

    # A key-value pair to filter resources in the organization based on the
    # telemetry type and the state of the telemetry configuration. The key
    # is the telemetry type and the value is the state.
    member telemetry_configuration_state : ::Hash((AWS::ObservabilityAdmin::TelemetryType | ::String), (AWS::ObservabilityAdmin::TelemetryState | ::String)), "TelemetryConfigurationState", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ObservabilityAdmin::TelemetryType, AWS::ObservabilityAdmin::Converters::TelemetryState)

    # A key-value pair to filter resources in the organization based on tags
    # associated with the resource. Fore more information about tags, see
    # [What are
    # tags?](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/what-are-tags.html)
    member resource_tags : ::Hash(::String, ::String), "ResourceTags"

    # A number field used to limit the number of results within the returned
    # list.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. A previous call
    # provides this token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceTelemetryForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of telemetry configurations for Amazon Web Services resources
    # supported by telemetry config in the organization.
    member telemetry_configurations : ::Array(AWS::ObservabilityAdmin::TelemetryConfiguration), "TelemetryConfigurations"

    # The token for the next set of items to return. A previous call
    # provides this token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceTelemetryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string used to filter resources which have a `ResourceIdentifier`
    # starting with the `ResourceIdentifierPrefix`.
    member resource_identifier_prefix : ::String, "ResourceIdentifierPrefix"

    # A list of resource types used to filter resources supported by
    # telemetry config. If this parameter is provided, the service returns
    # the resources in the same order as specified in the request. Currently
    # supported resource types for discovery are:
    #
    # - `AWS::EC2::Instance`
    # - `AWS::EC2::VPC`
    # - `AWS::Lambda::Function`
    # - `AWS::EKS::Cluster`
    # - `AWS::WAFv2::WebACL`
    # - `AWS::ElasticLoadBalancingV2::LoadBalancer` (Network Load Balancers
    #   only)
    member resource_types : ::Array((AWS::ObservabilityAdmin::ResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::ObservabilityAdmin::Converters::ResourceType)

    # A key-value pair to filter resources based on the telemetry type and
    # the state of the telemetry configuration. The key is the telemetry
    # type and the value is the state.
    member telemetry_configuration_state : ::Hash((AWS::ObservabilityAdmin::TelemetryType | ::String), (AWS::ObservabilityAdmin::TelemetryState | ::String)), "TelemetryConfigurationState", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ObservabilityAdmin::TelemetryType, AWS::ObservabilityAdmin::Converters::TelemetryState)

    # A key-value pair to filter resources based on tags associated with the
    # resource. For more information about tags, see [What are
    # tags?](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/what-are-tags.html)
    member resource_tags : ::Hash(::String, ::String), "ResourceTags"

    # A number field used to limit the number of results within the returned
    # list.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. A previous call
    # generates this token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceTelemetryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of telemetry configurations for Amazon Web Services resources
    # supported by telemetry config in the caller's account.
    member telemetry_configurations : ::Array(AWS::ObservabilityAdmin::TelemetryConfiguration), "TelemetryConfigurations"

    # The token for the next set of items to return. A previous call
    # generates this token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcesByConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector to use for the query. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the connector
    # - The ID of the connector
    member connector_identifier : ::String, "ConnectorIdentifier", required: true

    # **Required.**
    # What to list: one cloud provider, and one type of resource in that
    # provider.
    member selector : AWS::ObservabilityAdmin::ConnectorQuery::Type, "Selector", converter: AWS::ObservabilityAdmin::ConnectorQuery, required: true

    # The maximum number of results to return in one call. For an
    # `EventHubs` query, a page can contain more results than this value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, returned by a previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_identifier="
      @connector_identifier.inspect(io)
      io << ", selector="
      @selector.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListResourcesByConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results, in the same shape as the `Selector` that you specified.
    member results : AWS::ObservabilityAdmin::ConnectorQueryResults::Type, "Results", converter: AWS::ObservabilityAdmin::ConnectorQueryResults, required: true

    # The token to use in the next call to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      @results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListS3TableIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of S3 Table integrations to return in a single
    # call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListS3TableIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of S3 Table integration summaries containing key information
    # about each integration.
    member integration_summaries : ::Array(AWS::ObservabilityAdmin::IntegrationSummary), "IntegrationSummaries"

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the telemetry rule resource whose
    # tags you want to list.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of tags associated with the telemetry rule resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class ListTelemetryPipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of telemetry pipelines to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTelemetryPipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of telemetry pipeline summaries containing key information
    # about each pipeline.
    member pipeline_summaries : ::Array(AWS::ObservabilityAdmin::TelemetryPipelineSummary), "PipelineSummaries"

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTelemetryRulesForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string to filter organization telemetry rules whose names begin with
    # the specified prefix.
    member rule_name_prefix : ::String, "RuleNamePrefix"

    # The list of account IDs to filter organization telemetry rules by
    # their source accounts.
    member source_account_ids : ::Array(::String), "SourceAccountIds"

    # The list of organizational unit IDs to filter organization telemetry
    # rules by their source organizational units.
    member source_organization_unit_ids : ::Array(::String), "SourceOrganizationUnitIds"

    # The maximum number of organization telemetry rules to return in a
    # single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTelemetryRulesForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of organization telemetry rule summaries.
    member telemetry_rule_summaries : ::Array(AWS::ObservabilityAdmin::TelemetryRuleSummary), "TelemetryRuleSummaries"

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTelemetryRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string to filter telemetry rules whose names begin with the
    # specified prefix.
    member rule_name_prefix : ::String, "RuleNamePrefix"

    # The maximum number of telemetry rules to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTelemetryRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of telemetry rule summaries.
    member telemetry_rule_summaries : ::Array(AWS::ObservabilityAdmin::TelemetryRuleSummary), "TelemetryRuleSummaries"

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListThirdPartyTelemetryEnrichmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns only the enrichments that have this status. Valid values:
    #
    # - `Initializing` - CloudWatch is setting up the enrichment. Some
    #   telemetry can be enriched before setup completes.
    # - `Running` - The enrichment is active.
    # - `Stopped` - The enrichment is stopped.
    # - `Impaired` - The enrichment has a problem. `StatusReason` describes
    #   the problem.
    member status : (AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetryEnrichmentStatus

    # Returns only the enrichments for this third-party telemetry source.
    member telemetry_source : (AWS::ObservabilityAdmin::ThirdPartyTelemetrySource | ::String), "TelemetrySource", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetrySource

    # The maximum number of results to return in a single call. If you omit
    # this parameter, the operation returns up to 100 results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. A previous call generates this
    # token. If you omit this parameter, the operation returns the first
    # page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListThirdPartyTelemetryEnrichmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The enrichments in your account and Region.
    member telemetry_enrichments : ::Array(AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentSummary), "TelemetryEnrichments"

    # A token to resume pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The configuration parameters for log delivery, including `logType`
  # settings. Applies to resource types that support configurable log
  # delivery, such as Amazon Bedrock Knowledge Bases, Amazon Bedrock
  # AgentCore payment managers, Amazon Web Services Network Firewall
  # firewalls, Amazon Web Services Config configuration recorders, and
  # Elastic Load Balancing Application Load Balancers.
  class LogDeliveryParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The types of logs to collect from the resource.
    member log_types : ::Array((AWS::ObservabilityAdmin::LogType | ::String)), "LogTypes", converter: ::JSON::ArrayConverter(AWS::ObservabilityAdmin::Converters::LogType)

    define_shape_methods
  end

  # Configuration that specifies a naming pattern for destination log groups
  # created during centralization. The pattern supports static text and
  # dynamic variables that are replaced with source attributes when log
  # groups are created.
  class LogGroupNameConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pattern used to generate destination log group names during
    # centralization. The pattern can contain static text and dynamic
    # variables that are replaced with source attributes. If a variable
    # cannot be resolved, it inherits the value from its parent variable in
    # the hierarchy. The pattern must be between 1 and 512 characters.
    #
    # Supported variables:
    #
    # - **${source.logGroup}** — The original log group name from the
    #   source account.
    # - **${source.accountId}** — The Amazon Web Services account ID where
    #   the log originated.
    # - **${source.region}** — The Amazon Web Services Region where the
    #   log originated.
    # - **${source.org.id}** — The Amazon Web Services Organization ID of
    #   the source account.
    # - **${source.org.ouId}** — The organizational unit ID of the source
    #   account.
    # - **${source.org.rootId}** — The organization Root ID.
    # - **${source.org.path}** — The organizational path from account to
    #   root.
    member log_group_name_pattern : ::String, "LogGroupNamePattern", required: true

    define_shape_methods
  end

  # The following log types are supported for log delivery configuration:
  #
  # - APPLICATION_LOGS – Application-level logs.
  # - USAGE_LOGS – Resource usage logs.
  # - SECURITY_FINDING_LOGS – Security finding logs.
  # - ACCESS_LOGS – Access logs (such as Elastic Load Balancing access
  #   logs).
  # - CONNECTION_LOGS – Connection logs.
  # - S3_SERVER_ACCESS_LOGS – Amazon S3 server access logs.
  # - FLOW_LOGS – Amazon Web Services Network Firewall flow logs.
  # - ALERT_LOGS – Amazon Web Services Network Firewall alert logs.
  # - TLS_LOGS – Amazon Web Services Network Firewall TLS logs.
  # - AWS_CONFIG_CONFIGURATION_ITEM_LOGS – Amazon Web Services Config
  #   configuration item logs from customer-managed configuration recorders.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::LogType, LogType,
    {Application, "APPLICATION_LOGS", ""},
    {Usage, "USAGE_LOGS", ""},
    {SecurityFinding, "SECURITY_FINDING_LOGS", ""},
    {Access, "ACCESS_LOGS", ""},
    {Connection, "CONNECTION_LOGS", ""},
    {S3ServerAccess, "S3_SERVER_ACCESS_LOGS", ""},
    {AlbAccess, "ALB_ACCESS_LOGS", ""},
    {AlbConnection, "ALB_CONNECTION_LOGS", ""},
    {AlbHealthCheck, "ALB_HEALTH_CHECK_LOGS", ""},
    {Flow, "FLOW_LOGS", ""},
    {Alert, "ALERT_LOGS", ""},
    {Tls, "TLS_LOGS", ""},
    {AwsConfigConfigurationItem, "AWS_CONFIG_CONFIGURATION_ITEM_LOGS", ""},
  )

  # Configuration that determines which WAF log records to keep or drop
  # based on specified conditions.
  class LoggingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of filter conditions that determine log record handling
    # behavior.
    member filters : ::Array(AWS::ObservabilityAdmin::Filter), "Filters"

    # The default action (KEEP or DROP) for log records that don't match any
    # filter conditions.
    member default_behavior : (AWS::ObservabilityAdmin::FilterBehavior | ::String), "DefaultBehavior", converter: AWS::ObservabilityAdmin::Converters::FilterBehavior

    define_shape_methods
  end

  # Configuration for backing up centralized log data to a secondary region.
  class LogsBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Logs specific backup destination region within the primary destination
    # account to which log data should be centralized.
    member region : ::String, "Region", required: true

    # KMS Key ARN belonging to the primary destination account and backup
    # region, to encrypt newly created central log groups in the backup
    # destination.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # Configuration for encrypting centralized destination log groups. By
  # default, this configuration applies only to destination log groups whose
  # corresponding source log groups are encrypted using customer managed KMS
  # keys. To encrypt all destination log groups created by the rule, set
  # `EncryptionScope` to `NEW_DESTINATION_LOG_GROUPS`.
  class LogsEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration that determines the encryption strategy of the
    # destination log groups. CUSTOMER_MANAGED uses the configured KmsKeyArn
    # to encrypt newly created destination log groups.
    member encryption_strategy : (AWS::ObservabilityAdmin::EncryptionStrategy | ::String), "EncryptionStrategy", converter: AWS::ObservabilityAdmin::Converters::EncryptionStrategy, required: true

    # KMS Key ARN belonging to the primary destination account and region,
    # to encrypt newly created central log groups in the primary
    # destination.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Conflict resolution strategy for centralization if the encryption
    # strategy is set to CUSTOMER_MANAGED and the destination log group is
    # encrypted with an AWS_OWNED KMS Key. ALLOW lets centralization go
    # through while SKIP prevents centralization into the destination log
    # group.
    member encryption_conflict_resolution_strategy : (AWS::ObservabilityAdmin::EncryptionConflictResolutionStrategy | ::String), "EncryptionConflictResolutionStrategy", converter: AWS::ObservabilityAdmin::Converters::EncryptionConflictResolutionStrategy

    # Determines which newly created destination log groups are encrypted
    # with the configured `KmsKeyArn` when `EncryptionStrategy` is
    # `CUSTOMER_MANAGED`.
    #
    # If you set this to `ENCRYPTED_SOURCE_ONLY` (the default), only
    # destination log groups whose source log group is encrypted with a
    # customer managed KMS key use the configured `KmsKeyArn`. Destination
    # log groups derived from Amazon Web Services owned encrypted source log
    # groups remain Amazon Web Services owned encrypted.
    #
    # If you set this to `NEW_DESTINATION_LOG_GROUPS`, every new destination
    # log group created by this rule uses the configured `KmsKeyArn`,
    # regardless of the source log group's encryption posture.
    #
    # This field is not valid when `EncryptionStrategy` is `AWS_OWNED`.
    member encryption_scope : (AWS::ObservabilityAdmin::EncryptionScope | ::String), "EncryptionScope", converter: AWS::ObservabilityAdmin::Converters::EncryptionScope

    define_shape_methods
  end

  # Configuration for backing up centralized metrics data to a secondary
  # region.
  class MetricsBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Metrics specific backup destination region within the primary
    # destination account to which metrics data should be centralized.
    member region : ::String, "Region", required: true

    define_shape_methods
  end

  # Enumeration of supported enhanced monitoring levels for Amazon MSK
  # clusters: DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, and
  # PER_TOPIC_PER_PARTITION.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::MskEnhancedMonitoringLevel, MskEnhancedMonitoringLevel,
    {Default, "DEFAULT", ""},
    {PerBroker, "PER_BROKER", ""},
    {PerTopicPerBroker, "PER_TOPIC_PER_BROKER", ""},
    {PerTopicPerPartition, "PER_TOPIC_PER_PARTITION", ""},
  )

  # Configuration parameters for Amazon MSK cluster monitoring, including
  # enhanced monitoring level settings.
  class MskMonitoringParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The level of enhanced monitoring for the MSK cluster.
    member enhanced_monitoring : (AWS::ObservabilityAdmin::MskEnhancedMonitoringLevel | ::String), "EnhancedMonitoring", converter: AWS::ObservabilityAdmin::Converters::MskEnhancedMonitoringLevel

    define_shape_methods
  end

  # Enumeration of supported output formats for ELB access logs: PLAIN for
  # space-delimited format, JSON for structured JSON format.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::OutputFormat, OutputFormat,
    {Plain, "plain", ""},
    {Json, "json", ""},
  )

  # Contains the output from pipeline test operations, including processed
  # records and any errors encountered.
  class PipelineOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The processed record output from the pipeline test operation.
    member record : AWS::ObservabilityAdmin::Record, "Record"

    # Any error that occurred during the pipeline test operation for this
    # record.
    member error : AWS::ObservabilityAdmin::PipelineOutputError, "Error"

    define_shape_methods
  end

  # Contains detailed error information from pipeline test operations,
  # providing structured error responses for better debugging and
  # troubleshooting capabilities.
  class PipelineOutputError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed error message describing what went wrong during the
    # pipeline test operation for this record.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Configuration for backing up centralized profiles data to a secondary
  # Region.
  class ProfilesBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The backup Region for profiles, within the primary destination
    # account, to which the service centralizes profiles data.
    member region : ::String, "Region", required: true

    define_shape_methods
  end

  class PutConnectorTelemetryManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the connector
    # - The ID of the connector
    member connector_identifier : ::String, "ConnectorIdentifier", required: true

    # **Required.**
    # The telemetry manifest.
    member manifest : AWS::ObservabilityAdmin::TelemetryManifest, "Manifest", required: true

    # The version of the telemetry manifest that you expect to replace, as
    # returned by `GetConnectorTelemetryManifest`. Omit this value when you
    # create the first telemetry manifest. If the value doesn't match the
    # current version, the request fails with a `ConflictException`.
    member expected_version : ::Int64, "ExpectedVersion"

    # A unique, case-sensitive identifier that you provide to ensure the
    # operation completes no more than one time. If you use an Amazon Web
    # Services SDK, the SDK generates this value and reuses it on retries.
    # If this token matches a previous request with the same telemetry
    # manifest, the service returns the stored version without an error. If
    # you use the same token with a different telemetry manifest, the
    # service returns a `ValidationException`. This operation is idempotent
    # when you use the same token and parameters.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_identifier="
      @connector_identifier.inspect(io)
      io << ", manifest="
      @manifest.inspect(io)
      io << ", expected_version="
      @expected_version.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutConnectorTelemetryManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the telemetry manifest after this update.
    member version : ::Int64, "Version", required: true

    define_shape_methods
  end

  # Represents a test record structure used for pipeline testing operations
  # to validate data processing.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The data content of the test record used for pipeline validation.
    member data : ::String, "Data"

    # The type of the test record, indicating the format or category of the
    # data.
    member type_ : (AWS::ObservabilityAdmin::RecordFormat | ::String), "Type", converter: AWS::ObservabilityAdmin::Converters::RecordFormat

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::RecordFormat, RecordFormat,
    {String, "STRING", ""},
    {Json, "JSON", ""},
  )

  # Represents the status of a multi-region operation in a specific Amazon
  # Web Services Region. This structure is used to report per-region
  # progress for both telemetry evaluation and telemetry rule replication.
  class RegionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region code (for example, `eu-west-1` or
    # `us-west-2`) that this status applies to.
    member region : ::String, "Region"

    # The status of the operation in this region. For telemetry evaluation,
    # valid values include `STARTING`, `RUNNING`, and `FAILED_START`. For
    # telemetry rules, valid values include `PENDING`, `ACTIVE`, and
    # `FAILED`.
    member status : ::String, "Status"

    # The reason for a failure status in this region. This field is only
    # populated when `Status` indicates a failure.
    member failure_reason : ::String, "FailureReason"

    # The Amazon Resource Name (ARN) of the telemetry rule in this spoke
    # region. This field is only present for telemetry rule region statuses
    # and is populated when the rule has been successfully created in the
    # spoke region (status is `ACTIVE`).
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The identifier of the resource which could not be found.
    member resource_id : ::String, "ResourceId"

    # The type of the resource which could not be found.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource (such as a telemetry rule) could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::ResourceType, ResourceType,
    {AwsEc2Instance, "AWS::EC2::Instance", ""},
    {AwsEc2Vpc, "AWS::EC2::VPC", ""},
    {AwsLamdbaFunction, "AWS::Lambda::Function", ""},
    {AwsCloudtrail, "AWS::CloudTrail", ""},
    {AwsEksCluster, "AWS::EKS::Cluster", ""},
    {AwsWafV2WebAcl, "AWS::WAFv2::WebACL", ""},
    {AwsElbLoadbalancer, "AWS::ElasticLoadBalancingV2::LoadBalancer", ""},
    {AwsRoute53ResolverResolverEndpoint, "AWS::Route53Resolver::ResolverEndpoint", ""},
    {AwsBedrockAgentcoreRuntime, "AWS::BedrockAgentCore::Runtime", ""},
    {AwsBedrockAgentcoreBrowser, "AWS::BedrockAgentCore::Browser", ""},
    {AwsBedrockAgentcoreCodeInterpreter, "AWS::BedrockAgentCore::CodeInterpreter", ""},
    {AwsBedrockAgentcoreGateway, "AWS::BedrockAgentCore::Gateway", ""},
    {AwsBedrockAgentcoreMemory, "AWS::BedrockAgentCore::Memory", ""},
    {AwsBedrockAgentcoreWorkloadIdentity, "AWS::BedrockAgentCore::WorkloadIdentity", ""},
    {AwsBedrockAgentcorePaymentManager, "AWS::BedrockAgentCore::PaymentManager", ""},
    {AwsSecurityHub, "AWS::SecurityHub::Hub", ""},
    {AwsCloudfrontDistribution, "AWS::CloudFront::Distribution", ""},
    {AwsSecurityHubHubv2, "AWS::SecurityHub::HubV2", ""},
    {AwsOtelEnrichment, "AWS::CloudWatch::OTelEnrichment", ""},
    {AwsMskCluster, "AWS::MSK::Cluster", ""},
    {AwsS3Bucket, "AWS::S3::Bucket", ""},
    {AwsBedrockKnowledgebase, "AWS::Bedrock::KnowledgeBase", ""},
    {AwsXrayTransactionSearchConfig, "AWS::XRay::TransactionSearchConfig", ""},
    {AwsCloudwatchOmni, "AWS::CloudWatchOmni", ""},
    {AwsNetworkFirewallFirewall, "AWS::NetworkFirewall::Firewall", ""},
    {AwsConfigConfigurationRecorder, "AWS::Config::ConfigurationRecorder", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::RuleHealth, RuleHealth,
    {Healthy, "Healthy", ""},
    {Unhealthy, "Unhealthy", ""},
    {Provisioning, "Provisioning", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::SSEAlgorithm, SSEAlgorithm,
    {SseKms, "aws:kms", ""},
    {SseS3, "AES256", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The identifier of the resource which exceeds the service quota.
    member resource_id : ::String, "ResourceId"

    # The type of the resource which exceeds the service quota.
    member resource_type : ::String, "ResourceType"

    # The code for the service of the exceeded quota.
    member service_code : ::String, "ServiceCode"

    # The code for the exceeded service quota.
    member quota_code : ::String, "QuotaCode"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The requested operation would exceed the allowed quota for the specified
  # resource type.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message", http: true
  end

  # A setup artifact, which is one file in the requested format.
  class SetupArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The suggested file name, for example `main.bicep`.
    member file_name : ::String, "FileName", required: true

    # **Required.**
    # The content of the artifact.
    member content : ::String, "Content", required: true

    # **Required.**
    # The format of the artifact.
    member format : (AWS::ObservabilityAdmin::SetupFormat | ::String), "Format", converter: AWS::ObservabilityAdmin::Converters::SetupFormat, required: true

    # The content type of the artifact, for example `text/plain`.
    member content_type : ::String, "ContentType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::SetupFormat, SetupFormat,
    {Bicep, "BICEP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::SignalType, SignalType,
    {Log, "LOG", "Log signal type. The pipeline processes log records."},
    {Metric, "METRIC", "Metric signal type. The pipeline processes metric records."},
  )

  # Structure containing a name field limited to 64 characters for header or
  # query parameter identification.
  class SingleHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name value, limited to 64 characters.
    member name : ::String, "Name"

    define_shape_methods
  end

  # A list of source plugin types used in the pipeline configuration (such
  # as `cloudwatch_logs` or `s3`). Currently supports a single source per
  # pipeline, but is structured as a list to accommodate multiple pipelines
  # in the configuration.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The plugin name of the source, such as `cloudwatch_logs` or `s3`.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  # Configuration that enables centralization of the context graph for the
  # selected sources. Including this configuration in a rule's source opts
  # the rule into centralizing the context graph for the selected sources.
  class SourceContextGraphConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Configuration for selecting and handling source log groups for
  # centralization.
  class SourceLogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A strategy determining whether to centralize source log groups that
    # are encrypted with customer managed KMS keys (CMK). ALLOW will
    # consider CMK encrypted source log groups for centralization while SKIP
    # will skip CMK encrypted source log groups from centralization.
    member encrypted_log_group_strategy : (AWS::ObservabilityAdmin::EncryptedLogGroupStrategy | ::String), "EncryptedLogGroupStrategy", converter: AWS::ObservabilityAdmin::Converters::EncryptedLogGroupStrategy, required: true

    # The selection criteria that specifies which source log groups to
    # centralize. The selection criteria uses the same format as OAM link
    # filters.
    member log_group_selection_criteria : ::String, "LogGroupSelectionCriteria", default: "*"

    # The selection criteria that specifies which data sources to
    # centralize. The selection criteria uses the same filter expression
    # format as `LogGroupSelectionCriteria`, but operates on
    # `DataSourceName` and `DataSourceType` operands. When both
    # `LogGroupSelectionCriteria` and `DataSourceSelectionCriteria` are
    # specified, a log event must match both criteria to be centralized.
    member data_source_selection_criteria : ::String, "DataSourceSelectionCriteria"

    # Specifies whether this centralization rule centralizes log events with
    # data protection applied. If you don't specify this setting, or you set
    # it to `DISABLED`, the rule centralizes the original log events,
    # including any sensitive data that a data protection policy on the
    # source log group masks.
    #
    # When you set this to `ENABLED`, the rule centralizes the same masked
    # data that anyone in the source account without the `logs:Unmask`
    # permission sees. The rule doesn't copy the original values to the
    # destination, so you can't unmask them in the destination account. The
    # rule centralizes log events from source log groups that don't have a
    # data protection policy without changes.
    #
    # The setting applies only to log events that the rule centralizes after
    # you enable it. It doesn't change log events that the rule already
    # centralized.
    member centralize_with_data_protection : (AWS::ObservabilityAdmin::CentralizeWithDataProtection | ::String), "CentralizeWithDataProtection", converter: AWS::ObservabilityAdmin::Converters::CentralizeWithDataProtection

    define_shape_methods
  end

  # Configuration for selecting source metrics for centralization.
  class SourceMetricsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter expression that selects which source metrics to centralize.
    # Currently, only `*` (all metrics) is supported. Other values return a
    # validation error.
    member metrics_selection_criteria : ::String, "MetricsSelectionCriteria"

    define_shape_methods
  end

  # Configuration for selecting source profiles for centralization.
  class SourceProfilesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter expression that selects which source profiles to
    # centralize.
    member profiles_selection_criteria : ::String, "ProfilesSelectionCriteria"

    define_shape_methods
  end

  # A summary of source activation for an external-cloud telemetry pipeline,
  # with the number of active sources and the total number of discovered
  # sources.
  class SourceProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of discovered sources that are active and sending telemetry
    # to the pipeline.
    member active : ::Int32, "Active"

    # The total number of sources discovered for the pipeline.
    member total : ::Int32, "Total"

    define_shape_methods
  end

  class StartTelemetryEnrichmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the resource tags for telemetry feature after the start
    # operation (`Running`, `Stopped`, or `Impaired`).
    member status : (AWS::ObservabilityAdmin::TelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::TelemetryEnrichmentStatus

    # The Amazon Resource Name (ARN) of the Resource Explorer managed view
    # created for resource tags for telemetry.
    member aws_resource_explorer_managed_view_arn : ::String, "AwsResourceExplorerManagedViewArn"

    define_shape_methods
  end

  class StartTelemetryEvaluationForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional list of Amazon Web Services Regions to include in
    # multi-region telemetry evaluation for the organization. The current
    # region is always implicitly included and must not be specified in this
    # list. When provided, telemetry evaluation starts in the current region
    # and propagates to all specified regions for the organization. Mutually
    # exclusive with `AllRegions`. If neither `Regions` nor `AllRegions` is
    # provided, the operation applies only to the current region.
    member regions : ::Array(::String), "Regions"

    # If set to `true`, telemetry evaluation for the organization starts in
    # all Amazon Web Services Regions where Amazon CloudWatch Observability
    # Admin is available in the current partition. The current region
    # becomes the home region for managing multi-region evaluation for the
    # organization. When new regions become available, evaluation
    # automatically expands to include them. Mutually exclusive with
    # `Regions`.
    member all_regions : ::Bool, "AllRegions"

    define_shape_methods
  end

  class StartTelemetryEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional list of Amazon Web Services Regions to include in
    # multi-region telemetry evaluation. The current region is always
    # implicitly included and must not be specified in this list. When
    # provided, telemetry evaluation starts in the current region and
    # propagates to all specified regions. Mutually exclusive with
    # `AllRegions`. If neither `Regions` nor `AllRegions` is provided, the
    # operation applies only to the current region.
    member regions : ::Array(::String), "Regions"

    # If set to `true`, telemetry evaluation starts in all Amazon Web
    # Services Regions where Amazon CloudWatch Observability Admin is
    # available in the current partition. The current region becomes the
    # home region for managing multi-region evaluation. When new regions
    # become available, evaluation automatically expands to include them.
    # Mutually exclusive with `Regions`.
    member all_regions : ::Bool, "AllRegions"

    define_shape_methods
  end

  class StartTelemetryPipelineRefreshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the telemetry pipeline to refresh.
    member pipeline_identifier : ::String, "PipelineIdentifier", required: true

    define_shape_methods
  end

  class StartTelemetryPipelineRefreshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartThirdPartyTelemetryEnrichmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the enrichment. The name must be unique in your account and
    # Region. You can use the name instead of the ARN to identify the
    # enrichment in other operations.
    member name : ::String, "Name", required: true

    # **Required.**
    # The third-party telemetry source to collect resource metadata from.
    # Specify exactly one telemetry source.
    member telemetry_source_configuration : AWS::ObservabilityAdmin::TelemetrySourceConfigurationInput::Type, "TelemetrySourceConfiguration", converter: AWS::ObservabilityAdmin::TelemetrySourceConfigurationInput, required: true

    # The tags to associate with the enrichment resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class StartThirdPartyTelemetryEnrichmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the enrichment.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the enrichment.
    member name : ::String, "Name", required: true

    # **Required.**
    # The status of the enrichment after the start operation. Valid values:
    #
    # - `Initializing` - CloudWatch is setting up the enrichment. Some
    #   telemetry can be enriched before setup completes.
    # - `Running` - The enrichment is active.
    # - `Stopped` - The enrichment is stopped.
    # - `Impaired` - The enrichment has a problem. `StatusReason` describes
    #   the problem.
    member status : (AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetryEnrichmentStatus, required: true

    # **Required.**
    # The source configuration of the enrichment.
    member telemetry_source_configuration : AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput::Type, "TelemetrySourceConfiguration", converter: AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput, required: true

    # The reason for the current status. This field is present when the
    # status is `Impaired`.
    member status_reason : ::String, "StatusReason"

    # The tags associated with the enrichment.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::Status, Status,
    {NotStarted, "NOT_STARTED", ""},
    {Starting, "STARTING", ""},
    {FailedStart, "FAILED_START", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {FailedStop, "FAILED_STOP", ""},
    {Stopped, "STOPPED", ""},
  )

  class StopTelemetryEnrichmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the resource tags for telemetry feature after the stop
    # operation (`Running`, `Stopped`, or `Impaired`).
    member status : (AWS::ObservabilityAdmin::TelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::TelemetryEnrichmentStatus

    define_shape_methods
  end

  class StopThirdPartyTelemetryEnrichmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the enrichment to stop. You can specify one of the
    # following:
    #
    # - The name of the enrichment.
    # - The Amazon Resource Name (ARN) of the enrichment.
    member telemetry_enrichment_identifier : ::String, "TelemetryEnrichmentIdentifier", required: true

    define_shape_methods
  end

  class StopThirdPartyTelemetryEnrichmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the enrichment.
    member name : ::String, "Name", required: true

    # **Required.**
    # The third-party telemetry source of the enrichment.
    member telemetry_source : (AWS::ObservabilityAdmin::ThirdPartyTelemetrySource | ::String), "TelemetrySource", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetrySource, required: true

    # **Required.**
    # The status of the enrichment after the stop operation. Valid values:
    #
    # - `Initializing` - CloudWatch is setting up the enrichment. Some
    #   telemetry can be enriched before setup completes.
    # - `Running` - The enrichment is active.
    # - `Stopped` - The enrichment is stopped.
    # - `Impaired` - The enrichment has a problem. `StatusReason` describes
    #   the problem.
    member status : (AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetryEnrichmentStatus, required: true

    # The reason for the current status. This field is present when the
    # status is `Impaired`.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  # The strategy for resolving tag conflicts between source and destination
  # log groups.
  #
  # - `ADD_ONLY` – Only adds new tags from the source without modifying
  #   existing destination tags.
  # - `UPDATE_SYNC` – Adds new tags and updates existing tags from the
  #   source. Does not remove destination tags that are absent from the
  #   source.
  # - `IN_SYNC` – Keeps destination tags fully synchronized with source
  #   tags, including removing destination tags that do not exist on the
  #   source.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TagConflictResolutionStrategy, TagConflictResolutionStrategy,
    {InSync, "IN_SYNC", ""},
    {AddOnly, "ADD_ONLY", ""},
    {UpdateSync, "UPDATE_SYNC", ""},
  )

  # A tag filter. A resource matches only if it has the tag. Filters for
  # different tag keys must all match; for one tag key, any of the values
  # can match.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key. Up to 512 characters. The characters < > % & \ ? / $ { }
    # ' " ` and control characters aren't allowed.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag values to match. A resource matches if it has any of these
    # values for the tag key.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Specifies configuration for propagating resource tags from source log
  # groups to centralized destination log groups. The service uses a
  # customer-managed IAM role in the destination account to add, update, and
  # remove tags on destination log groups.
  class TagPropagationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of a customer-managed IAM role in the destination account. The
    # service assumes this role to propagate tags to destination log groups.
    # You must have `iam:PassRole` permission on this role.
    member destination_role_arn : ::String, "DestinationRoleArn", required: true

    # The strategy for resolving conflicts when a tag key exists on both the
    # source and destination log groups. If not specified, defaults to
    # `UPDATE_SYNC`.
    #
    # - `ADD_ONLY` – Only adds new tags from the source without modifying
    #   existing destination tags.
    # - `UPDATE_SYNC` – Adds new tags and updates existing tags from the
    #   source. Does not remove destination tags that are absent from the
    #   source.
    # - `IN_SYNC` – Keeps destination tags fully synchronized with source
    #   tags, including removing destination tags that do not exist on the
    #   source.
    member tag_conflict_resolution_strategy : (AWS::ObservabilityAdmin::TagConflictResolutionStrategy | ::String), "TagConflictResolutionStrategy", converter: AWS::ObservabilityAdmin::Converters::TagConflictResolutionStrategy

    define_shape_methods
  end

  # The reason tag propagation is unhealthy for a centralization rule.
  #
  # - `RoleNotAssumable` – The service cannot assume the destination role
  #   due to a trust policy or external ID misconfiguration.
  # - `RoleLacksPermissions` – The role was assumed successfully but the
  #   tag API call was denied by the role's permissions policy.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TagPropagationFailureReason, TagPropagationFailureReason,
    {RoleNotAssumable, "RoleNotAssumable", ""},
    {RoleLacksPermissions, "RoleLacksPermissions", ""},
  )

  # The health status of tag propagation for a centralization rule. This
  # status is independent of the overall `RuleHealth` for log delivery.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TagPropagationStatus, TagPropagationStatus,
    {Healthy, "Healthy", ""},
    {Unhealthy, "Unhealthy", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the telemetry rule resource to tag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The key-value pairs to add or update for the telemetry rule resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # A model representing the state of a resource within an account according
  # to telemetry config.
  class TelemetryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID which contains the resource managed in telemetry
    # configuration. An example of a valid account ID is `012345678901`.
    member account_identifier : ::String, "AccountIdentifier"

    # The configuration state for the resource, for example `{ Logs:
    # NotApplicable; Metrics: Enabled; Traces: NotApplicable; Insights:
    # NotApplicable; }`.
    member telemetry_configuration_state : ::Hash((AWS::ObservabilityAdmin::TelemetryType | ::String), (AWS::ObservabilityAdmin::TelemetryState | ::String)), "TelemetryConfigurationState", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ObservabilityAdmin::TelemetryType, AWS::ObservabilityAdmin::Converters::TelemetryState)

    # The type of resource, for example `Amazon Web
    # Services::EC2::Instance`, or `Amazon Web Services::EKS::Cluster`, etc.
    member resource_type : (AWS::ObservabilityAdmin::ResourceType | ::String), "ResourceType", converter: AWS::ObservabilityAdmin::Converters::ResourceType

    # The identifier of the resource, for example for Amazon VPC, it would
    # be `vpc-1a2b3c4d5e6f1a2b3`.
    member resource_identifier : ::String, "ResourceIdentifier"

    # Tags associated with the resource, for example `{ Name:
    # "ExampleInstance", Environment: "Development" }`.
    member resource_tags : ::Hash(::String, ::String), "ResourceTags"

    # The timestamp of the last change to the telemetry configuration for
    # the resource. For example, `1728679196318`.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    member telemetry_source_type : (AWS::ObservabilityAdmin::TelemetrySourceType | ::String), "TelemetrySourceType", converter: AWS::ObservabilityAdmin::Converters::TelemetrySourceType

    define_shape_methods
  end

  # Configuration specifying where and how telemetry data should be
  # delivered for Amazon Web Services resources.
  class TelemetryDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of destination for the telemetry data (e.g., "Amazon
    # CloudWatch Logs", "S3").
    member destination_type : (AWS::ObservabilityAdmin::DestinationType | ::String), "DestinationType", converter: AWS::ObservabilityAdmin::Converters::DestinationType

    # The pattern used to generate the destination path or name, supporting
    # macros like <resourceId> and <accountId>.
    member destination_pattern : ::String, "DestinationPattern"

    # The number of days to retain the telemetry data in the destination.
    member retention_in_days : ::Int32, "RetentionInDays"

    # Configuration parameters specific to VPC Flow Logs when VPC is the
    # resource type.
    member vpc_flow_log_parameters : AWS::ObservabilityAdmin::VPCFlowLogParameters, "VPCFlowLogParameters"

    # Configuration parameters specific to Amazon Web Services CloudTrail
    # when CloudTrail is the source type.
    member cloudtrail_parameters : AWS::ObservabilityAdmin::CloudtrailParameters, "CloudtrailParameters"

    # Configuration parameters specific to ELB load balancer logging when
    # ELB is the resource type.
    member elb_load_balancer_logging_parameters : AWS::ObservabilityAdmin::ELBLoadBalancerLoggingParameters, "ELBLoadBalancerLoggingParameters"

    # Configuration parameters specific to WAF logging when WAF is the
    # resource type.
    member waf_logging_parameters : AWS::ObservabilityAdmin::WAFLoggingParameters, "WAFLoggingParameters"

    # The configuration parameters for log delivery when the resource type
    # supports configurable log types, such as Amazon Bedrock Knowledge
    # Bases, Amazon Bedrock AgentCore payment managers, Amazon Web Services
    # Network Firewall firewalls, Amazon Web Services Config configuration
    # recorders, or Elastic Load Balancing Application Load Balancers.
    member log_delivery_parameters : AWS::ObservabilityAdmin::LogDeliveryParameters, "LogDeliveryParameters"

    # Configuration parameters specific to MSK monitoring when MSK is the
    # resource type.
    member msk_monitoring_parameters : AWS::ObservabilityAdmin::MskMonitoringParameters, "MskMonitoringParameters"

    # The Amazon Resource Name (ARN) of the customer-managed Amazon Web
    # Services KMS key used to encrypt the log groups created during
    # telemetry rule remediation.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TelemetryEnrichmentStatus, TelemetryEnrichmentStatus,
    {Running, "Running", ""},
    {Stopped, "Stopped", ""},
    {Impaired, "Impaired", ""},
  )

  # Declares which resources in a cloud provider to collect telemetry from
  # and which telemetry types to collect.
  class TelemetryManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resources to collect telemetry from and the telemetry types to
    # collect.
    member source : AWS::ObservabilityAdmin::TelemetryManifestSource::Type, "Source", converter: AWS::ObservabilityAdmin::TelemetryManifestSource, required: true

    # The choices for the infrastructure that the setup creates in your
    # cloud provider, such as the subscription that contains the Event Hubs
    # and their size. If you omit this value, the setup uses default
    # settings. If an `AzureScopeItem` collects `ResourceLogs`, you must
    # specify at least the Azure `SubscriptionId`.
    member infrastructure : AWS::ObservabilityAdmin::TelemetryManifestInfrastructure::Type, "Infrastructure", converter: AWS::ObservabilityAdmin::TelemetryManifestInfrastructure

    define_shape_methods
  end

  # The choices for the infrastructure that the setup creates. Specify one
  # provider, which must match the provider in `Source`.
  module TelemetryManifestInfrastructure
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::ObservabilityAdmin::AzureInfrastructure},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The choices for the Azure infrastructure that the setup creates.
      class Azure
        getter value : AWS::ObservabilityAdmin::AzureInfrastructure

        def initialize(@value : AWS::ObservabilityAdmin::AzureInfrastructure)
        end

        include Readers
        override_variant_reader(as_azure, AWS::ObservabilityAdmin::AzureInfrastructure)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureInfrastructure.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, AWS::ObservabilityAdmin::AzureInfrastructure},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TelemetryManifestInfrastructure",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TelemetryManifestInfrastructure",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::TelemetryManifestInfrastructure::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::TelemetryManifestInfrastructure.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::TelemetryManifestInfrastructure.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::TelemetryManifestInfrastructure.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::TelemetryManifestInfrastructure.to_json(__v, json) } }
        end
      end
    end
  end

  # The resources to collect telemetry from, for one cloud provider. Specify
  # one provider.
  module TelemetryManifestSource
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, ::Array(AWS::ObservabilityAdmin::AzureScopeItem)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Azure scope items. Each `AzureScopeItem` specifies a set of Azure
      # resources and the telemetry types to collect from them. You can
      # specify up to 100 scope items.
      class Azure
        getter value : ::Array(AWS::ObservabilityAdmin::AzureScopeItem)

        def initialize(@value : ::Array(AWS::ObservabilityAdmin::AzureScopeItem))
        end

        include Readers
        override_variant_reader(as_azure, ::Array(AWS::ObservabilityAdmin::AzureScopeItem))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ObservabilityAdmin::AzureScopeItem
          pull.read_array { arr << AWS::ObservabilityAdmin::AzureScopeItem.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, ::Array(AWS::ObservabilityAdmin::AzureScopeItem)},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TelemetryManifestSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TelemetryManifestSource",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::TelemetryManifestSource::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::TelemetryManifestSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::TelemetryManifestSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::TelemetryManifestSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::TelemetryManifestSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a complete telemetry pipeline resource with configuration,
  # status, and metadata for data processing and transformation.
  class TelemetryPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the telemetry pipeline was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The timestamp when the telemetry pipeline was last updated.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The Amazon Resource Name (ARN) of the telemetry pipeline.
    member arn : ::String, "Arn"

    # The name of the telemetry pipeline.
    member name : ::String, "Name"

    # The configuration that defines how the telemetry pipeline processes
    # data.
    member configuration : AWS::ObservabilityAdmin::TelemetryPipelineConfiguration, "Configuration"

    # The current status of the telemetry pipeline.
    member status : (AWS::ObservabilityAdmin::TelemetryPipelineStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::TelemetryPipelineStatus

    # Additional information about the pipeline status, including reasons
    # for failure states.
    member status_reason : AWS::ObservabilityAdmin::TelemetryPipelineStatusReason, "StatusReason"

    # The key-value pairs associated with the telemetry pipeline resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The timestamp when the most recent refresh of the telemetry pipeline
    # started. This field is only present for external-cloud pipelines that
    # you have refreshed.
    member last_refresh_time_stamp : ::Int64, "LastRefreshTimeStamp"

    # The progress of source activation for the telemetry pipeline. This
    # field is only present for external-cloud pipelines.
    member source_progress : AWS::ObservabilityAdmin::SourceProgress, "SourceProgress"

    # A summary of the pipeline configuration components.
    member configuration_summary : AWS::ObservabilityAdmin::ConfigurationSummary, "ConfigurationSummary"

    define_shape_methods
  end

  # Defines the configuration for a pipeline, including how data flows from
  # sources through processors to destinations. The configuration is
  # specified in YAML format and must include a valid pipeline definition
  # with required source and sink components. This pipeline enables
  # end-to-end telemetry data collection, transformation, and delivery while
  # supporting optional processing steps and extensions for enhanced
  # functionality.
  #
  # The primary pipeline configuration section are:
  #
  # - **Source:** Defines where log data originates from (S3 buckets,
  #   CloudWatch Logs, third-party APIs). Each pipeline must have exactly
  #   one source.
  # - **Processors (optional):** Transform, parse, and enrich log data as it
  #   flows through the pipeline. Processors are applied sequentially in the
  #   order they are defined.
  # - **Sink:** Defines the destination where processed log data is sent.
  #   Each pipeline must have exactly one sink.
  # - **Extensions (optional):** Provide additional functionality such as
  #   Amazon Web Services Secrets Manager integration for credential
  #   management.
  #
  # For more details on each configuration section see [CloudWatch pipelines
  # User
  # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch-pipelines.html).
  # Additional comprehensive configuration examples can be found in the
  # [CreateTelemetryPipeline API
  # docs](https://docs.aws.amazon.com/cloudwatch/latest/observabilityadmin/API_CreateTelemetryPipeline.html#API_CreateTelemetryPipeline_Examples).
  class TelemetryPipelineConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pipeline configuration body that defines the data processing rules
    # and transformations.
    member body : ::String, "Body", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TelemetryPipelineStatus, TelemetryPipelineStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Provides detailed information about the status of a telemetry pipeline,
  # including reasons for specific states.
  class TelemetryPipelineStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the pipeline status reason, providing additional
    # context about the current state.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Contains summary information about a telemetry pipeline for listing
  # operations.
  class TelemetryPipelineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the telemetry pipeline was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The timestamp when the telemetry pipeline was last updated.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The Amazon Resource Name (ARN) of the telemetry pipeline.
    member arn : ::String, "Arn"

    # The name of the telemetry pipeline.
    member name : ::String, "Name"

    # The current status of the telemetry pipeline.
    member status : (AWS::ObservabilityAdmin::TelemetryPipelineStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::TelemetryPipelineStatus

    # The key-value pairs associated with the telemetry pipeline resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # A summary of the pipeline configuration components.
    member configuration_summary : AWS::ObservabilityAdmin::ConfigurationSummary, "ConfigurationSummary"

    define_shape_methods
  end

  # Defines how telemetry should be configured for specific Amazon Web
  # Services resources.
  class TelemetryRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of telemetry to collect (Logs, Metrics, Traces, or Insights).
    member telemetry_type : (AWS::ObservabilityAdmin::TelemetryType | ::String), "TelemetryType", converter: AWS::ObservabilityAdmin::Converters::TelemetryType, required: true

    # The type of Amazon Web Services resource to configure telemetry for
    # (for example, `AWS::EC2::VPC`, `AWS::EKS::Cluster`,
    # `AWS::ElasticLoadBalancingV2::LoadBalancer`,
    # `AWS::Bedrock::KnowledgeBase`,
    # `AWS::BedrockAgentCore::PaymentManager`,
    # `AWS::XRay::TransactionSearchConfig`, `AWS::CloudWatchOmni`,
    # `AWS::NetworkFirewall::Firewall`, or
    # `AWS::Config::ConfigurationRecorder`).
    member resource_type : (AWS::ObservabilityAdmin::ResourceType | ::String), "ResourceType", converter: AWS::ObservabilityAdmin::Converters::ResourceType

    # The specific telemetry source types to configure for the resource,
    # such as VPC_FLOW_LOGS or EKS_AUDIT_LOGS. TelemetrySourceTypes must be
    # correlated with the specific resource type.
    member telemetry_source_types : ::Array((AWS::ObservabilityAdmin::TelemetrySourceType | ::String)), "TelemetrySourceTypes", converter: ::JSON::ArrayConverter(AWS::ObservabilityAdmin::Converters::TelemetrySourceType)

    # Configuration specifying where and how the telemetry data should be
    # delivered.
    member destination_configuration : AWS::ObservabilityAdmin::TelemetryDestinationConfiguration, "DestinationConfiguration"

    # The organizational scope to which the rule applies, specified using
    # accounts or organizational units.
    member scope : ::String, "Scope"

    # Criteria for selecting which resources the rule applies to, such as
    # resource tags.
    member selection_criteria : ::String, "SelectionCriteria"

    # If set to `true`, Amazon CloudWatch Observability Admin detects and
    # remediates configuration drift in telemetry resources that it manages.
    # For example, if a VPC flow log's format, traffic type, or aggregation
    # interval no longer matches the rule's destination configuration, the
    # flow log is replaced with one that matches. Only Observability
    # Admin-managed resources are updated; customer-created resources are
    # never modified. Currently supported for `AWS::EC2::VPC` resources (VPC
    # flow logs).
    member allow_field_updates : ::Bool, "AllowFieldUpdates"

    # An optional list of Amazon Web Services Regions where this telemetry
    # rule should be replicated. When specified, the rule is created in the
    # home region and automatically replicated to all listed regions.
    # Mutually exclusive with `AllRegions`.
    member regions : ::Array(::String), "Regions"

    # If set to `true`, the telemetry rule is replicated to all Amazon Web
    # Services Regions where Amazon CloudWatch Observability Admin is
    # available in the current partition. When new regions become available,
    # the rule automatically replicates to them. Mutually exclusive with
    # `Regions`.
    member all_regions : ::Bool, "AllRegions"

    define_shape_methods
  end

  # A summary of a telemetry rule's key properties.
  class TelemetryRuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the telemetry rule.
    member rule_name : ::String, "RuleName"

    # The Amazon Resource Name (ARN) of the telemetry rule.
    member rule_arn : ::String, "RuleArn"

    # The timestamp when the telemetry rule was created.
    member created_time_stamp : ::Int64, "CreatedTimeStamp"

    # The timestamp when the telemetry rule was last modified.
    member last_update_time_stamp : ::Int64, "LastUpdateTimeStamp"

    # The type of Amazon Web Services resource the rule applies to.
    member resource_type : (AWS::ObservabilityAdmin::ResourceType | ::String), "ResourceType", converter: AWS::ObservabilityAdmin::Converters::ResourceType

    # The type of telemetry (Logs, Metrics, Traces, or Insights) the rule
    # configures.
    member telemetry_type : (AWS::ObservabilityAdmin::TelemetryType | ::String), "TelemetryType", converter: AWS::ObservabilityAdmin::Converters::TelemetryType

    # The types of telemetry sources configured for this rule, such as VPC
    # Flow Logs or EKS audit logs. TelemetrySourceTypes must be correlated
    # with the specific resource type.
    member telemetry_source_types : ::Array((AWS::ObservabilityAdmin::TelemetrySourceType | ::String)), "TelemetrySourceTypes", converter: ::JSON::ArrayConverter(AWS::ObservabilityAdmin::Converters::TelemetrySourceType)

    define_shape_methods
  end

  # The configuration of the third-party telemetry source that a new
  # enrichment collects resource metadata from. Specify exactly one member.
  module TelemetrySourceConfigurationInput
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a Microsoft Azure source.
      class Azure
        getter value : AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationInput

        def initialize(@value : AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationInput)
        end

        include Readers
        override_variant_reader(as_azure, AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationInput},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TelemetrySourceConfigurationInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TelemetrySourceConfigurationInput",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::TelemetrySourceConfigurationInput::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The third-party source configuration of an enrichment.
  module TelemetrySourceConfigurationOutput
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration of the Microsoft Azure source.
      class Azure
        getter value : AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationOutput

        def initialize(@value : AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_azure, AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Unknown

    define_variant_factories(
      {azure, Azure, AWS::ObservabilityAdmin::AzureTelemetrySourceConfigurationOutput},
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
                 when "Azure" then Variants::Azure.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TelemetrySourceConfigurationOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TelemetrySourceConfigurationOutput",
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
              in Variants::Azure then "Azure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ObservabilityAdmin::TelemetrySourceConfigurationOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ObservabilityAdmin::TelemetrySourceConfigurationOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the type of telemetry source for a resource, such as EKS
  # cluster logs.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TelemetrySourceType, TelemetrySourceType,
    {VpcFlowLogs, "VPC_FLOW_LOGS", ""},
    {Route53ResolverQueryLogs, "ROUTE53_RESOLVER_QUERY_LOGS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EksAuthenticatorLogs, "EKS_AUTHENTICATOR_LOGS", ""},
    {EksControllerManagerLogs, "EKS_CONTROLLER_MANAGER_LOGS", ""},
    {EksSchedulerLogs, "EKS_SCHEDULER_LOGS", ""},
    {EksApiLogs, "EKS_API_LOGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TelemetryState, TelemetryState,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
    {NotApplicable, "NotApplicable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::TelemetryType, TelemetryType,
    {Logs, "Logs", ""},
    {Metrics, "Metrics", ""},
    {Traces, "Traces", ""},
    {Insights, "Insights", ""},
  )

  class TestTelemetryPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sample records to process through the pipeline configuration for
    # testing purposes.
    member records : ::Array(AWS::ObservabilityAdmin::Record), "Records", required: true

    # **Required.**
    # The pipeline configuration to test with the provided sample records.
    member configuration : AWS::ObservabilityAdmin::TelemetryPipelineConfiguration, "Configuration", required: true

    # The type of telemetry signal to test. If not specified, defaults to
    # log processing.
    member signal_type : (AWS::ObservabilityAdmin::SignalType | ::String), "SignalType", converter: AWS::ObservabilityAdmin::Converters::SignalType

    define_shape_methods
  end

  class TestTelemetryPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The results of processing the test records through the pipeline
    # configuration, including any outputs or errors.
    member results : ::Array(AWS::ObservabilityAdmin::PipelineOutput), "Results"

    define_shape_methods
  end

  # The status of a third-party telemetry enrichment.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentStatus, ThirdPartyTelemetryEnrichmentStatus,
    {Initializing, "Initializing", "CloudWatch is setting up the enrichment. Some telemetry can be enriched\nbefore setup completes."},
    {Running, "Running", "The enrichment is active. CloudWatch adds resource metadata from the\ntelemetry source to your telemetry."},
    {Stopped, "Stopped", "The enrichment is stopped. CloudWatch no longer adds resource metadata\nfrom the telemetry source to your telemetry."},
    {Impaired, "Impaired", "The enrichment has a problem that prevents it from working as expected.\n`StatusReason` describes the problem."},
  )

  # Summary information about a third-party telemetry enrichment, as
  # returned by `ListThirdPartyTelemetryEnrichments`.
  class ThirdPartyTelemetryEnrichmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the enrichment.
    member name : ::String, "Name"

    # The third-party telemetry source of the enrichment.
    member telemetry_source : (AWS::ObservabilityAdmin::ThirdPartyTelemetrySource | ::String), "TelemetrySource", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetrySource

    # The current status of the enrichment. Valid values:
    #
    # - `Initializing` - CloudWatch is setting up the enrichment. Some
    #   telemetry can be enriched before setup completes.
    # - `Running` - The enrichment is active.
    # - `Stopped` - The enrichment is stopped.
    # - `Impaired` - The enrichment has a problem. `StatusReason` describes
    #   the problem.
    member status : (AWS::ObservabilityAdmin::ThirdPartyTelemetryEnrichmentStatus | ::String), "Status", converter: AWS::ObservabilityAdmin::Converters::ThirdPartyTelemetryEnrichmentStatus

    define_shape_methods
  end

  # A third-party telemetry source that can provide resource metadata.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::ThirdPartyTelemetrySource, ThirdPartyTelemetrySource,
    {Azure, "Azure", "`AZURE` - Microsoft Azure."},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request throughput limit was exceeded.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the telemetry rule resource to
    # remove tags from.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of tag keys to remove from the telemetry rule resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UpdateCentralizationRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the organization centralization rule
    # to update.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    # **Required.**
    # The configuration details for the organization-wide centralization
    # rule, including the source configuration and the destination
    # configuration to centralize telemetry data across the organization.
    member rule : AWS::ObservabilityAdmin::CentralizationRule, "Rule", required: true

    define_shape_methods
  end

  class UpdateCentralizationRuleForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated organization
    # centralization rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  class UpdateDatasetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset integration to update.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to associate with the
    # dataset integration.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  class UpdateDatasetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated dataset integration.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # updated dataset integration.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The timestamp when the dataset integration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the dataset integration was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateTelemetryPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the telemetry pipeline to update.
    member pipeline_identifier : ::String, "PipelineIdentifier", required: true

    # **Required.**
    # The new configuration for the telemetry pipeline, including updated
    # sources, processors, and destinations.
    member configuration : AWS::ObservabilityAdmin::TelemetryPipelineConfiguration, "Configuration", required: true

    define_shape_methods
  end

  class UpdateTelemetryPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTelemetryRuleForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the organization telemetry rule to
    # update.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    # **Required.**
    # The new configuration details for the organization telemetry rule,
    # including resource type, telemetry type, and destination
    # configuration.
    member rule : AWS::ObservabilityAdmin::TelemetryRule, "Rule", required: true

    define_shape_methods
  end

  class UpdateTelemetryRuleForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated organization telemetry
    # rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  class UpdateTelemetryRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (name or ARN) of the telemetry rule to update.
    member rule_identifier : ::String, "RuleIdentifier", required: true

    # **Required.**
    # The new configuration details for the telemetry rule.
    member rule : AWS::ObservabilityAdmin::TelemetryRule, "Rule", required: true

    define_shape_methods
  end

  class UpdateTelemetryRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated telemetry rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  # Configuration parameters specific to VPC Flow Logs.
  class VPCFlowLogParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The format in which VPC Flow Log entries should be logged.
    member log_format : ::String, "LogFormat"

    # The type of traffic to log (ACCEPT, REJECT, or ALL).
    member traffic_type : ::String, "TrafficType"

    # The maximum interval in seconds between the capture of flow log
    # records.
    member max_aggregation_interval : ::Int32, "MaxAggregationInterval"

    # The tag keys whose values are used to populate the Amazon EC2 tag
    # fields in the flow log records. This parameter is required when
    # `LogFormat` includes any of the following fields: `${interface-tag}`,
    # `${interface-tag-2}`, `${instance-tag}`, `${instance-tag-2}`,
    # `${asg-tag}`, or `${asg-tag-2}`.
    #
    # Specify one entry for each resource type whose tag fields are used in
    # `LogFormat`. Don't specify entries for resource types whose tag fields
    # aren't used.
    member tag_field_specifications : ::Array(AWS::ObservabilityAdmin::VPCFlowLogTagFieldSpecification), "TagFieldSpecifications"

    define_shape_methods
  end

  # Specifies the resource types whose tags can be included in flow log
  # records. Valid values are `network-interface`, `instance`, and
  # `auto-scaling-group`.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::VPCFlowLogTagFieldResourceType, VPCFlowLogTagFieldResourceType,
    {NetworkInterface, "network-interface", ""},
    {Instance, "instance", ""},
    {AutoScalingGroup, "auto-scaling-group", ""},
  )

  # Specifies the tag keys to include in the flow log records for one
  # resource type. The `ResourceType` field identifies the resource type,
  # and the `TagKeys` field lists the tag keys whose values are included.
  class VPCFlowLogTagFieldSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the resource type whose tags are included in the flow log
    # records. Each resource type can appear only once. Valid values are the
    # following:
    #
    # - `network-interface` - Used for `${interface-tag}` and
    #   `${interface-tag-2}`.
    # - `instance` - Used for `${instance-tag}` and `${instance-tag-2}`.
    # - `auto-scaling-group` - Used for `${asg-tag}` and `${asg-tag-2}`.
    member resource_type : (AWS::ObservabilityAdmin::VPCFlowLogTagFieldResourceType | ::String), "ResourceType", converter: AWS::ObservabilityAdmin::Converters::VPCFlowLogTagFieldResourceType, required: true

    # **Required.**
    # Specify one or two tag keys whose values are included in the flow log
    # records. The first key populates the first tag field of the resource
    # type, for example `${instance-tag}`. The second key populates the
    # second tag field, for example `${instance-tag-2}`.
    #
    # The number of keys must equal the number of tag fields for the
    # resource type in `LogFormat`. You can use the second tag field only
    # together with the first. Each key must be unique within the entry.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class ValidateTelemetryPipelineConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pipeline configuration to validate for syntax and compatibility.
    member configuration : AWS::ObservabilityAdmin::TelemetryPipelineConfiguration, "Configuration", required: true

    define_shape_methods
  end

  class ValidateTelemetryPipelineConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of validation errors found in the pipeline configuration, if
    # any.
    member errors : ::Array(AWS::ObservabilityAdmin::ValidationError), "Errors"

    define_shape_methods
  end

  # Represents a detailed validation error with message, reason, and field
  # mapping for comprehensive error reporting.
  class ValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message describing the validation issue.
    member message : ::String, "Message"

    # The reason code or category for the validation error.
    member reason : ::String, "Reason"

    # A mapping of field names to specific validation issues within the
    # configuration.
    member field_map : ::Hash(::String, ::String), "FieldMap"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The errors in the input which caused the exception.
    member errors : ::Array(AWS::ObservabilityAdmin::ValidationError), "Errors"

    define_shape_methods
  end

  # Indicates input validation failed. Check your request parameters and
  # retry the request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Enumeration of supported WAF log types. Currently only WAF_LOGS is
  # supported.
  ::AWS::Core.define_aws_enum(::AWS::ObservabilityAdmin::WAFLogType, WAFLogType,
    {WafLogs, "WAF_LOGS", ""},
  )

  # Configuration parameters for WAF logging, including redacted fields and
  # logging filters.
  class WAFLoggingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The fields to redact from WAF logs to protect sensitive information.
    member redacted_fields : ::Array(AWS::ObservabilityAdmin::FieldToMatch), "RedactedFields"

    # A filter configuration that determines which WAF log records to
    # include or exclude.
    member logging_filter : AWS::ObservabilityAdmin::LoggingFilter, "LoggingFilter"

    # The type of WAF logs to collect (currently supports WAF_LOGS).
    member log_type : (AWS::ObservabilityAdmin::WAFLogType | ::String), "LogType", converter: AWS::ObservabilityAdmin::Converters::WAFLogType

    define_shape_methods
  end
end
