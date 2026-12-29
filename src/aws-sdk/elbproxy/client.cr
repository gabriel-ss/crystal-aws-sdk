require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ELBProxy
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ELBProxy", "elb-proxy", config, signing_name: "elasticloadbalancing", sdk_id: "ELB Proxy")
    end

    private RETRYABLE_ERRORS_LISTPROXYVERSIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROXYVERSIONS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_TAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROXY                      = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_CREATEPROXY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROXY                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROXY                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROXY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROXY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROXIES                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROXIES                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATECERTIFICATE             = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_ASSOCIATECERTIFICATE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATECERTIFICATE          = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_DISASSOCIATECERTIFICATE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROXYATTRIBUTES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROXYATTRIBUTES              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROXYCONFIGURATIONCONTENTS    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROXYCONFIGURATIONCONTENTS   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROXYUPDATE                   = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_GETPROXYUPDATE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCERTIFICATEASSOCIATIONS      = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_LISTCERTIFICATEASSOCIATIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROXYUPDATES                 = ::Set(::String){"ThrottlingException", "InternalServerException"}
    private THROTTLING_ERRORS_LISTPROXYUPDATES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROXYATTRIBUTES            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROXYATTRIBUTES           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROXYCONFIGURATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROXYCONFIGURATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROXYNETWORKCONFIGURATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROXYNETWORKCONFIGURATION = ::Set(::String){"ThrottlingException"}
    # Lists the available proxy versions.
    cbor_operation list_proxy_versions, "ListProxyVersions", ::AWS::ELBProxy::ListProxyVersionsRequest, ::AWS::ELBProxy::ListProxyVersionsResponse,
      errors: [ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROXYVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTPROXYVERSIONS}

    # Lists the tags for the specified resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ELBProxy::ListTagsForResourceRequest, ::AWS::ELBProxy::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds the specified tags to the specified resource.
    cbor_operation tag_resource, "TagResource", ::AWS::ELBProxy::TagResourceRequest, ::AWS::ELBProxy::TagResourceResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified tags from the specified resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::ELBProxy::UntagResourceRequest, ::AWS::ELBProxy::UntagResourceResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a proxy. A proxy is a fully managed, Envoy-based proxy that
    # runs your Envoy configuration on Amazon EC2 instances inside your own
    # virtual private cloud (VPC). AWS provisions and scales the proxy,
    # upgrades the Envoy version, patches the operating system, and monitors
    # its health.
    cbor_operation create_proxy, "CreateProxy", ::AWS::ELBProxy::CreateProxyRequest, ::AWS::ELBProxy::CreateProxyResponse,
      errors: [AccessDeniedException, ConflictException, OperationNotPermittedException, ServiceQuotaExceededException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROXY, throttling_error_codes: THROTTLING_ERRORS_CREATEPROXY},
      idempotency_token: true

    # Retrieves information about the specified proxy.
    cbor_operation get_proxy, "GetProxy", ::AWS::ELBProxy::GetProxyRequest, ::AWS::ELBProxy::GetProxyResponse,
      errors: [ResourceNotFoundException, ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROXY, throttling_error_codes: THROTTLING_ERRORS_GETPROXY}

    # Deletes a proxy.
    cbor_operation delete_proxy, "DeleteProxy", ::AWS::ELBProxy::DeleteProxyRequest, ::AWS::ELBProxy::DeleteProxyResponse,
      errors: [OperationNotPermittedException, ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROXY, throttling_error_codes: THROTTLING_ERRORS_DELETEPROXY}

    # Lists the proxies owned by the caller account.
    cbor_operation list_proxies, "ListProxies", ::AWS::ELBProxy::ListProxiesRequest, ::AWS::ELBProxy::ListProxiesResponse,
      errors: [ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROXIES, throttling_error_codes: THROTTLING_ERRORS_LISTPROXIES}

    # Associates an ACM certificate with the specified Proxy.
    cbor_operation associate_certificate, "AssociateCertificate", ::AWS::ELBProxy::AssociateCertificateRequest, ::AWS::ELBProxy::AssociateCertificateResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATECERTIFICATE, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATECERTIFICATE}

    # Disassociates an ACM certificate from the specified proxy.
    cbor_operation disassociate_certificate, "DisassociateCertificate", ::AWS::ELBProxy::DisassociateCertificateRequest, ::AWS::ELBProxy::DisassociateCertificateResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATECERTIFICATE, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATECERTIFICATE}

    # Retrieves the attributes for the specified proxy.
    cbor_operation get_proxy_attributes, "GetProxyAttributes", ::AWS::ELBProxy::GetProxyAttributesRequest, ::AWS::ELBProxy::GetProxyAttributesResponse,
      errors: [ResourceNotFoundException, ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROXYATTRIBUTES, throttling_error_codes: THROTTLING_ERRORS_GETPROXYATTRIBUTES}

    # Retrieves the configuration file, the configuration archive, or both
    # for the specified proxy. This operation is separate from GetProxy so
    # that you can grant access to proxy metadata without granting access to
    # the configuration content.
    cbor_operation get_proxy_configuration_contents, "GetProxyConfigurationContents", ::AWS::ELBProxy::GetProxyConfigurationContentsRequest, ::AWS::ELBProxy::GetProxyConfigurationContentsResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPROXYCONFIGURATIONCONTENTS, throttling_error_codes: THROTTLING_ERRORS_GETPROXYCONFIGURATIONCONTENTS}

    # Retrieves information about the specified proxy update.
    cbor_operation get_proxy_update, "GetProxyUpdate", ::AWS::ELBProxy::GetProxyUpdateRequest, ::AWS::ELBProxy::GetProxyUpdateResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROXYUPDATE, throttling_error_codes: THROTTLING_ERRORS_GETPROXYUPDATE}

    # Lists the ACM certificate associations for the specified proxy.
    cbor_operation list_certificate_associations, "ListCertificateAssociations", ::AWS::ELBProxy::ListCertificateAssociationsRequest, ::AWS::ELBProxy::ListCertificateAssociationsResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCERTIFICATEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCERTIFICATEASSOCIATIONS}

    # Lists the updates for the specified proxy, most recently submitted
    # first.
    cbor_operation list_proxy_updates, "ListProxyUpdates", ::AWS::ELBProxy::ListProxyUpdatesRequest, ::AWS::ELBProxy::ListProxyUpdatesResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROXYUPDATES, throttling_error_codes: THROTTLING_ERRORS_LISTPROXYUPDATES}

    # Updates the attributes for the specified proxy.
    cbor_operation update_proxy_attributes, "UpdateProxyAttributes", ::AWS::ELBProxy::UpdateProxyAttributesRequest, ::AWS::ELBProxy::UpdateProxyAttributesResponse,
      errors: [ResourceNotFoundException, ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROXYATTRIBUTES, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROXYATTRIBUTES}

    # Updates the configuration for the specified proxy. You can update the
    # configuration file, the configuration archive, or both.
    cbor_operation update_proxy_configuration, "UpdateProxyConfiguration", ::AWS::ELBProxy::UpdateProxyConfigurationRequest, ::AWS::ELBProxy::UpdateProxyConfigurationResponse,
      errors: [AccessDeniedException, PriorRequestNotCompletedException, ResourceNotFoundException, ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROXYCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROXYCONFIGURATION}

    # Updates the network configuration for the specified proxy.
    cbor_operation update_proxy_network_configuration, "UpdateProxyNetworkConfiguration", ::AWS::ELBProxy::UpdateProxyNetworkConfigurationRequest, ::AWS::ELBProxy::UpdateProxyNetworkConfigurationResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROXYNETWORKCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROXYNETWORKCONFIGURATION}

    def list_proxy_versions_pages(input : ListProxyVersionsRequest) : ::Iterator(ListProxyVersionsResponse)
      Paginators::ListProxyVersions.new(self, input)
    end

    define_kwargs_overload(:list_proxy_versions_pages, ListProxyVersionsRequest, ::Iterator(ListProxyVersionsResponse))

    def list_proxy_versions_each_item(input : ListProxyVersionsRequest) : ::Iterator(ProxyVersionSummary)
      list_proxy_versions_pages(input).flat_map do |page|
        page.items || ::Array(ProxyVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_proxy_versions_each_item, ListProxyVersionsRequest, ::Iterator(ProxyVersionSummary))

    def list_proxies_pages(input : ListProxiesRequest) : ::Iterator(ListProxiesResponse)
      Paginators::ListProxies.new(self, input)
    end

    define_kwargs_overload(:list_proxies_pages, ListProxiesRequest, ::Iterator(ListProxiesResponse))

    def list_proxies_each_item(input : ListProxiesRequest) : ::Iterator(ProxySummary)
      list_proxies_pages(input).flat_map do |page|
        page.items || ::Array(ProxySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_proxies_each_item, ListProxiesRequest, ::Iterator(ProxySummary))

    def list_certificate_associations_pages(input : ListCertificateAssociationsRequest) : ::Iterator(ListCertificateAssociationsResponse)
      Paginators::ListCertificateAssociations.new(self, input)
    end

    define_kwargs_overload(:list_certificate_associations_pages, ListCertificateAssociationsRequest, ::Iterator(ListCertificateAssociationsResponse))

    def list_certificate_associations_each_item(input : ListCertificateAssociationsRequest) : ::Iterator(CertificateAssociation)
      list_certificate_associations_pages(input).flat_map do |page|
        page.items || ::Array(CertificateAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_associations_each_item, ListCertificateAssociationsRequest, ::Iterator(CertificateAssociation))

    def list_proxy_updates_pages(input : ListProxyUpdatesRequest) : ::Iterator(ListProxyUpdatesResponse)
      Paginators::ListProxyUpdates.new(self, input)
    end

    define_kwargs_overload(:list_proxy_updates_pages, ListProxyUpdatesRequest, ::Iterator(ListProxyUpdatesResponse))

    def list_proxy_updates_each_item(input : ListProxyUpdatesRequest) : ::Iterator(ProxyUpdateSummary)
      list_proxy_updates_pages(input).flat_map do |page|
        page.items || ::Array(ProxyUpdateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_proxy_updates_each_item, ListProxyUpdatesRequest, ::Iterator(ProxyUpdateSummary))

    def wait_until_proxy_active(input : GetProxyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetProxyResponse
      AWS::Waiters.poll(
        waiter_name: "ProxyActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetProxyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_proxy(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try(&.code).try { |__v| __v.to_s == "active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try(&.code).try { |__v| __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try(&.code).try { |__v| __v.to_s == "action-required" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetProxyResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_proxy_active, GetProxyRequest, GetProxyResponse)

    def wait_until_proxy_deleted(input : GetProxyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ProxyDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetProxyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_proxy(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_proxy_deleted, GetProxyRequest, ::Nil)

    def wait_until_proxy_update_complete(input : GetProxyUpdateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetProxyUpdateResponse
      AWS::Waiters.poll(
        waiter_name: "ProxyUpdateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetProxyUpdateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_proxy_update(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try(&.propagation_status).try { |__v| __v.to_s == "complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try(&.propagation_status).try { |__v| __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try(&.propagation_status).try { |__v| __v.to_s == "cancelled" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try(&.propagation_status).try { |__v| __v.to_s == "skipped" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try(&.validation_status).try { |__v| __v.to_s == "invalid" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetProxyUpdateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_proxy_update_complete, GetProxyUpdateRequest, GetProxyUpdateResponse)
    OPERATIONS = {
      {name: :list_proxy_versions, input: ListProxyVersionsRequest, output: ListProxyVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_proxy, input: CreateProxyRequest, output: CreateProxyResponse, kind: :request},
      {name: :get_proxy, input: GetProxyRequest, output: GetProxyResponse, kind: :request},
      {name: :delete_proxy, input: DeleteProxyRequest, output: DeleteProxyResponse, kind: :request},
      {name: :list_proxies, input: ListProxiesRequest, output: ListProxiesResponse, kind: :request},
      {name: :associate_certificate, input: AssociateCertificateRequest, output: AssociateCertificateResponse, kind: :request},
      {name: :disassociate_certificate, input: DisassociateCertificateRequest, output: DisassociateCertificateResponse, kind: :request},
      {name: :get_proxy_attributes, input: GetProxyAttributesRequest, output: GetProxyAttributesResponse, kind: :request},
      {name: :get_proxy_configuration_contents, input: GetProxyConfigurationContentsRequest, output: GetProxyConfigurationContentsResponse, kind: :request},
      {name: :get_proxy_update, input: GetProxyUpdateRequest, output: GetProxyUpdateResponse, kind: :request},
      {name: :list_certificate_associations, input: ListCertificateAssociationsRequest, output: ListCertificateAssociationsResponse, kind: :request},
      {name: :list_proxy_updates, input: ListProxyUpdatesRequest, output: ListProxyUpdatesResponse, kind: :request},
      {name: :update_proxy_attributes, input: UpdateProxyAttributesRequest, output: UpdateProxyAttributesResponse, kind: :request},
      {name: :update_proxy_configuration, input: UpdateProxyConfigurationRequest, output: UpdateProxyConfigurationResponse, kind: :request},
      {name: :update_proxy_network_configuration, input: UpdateProxyNetworkConfigurationRequest, output: UpdateProxyNetworkConfigurationResponse, kind: :request},
    }
  end
end
