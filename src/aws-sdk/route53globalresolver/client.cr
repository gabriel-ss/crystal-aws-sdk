require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Route53GlobalResolver
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "route53globalresolver", sdk_id: "Route53GlobalResolver")
    end

    private RETRYABLE_ERRORS_DISASSOCIATEHOSTEDZONE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEHOSTEDZONE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSHAREDDNSVIEWS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSHAREDDNSVIEWS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSSOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSSOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSSOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSSOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCESSSOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCESSSOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSSOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCESSSOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSSOURCES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSSOURCES              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSTOKEN               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSTOKEN              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSTOKEN                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSTOKEN                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCESSTOKEN               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCESSTOKEN              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSTOKEN               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCESSTOKEN              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSTOKENS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSTOKENS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECORENETWORKENDPOINT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECORENETWORKENDPOINT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCORENETWORKENDPOINT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCORENETWORKENDPOINT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECORENETWORKENDPOINT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECORENETWORKENDPOINT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECORENETWORKENDPOINT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECORENETWORKENDPOINT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCORENETWORKENDPOINTS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCORENETWORKENDPOINTS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDNSVIEW                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDNSVIEW                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDNSVIEW                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDNSVIEW                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDNSVIEW                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDNSVIEW                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDNSVIEW                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDNSVIEW                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDNSVIEWS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDNSVIEWS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLEDNSVIEW                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLEDNSVIEW                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLEDNSVIEW                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLEDNSVIEW                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFIREWALLDOMAINLIST        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEFIREWALLDOMAINLIST       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFIREWALLDOMAINLIST           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFIREWALLDOMAINLIST          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFIREWALLDOMAINLIST        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEFIREWALLDOMAINLIST       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFIREWALLDOMAINLISTS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFIREWALLDOMAINLISTS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_IMPORTFIREWALLDOMAINS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_IMPORTFIREWALLDOMAINS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFIREWALLDOMAINS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFIREWALLDOMAINS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFIREWALLDOMAINS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEFIREWALLDOMAINS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFIREWALLRULE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEFIREWALLRULE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFIREWALLRULE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFIREWALLRULE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFIREWALLRULE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEFIREWALLRULE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFIREWALLRULE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEFIREWALLRULE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFIREWALLRULES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFIREWALLRULES              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHCREATEFIREWALLRULE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHCREATEFIREWALLRULE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETEFIREWALLRULE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDELETEFIREWALLRULE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATEFIREWALLRULE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATEFIREWALLRULE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGLOBALRESOLVER            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGLOBALRESOLVER           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGLOBALRESOLVER               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGLOBALRESOLVER              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGLOBALRESOLVER            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEGLOBALRESOLVER           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGLOBALRESOLVER            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGLOBALRESOLVER           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGLOBALRESOLVERS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGLOBALRESOLVERS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEHOSTEDZONE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEHOSTEDZONE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETHOSTEDZONEASSOCIATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETHOSTEDZONEASSOCIATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEHOSTEDZONEASSOCIATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEHOSTEDZONEASSOCIATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTHOSTEDZONEASSOCIATIONS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTHOSTEDZONEASSOCIATIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMANAGEDFIREWALLDOMAINLIST    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMANAGEDFIREWALLDOMAINLIST   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMANAGEDFIREWALLDOMAINLISTS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDFIREWALLDOMAINLISTS = ::Set(::String){"ThrottlingException"}
    # Disassociates a Route 53 private hosted zone from a Route 53 Global
    # Resolver resource.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation disassociate_hosted_zone, "DisassociateHostedZone", ::AWS::Route53GlobalResolver::DisassociateHostedZoneRequest, ::AWS::Route53GlobalResolver::DisassociateHostedZoneResponse, "DELETE", "/hosted-zone-associations/hosted-zone/{hostedZoneId}/resource-arn/{resourceArn+}", path_shape: "DisassociateHostedZoneInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEHOSTEDZONE, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEHOSTEDZONE}

    # Lists the DNS views that have been shared with your Amazon Web
    # Services account through Amazon Web Services Resource Access Manager
    # (Amazon Web Services RAM), with pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_shared_dns_views, "ListSharedDNSViews", ::AWS::Route53GlobalResolver::ListSharedDNSViewsRequest, ::AWS::Route53GlobalResolver::ListSharedDNSViewsResponse, "GET", "/shared-dns-views",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSHAREDDNSVIEWS, throttling_error_codes: THROTTLING_ERRORS_LISTSHAREDDNSVIEWS}

    # Lists the tags associated with a Route 53 Global Resolver resource.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Route53GlobalResolver::ListTagsForResourceRequest, ::AWS::Route53GlobalResolver::ListTagsForResourceResponse, "POST", "/get-all-tags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds or updates tags for a Route 53 Global Resolver resource. Tags are
    # key-value pairs that help you organize and identify your resources.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation tag_resource, "TagResource", ::AWS::Route53GlobalResolver::TagResourceRequest, ::AWS::Route53GlobalResolver::TagResourceResponse, "POST", "/tag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a Route 53 Global Resolver resource.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation untag_resource, "UntagResource", ::AWS::Route53GlobalResolver::UntagResourceRequest, ::AWS::Route53GlobalResolver::UntagResourceResponse, "POST", "/untag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates an access source for a DNS view. Access sources define IP
    # addresses or CIDR ranges that are allowed to send DNS queries to the
    # Route 53 Global Resolver, along with the permitted DNS protocols.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_access_source, "CreateAccessSource", ::AWS::Route53GlobalResolver::CreateAccessSourceRequest, ::AWS::Route53GlobalResolver::CreateAccessSourceResponse, "POST", "/access-sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSSOURCE, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSSOURCE},
      idempotency_token: true

    # Retrieves information about an access source.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_access_source, "GetAccessSource", ::AWS::Route53GlobalResolver::GetAccessSourceRequest, ::AWS::Route53GlobalResolver::GetAccessSourceResponse, "GET", "/access-sources/{accessSourceId}", path_shape: "GetAccessSourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSSOURCE, throttling_error_codes: THROTTLING_ERRORS_GETACCESSSOURCE}

    # Updates the configuration of an access source.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_access_source, "UpdateAccessSource", ::AWS::Route53GlobalResolver::UpdateAccessSourceRequest, ::AWS::Route53GlobalResolver::UpdateAccessSourceResponse, "PATCH", "/access-sources/{accessSourceId}", path_shape: "UpdateAccessSourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCESSSOURCE, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCESSSOURCE}

    # Deletes an access source. This operation cannot be undone.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_access_source, "DeleteAccessSource", ::AWS::Route53GlobalResolver::DeleteAccessSourceRequest, ::AWS::Route53GlobalResolver::DeleteAccessSourceResponse, "DELETE", "/access-sources/{accessSourceId}", path_shape: "DeleteAccessSourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSSOURCE, throttling_error_codes: THROTTLING_ERRORS_DELETEACCESSSOURCE}

    # Lists all access sources with pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_access_sources, "ListAccessSources", ::AWS::Route53GlobalResolver::ListAccessSourcesRequest, ::AWS::Route53GlobalResolver::ListAccessSourcesResponse, "GET", "/access-sources",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSSOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSSOURCES}

    # Creates an access token for a DNS view. Access tokens provide
    # token-based authentication for DNS-over-HTTPS (DoH) and DNS-over-TLS
    # (DoT) connections to the Route 53 Global Resolver.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_access_token, "CreateAccessToken", ::AWS::Route53GlobalResolver::CreateAccessTokenRequest, ::AWS::Route53GlobalResolver::CreateAccessTokenResponse, "POST", "/tokens/{dnsViewId}", path_shape: "CreateAccessTokenInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSTOKEN, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSTOKEN},
      idempotency_token: true

    # Retrieves information about an access token.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_access_token, "GetAccessToken", ::AWS::Route53GlobalResolver::GetAccessTokenRequest, ::AWS::Route53GlobalResolver::GetAccessTokenResponse, "GET", "/tokens/{accessTokenId}", path_shape: "GetAccessTokenInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETACCESSTOKEN, throttling_error_codes: THROTTLING_ERRORS_GETACCESSTOKEN}

    # Updates the configuration of an access token.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_access_token, "UpdateAccessToken", ::AWS::Route53GlobalResolver::UpdateAccessTokenRequest, ::AWS::Route53GlobalResolver::UpdateAccessTokenResponse, "PATCH", "/tokens/{accessTokenId}", path_shape: "UpdateAccessTokenInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCESSTOKEN, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCESSTOKEN}

    # Deletes an access token. This operation cannot be undone.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_access_token, "DeleteAccessToken", ::AWS::Route53GlobalResolver::DeleteAccessTokenRequest, ::AWS::Route53GlobalResolver::DeleteAccessTokenResponse, "DELETE", "/tokens/{accessTokenId}", path_shape: "DeleteAccessTokenInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSTOKEN, throttling_error_codes: THROTTLING_ERRORS_DELETEACCESSTOKEN}

    # Lists all access tokens for a DNS view with pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_access_tokens, "ListAccessTokens", ::AWS::Route53GlobalResolver::ListAccessTokensRequest, ::AWS::Route53GlobalResolver::ListAccessTokensResponse, "GET", "/tokens/dns-view/{dnsViewId}", path_shape: "ListAccessTokensInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSTOKENS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSTOKENS}

    # Creates a core network endpoint, which enables DNS resolution for
    # Amazon Web Services Cloud WAN core network segments. The endpoint
    # connects a Route 53 Global Resolver to an Amazon Web Services Cloud
    # WAN core network so that resources attached to the core network can
    # send DNS queries to the resolver.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions, but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_core_network_endpoint, "CreateCoreNetworkEndpoint", ::AWS::Route53GlobalResolver::CreateCoreNetworkEndpointRequest, ::AWS::Route53GlobalResolver::CreateCoreNetworkEndpointResponse, "POST", "/core-network-endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECORENETWORKENDPOINT, throttling_error_codes: THROTTLING_ERRORS_CREATECORENETWORKENDPOINT},
      idempotency_token: true

    # Retrieves information about a core network endpoint.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions, but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_core_network_endpoint, "GetCoreNetworkEndpoint", ::AWS::Route53GlobalResolver::GetCoreNetworkEndpointRequest, ::AWS::Route53GlobalResolver::GetCoreNetworkEndpointResponse, "GET", "/core-network-endpoints/{coreNetworkEndpointId}", path_shape: "GetCoreNetworkEndpointInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCORENETWORKENDPOINT, throttling_error_codes: THROTTLING_ERRORS_GETCORENETWORKENDPOINT}

    # Updates the configuration of a core network endpoint. You can change
    # the name and modify the IP addresses that the endpoint uses for DNS
    # resolution.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions, but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_core_network_endpoint, "UpdateCoreNetworkEndpoint", ::AWS::Route53GlobalResolver::UpdateCoreNetworkEndpointRequest, ::AWS::Route53GlobalResolver::UpdateCoreNetworkEndpointResponse, "PATCH", "/core-network-endpoints/{coreNetworkEndpointId}", path_shape: "UpdateCoreNetworkEndpointInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECORENETWORKENDPOINT, throttling_error_codes: THROTTLING_ERRORS_UPDATECORENETWORKENDPOINT}

    # Deletes a core network endpoint. This operation cannot be undone.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions, but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_core_network_endpoint, "DeleteCoreNetworkEndpoint", ::AWS::Route53GlobalResolver::DeleteCoreNetworkEndpointRequest, ::AWS::Route53GlobalResolver::DeleteCoreNetworkEndpointResponse, "DELETE", "/core-network-endpoints/{coreNetworkEndpointId}", path_shape: "DeleteCoreNetworkEndpointInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECORENETWORKENDPOINT, throttling_error_codes: THROTTLING_ERRORS_DELETECORENETWORKENDPOINT}

    # Lists the core network endpoints in your Amazon Web Services account,
    # with pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions, but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_core_network_endpoints, "ListCoreNetworkEndpoints", ::AWS::Route53GlobalResolver::ListCoreNetworkEndpointsRequest, ::AWS::Route53GlobalResolver::ListCoreNetworkEndpointsResponse, "GET", "/core-network-endpoints",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCORENETWORKENDPOINTS, throttling_error_codes: THROTTLING_ERRORS_LISTCORENETWORKENDPOINTS}

    # Creates a DNS view within a Route 53 Global Resolver. A DNS view
    # models end users, user groups, networks, and devices, and serves as a
    # parent resource that holds configurations controlling access,
    # authorization, DNS firewall rules, and forwarding rules.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_dns_view, "CreateDNSView", ::AWS::Route53GlobalResolver::CreateDNSViewRequest, ::AWS::Route53GlobalResolver::CreateDNSViewResponse, "POST", "/dns-views/{globalResolverId}", path_shape: "CreateDNSViewInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDNSVIEW, throttling_error_codes: THROTTLING_ERRORS_CREATEDNSVIEW},
      idempotency_token: true

    # Retrieves information about a DNS view.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_dns_view, "GetDNSView", ::AWS::Route53GlobalResolver::GetDNSViewRequest, ::AWS::Route53GlobalResolver::GetDNSViewResponse, "GET", "/dns-views/{dnsViewId}", path_shape: "GetDNSViewInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDNSVIEW, throttling_error_codes: THROTTLING_ERRORS_GETDNSVIEW}

    # Updates the configuration of a DNS view.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_dns_view, "UpdateDNSView", ::AWS::Route53GlobalResolver::UpdateDNSViewRequest, ::AWS::Route53GlobalResolver::UpdateDNSViewResponse, "PATCH", "/dns-views/{dnsViewId}", path_shape: "UpdateDNSViewInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDNSVIEW, throttling_error_codes: THROTTLING_ERRORS_UPDATEDNSVIEW}

    # Deletes a DNS view. This operation cannot be undone.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_dns_view, "DeleteDNSView", ::AWS::Route53GlobalResolver::DeleteDNSViewRequest, ::AWS::Route53GlobalResolver::DeleteDNSViewResponse, "DELETE", "/dns-views/{dnsViewId}", path_shape: "DeleteDNSViewInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDNSVIEW, throttling_error_codes: THROTTLING_ERRORS_DELETEDNSVIEW}

    # Lists all DNS views for a Route 53 Global Resolver with pagination
    # support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_dns_views, "ListDNSViews", ::AWS::Route53GlobalResolver::ListDNSViewsRequest, ::AWS::Route53GlobalResolver::ListDNSViewsResponse, "GET", "/dns-views/resolver/{globalResolverId}", path_shape: "ListDNSViewsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDNSVIEWS, throttling_error_codes: THROTTLING_ERRORS_LISTDNSVIEWS}

    # Disables a DNS view, preventing it from serving DNS queries.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation disable_dns_view, "DisableDNSView", ::AWS::Route53GlobalResolver::DisableDNSViewRequest, ::AWS::Route53GlobalResolver::DisableDNSViewResponse, "PATCH", "/dns-views/{dnsViewId}/disable", path_shape: "DisableDNSViewInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEDNSVIEW, throttling_error_codes: THROTTLING_ERRORS_DISABLEDNSVIEW}

    # Enables a disabled DNS view, allowing it to serve DNS queries again.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation enable_dns_view, "EnableDNSView", ::AWS::Route53GlobalResolver::EnableDNSViewRequest, ::AWS::Route53GlobalResolver::EnableDNSViewResponse, "PATCH", "/dns-views/{dnsViewId}/enable", path_shape: "EnableDNSViewInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLEDNSVIEW, throttling_error_codes: THROTTLING_ERRORS_ENABLEDNSVIEW}

    # Creates a firewall domain list. Domain lists are reusable sets of
    # domain specifications that you use in DNS firewall rules to allow,
    # block, or alert on DNS queries to specific domains.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_firewall_domain_list, "CreateFirewallDomainList", ::AWS::Route53GlobalResolver::CreateFirewallDomainListRequest, ::AWS::Route53GlobalResolver::CreateFirewallDomainListResponse, "POST", "/firewall-domain-lists/{globalResolverId}", path_shape: "CreateFirewallDomainListInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFIREWALLDOMAINLIST, throttling_error_codes: THROTTLING_ERRORS_CREATEFIREWALLDOMAINLIST},
      idempotency_token: true

    # Retrieves information about a firewall domain list.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_firewall_domain_list, "GetFirewallDomainList", ::AWS::Route53GlobalResolver::GetFirewallDomainListRequest, ::AWS::Route53GlobalResolver::GetFirewallDomainListResponse, "GET", "/firewall-domain-lists/{firewallDomainListId}", path_shape: "GetFirewallDomainListInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFIREWALLDOMAINLIST, throttling_error_codes: THROTTLING_ERRORS_GETFIREWALLDOMAINLIST}

    # Deletes a firewall domain list. This operation cannot be undone.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_firewall_domain_list, "DeleteFirewallDomainList", ::AWS::Route53GlobalResolver::DeleteFirewallDomainListRequest, ::AWS::Route53GlobalResolver::DeleteFirewallDomainListResponse, "DELETE", "/firewall-domain-lists/{firewallDomainListId}", path_shape: "DeleteFirewallDomainListInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFIREWALLDOMAINLIST, throttling_error_codes: THROTTLING_ERRORS_DELETEFIREWALLDOMAINLIST}

    # Lists all firewall domain lists for a Route 53 Global Resolver with
    # pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_firewall_domain_lists, "ListFirewallDomainLists", ::AWS::Route53GlobalResolver::ListFirewallDomainListsRequest, ::AWS::Route53GlobalResolver::ListFirewallDomainListsResponse, "GET", "/firewall-domain-lists",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFIREWALLDOMAINLISTS, throttling_error_codes: THROTTLING_ERRORS_LISTFIREWALLDOMAINLISTS}

    # Imports a list of domains from an Amazon S3 file into a firewall
    # domain list. The file should contain one domain per line.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation import_firewall_domains, "ImportFirewallDomains", ::AWS::Route53GlobalResolver::ImportFirewallDomainsRequest, ::AWS::Route53GlobalResolver::ImportFirewallDomainsResponse, "PATCH", "/firewall-domain-lists/{firewallDomainListId}/domains/s3_file_url", path_shape: "ImportFirewallDomainsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_IMPORTFIREWALLDOMAINS, throttling_error_codes: THROTTLING_ERRORS_IMPORTFIREWALLDOMAINS}

    # Lists all the domains in DNS Firewall domain list you have created.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_firewall_domains, "ListFirewallDomains", ::AWS::Route53GlobalResolver::ListFirewallDomainsRequest, ::AWS::Route53GlobalResolver::ListFirewallDomainsResponse, "GET", "/firewall-domain-lists/{firewallDomainListId}/domains", path_shape: "ListFirewallDomainsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFIREWALLDOMAINS, throttling_error_codes: THROTTLING_ERRORS_LISTFIREWALLDOMAINS}

    # Updates a DNS Firewall domain list from an array of specified domains.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_firewall_domains, "UpdateFirewallDomains", ::AWS::Route53GlobalResolver::UpdateFirewallDomainsRequest, ::AWS::Route53GlobalResolver::UpdateFirewallDomainsResponse, "PATCH", "/firewall-domain-lists/{firewallDomainListId}/domains", path_shape: "UpdateFirewallDomainsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFIREWALLDOMAINS, throttling_error_codes: THROTTLING_ERRORS_UPDATEFIREWALLDOMAINS}

    # Creates a DNS firewall rule. Firewall rules define actions (ALLOW,
    # BLOCK, or ALERT) to take on DNS queries that match specified domain
    # lists, managed domain lists, or advanced threat protections.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_firewall_rule, "CreateFirewallRule", ::AWS::Route53GlobalResolver::CreateFirewallRuleRequest, ::AWS::Route53GlobalResolver::CreateFirewallRuleResponse, "POST", "/firewall-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_CREATEFIREWALLRULE},
      idempotency_token: true

    # Retrieves information about a DNS firewall rule.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_firewall_rule, "GetFirewallRule", ::AWS::Route53GlobalResolver::GetFirewallRuleRequest, ::AWS::Route53GlobalResolver::GetFirewallRuleResponse, "GET", "/firewall-rules/{firewallRuleId}", path_shape: "GetFirewallRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_GETFIREWALLRULE}

    # Updates the configuration of a DNS firewall rule.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_firewall_rule, "UpdateFirewallRule", ::AWS::Route53GlobalResolver::UpdateFirewallRuleRequest, ::AWS::Route53GlobalResolver::UpdateFirewallRuleResponse, "PATCH", "/firewall-rules/{firewallRuleId}", path_shape: "UpdateFirewallRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_UPDATEFIREWALLRULE},
      idempotency_token: true

    # Deletes a DNS firewall rule. This operation cannot be undone.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_firewall_rule, "DeleteFirewallRule", ::AWS::Route53GlobalResolver::DeleteFirewallRuleRequest, ::AWS::Route53GlobalResolver::DeleteFirewallRuleResponse, "DELETE", "/firewall-rules/{firewallRuleId}", path_shape: "DeleteFirewallRuleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_DELETEFIREWALLRULE}

    # Lists all DNS firewall rules for a DNS view with pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_firewall_rules, "ListFirewallRules", ::AWS::Route53GlobalResolver::ListFirewallRulesRequest, ::AWS::Route53GlobalResolver::ListFirewallRulesResponse, "GET", "/firewall-rules",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFIREWALLRULES, throttling_error_codes: THROTTLING_ERRORS_LISTFIREWALLRULES}

    # Creates multiple DNS firewall rules in a single operation. This is
    # more efficient than creating rules individually when you need to set
    # up multiple rules at once.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation batch_create_firewall_rule, "BatchCreateFirewallRule", ::AWS::Route53GlobalResolver::BatchCreateFirewallRuleRequest, ::AWS::Route53GlobalResolver::BatchCreateFirewallRuleResponse, "POST", "/firewall-rules/batch-create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHCREATEFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_BATCHCREATEFIREWALLRULE}

    # Deletes multiple DNS firewall rules in a single operation. This is
    # more efficient than deleting rules individually.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation batch_delete_firewall_rule, "BatchDeleteFirewallRule", ::AWS::Route53GlobalResolver::BatchDeleteFirewallRuleRequest, ::AWS::Route53GlobalResolver::BatchDeleteFirewallRuleResponse, "POST", "/firewall-rules/batch-delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETEFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_BATCHDELETEFIREWALLRULE}

    # Updates multiple DNS firewall rules in a single operation. This is
    # more efficient than updating rules individually.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation batch_update_firewall_rule, "BatchUpdateFirewallRule", ::AWS::Route53GlobalResolver::BatchUpdateFirewallRuleRequest, ::AWS::Route53GlobalResolver::BatchUpdateFirewallRuleResponse, "POST", "/firewall-rules/batch-update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATEFIREWALLRULE, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATEFIREWALLRULE}

    # Creates a new Route 53 Global Resolver instance. A Route 53 Global
    # Resolver is a global, internet-accessible DNS resolver that provides
    # secure DNS resolution for both public and private domains through
    # global anycast IP addresses.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation create_global_resolver, "CreateGlobalResolver", ::AWS::Route53GlobalResolver::CreateGlobalResolverRequest, ::AWS::Route53GlobalResolver::CreateGlobalResolverResponse, "POST", "/global-resolver",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGLOBALRESOLVER, throttling_error_codes: THROTTLING_ERRORS_CREATEGLOBALRESOLVER},
      idempotency_token: true

    # Retrieves information about a Route 53 Global Resolver instance.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_global_resolver, "GetGlobalResolver", ::AWS::Route53GlobalResolver::GetGlobalResolverRequest, ::AWS::Route53GlobalResolver::GetGlobalResolverResponse, "GET", "/global-resolver/{globalResolverId}", path_shape: "GetGlobalResolverInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGLOBALRESOLVER, throttling_error_codes: THROTTLING_ERRORS_GETGLOBALRESOLVER}

    # Updates the configuration of a Route 53 Global Resolver instance. You
    # can modify the name, description, and observability Region.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_global_resolver, "UpdateGlobalResolver", ::AWS::Route53GlobalResolver::UpdateGlobalResolverRequest, ::AWS::Route53GlobalResolver::UpdateGlobalResolverResponse, "PATCH", "/global-resolver/{globalResolverId}", path_shape: "UpdateGlobalResolverInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGLOBALRESOLVER, throttling_error_codes: THROTTLING_ERRORS_UPDATEGLOBALRESOLVER}

    # Deletes a Route 53 Global Resolver instance. This operation cannot be
    # undone. All associated DNS views, access sources, tokens, and firewall
    # rules are also deleted.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation delete_global_resolver, "DeleteGlobalResolver", ::AWS::Route53GlobalResolver::DeleteGlobalResolverRequest, ::AWS::Route53GlobalResolver::DeleteGlobalResolverResponse, "DELETE", "/global-resolver/{globalResolverId}", path_shape: "DeleteGlobalResolverInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGLOBALRESOLVER, throttling_error_codes: THROTTLING_ERRORS_DELETEGLOBALRESOLVER}

    # Lists all Route 53 Global Resolver instances in your account with
    # pagination support.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_global_resolvers, "ListGlobalResolvers", ::AWS::Route53GlobalResolver::ListGlobalResolversRequest, ::AWS::Route53GlobalResolver::ListGlobalResolversResponse, "GET", "/global-resolver",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGLOBALRESOLVERS, throttling_error_codes: THROTTLING_ERRORS_LISTGLOBALRESOLVERS}

    # Associates a Route 53 private hosted zone with a Route 53 Global
    # Resolver resource. This allows the resolver to resolve DNS queries for
    # the private hosted zone from anywhere globally.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation associate_hosted_zone, "AssociateHostedZone", ::AWS::Route53GlobalResolver::AssociateHostedZoneRequest, ::AWS::Route53GlobalResolver::AssociateHostedZoneResponse, "POST", "/hosted-zone-associations/{hostedZoneId}", path_shape: "AssociateHostedZoneInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEHOSTEDZONE, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEHOSTEDZONE}

    # Retrieves information about a hosted zone association.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_hosted_zone_association, "GetHostedZoneAssociation", ::AWS::Route53GlobalResolver::GetHostedZoneAssociationRequest, ::AWS::Route53GlobalResolver::GetHostedZoneAssociationResponse, "GET", "/hosted-zone-associations/{hostedZoneAssociationId}", path_shape: "GetHostedZoneAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETHOSTEDZONEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETHOSTEDZONEASSOCIATION}

    # Updates the configuration of a hosted zone association.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation update_hosted_zone_association, "UpdateHostedZoneAssociation", ::AWS::Route53GlobalResolver::UpdateHostedZoneAssociationRequest, ::AWS::Route53GlobalResolver::UpdateHostedZoneAssociationResponse, "PATCH", "/hosted-zone-associations/{hostedZoneAssociationId}", path_shape: "UpdateHostedZoneAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEHOSTEDZONEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEHOSTEDZONEASSOCIATION}

    # Lists hosted zone associations with pagination support. Specify a DNS
    # view through the `resourceArn` parameter to list the hosted zone
    # associations for that DNS view, or omit it to list all hosted zone
    # associations in your Amazon Web Services account.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_hosted_zone_associations, "ListHostedZoneAssociations", ::AWS::Route53GlobalResolver::ListHostedZoneAssociationsRequest, ::AWS::Route53GlobalResolver::ListHostedZoneAssociationsResponse, "GET", "/hosted-zone-associations",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTHOSTEDZONEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTHOSTEDZONEASSOCIATIONS}

    # Retrieves information about an Amazon Web Services-managed firewall
    # domain list. Managed domain lists contain domains associated with
    # malicious activity, content categories, or specific threats.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation get_managed_firewall_domain_list, "GetManagedFirewallDomainList", ::AWS::Route53GlobalResolver::GetManagedFirewallDomainListRequest, ::AWS::Route53GlobalResolver::GetManagedFirewallDomainListResponse, "GET", "/managed-firewall-domain-lists/{managedFirewallDomainListId}", path_shape: "GetManagedFirewallDomainListInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMANAGEDFIREWALLDOMAINLIST, throttling_error_codes: THROTTLING_ERRORS_GETMANAGEDFIREWALLDOMAINLIST}

    # Returns a paginated list of the Amazon Web Services Managed DNS Lists
    # and the categories for DNS Firewall. The categories are either
    # `THREAT` or `CONTENT`.
    #
    # **Important:**
    #
    # Route 53 Global Resolver is a global service that supports resolvers
    # in multiple Amazon Web Services Regions but you must specify the US
    # East (Ohio) Region to create, update, or otherwise work with Route 53
    # Global Resolver resources. That is, for example, specify `--region
    # us-east-2` on Amazon Web Services CLI commands.
    rest_operation list_managed_firewall_domain_lists, "ListManagedFirewallDomainLists", ::AWS::Route53GlobalResolver::ListManagedFirewallDomainListsRequest, ::AWS::Route53GlobalResolver::ListManagedFirewallDomainListsResponse, "GET", "/list-managed-firewall-domain-lists/{managedFirewallDomainListType}", path_shape: "ListManagedFirewallDomainListsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDFIREWALLDOMAINLISTS, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDFIREWALLDOMAINLISTS}

    def list_shared_dns_views_pages(input : ListSharedDNSViewsRequest) : ::Iterator(ListSharedDNSViewsResponse)
      Paginators::ListSharedDNSViews.new(self, input)
    end

    define_kwargs_overload(:list_shared_dns_views_pages, ListSharedDNSViewsRequest, ::Iterator(ListSharedDNSViewsResponse))

    def list_shared_dns_views_each_item(input : ListSharedDNSViewsRequest) : ::Iterator(SharedDNSViewSummary)
      list_shared_dns_views_pages(input).flat_map do |page|
        page.dns_views || ::Array(SharedDNSViewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_shared_dns_views_each_item, ListSharedDNSViewsRequest, ::Iterator(SharedDNSViewSummary))

    def list_access_sources_pages(input : ListAccessSourcesRequest) : ::Iterator(ListAccessSourcesResponse)
      Paginators::ListAccessSources.new(self, input)
    end

    define_kwargs_overload(:list_access_sources_pages, ListAccessSourcesRequest, ::Iterator(ListAccessSourcesResponse))

    def list_access_sources_each_item(input : ListAccessSourcesRequest) : ::Iterator(AccessSourcesItem)
      list_access_sources_pages(input).flat_map do |page|
        page.access_sources || ::Array(AccessSourcesItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_sources_each_item, ListAccessSourcesRequest, ::Iterator(AccessSourcesItem))

    def list_access_tokens_pages(input : ListAccessTokensRequest) : ::Iterator(ListAccessTokensResponse)
      Paginators::ListAccessTokens.new(self, input)
    end

    define_kwargs_overload(:list_access_tokens_pages, ListAccessTokensRequest, ::Iterator(ListAccessTokensResponse))

    def list_access_tokens_each_item(input : ListAccessTokensRequest) : ::Iterator(AccessTokenItem)
      list_access_tokens_pages(input).flat_map do |page|
        page.access_tokens || ::Array(AccessTokenItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_tokens_each_item, ListAccessTokensRequest, ::Iterator(AccessTokenItem))

    def list_core_network_endpoints_pages(input : ListCoreNetworkEndpointsRequest) : ::Iterator(ListCoreNetworkEndpointsResponse)
      Paginators::ListCoreNetworkEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_core_network_endpoints_pages, ListCoreNetworkEndpointsRequest, ::Iterator(ListCoreNetworkEndpointsResponse))

    def list_core_network_endpoints_each_item(input : ListCoreNetworkEndpointsRequest) : ::Iterator(CoreNetworkEndpointsItem)
      list_core_network_endpoints_pages(input).flat_map do |page|
        page.core_network_endpoints || ::Array(CoreNetworkEndpointsItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_network_endpoints_each_item, ListCoreNetworkEndpointsRequest, ::Iterator(CoreNetworkEndpointsItem))

    def list_dns_views_pages(input : ListDNSViewsRequest) : ::Iterator(ListDNSViewsResponse)
      Paginators::ListDNSViews.new(self, input)
    end

    define_kwargs_overload(:list_dns_views_pages, ListDNSViewsRequest, ::Iterator(ListDNSViewsResponse))

    def list_dns_views_each_item(input : ListDNSViewsRequest) : ::Iterator(DNSViewSummary)
      list_dns_views_pages(input).flat_map do |page|
        page.dns_views || ::Array(DNSViewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dns_views_each_item, ListDNSViewsRequest, ::Iterator(DNSViewSummary))

    def list_firewall_domain_lists_pages(input : ListFirewallDomainListsRequest) : ::Iterator(ListFirewallDomainListsResponse)
      Paginators::ListFirewallDomainLists.new(self, input)
    end

    define_kwargs_overload(:list_firewall_domain_lists_pages, ListFirewallDomainListsRequest, ::Iterator(ListFirewallDomainListsResponse))

    def list_firewall_domain_lists_each_item(input : ListFirewallDomainListsRequest) : ::Iterator(FirewallDomainListsItem)
      list_firewall_domain_lists_pages(input).flat_map do |page|
        page.firewall_domain_lists || ::Array(FirewallDomainListsItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_domain_lists_each_item, ListFirewallDomainListsRequest, ::Iterator(FirewallDomainListsItem))

    def list_firewall_domains_pages(input : ListFirewallDomainsRequest) : ::Iterator(ListFirewallDomainsResponse)
      Paginators::ListFirewallDomains.new(self, input)
    end

    define_kwargs_overload(:list_firewall_domains_pages, ListFirewallDomainsRequest, ::Iterator(ListFirewallDomainsResponse))

    def list_firewall_domains_each_item(input : ListFirewallDomainsRequest) : ::Iterator(::String)
      list_firewall_domains_pages(input).flat_map do |page|
        page.domains || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_domains_each_item, ListFirewallDomainsRequest, ::Iterator(::String))

    def list_firewall_rules_pages(input : ListFirewallRulesRequest) : ::Iterator(ListFirewallRulesResponse)
      Paginators::ListFirewallRules.new(self, input)
    end

    define_kwargs_overload(:list_firewall_rules_pages, ListFirewallRulesRequest, ::Iterator(ListFirewallRulesResponse))

    def list_firewall_rules_each_item(input : ListFirewallRulesRequest) : ::Iterator(FirewallRulesItem)
      list_firewall_rules_pages(input).flat_map do |page|
        page.firewall_rules || ::Array(FirewallRulesItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_rules_each_item, ListFirewallRulesRequest, ::Iterator(FirewallRulesItem))

    def list_global_resolvers_pages(input : ListGlobalResolversRequest) : ::Iterator(ListGlobalResolversResponse)
      Paginators::ListGlobalResolvers.new(self, input)
    end

    define_kwargs_overload(:list_global_resolvers_pages, ListGlobalResolversRequest, ::Iterator(ListGlobalResolversResponse))

    def list_global_resolvers_each_item(input : ListGlobalResolversRequest) : ::Iterator(GlobalResolversItem)
      list_global_resolvers_pages(input).flat_map do |page|
        page.global_resolvers || ::Array(GlobalResolversItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_global_resolvers_each_item, ListGlobalResolversRequest, ::Iterator(GlobalResolversItem))

    def list_hosted_zone_associations_pages(input : ListHostedZoneAssociationsRequest) : ::Iterator(ListHostedZoneAssociationsResponse)
      Paginators::ListHostedZoneAssociations.new(self, input)
    end

    define_kwargs_overload(:list_hosted_zone_associations_pages, ListHostedZoneAssociationsRequest, ::Iterator(ListHostedZoneAssociationsResponse))

    def list_hosted_zone_associations_each_item(input : ListHostedZoneAssociationsRequest) : ::Iterator(HostedZoneAssociationSummary)
      list_hosted_zone_associations_pages(input).flat_map do |page|
        page.hosted_zone_associations || ::Array(HostedZoneAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hosted_zone_associations_each_item, ListHostedZoneAssociationsRequest, ::Iterator(HostedZoneAssociationSummary))

    def list_managed_firewall_domain_lists_pages(input : ListManagedFirewallDomainListsRequest) : ::Iterator(ListManagedFirewallDomainListsResponse)
      Paginators::ListManagedFirewallDomainLists.new(self, input)
    end

    define_kwargs_overload(:list_managed_firewall_domain_lists_pages, ListManagedFirewallDomainListsRequest, ::Iterator(ListManagedFirewallDomainListsResponse))

    def list_managed_firewall_domain_lists_each_item(input : ListManagedFirewallDomainListsRequest) : ::Iterator(ManagedFirewallDomainListsItem)
      list_managed_firewall_domain_lists_pages(input).flat_map do |page|
        page.managed_firewall_domain_lists || ::Array(ManagedFirewallDomainListsItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_firewall_domain_lists_each_item, ListManagedFirewallDomainListsRequest, ::Iterator(ManagedFirewallDomainListsItem))
    OPERATIONS = {
      {name: :disassociate_hosted_zone, input: DisassociateHostedZoneRequest, output: DisassociateHostedZoneResponse, kind: :request},
      {name: :list_shared_dns_views, input: ListSharedDNSViewsRequest, output: ListSharedDNSViewsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_access_source, input: CreateAccessSourceRequest, output: CreateAccessSourceResponse, kind: :request},
      {name: :get_access_source, input: GetAccessSourceRequest, output: GetAccessSourceResponse, kind: :request},
      {name: :update_access_source, input: UpdateAccessSourceRequest, output: UpdateAccessSourceResponse, kind: :request},
      {name: :delete_access_source, input: DeleteAccessSourceRequest, output: DeleteAccessSourceResponse, kind: :request},
      {name: :list_access_sources, input: ListAccessSourcesRequest, output: ListAccessSourcesResponse, kind: :request},
      {name: :create_access_token, input: CreateAccessTokenRequest, output: CreateAccessTokenResponse, kind: :request},
      {name: :get_access_token, input: GetAccessTokenRequest, output: GetAccessTokenResponse, kind: :request},
      {name: :update_access_token, input: UpdateAccessTokenRequest, output: UpdateAccessTokenResponse, kind: :request},
      {name: :delete_access_token, input: DeleteAccessTokenRequest, output: DeleteAccessTokenResponse, kind: :request},
      {name: :list_access_tokens, input: ListAccessTokensRequest, output: ListAccessTokensResponse, kind: :request},
      {name: :create_core_network_endpoint, input: CreateCoreNetworkEndpointRequest, output: CreateCoreNetworkEndpointResponse, kind: :request},
      {name: :get_core_network_endpoint, input: GetCoreNetworkEndpointRequest, output: GetCoreNetworkEndpointResponse, kind: :request},
      {name: :update_core_network_endpoint, input: UpdateCoreNetworkEndpointRequest, output: UpdateCoreNetworkEndpointResponse, kind: :request},
      {name: :delete_core_network_endpoint, input: DeleteCoreNetworkEndpointRequest, output: DeleteCoreNetworkEndpointResponse, kind: :request},
      {name: :list_core_network_endpoints, input: ListCoreNetworkEndpointsRequest, output: ListCoreNetworkEndpointsResponse, kind: :request},
      {name: :create_dns_view, input: CreateDNSViewRequest, output: CreateDNSViewResponse, kind: :request},
      {name: :get_dns_view, input: GetDNSViewRequest, output: GetDNSViewResponse, kind: :request},
      {name: :update_dns_view, input: UpdateDNSViewRequest, output: UpdateDNSViewResponse, kind: :request},
      {name: :delete_dns_view, input: DeleteDNSViewRequest, output: DeleteDNSViewResponse, kind: :request},
      {name: :list_dns_views, input: ListDNSViewsRequest, output: ListDNSViewsResponse, kind: :request},
      {name: :disable_dns_view, input: DisableDNSViewRequest, output: DisableDNSViewResponse, kind: :request},
      {name: :enable_dns_view, input: EnableDNSViewRequest, output: EnableDNSViewResponse, kind: :request},
      {name: :create_firewall_domain_list, input: CreateFirewallDomainListRequest, output: CreateFirewallDomainListResponse, kind: :request},
      {name: :get_firewall_domain_list, input: GetFirewallDomainListRequest, output: GetFirewallDomainListResponse, kind: :request},
      {name: :delete_firewall_domain_list, input: DeleteFirewallDomainListRequest, output: DeleteFirewallDomainListResponse, kind: :request},
      {name: :list_firewall_domain_lists, input: ListFirewallDomainListsRequest, output: ListFirewallDomainListsResponse, kind: :request},
      {name: :import_firewall_domains, input: ImportFirewallDomainsRequest, output: ImportFirewallDomainsResponse, kind: :request},
      {name: :list_firewall_domains, input: ListFirewallDomainsRequest, output: ListFirewallDomainsResponse, kind: :request},
      {name: :update_firewall_domains, input: UpdateFirewallDomainsRequest, output: UpdateFirewallDomainsResponse, kind: :request},
      {name: :create_firewall_rule, input: CreateFirewallRuleRequest, output: CreateFirewallRuleResponse, kind: :request},
      {name: :get_firewall_rule, input: GetFirewallRuleRequest, output: GetFirewallRuleResponse, kind: :request},
      {name: :update_firewall_rule, input: UpdateFirewallRuleRequest, output: UpdateFirewallRuleResponse, kind: :request},
      {name: :delete_firewall_rule, input: DeleteFirewallRuleRequest, output: DeleteFirewallRuleResponse, kind: :request},
      {name: :list_firewall_rules, input: ListFirewallRulesRequest, output: ListFirewallRulesResponse, kind: :request},
      {name: :batch_create_firewall_rule, input: BatchCreateFirewallRuleRequest, output: BatchCreateFirewallRuleResponse, kind: :request},
      {name: :batch_delete_firewall_rule, input: BatchDeleteFirewallRuleRequest, output: BatchDeleteFirewallRuleResponse, kind: :request},
      {name: :batch_update_firewall_rule, input: BatchUpdateFirewallRuleRequest, output: BatchUpdateFirewallRuleResponse, kind: :request},
      {name: :create_global_resolver, input: CreateGlobalResolverRequest, output: CreateGlobalResolverResponse, kind: :request},
      {name: :get_global_resolver, input: GetGlobalResolverRequest, output: GetGlobalResolverResponse, kind: :request},
      {name: :update_global_resolver, input: UpdateGlobalResolverRequest, output: UpdateGlobalResolverResponse, kind: :request},
      {name: :delete_global_resolver, input: DeleteGlobalResolverRequest, output: DeleteGlobalResolverResponse, kind: :request},
      {name: :list_global_resolvers, input: ListGlobalResolversRequest, output: ListGlobalResolversResponse, kind: :request},
      {name: :associate_hosted_zone, input: AssociateHostedZoneRequest, output: AssociateHostedZoneResponse, kind: :request},
      {name: :get_hosted_zone_association, input: GetHostedZoneAssociationRequest, output: GetHostedZoneAssociationResponse, kind: :request},
      {name: :update_hosted_zone_association, input: UpdateHostedZoneAssociationRequest, output: UpdateHostedZoneAssociationResponse, kind: :request},
      {name: :list_hosted_zone_associations, input: ListHostedZoneAssociationsRequest, output: ListHostedZoneAssociationsResponse, kind: :request},
      {name: :get_managed_firewall_domain_list, input: GetManagedFirewallDomainListRequest, output: GetManagedFirewallDomainListResponse, kind: :request},
      {name: :list_managed_firewall_domain_lists, input: ListManagedFirewallDomainListsRequest, output: ListManagedFirewallDomainListsResponse, kind: :request},
    }
  end
end
