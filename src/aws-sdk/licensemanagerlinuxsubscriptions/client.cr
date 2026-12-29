require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LicenseManagerLinuxSubscriptions
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "license-manager-linux-subscriptions", sdk_id: "License Manager Linux Subscriptions")
    end

    # Remove a third-party subscription provider from the Bring Your Own
    # License (BYOL) subscriptions 			registered to your account.
    rest_operation deregister_subscription_provider, "DeregisterSubscriptionProvider", ::AWS::LicenseManagerLinuxSubscriptions::DeregisterSubscriptionProviderRequest, ::AWS::LicenseManagerLinuxSubscriptions::DeregisterSubscriptionProviderResponse, "POST", "/subscription/DeregisterSubscriptionProvider",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get details for a Bring Your Own License (BYOL) subscription that's
    # registered to your account.
    rest_operation get_registered_subscription_provider, "GetRegisteredSubscriptionProvider", ::AWS::LicenseManagerLinuxSubscriptions::GetRegisteredSubscriptionProviderRequest, ::AWS::LicenseManagerLinuxSubscriptions::GetRegisteredSubscriptionProviderResponse, "POST", "/subscription/GetRegisteredSubscriptionProvider",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Linux subscriptions service settings for your account.
    rest_operation get_service_settings, "GetServiceSettings", ::AWS::LicenseManagerLinuxSubscriptions::GetServiceSettingsRequest, ::AWS::LicenseManagerLinuxSubscriptions::GetServiceSettingsResponse, "POST", "/subscription/GetServiceSettings",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists the running Amazon EC2 instances that were discovered with
    # commercial Linux subscriptions.
    rest_operation list_linux_subscription_instances, "ListLinuxSubscriptionInstances", ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionInstancesRequest, ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionInstancesResponse, "POST", "/subscription/ListLinuxSubscriptionInstances",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists the Linux subscriptions that have been discovered. If you have
    # linked your organization, the returned results will include data
    # aggregated across your accounts in Organizations.
    rest_operation list_linux_subscriptions, "ListLinuxSubscriptions", ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionsRequest, ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionsResponse, "POST", "/subscription/ListLinuxSubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # List Bring Your Own License (BYOL) subscription registration resources
    # for your account.
    rest_operation list_registered_subscription_providers, "ListRegisteredSubscriptionProviders", ::AWS::LicenseManagerLinuxSubscriptions::ListRegisteredSubscriptionProvidersRequest, ::AWS::LicenseManagerLinuxSubscriptions::ListRegisteredSubscriptionProvidersResponse, "POST", "/subscription/ListRegisteredSubscriptionProviders",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # List the metadata tags that are assigned to the 			specified Amazon
    # Web Services resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LicenseManagerLinuxSubscriptions::ListTagsForResourceRequest, ::AWS::LicenseManagerLinuxSubscriptions::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Register the supported third-party subscription provider for your
    # Bring Your Own License (BYOL) subscription.
    rest_operation register_subscription_provider, "RegisterSubscriptionProvider", ::AWS::LicenseManagerLinuxSubscriptions::RegisterSubscriptionProviderRequest, ::AWS::LicenseManagerLinuxSubscriptions::RegisterSubscriptionProviderResponse, "POST", "/subscription/RegisterSubscriptionProvider",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Add metadata tags to the specified Amazon Web Services resource.
    rest_operation tag_resource, "TagResource", ::AWS::LicenseManagerLinuxSubscriptions::TagResourceRequest, ::AWS::LicenseManagerLinuxSubscriptions::TagResourceResponse, "PUT", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Remove one or more metadata tag from the specified Amazon Web Services
    # resource.
    rest_operation untag_resource, "UntagResource", ::AWS::LicenseManagerLinuxSubscriptions::UntagResourceRequest, ::AWS::LicenseManagerLinuxSubscriptions::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException]

    # Updates the service settings for Linux subscriptions.
    rest_operation update_service_settings, "UpdateServiceSettings", ::AWS::LicenseManagerLinuxSubscriptions::UpdateServiceSettingsRequest, ::AWS::LicenseManagerLinuxSubscriptions::UpdateServiceSettingsResponse, "POST", "/subscription/UpdateServiceSettings",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    def list_linux_subscription_instances_pages(input : ListLinuxSubscriptionInstancesRequest) : ::Iterator(ListLinuxSubscriptionInstancesResponse)
      Paginators::ListLinuxSubscriptionInstances.new(self, input)
    end

    define_kwargs_overload(:list_linux_subscription_instances_pages, ListLinuxSubscriptionInstancesRequest, ::Iterator(ListLinuxSubscriptionInstancesResponse))

    def list_linux_subscription_instances_each_item(input : ListLinuxSubscriptionInstancesRequest) : ::Iterator(Instance)
      list_linux_subscription_instances_pages(input).flat_map do |page|
        page.instances || ::Array(Instance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_linux_subscription_instances_each_item, ListLinuxSubscriptionInstancesRequest, ::Iterator(Instance))

    def list_linux_subscriptions_pages(input : ListLinuxSubscriptionsRequest) : ::Iterator(ListLinuxSubscriptionsResponse)
      Paginators::ListLinuxSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_linux_subscriptions_pages, ListLinuxSubscriptionsRequest, ::Iterator(ListLinuxSubscriptionsResponse))

    def list_linux_subscriptions_each_item(input : ListLinuxSubscriptionsRequest) : ::Iterator(Subscription)
      list_linux_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_linux_subscriptions_each_item, ListLinuxSubscriptionsRequest, ::Iterator(Subscription))

    def list_registered_subscription_providers_pages(input : ListRegisteredSubscriptionProvidersRequest) : ::Iterator(ListRegisteredSubscriptionProvidersResponse)
      Paginators::ListRegisteredSubscriptionProviders.new(self, input)
    end

    define_kwargs_overload(:list_registered_subscription_providers_pages, ListRegisteredSubscriptionProvidersRequest, ::Iterator(ListRegisteredSubscriptionProvidersResponse))

    def list_registered_subscription_providers_each_item(input : ListRegisteredSubscriptionProvidersRequest) : ::Iterator(RegisteredSubscriptionProvider)
      list_registered_subscription_providers_pages(input).flat_map do |page|
        page.registered_subscription_providers || ::Array(RegisteredSubscriptionProvider?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registered_subscription_providers_each_item, ListRegisteredSubscriptionProvidersRequest, ::Iterator(RegisteredSubscriptionProvider))
    OPERATIONS = {
      {name: :deregister_subscription_provider, input: DeregisterSubscriptionProviderRequest, output: DeregisterSubscriptionProviderResponse, kind: :request},
      {name: :get_registered_subscription_provider, input: GetRegisteredSubscriptionProviderRequest, output: GetRegisteredSubscriptionProviderResponse, kind: :request},
      {name: :get_service_settings, input: GetServiceSettingsRequest, output: GetServiceSettingsResponse, kind: :request},
      {name: :list_linux_subscription_instances, input: ListLinuxSubscriptionInstancesRequest, output: ListLinuxSubscriptionInstancesResponse, kind: :request},
      {name: :list_linux_subscriptions, input: ListLinuxSubscriptionsRequest, output: ListLinuxSubscriptionsResponse, kind: :request},
      {name: :list_registered_subscription_providers, input: ListRegisteredSubscriptionProvidersRequest, output: ListRegisteredSubscriptionProvidersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_subscription_provider, input: RegisterSubscriptionProviderRequest, output: RegisterSubscriptionProviderResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_service_settings, input: UpdateServiceSettingsRequest, output: UpdateServiceSettingsResponse, kind: :request},
    }
  end
end
