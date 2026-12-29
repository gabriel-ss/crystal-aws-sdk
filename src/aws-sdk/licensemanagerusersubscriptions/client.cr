require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LicenseManagerUserSubscriptions
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "license-manager-user-subscriptions", sdk_id: "License Manager User Subscriptions")
    end

    # Associates the user to an EC2 instance to utilize user-based
    # subscriptions.
    #
    # **Note:**
    #
    # Your estimated bill for charges on the number of users and related
    # costs will take 48 hours to appear for billing periods that haven't
    # closed (marked as **Pending** billing status) in Amazon Web Services
    # Billing. For more information, see [Viewing your monthly
    # charges](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/invoice.html)
    # in the *Amazon Web Services Billing User Guide*.
    rest_operation associate_user, "AssociateUser", ::AWS::LicenseManagerUserSubscriptions::AssociateUserRequest, ::AWS::LicenseManagerUserSubscriptions::AssociateUserResponse, "POST", "/user/AssociateUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a network endpoint for the Remote Desktop Services (RDS)
    # license server.
    rest_operation create_license_server_endpoint, "CreateLicenseServerEndpoint", ::AWS::LicenseManagerUserSubscriptions::CreateLicenseServerEndpointRequest, ::AWS::LicenseManagerUserSubscriptions::CreateLicenseServerEndpointResponse, "POST", "/license-server/CreateLicenseServerEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a `LicenseServerEndpoint` resource.
    rest_operation delete_license_server_endpoint, "DeleteLicenseServerEndpoint", ::AWS::LicenseManagerUserSubscriptions::DeleteLicenseServerEndpointRequest, ::AWS::LicenseManagerUserSubscriptions::DeleteLicenseServerEndpointResponse, "POST", "/license-server/DeleteLicenseServerEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deregisters the Active Directory identity provider from License
    # Manager user-based subscriptions.
    rest_operation deregister_identity_provider, "DeregisterIdentityProvider", ::AWS::LicenseManagerUserSubscriptions::DeregisterIdentityProviderRequest, ::AWS::LicenseManagerUserSubscriptions::DeregisterIdentityProviderResponse, "POST", "/identity-provider/DeregisterIdentityProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Disassociates the user from an EC2 instance providing user-based
    # subscriptions.
    rest_operation disassociate_user, "DisassociateUser", ::AWS::LicenseManagerUserSubscriptions::DisassociateUserRequest, ::AWS::LicenseManagerUserSubscriptions::DisassociateUserResponse, "POST", "/user/DisassociateUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists the Active Directory identity providers for user-based
    # subscriptions.
    rest_operation list_identity_providers, "ListIdentityProviders", ::AWS::LicenseManagerUserSubscriptions::ListIdentityProvidersRequest, ::AWS::LicenseManagerUserSubscriptions::ListIdentityProvidersResponse, "POST", "/identity-provider/ListIdentityProviders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists the EC2 instances providing user-based subscriptions.
    rest_operation list_instances, "ListInstances", ::AWS::LicenseManagerUserSubscriptions::ListInstancesRequest, ::AWS::LicenseManagerUserSubscriptions::ListInstancesResponse, "POST", "/instance/ListInstances",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # List the Remote Desktop Services (RDS) License Server endpoints
    rest_operation list_license_server_endpoints, "ListLicenseServerEndpoints", ::AWS::LicenseManagerUserSubscriptions::ListLicenseServerEndpointsRequest, ::AWS::LicenseManagerUserSubscriptions::ListLicenseServerEndpointsResponse, "POST", "/license-server/ListLicenseServerEndpoints",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists the user-based subscription products available from an identity
    # provider.
    rest_operation list_product_subscriptions, "ListProductSubscriptions", ::AWS::LicenseManagerUserSubscriptions::ListProductSubscriptionsRequest, ::AWS::LicenseManagerUserSubscriptions::ListProductSubscriptionsResponse, "POST", "/user/ListProductSubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns the list of tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LicenseManagerUserSubscriptions::ListTagsForResourceRequest, ::AWS::LicenseManagerUserSubscriptions::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists user associations for an identity provider.
    rest_operation list_user_associations, "ListUserAssociations", ::AWS::LicenseManagerUserSubscriptions::ListUserAssociationsRequest, ::AWS::LicenseManagerUserSubscriptions::ListUserAssociationsResponse, "POST", "/user/ListUserAssociations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Registers an identity provider for user-based subscriptions.
    rest_operation register_identity_provider, "RegisterIdentityProvider", ::AWS::LicenseManagerUserSubscriptions::RegisterIdentityProviderRequest, ::AWS::LicenseManagerUserSubscriptions::RegisterIdentityProviderResponse, "POST", "/identity-provider/RegisterIdentityProvider",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts a product subscription for a user with the specified identity
    # provider.
    #
    # **Note:**
    #
    # Your estimated bill for charges on the number of users and related
    # costs will take 48 hours to appear for billing periods that haven't
    # closed (marked as **Pending** billing status) in Amazon Web Services
    # Billing. For more information, see [Viewing your monthly
    # charges](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/invoice.html)
    # in the *Amazon Web Services Billing User Guide*.
    rest_operation start_product_subscription, "StartProductSubscription", ::AWS::LicenseManagerUserSubscriptions::StartProductSubscriptionRequest, ::AWS::LicenseManagerUserSubscriptions::StartProductSubscriptionResponse, "POST", "/user/StartProductSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Stops a product subscription for a user with the specified identity
    # provider.
    rest_operation stop_product_subscription, "StopProductSubscription", ::AWS::LicenseManagerUserSubscriptions::StopProductSubscriptionRequest, ::AWS::LicenseManagerUserSubscriptions::StopProductSubscriptionResponse, "POST", "/user/StopProductSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::LicenseManagerUserSubscriptions::TagResourceRequest, ::AWS::LicenseManagerUserSubscriptions::TagResourceResponse, "PUT", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::LicenseManagerUserSubscriptions::UntagResourceRequest, ::AWS::LicenseManagerUserSubscriptions::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException]

    # Updates additional product configuration settings for the registered
    # identity provider.
    rest_operation update_identity_provider_settings, "UpdateIdentityProviderSettings", ::AWS::LicenseManagerUserSubscriptions::UpdateIdentityProviderSettingsRequest, ::AWS::LicenseManagerUserSubscriptions::UpdateIdentityProviderSettingsResponse, "POST", "/identity-provider/UpdateIdentityProviderSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_identity_providers_pages(input : ListIdentityProvidersRequest) : ::Iterator(ListIdentityProvidersResponse)
      Paginators::ListIdentityProviders.new(self, input)
    end

    define_kwargs_overload(:list_identity_providers_pages, ListIdentityProvidersRequest, ::Iterator(ListIdentityProvidersResponse))

    def list_identity_providers_each_item(input : ListIdentityProvidersRequest) : ::Iterator(IdentityProviderSummary)
      list_identity_providers_pages(input).flat_map do |page|
        page.identity_provider_summaries || ::Array(IdentityProviderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_providers_each_item, ListIdentityProvidersRequest, ::Iterator(IdentityProviderSummary))

    def list_instances_pages(input : ListInstancesRequest) : ::Iterator(ListInstancesResponse)
      Paginators::ListInstances.new(self, input)
    end

    define_kwargs_overload(:list_instances_pages, ListInstancesRequest, ::Iterator(ListInstancesResponse))

    def list_instances_each_item(input : ListInstancesRequest) : ::Iterator(InstanceSummary)
      list_instances_pages(input).flat_map do |page|
        page.instance_summaries || ::Array(InstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instances_each_item, ListInstancesRequest, ::Iterator(InstanceSummary))

    def list_license_server_endpoints_pages(input : ListLicenseServerEndpointsRequest) : ::Iterator(ListLicenseServerEndpointsResponse)
      Paginators::ListLicenseServerEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_license_server_endpoints_pages, ListLicenseServerEndpointsRequest, ::Iterator(ListLicenseServerEndpointsResponse))

    def list_license_server_endpoints_each_item(input : ListLicenseServerEndpointsRequest) : ::Iterator(LicenseServerEndpoint)
      list_license_server_endpoints_pages(input).flat_map do |page|
        page.license_server_endpoints || ::Array(LicenseServerEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_license_server_endpoints_each_item, ListLicenseServerEndpointsRequest, ::Iterator(LicenseServerEndpoint))

    def list_product_subscriptions_pages(input : ListProductSubscriptionsRequest) : ::Iterator(ListProductSubscriptionsResponse)
      Paginators::ListProductSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_product_subscriptions_pages, ListProductSubscriptionsRequest, ::Iterator(ListProductSubscriptionsResponse))

    def list_product_subscriptions_each_item(input : ListProductSubscriptionsRequest) : ::Iterator(ProductUserSummary)
      list_product_subscriptions_pages(input).flat_map do |page|
        page.product_user_summaries || ::Array(ProductUserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_product_subscriptions_each_item, ListProductSubscriptionsRequest, ::Iterator(ProductUserSummary))

    def list_user_associations_pages(input : ListUserAssociationsRequest) : ::Iterator(ListUserAssociationsResponse)
      Paginators::ListUserAssociations.new(self, input)
    end

    define_kwargs_overload(:list_user_associations_pages, ListUserAssociationsRequest, ::Iterator(ListUserAssociationsResponse))

    def list_user_associations_each_item(input : ListUserAssociationsRequest) : ::Iterator(InstanceUserSummary)
      list_user_associations_pages(input).flat_map do |page|
        page.instance_user_summaries || ::Array(InstanceUserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_associations_each_item, ListUserAssociationsRequest, ::Iterator(InstanceUserSummary))
    OPERATIONS = {
      {name: :associate_user, input: AssociateUserRequest, output: AssociateUserResponse, kind: :request},
      {name: :create_license_server_endpoint, input: CreateLicenseServerEndpointRequest, output: CreateLicenseServerEndpointResponse, kind: :request},
      {name: :delete_license_server_endpoint, input: DeleteLicenseServerEndpointRequest, output: DeleteLicenseServerEndpointResponse, kind: :request},
      {name: :deregister_identity_provider, input: DeregisterIdentityProviderRequest, output: DeregisterIdentityProviderResponse, kind: :request},
      {name: :disassociate_user, input: DisassociateUserRequest, output: DisassociateUserResponse, kind: :request},
      {name: :list_identity_providers, input: ListIdentityProvidersRequest, output: ListIdentityProvidersResponse, kind: :request},
      {name: :list_instances, input: ListInstancesRequest, output: ListInstancesResponse, kind: :request},
      {name: :list_license_server_endpoints, input: ListLicenseServerEndpointsRequest, output: ListLicenseServerEndpointsResponse, kind: :request},
      {name: :list_product_subscriptions, input: ListProductSubscriptionsRequest, output: ListProductSubscriptionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_user_associations, input: ListUserAssociationsRequest, output: ListUserAssociationsResponse, kind: :request},
      {name: :register_identity_provider, input: RegisterIdentityProviderRequest, output: RegisterIdentityProviderResponse, kind: :request},
      {name: :start_product_subscription, input: StartProductSubscriptionRequest, output: StartProductSubscriptionResponse, kind: :request},
      {name: :stop_product_subscription, input: StopProductSubscriptionRequest, output: StopProductSubscriptionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_identity_provider_settings, input: UpdateIdentityProviderSettingsRequest, output: UpdateIdentityProviderSettingsResponse, kind: :request},
    }
  end
end
