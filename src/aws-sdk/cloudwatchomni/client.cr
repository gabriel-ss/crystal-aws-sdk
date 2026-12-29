require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CloudWatchOmni
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("CloudWatchOmniFrontend", "cloudwatch-omni", config, signing_name: "cloudwatch", sdk_id: "CloudWatchOmni")
    end

    private RETRYABLE_ERRORS_BATCHGETOMNISLOREPORT                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETOMNISLOREPORT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSGRANT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSGRANT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSPROFILE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSPROFILE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEALERT                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEALERT                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAIN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDOMAIN                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAINACCESSGRANTFORORGANIZATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDOMAINACCESSGRANTFORORGANIZATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAINFORORGANIZATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDOMAINFORORGANIZATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINTEGRATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINTEGRATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELOOKUP                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATELOOKUP                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEOMNIDASHBOARD                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEOMNIDASHBOARD                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEOMNISLO                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEOMNISLO                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEONETIMEDEEPLINKCODE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEONETIMEDEEPLINKCODE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROVISIONINGROLESFORORGANIZATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROVISIONINGROLESFORORGANIZATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESPACE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESPACE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEVIEW                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEVIEW                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSGRANT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCESSGRANT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSPROFILE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCESSPROFILE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEALERT                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEALERT                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAIN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDOMAIN                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAINACCESSGRANTFORORGANIZATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDOMAINACCESSGRANTFORORGANIZATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAINFORORGANIZATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDOMAINFORORGANIZATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINTEGRATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINTEGRATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELOOKUP                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETELOOKUP                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEOMNIDASHBOARD                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEOMNIDASHBOARD                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEOMNISLO                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEOMNISLO                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESPACE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESPACE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEVIEW                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEVIEW                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSGRANT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSGRANT                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSPROFILE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSPROFILE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETALERT                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETALERT                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONTEXTGRAPH                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONTEXTGRAPH                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAIN                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDOMAIN                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAINACCESSGRANTFORORGANIZATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDOMAINACCESSGRANTFORORGANIZATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAINFORORGANIZATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDOMAINFORORGANIZATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINTEGRATION                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINTEGRATION                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINTELLIGENCECONFIGURATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINTELLIGENCECONFIGURATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLOOKUP                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLOOKUP                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLOOKUPDATA                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLOOKUPDATA                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETOMNIDASHBOARD                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETOMNIDASHBOARD                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETOMNISLO                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETOMNISLO                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSPACE                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSPACE                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSPACECREDENTIALSFORORGANIZATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSPACECREDENTIALSFORORGANIZATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSPACEDATAACCESS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSPACEDATAACCESS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTELEMETRYQUERYRESULTS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTELEMETRYQUERYRESULTS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETVIEW                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETVIEW                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSGRANTS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSGRANTS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSPROFILES                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSPROFILES                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTALERTS                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTALERTS                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANOMALIES                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTANOMALIES                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINACCESSGRANTSFORORGANIZATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDOMAINACCESSGRANTSFORORGANIZATION  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDOMAINS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINTEGRATIONS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINTEGRATIONS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLOOKUPS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLOOKUPS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTOBSERVATIONS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTOBSERVATIONS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTOMNIDASHBOARDS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTOMNIDASHBOARDS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTOMNISLOS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTOMNISLOS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSPACES                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSPACES                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSPACESFORORGANIZATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSPACESFORORGANIZATION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTELEMETRYFIELDS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTELEMETRYFIELDS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTELEMETRYQUERYSESSIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTELEMETRYQUERYSESSIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTVIEWS                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTVIEWS                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTINTELLIGENCECONFIGURATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTINTELLIGENCECONFIGURATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHPRINCIPALS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHPRINCIPALS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTTELEMETRYQUERY                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTTELEMETRYQUERY                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTTELEMETRYQUERYSESSION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTTELEMETRYQUERYSESSION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPTELEMETRYQUERY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPTELEMETRYQUERY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPTELEMETRYQUERYSESSION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPTELEMETRYQUERYSESSION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SUBMITFEEDBACK                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SUBMITFEEDBACK                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCESSPROFILE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCESSPROFILE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEALERT                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEALERT                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDOMAIN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDOMAIN                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDOMAINFORORGANIZATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDOMAINFORORGANIZATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEINTEGRATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEINTEGRATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELOOKUP                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELOOKUP                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEOMNIDASHBOARD                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEOMNIDASHBOARD                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEOMNISLO                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEOMNISLO                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESPACE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESPACE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEVIEW                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEVIEW                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEEXPERIMENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEXPERIMENT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEXPERIMENT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEXPERIMENT                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEEXPERIMENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEEXPERIMENT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEXPERIMENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEXPERIMENT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXPERIMENTS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEXPERIMENTS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_COMPLETEEXPERIMENTRUN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_COMPLETEEXPERIMENTRUN                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEXPERIMENTRUN                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEXPERIMENTRUN                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEXPERIMENTRUN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEXPERIMENTRUN                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXPERIMENTRUNS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEXPERIMENTRUNS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTEXPERIMENTRUNRESULTS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTEXPERIMENTRUNRESULTS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTEXPERIMENTRUN                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTEXPERIMENTRUN                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPEXPERIMENTRUN                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPEXPERIMENTRUN                      = ::Set(::String){"ThrottlingException"}
    # Returns the current measurements of up to 50 SLOs in one space: state,
    # attainment, error budget consumed, burn rate over one recent window,
    # and the estimated time the budget runs out.
    #
    # GetOmniSlo and ListOmniSlos report the measurement taken when the
    # state last changed; this operation reports it as of now. Each
    # requested SLO appears exactly once, in reports or in errors. An SLO
    # that does not exist in the space is a NOT_FOUND entry in errors, not a
    # failure of the call.
    cbor_operation batch_get_omni_slo_report, "BatchGetOmniSloReport", ::AWS::CloudWatchOmni::BatchGetOmniSloReportRequest, ::AWS::CloudWatchOmni::BatchGetOmniSloReportResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETOMNISLOREPORT, throttling_error_codes: THROTTLING_ERRORS_BATCHGETOMNISLOREPORT}

    # Creates an AccessGrant that authorizes a principal to perform a set of
    # actions on resources in a space.
    #
    # Optionally narrow the grant with scoped actions that limit it to
    # specific resources and fields. Use ListAccessGrants and GetAccessGrant
    # to retrieve grants, and DeleteAccessGrant to remove them.
    cbor_operation create_access_grant, "CreateAccessGrant", ::AWS::CloudWatchOmni::CreateAccessGrantRequest, ::AWS::CloudWatchOmni::CreateAccessGrantResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSGRANT, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSGRANT},
      idempotency_token: true

    # Creates an access profile in a space.
    #
    # Use GetAccessProfile and ListAccessProfiles to retrieve profiles, and
    # UpdateAccessProfile to modify one.
    cbor_operation create_access_profile, "CreateAccessProfile", ::AWS::CloudWatchOmni::CreateAccessProfileRequest, ::AWS::CloudWatchOmni::CreateAccessProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSPROFILE},
      idempotency_token: true

    # Creates a new alert within a space.
    #
    # Use GetAlert and ListAlerts to retrieve alerts, UpdateAlert to modify
    # one, and DeleteAlert to remove it.
    cbor_operation create_alert, "CreateAlert", ::AWS::CloudWatchOmni::CreateAlertRequest, ::AWS::CloudWatchOmni::CreateAlertResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEALERT, throttling_error_codes: THROTTLING_ERRORS_CREATEALERT},
      idempotency_token: true

    # Creates a domain with identity provider configuration.
    #
    # Use GetDomain to retrieve the domain, UpdateDomain to change its
    # configuration, and CreateSpace to add spaces within it.
    cbor_operation create_domain, "CreateDomain", ::AWS::CloudWatchOmni::CreateDomainRequest, ::AWS::CloudWatchOmni::CreateDomainResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAIN, throttling_error_codes: THROTTLING_ERRORS_CREATEDOMAIN},
      idempotency_token: true

    # Creates an AccessGrant that authorizes a principal to administer an
    # organization domain.
    cbor_operation create_domain_access_grant_for_organization, "CreateDomainAccessGrantForOrganization", ::AWS::CloudWatchOmni::CreateDomainAccessGrantForOrganizationRequest, ::AWS::CloudWatchOmni::CreateDomainAccessGrantForOrganizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAINACCESSGRANTFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_CREATEDOMAINACCESSGRANTFORORGANIZATION},
      idempotency_token: true

    # Creates an organization-scoped domain for the caller's AWS
    # Organization. Only the organization's management account can call this
    # operation.
    cbor_operation create_domain_for_organization, "CreateDomainForOrganization", ::AWS::CloudWatchOmni::CreateDomainForOrganizationRequest, ::AWS::CloudWatchOmni::CreateDomainForOrganizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAINFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_CREATEDOMAINFORORGANIZATION},
      idempotency_token: true

    # Creates an integration with a third-party provider. Returns the
    # integration identifier and its initial status; when the provider
    # requires interactive consent, an authorization URL is returned for the
    # user to complete setup.
    cbor_operation create_integration, "CreateIntegration", ::AWS::CloudWatchOmni::CreateIntegrationRequest, ::AWS::CloudWatchOmni::CreateIntegrationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_CREATEINTEGRATION},
      idempotency_token: true

    # Creates a lookup table from CSV content.
    #
    # A lookup table is a named set of rows that telemetry queries can join
    # against. Every column is stored as a string. Lookup table names must
    # be unique within the account and Region.
    cbor_operation create_lookup, "CreateLookup", ::AWS::CloudWatchOmni::CreateLookupRequest, ::AWS::CloudWatchOmni::CreateLookupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELOOKUP, throttling_error_codes: THROTTLING_ERRORS_CREATELOOKUP},
      idempotency_token: true

    # Creates a new dashboard within a space.
    #
    # Use GetOmniDashboard and ListOmniDashboards to retrieve dashboards,
    # UpdateOmniDashboard to modify one, and DeleteOmniDashboard to remove
    # it.
    cbor_operation create_omni_dashboard, "CreateOmniDashboard", ::AWS::CloudWatchOmni::CreateOmniDashboardRequest, ::AWS::CloudWatchOmni::CreateOmniDashboardResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEOMNIDASHBOARD, throttling_error_codes: THROTTLING_ERRORS_CREATEOMNIDASHBOARD},
      idempotency_token: true

    # Creates a service level objective (SLO) within a space.
    #
    # The SLO measures a service against a reliability target over a time
    # window.
    cbor_operation create_omni_slo, "CreateOmniSlo", ::AWS::CloudWatchOmni::CreateOmniSloRequest, ::AWS::CloudWatchOmni::CreateOmniSloResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEOMNISLO, throttling_error_codes: THROTTLING_ERRORS_CREATEOMNISLO},
      idempotency_token: true

    # Generates a one-time code for deep-link authentication.
    #
    # Direct the user's browser to the returned deepLinkUrl before it
    # expires. The code is exchanged for an authenticated, domain-scoped
    # session and can be used only once.
    cbor_operation create_one_time_deep_link_code, "CreateOneTimeDeepLinkCode", ::AWS::CloudWatchOmni::CreateOneTimeDeepLinkCodeRequest, ::AWS::CloudWatchOmni::CreateOneTimeDeepLinkCodeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEONETIMEDEEPLINKCODE, throttling_error_codes: THROTTLING_ERRORS_CREATEONETIMEDEEPLINKCODE}

    # Creates the IAM roles that an organization member account needs before
    # a space can be set up in it: the provisioning role, the space data
    # access role, and the dataset integration role. It also creates an
    # AgentCore evaluation role when `agentCoreEvaluationRoleConfiguration`
    # is set. The provisioning role is reused when it already exists in the
    # target account. The other roles are created once per `clientToken`:
    # retrying with the same token and input returns the same roles.
    #
    # The caller must be the organization's management account or a
    # delegated administrator with an access grant on the organization
    # domain. The target account must be an active member of the same
    # organization as the domain, and must not be the management account.
    #
    # Fails with ServiceQuotaExceededException when the target member
    # account already has the maximum number of roles of a type the call
    # creates, or has reached an IAM quota.
    cbor_operation create_provisioning_roles_for_organization, "CreateProvisioningRolesForOrganization", ::AWS::CloudWatchOmni::CreateProvisioningRolesForOrganizationRequest, ::AWS::CloudWatchOmni::CreateProvisioningRolesForOrganizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROVISIONINGROLESFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_CREATEPROVISIONINGROLESFORORGANIZATION},
      idempotency_token: true

    # Creates a space in a domain.
    #
    # Use GetSpace to retrieve the space, ListSpaces to enumerate spaces,
    # UpdateSpace to modify it, and DeleteSpace to remove it.
    cbor_operation create_space, "CreateSpace", ::AWS::CloudWatchOmni::CreateSpaceRequest, ::AWS::CloudWatchOmni::CreateSpaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESPACE, throttling_error_codes: THROTTLING_ERRORS_CREATESPACE},
      idempotency_token: true

    # Creates a new SQL view.
    #
    # A view is a named, reusable SQL query that can be referenced from
    # telemetry queries. View names must be unique within the account and
    # region. Only USER views can be created — MANAGED views are
    # provisioned by AWS.
    cbor_operation create_view, "CreateView", ::AWS::CloudWatchOmni::CreateViewRequest, ::AWS::CloudWatchOmni::CreateViewResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVIEW, throttling_error_codes: THROTTLING_ERRORS_CREATEVIEW},
      idempotency_token: true

    # Removes an existing AccessGrant, revoking the access it granted.
    #
    # A service-managed grant cannot be deleted.
    cbor_operation delete_access_grant, "DeleteAccessGrant", ::AWS::CloudWatchOmni::DeleteAccessGrantRequest, ::AWS::CloudWatchOmni::DeleteAccessGrantResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSGRANT, throttling_error_codes: THROTTLING_ERRORS_DELETEACCESSGRANT}

    # Removes an access profile.
    #
    # An access profile cannot be deleted while access grants reference it.
    cbor_operation delete_access_profile, "DeleteAccessProfile", ::AWS::CloudWatchOmni::DeleteAccessProfileRequest, ::AWS::CloudWatchOmni::DeleteAccessProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSPROFILE, throttling_error_codes: THROTTLING_ERRORS_DELETEACCESSPROFILE}

    # Deletes an alert by its identifier.
    #
    # Idempotent: deleting an alert that has already been removed succeeds
    # without error.
    cbor_operation delete_alert, "DeleteAlert", ::AWS::CloudWatchOmni::DeleteAlertRequest, ::AWS::CloudWatchOmni::DeleteAlertResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEALERT, throttling_error_codes: THROTTLING_ERRORS_DELETEALERT}

    # Removes a domain and all of its resources. Call this operation in the
    # Region where the domain was created.
    #
    # A domain cannot be deleted while it contains spaces.
    cbor_operation delete_domain, "DeleteDomain", ::AWS::CloudWatchOmni::DeleteDomainRequest, ::AWS::CloudWatchOmni::DeleteDomainResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAIN, throttling_error_codes: THROTTLING_ERRORS_DELETEDOMAIN}

    # Removes an existing organization access grant, revoking the access it
    # granted.
    #
    # A service-managed grant cannot be deleted.
    cbor_operation delete_domain_access_grant_for_organization, "DeleteDomainAccessGrantForOrganization", ::AWS::CloudWatchOmni::DeleteDomainAccessGrantForOrganizationRequest, ::AWS::CloudWatchOmni::DeleteDomainAccessGrantForOrganizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAINACCESSGRANTFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_DELETEDOMAINACCESSGRANTFORORGANIZATION}

    # Removes an organization domain and all of its resources. Call this
    # operation in the Region where the domain was created.
    #
    # A domain cannot be deleted while it contains spaces.
    cbor_operation delete_domain_for_organization, "DeleteDomainForOrganization", ::AWS::CloudWatchOmni::DeleteDomainForOrganizationRequest, ::AWS::CloudWatchOmni::DeleteDomainForOrganizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAINFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_DELETEDOMAINFORORGANIZATION}

    # Deletes an integration. Returns the resulting status.
    cbor_operation delete_integration, "DeleteIntegration", ::AWS::CloudWatchOmni::DeleteIntegrationRequest, ::AWS::CloudWatchOmni::DeleteIntegrationResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_DELETEINTEGRATION}

    # Deletes the specified lookup table.
    #
    # Queries that join against the lookup table fail after it is deleted.
    cbor_operation delete_lookup, "DeleteLookup", ::AWS::CloudWatchOmni::DeleteLookupRequest, ::AWS::CloudWatchOmni::DeleteLookupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELOOKUP, throttling_error_codes: THROTTLING_ERRORS_DELETELOOKUP}

    # Removes a dashboard from a space.
    cbor_operation delete_omni_dashboard, "DeleteOmniDashboard", ::AWS::CloudWatchOmni::DeleteOmniDashboardRequest, ::AWS::CloudWatchOmni::DeleteOmniDashboardResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEOMNIDASHBOARD, throttling_error_codes: THROTTLING_ERRORS_DELETEOMNIDASHBOARD}

    # Deletes an SLO by its identifier and stops its evaluation.
    #
    # Idempotent: deleting an SLO that has already been removed succeeds
    # without error.
    #
    # An SLO that alerts reference is refused with a ConflictException
    # (conflictType RESOURCE_IN_USE) unless force is true. The error does
    # not name the alerts; ListAlerts with filterCriteria.sloIds lists them.
    # With force, the alerts are not changed: the SLO's metrics stop being
    # published, so they report their noData state (NODATA by default) until
    # they are deleted or pointed at another SLO.
    cbor_operation delete_omni_slo, "DeleteOmniSlo", ::AWS::CloudWatchOmni::DeleteOmniSloRequest, ::AWS::CloudWatchOmni::DeleteOmniSloResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEOMNISLO, throttling_error_codes: THROTTLING_ERRORS_DELETEOMNISLO}

    # Removes a space and all of its resources.
    cbor_operation delete_space, "DeleteSpace", ::AWS::CloudWatchOmni::DeleteSpaceRequest, ::AWS::CloudWatchOmni::DeleteSpaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESPACE, throttling_error_codes: THROTTLING_ERRORS_DELETESPACE}

    # Deletes the specified view.
    #
    # Queries that reference the view fail after it is deleted. Managed
    # views cannot be deleted.
    cbor_operation delete_view, "DeleteView", ::AWS::CloudWatchOmni::DeleteViewRequest, ::AWS::CloudWatchOmni::DeleteViewResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVIEW, throttling_error_codes: THROTTLING_ERRORS_DELETEVIEW}

    # Retrieves the full detail of a single AccessGrant by ID.
    cbor_operation get_access_grant, "GetAccessGrant", ::AWS::CloudWatchOmni::GetAccessGrantRequest, ::AWS::CloudWatchOmni::GetAccessGrantResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSGRANT, throttling_error_codes: THROTTLING_ERRORS_GETACCESSGRANT}

    # Retrieves an access profile by ID.
    #
    # The response indicates whether the calling principal is currently
    # allowed to assume the profile.
    cbor_operation get_access_profile, "GetAccessProfile", ::AWS::CloudWatchOmni::GetAccessProfileRequest, ::AWS::CloudWatchOmni::GetAccessProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSPROFILE, throttling_error_codes: THROTTLING_ERRORS_GETACCESSPROFILE}

    # Retrieves a single alert by its identifier.
    #
    # Use ListAlerts to enumerate alerts in the space.
    cbor_operation get_alert, "GetAlert", ::AWS::CloudWatchOmni::GetAlertRequest, ::AWS::CloudWatchOmni::GetAlertResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETALERT, throttling_error_codes: THROTTLING_ERRORS_GETALERT}

    # Queries the context graph with filtering, traversal, and pagination
    # support.
    #
    # Pagination note: nodes and edges are returned together as a coherent
    # subgraph. Pagination cursors advance over nodes (the primary
    # collection); each page includes all edges connecting nodes within that
    # page. Callers should treat nodes as the paginated collection and edges
    # as supplementary relationship data attached to those nodes.
    cbor_operation get_context_graph, "GetContextGraph", ::AWS::CloudWatchOmni::GetContextGraphRequest, ::AWS::CloudWatchOmni::GetContextGraphResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONTEXTGRAPH, throttling_error_codes: THROTTLING_ERRORS_GETCONTEXTGRAPH}

    # Retrieves the details of a domain by ID.
    cbor_operation get_domain, "GetDomain", ::AWS::CloudWatchOmni::GetDomainRequest, ::AWS::CloudWatchOmni::GetDomainResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAIN, throttling_error_codes: THROTTLING_ERRORS_GETDOMAIN}

    # Retrieves the full detail of a single organization access grant by ID.
    cbor_operation get_domain_access_grant_for_organization, "GetDomainAccessGrantForOrganization", ::AWS::CloudWatchOmni::GetDomainAccessGrantForOrganizationRequest, ::AWS::CloudWatchOmni::GetDomainAccessGrantForOrganizationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAINACCESSGRANTFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_GETDOMAINACCESSGRANTFORORGANIZATION}

    # Retrieves the details of an organization domain by ID.
    cbor_operation get_domain_for_organization, "GetDomainForOrganization", ::AWS::CloudWatchOmni::GetDomainForOrganizationRequest, ::AWS::CloudWatchOmni::GetDomainForOrganizationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAINFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_GETDOMAINFORORGANIZATION}

    # Returns the details of a single integration, identified by its
    # identifier, Amazon Resource Name, or name.
    cbor_operation get_integration, "GetIntegration", ::AWS::CloudWatchOmni::GetIntegrationRequest, ::AWS::CloudWatchOmni::GetIntegrationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_GETINTEGRATION}

    # Retrieves the intelligence configuration for the calling account in
    # the current Region. The account is the account of the caller's
    # credentials; the request does not name it. If the account has no
    # configuration yet, the response is the default configuration, with
    # intelligenceEnabled set to false.
    cbor_operation get_intelligence_configuration, "GetIntelligenceConfiguration", ::AWS::CloudWatchOmni::GetIntelligenceConfigurationRequest, ::AWS::CloudWatchOmni::GetIntelligenceConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINTELLIGENCECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETINTELLIGENCECONFIGURATION}

    # Returns the metadata of the specified lookup table.
    cbor_operation get_lookup, "GetLookup", ::AWS::CloudWatchOmni::GetLookupRequest, ::AWS::CloudWatchOmni::GetLookupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLOOKUP, throttling_error_codes: THROTTLING_ERRORS_GETLOOKUP}

    # Returns the content of the specified lookup table as CSV.
    cbor_operation get_lookup_data, "GetLookupData", ::AWS::CloudWatchOmni::GetLookupDataRequest, ::AWS::CloudWatchOmni::GetLookupDataResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETLOOKUPDATA, throttling_error_codes: THROTTLING_ERRORS_GETLOOKUPDATA}

    # Retrieves a dashboard by ID within a space.
    cbor_operation get_omni_dashboard, "GetOmniDashboard", ::AWS::CloudWatchOmni::GetOmniDashboardRequest, ::AWS::CloudWatchOmni::GetOmniDashboardResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETOMNIDASHBOARD, throttling_error_codes: THROTTLING_ERRORS_GETOMNIDASHBOARD}

    # Retrieves a single service level objective (SLO) by its identifier,
    # including its definition and its current state.
    #
    # The state reports the measurement taken when the state last changed,
    # not a live figure. Use ListOmniSlos to enumerate the SLOs in a space.
    cbor_operation get_omni_slo, "GetOmniSlo", ::AWS::CloudWatchOmni::GetOmniSloRequest, ::AWS::CloudWatchOmni::GetOmniSloResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETOMNISLO, throttling_error_codes: THROTTLING_ERRORS_GETOMNISLO}

    # Retrieves the details of a space by ID.
    cbor_operation get_space, "GetSpace", ::AWS::CloudWatchOmni::GetSpaceRequest, ::AWS::CloudWatchOmni::GetSpaceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSPACE, throttling_error_codes: THROTTLING_ERRORS_GETSPACE}

    # Returns temporary credentials for a space in an organization member
    # account. The credentials are valid for one hour.
    #
    # The caller must be the organization's management account or a
    # delegated administrator with access to the target space. The target
    # account must be an active member of the same organization as the
    # domain, and the space must already exist.
    cbor_operation get_space_credentials_for_organization, "GetSpaceCredentialsForOrganization", ::AWS::CloudWatchOmni::GetSpaceCredentialsForOrganizationRequest, ::AWS::CloudWatchOmni::GetSpaceCredentialsForOrganizationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSPACECREDENTIALSFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_GETSPACECREDENTIALSFORORGANIZATION}

    # Returns temporary credentials for working with data in a space,
    # limited to the actions you request.
    #
    # The credentials allow only the requested actions that can be granted
    # in the space and that your access grants allow. Requested actions that
    # cannot be conferred are ignored rather than rejected.
    cbor_operation get_space_data_access, "GetSpaceDataAccess", ::AWS::CloudWatchOmni::GetSpaceDataAccessRequest, ::AWS::CloudWatchOmni::GetSpaceDataAccessResponse,
      errors: [AccessDeniedException, InternalServerException, PolicyTooLargeException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSPACEDATAACCESS, throttling_error_codes: THROTTLING_ERRORS_GETSPACEDATAACCESS}

    # Returns the results for the specified query.
    cbor_operation get_telemetry_query_results, "GetTelemetryQueryResults", ::AWS::CloudWatchOmni::GetTelemetryQueryResultsRequest, ::AWS::CloudWatchOmni::GetTelemetryQueryResultsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTELEMETRYQUERYRESULTS, throttling_error_codes: THROTTLING_ERRORS_GETTELEMETRYQUERYRESULTS}

    # Returns the definition and metadata of the specified view.
    cbor_operation get_view, "GetView", ::AWS::CloudWatchOmni::GetViewRequest, ::AWS::CloudWatchOmni::GetViewResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVIEW, throttling_error_codes: THROTTLING_ERRORS_GETVIEW}

    # Returns AccessGrants, with optional filtering by domain, space,
    # principal, or permission. A grant is returned only when it matches
    # every filter supplied. With no filters, returns the grants for the
    # current account and Region.
    cbor_operation list_access_grants, "ListAccessGrants", ::AWS::CloudWatchOmni::ListAccessGrantsRequest, ::AWS::CloudWatchOmni::ListAccessGrantsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSGRANTS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSGRANTS}

    # Returns the access profiles in a space.
    cbor_operation list_access_profiles, "ListAccessProfiles", ::AWS::CloudWatchOmni::ListAccessProfilesRequest, ::AWS::CloudWatchOmni::ListAccessProfilesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSPROFILES, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSPROFILES}

    # Lists alerts within a space, optionally filtered by exact name(s), a
    # single name prefix, or exact alertId(s), with pagination.
    #
    # Use GetAlert to retrieve a single alert's full detail.
    cbor_operation list_alerts, "ListAlerts", ::AWS::CloudWatchOmni::ListAlertsRequest, ::AWS::CloudWatchOmni::ListAlertsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTALERTS, throttling_error_codes: THROTTLING_ERRORS_LISTALERTS}

    # This operation is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Retrieves the anomalies matching the given filters.
    cbor_operation list_anomalies, "ListAnomalies", ::AWS::CloudWatchOmni::ListAnomaliesRequest, ::AWS::CloudWatchOmni::ListAnomaliesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTANOMALIES, throttling_error_codes: THROTTLING_ERRORS_LISTANOMALIES}

    # Returns organization-level domain access grants, with optional
    # filtering by domain, principal, or permission. A grant is returned
    # only when it matches every filter supplied. With no filters, returns
    # the grants for the caller's organization.
    cbor_operation list_domain_access_grants_for_organization, "ListDomainAccessGrantsForOrganization", ::AWS::CloudWatchOmni::ListDomainAccessGrantsForOrganizationRequest, ::AWS::CloudWatchOmni::ListDomainAccessGrantsForOrganizationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINACCESSGRANTSFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_LISTDOMAINACCESSGRANTSFORORGANIZATION}

    # Returns the caller's domains: the account-scoped domain and the
    # organization-scoped domain, if either exists. At most two domains are
    # returned.
    cbor_operation list_domains, "ListDomains", ::AWS::CloudWatchOmni::ListDomainsRequest, ::AWS::CloudWatchOmni::ListDomainsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINS, throttling_error_codes: THROTTLING_ERRORS_LISTDOMAINS}

    # Lists the integrations in the account, optionally filtered by type,
    # status, or name. Results are paginated.
    cbor_operation list_integrations, "ListIntegrations", ::AWS::CloudWatchOmni::ListIntegrationsRequest, ::AWS::CloudWatchOmni::ListIntegrationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINTEGRATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINTEGRATIONS}

    # Lists the lookup tables in the caller's account and Region.
    #
    # Returns a summary for each table. Content is not included.
    cbor_operation list_lookups, "ListLookups", ::AWS::CloudWatchOmni::ListLookupsRequest, ::AWS::CloudWatchOmni::ListLookupsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLOOKUPS, throttling_error_codes: THROTTLING_ERRORS_LISTLOOKUPS}

    # This operation is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Lists observations matching the given filters.
    cbor_operation list_observations, "ListObservations", ::AWS::CloudWatchOmni::ListObservationsRequest, ::AWS::CloudWatchOmni::ListObservationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTOBSERVATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTOBSERVATIONS}

    # Returns the dashboards in a space, optionally filtered by name prefix.
    cbor_operation list_omni_dashboards, "ListOmniDashboards", ::AWS::CloudWatchOmni::ListOmniDashboardsRequest, ::AWS::CloudWatchOmni::ListOmniDashboardsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTOMNIDASHBOARDS, throttling_error_codes: THROTTLING_ERRORS_LISTOMNIDASHBOARDS}

    # Lists the SLOs in a space, with their current state, optionally
    # filtered and sorted, with pagination.
    #
    # Each item reports the measurement taken when its state last changed.
    cbor_operation list_omni_slos, "ListOmniSlos", ::AWS::CloudWatchOmni::ListOmniSlosRequest, ::AWS::CloudWatchOmni::ListOmniSlosResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTOMNISLOS, throttling_error_codes: THROTTLING_ERRORS_LISTOMNISLOS}

    # Returns the spaces in the account, optionally filtered by domain.
    cbor_operation list_spaces, "ListSpaces", ::AWS::CloudWatchOmni::ListSpacesRequest, ::AWS::CloudWatchOmni::ListSpacesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSPACES, throttling_error_codes: THROTTLING_ERRORS_LISTSPACES}

    # Returns the spaces across all member accounts in the organization.
    cbor_operation list_spaces_for_organization, "ListSpacesForOrganization", ::AWS::CloudWatchOmni::ListSpacesForOrganizationRequest, ::AWS::CloudWatchOmni::ListSpacesForOrganizationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSPACESFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_LISTSPACESFORORGANIZATION}

    # Lists fields available for telemetry queries.
    #
    # Returns a list of fields included in the specified dataset, granular
    # to telemetry type. Returned field names reflect the exact stored
    # casing and are case-sensitive when referenced in query expressions;
    # the query engine does not normalize identifier case.
    cbor_operation list_telemetry_fields, "ListTelemetryFields", ::AWS::CloudWatchOmni::ListTelemetryFieldsRequest, ::AWS::CloudWatchOmni::ListTelemetryFieldsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTELEMETRYFIELDS, throttling_error_codes: THROTTLING_ERRORS_LISTTELEMETRYFIELDS}

    # Lists telemetry query sessions.
    #
    # Returns a list of telemetry query sessions owned by the caller.
    cbor_operation list_telemetry_query_sessions, "ListTelemetryQuerySessions", ::AWS::CloudWatchOmni::ListTelemetryQuerySessionsRequest, ::AWS::CloudWatchOmni::ListTelemetryQuerySessionsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTELEMETRYQUERYSESSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTTELEMETRYQUERYSESSIONS}

    # Lists the views in the caller's account and region.
    #
    # Returns a summary for each view, optionally filtered by view type.
    # View definitions are not included — use GetView to retrieve them.
    cbor_operation list_views, "ListViews", ::AWS::CloudWatchOmni::ListViewsRequest, ::AWS::CloudWatchOmni::ListViewsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVIEWS, throttling_error_codes: THROTTLING_ERRORS_LISTVIEWS}

    # Creates or updates the intelligence configuration for the calling
    # account in the current Region. The account is the account of the
    # caller's credentials; the request does not name it. Set
    # intelligenceEnabled to true to enable Observations, or to false to
    # disable it. A request that sets no setting fails with
    # ValidationException. Each setting that the request sends replaces the
    # stored value, and each setting that it omits stays unchanged. An
    # automatic-investigation entry for the stored integration sent without
    # minimumSeverity keeps the stored minimumSeverity.
    #
    # The service does not check whether the configuration changed after the
    # caller last read it. The request carries no version, so a request
    # based on an earlier GetIntelligenceConfiguration response replaces any
    # change saved after that read, and no error is returned. One exception
    # is a notification target sent with a targetId that is no longer
    # stored, for example because another save removed it, which fails with
    # ValidationException. ConflictException means only that another update
    # was saved while this request was being processed, after the service
    # read the configuration for this request and before it saved the
    # result. The service checks for such a change to the notification
    # targets when the request carries notificationTargets, to the
    # automatic-investigation entries when it carries autoInvestigations,
    # and to the KMS key when it sets a new key or removes the key. A
    # request that adds a notification target or changes its filter also
    # fails with ConflictException if Observations is turned off while the
    # request is being processed. Other updates saved while the request is
    # being processed can also cause ConflictException. When the request
    # fails with ConflictException, nothing is saved. To lower the chance of
    # replacing another caller's change, call GetIntelligenceConfiguration
    # right before saving, and omit each setting that you do not mean to
    # change.
    #
    # The service does not use clientToken to recognize a retry, so a
    # retried request is processed again like a new one (see clientToken).
    cbor_operation put_intelligence_configuration, "PutIntelligenceConfiguration", ::AWS::CloudWatchOmni::PutIntelligenceConfigurationRequest, ::AWS::CloudWatchOmni::PutIntelligenceConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTINTELLIGENCECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_PUTINTELLIGENCECONFIGURATION},
      idempotency_token: true

    # Searches Identity Center for users and groups in a domain. The domain
    # must be configured with Identity Center.
    #
    # To grant access to a result, pass its principalId to CreateAccessGrant
    # with a principalType of IDC_USER for a user or IDC_GROUP for a group.
    cbor_operation search_principals, "SearchPrincipals", ::AWS::CloudWatchOmni::SearchPrincipalsRequest, ::AWS::CloudWatchOmni::SearchPrincipalsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHPRINCIPALS, throttling_error_codes: THROTTLING_ERRORS_SEARCHPRINCIPALS}

    # Starts a telemetry query within a session.
    #
    # Submits the provided query string for execution in the specified
    # session. Use GetTelemetryQueryResults to poll for results and check
    # query status.
    cbor_operation start_telemetry_query, "StartTelemetryQuery", ::AWS::CloudWatchOmni::StartTelemetryQueryRequest, ::AWS::CloudWatchOmni::StartTelemetryQueryResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTTELEMETRYQUERY, throttling_error_codes: THROTTLING_ERRORS_STARTTELEMETRYQUERY}

    # Starts a new telemetry query session.
    #
    # A session provides a logical grouping for one or more telemetry
    # queries. The returned session ID is required when starting queries via
    # StartTelemetryQuery.
    cbor_operation start_telemetry_query_session, "StartTelemetryQuerySession", ::AWS::CloudWatchOmni::StartTelemetryQuerySessionRequest, ::AWS::CloudWatchOmni::StartTelemetryQuerySessionResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTTELEMETRYQUERYSESSION, throttling_error_codes: THROTTLING_ERRORS_STARTTELEMETRYQUERYSESSION}

    # Stops a running telemetry query.
    cbor_operation stop_telemetry_query, "StopTelemetryQuery", ::AWS::CloudWatchOmni::StopTelemetryQueryRequest, ::AWS::CloudWatchOmni::StopTelemetryQueryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPTELEMETRYQUERY, throttling_error_codes: THROTTLING_ERRORS_STOPTELEMETRYQUERY}

    # Stops a telemetry query session.
    #
    # Terminates the specified session. After a session is stopped it cannot
    # be reused.
    cbor_operation stop_telemetry_query_session, "StopTelemetryQuerySession", ::AWS::CloudWatchOmni::StopTelemetryQuerySessionRequest, ::AWS::CloudWatchOmni::StopTelemetryQuerySessionResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPTELEMETRYQUERYSESSION, throttling_error_codes: THROTTLING_ERRORS_STOPTELEMETRYQUERYSESSION}

    # This operation is in preview release for Amazon CloudWatch Omni and is
    # subject to change.
    #
    # Sends feedback about the CloudWatch Omni observability experience.
    # Describe what was helpful, wrong, or missing in the `text` member. The
    # feedback is recorded against the calling account, which is taken from
    # the caller's identity rather than from the request.
    cbor_operation submit_feedback, "SubmitFeedback", ::AWS::CloudWatchOmni::SubmitFeedbackRequest, ::AWS::CloudWatchOmni::SubmitFeedbackResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SUBMITFEEDBACK, throttling_error_codes: THROTTLING_ERRORS_SUBMITFEEDBACK}

    # Updates the name or description of an access profile.
    #
    # Only the provided fields are changed; omitted fields are left
    # unchanged.
    cbor_operation update_access_profile, "UpdateAccessProfile", ::AWS::CloudWatchOmni::UpdateAccessProfileRequest, ::AWS::CloudWatchOmni::UpdateAccessProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCESSPROFILE, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCESSPROFILE}

    # Updates an existing alert.
    #
    # Only non-null fields overwrite existing values.
    cbor_operation update_alert, "UpdateAlert", ::AWS::CloudWatchOmni::UpdateAlertRequest, ::AWS::CloudWatchOmni::UpdateAlertResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEALERT, throttling_error_codes: THROTTLING_ERRORS_UPDATEALERT}

    # Updates a domain's name or identity provider configuration.
    #
    # Only the provided fields are changed; omitted fields are left
    # unchanged. Renaming a domain also changes the endpoint URLs derived
    # from its name.
    cbor_operation update_domain, "UpdateDomain", ::AWS::CloudWatchOmni::UpdateDomainRequest, ::AWS::CloudWatchOmni::UpdateDomainResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDOMAIN, throttling_error_codes: THROTTLING_ERRORS_UPDATEDOMAIN}

    # Updates an organization domain's name or identity provider
    # configuration. Call this operation in the Region where the domain was
    # created.
    #
    # Only the provided fields are changed; omitted fields are left
    # unchanged. Renaming a domain also changes the endpoint URLs derived
    # from its name.
    cbor_operation update_domain_for_organization, "UpdateDomainForOrganization", ::AWS::CloudWatchOmni::UpdateDomainForOrganizationRequest, ::AWS::CloudWatchOmni::UpdateDomainForOrganizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDOMAINFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEDOMAINFORORGANIZATION}

    # Updates an existing integration, identified by its id, ARN, or name.
    # Only the fields you provide are changed.
    cbor_operation update_integration, "UpdateIntegration", ::AWS::CloudWatchOmni::UpdateIntegrationRequest, ::AWS::CloudWatchOmni::UpdateIntegrationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEINTEGRATION}

    # Replaces a lookup table's content, its description, or both.
    #
    # Only the fields you provide are changed. Replacing the content
    # replaces every row: there is no partial row update.
    cbor_operation update_lookup, "UpdateLookup", ::AWS::CloudWatchOmni::UpdateLookupRequest, ::AWS::CloudWatchOmni::UpdateLookupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELOOKUP, throttling_error_codes: THROTTLING_ERRORS_UPDATELOOKUP}

    # Updates an existing dashboard within a space.
    #
    # Only the provided fields are changed; omitted fields are left
    # unchanged.
    cbor_operation update_omni_dashboard, "UpdateOmniDashboard", ::AWS::CloudWatchOmni::UpdateOmniDashboardRequest, ::AWS::CloudWatchOmni::UpdateOmniDashboardResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEOMNIDASHBOARD, throttling_error_codes: THROTTLING_ERRORS_UPDATEOMNIDASHBOARD}

    # Updates an existing SLO.
    #
    # Omitted members are left unchanged, and a member that is present
    # replaces that block whole, so read the SLO, change it, and write it
    # back. Changing the SLI starts a new revision, which restarts the
    # window totals.
    cbor_operation update_omni_slo, "UpdateOmniSlo", ::AWS::CloudWatchOmni::UpdateOmniSloRequest, ::AWS::CloudWatchOmni::UpdateOmniSloResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEOMNISLO, throttling_error_codes: THROTTLING_ERRORS_UPDATEOMNISLO}

    # Updates a space.
    #
    # Only the provided fields are changed; omitted fields are left
    # unchanged.
    cbor_operation update_space, "UpdateSpace", ::AWS::CloudWatchOmni::UpdateSpaceRequest, ::AWS::CloudWatchOmni::UpdateSpaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESPACE, throttling_error_codes: THROTTLING_ERRORS_UPDATESPACE}

    # Updates an existing view's definition and/or description.
    #
    # Only the fields you provide are changed. Managed views cannot be
    # updated.
    cbor_operation update_view, "UpdateView", ::AWS::CloudWatchOmni::UpdateViewRequest, ::AWS::CloudWatchOmni::UpdateViewResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEVIEW, throttling_error_codes: THROTTLING_ERRORS_UPDATEVIEW}

    # Creates an experiment.
    #
    # An experiment defines the target its runs are tested against and the
    # configuration for its type; each run specifies the dataset it tests
    # and the evaluators it is scored with. The name, description, and
    # configuration can be changed later, but the target and type cannot.
    #
    # Use GetExperiment to retrieve the experiment, ListExperiments to
    # enumerate experiments, UpdateExperiment to modify it, and
    # DeleteExperiment to remove it.
    cbor_operation create_experiment, "CreateExperiment", ::AWS::CloudWatchOmni::CreateExperimentRequest, ::AWS::CloudWatchOmni::CreateExperimentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEEXPERIMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEEXPERIMENT},
      idempotency_token: true

    # Retrieves the details of an experiment by ID.
    #
    # The response includes the experiment's target, type, configuration,
    # run count, latest run, and baseline run. To read the experiment's
    # tags, call ListTagsForResource with its ARN. Use ListExperiments to
    # enumerate experiments.
    cbor_operation get_experiment, "GetExperiment", ::AWS::CloudWatchOmni::GetExperimentRequest, ::AWS::CloudWatchOmni::GetExperimentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETEXPERIMENT, throttling_error_codes: THROTTLING_ERRORS_GETEXPERIMENT}

    # Updates an experiment.
    #
    # Only the provided fields are changed; omitted fields are left
    # unchanged. A request must set at least one of name, description,
    # experimentConfig, or baselineRunId, and the target and type cannot be
    # changed.
    #
    # Fails with a ConflictException if experimentConfig is changed while a
    # run is RUNNING or STOPPING. Changes to the name, description, or
    # baseline run are always allowed.
    cbor_operation update_experiment, "UpdateExperiment", ::AWS::CloudWatchOmni::UpdateExperimentRequest, ::AWS::CloudWatchOmni::UpdateExperimentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEEXPERIMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEEXPERIMENT}

    # Deletes an experiment and its runs.
    #
    # The runs' stored results and cases are also deleted; records in the
    # caller's log group are kept. Fails with a ConflictException while a
    # run is RUNNING or STOPPING; stop the runs first. Deleting an
    # experiment that does not exist or was already deleted succeeds.
    #
    # A large experiment can take more than one call: while the delete is
    # still in progress, the call fails with a ConflictException
    # (DELETE_IN_PROGRESS), and repeating the call continues it.
    cbor_operation delete_experiment, "DeleteExperiment", ::AWS::CloudWatchOmni::DeleteExperimentRequest, ::AWS::CloudWatchOmni::DeleteExperimentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEXPERIMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEEXPERIMENT}

    # Lists the experiments in the caller's account.
    #
    # Returns a summary for each experiment, newest first. Results can be
    # filtered by experiment type, target service name, and creation time.
    # An experiment is returned only when it matches every specified filter.
    # Use GetExperiment to retrieve a single experiment's full detail. To
    # find experiments by tag, use the Resource Groups Tagging API.
    cbor_operation list_experiments, "ListExperiments", ::AWS::CloudWatchOmni::ListExperimentsRequest, ::AWS::CloudWatchOmni::ListExperimentsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTEXPERIMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTEXPERIMENTS}

    # Completes a run that is reported from the caller's code.
    #
    # Call this after reporting the run's cases with
    # PutExperimentRunResults. The run's status becomes COMPLETED, and the
    # service computes its summary and, when it has a rule, its verdict.
    # Cases that were never reported count as not run. The run record is
    # written to the run's log stream in the experiment's results log group.
    #
    # After the run ends, PutExperimentRunResults calls for it fail with a
    # ConflictException (RUN_TERMINAL).
    cbor_operation complete_experiment_run, "CompleteExperimentRun", ::AWS::CloudWatchOmni::CompleteExperimentRunRequest, ::AWS::CloudWatchOmni::CompleteExperimentRunResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_COMPLETEEXPERIMENTRUN, throttling_error_codes: THROTTLING_ERRORS_COMPLETEEXPERIMENTRUN}

    # Deletes a run that has ended.
    #
    # Also deletes the run's stored results and cases, and the live control
    # run of a target run. Records in the experiment's results log group, in
    # the log stream {experimentId}/{runId}, are kept, so a deleted run's ID
    # cannot be reused: PutExperimentRunResults fails with a
    # ConflictException (RUN_ID_DELETED). Deleting a run that does not exist
    # or was already deleted succeeds, but the experiment must exist.
    #
    # Fails with a ConflictException (RUN_ACTIVE) while the run is RUNNING
    # or STOPPING; stop or complete it first. Also fails with RUN_REFERENCED
    # for a live control run while its target run exists, and for the
    # control of a RUNNING or STOPPING run. A run with many cases can need
    # more than one call: DELETE_IN_PROGRESS means the delete is still in
    # progress, and repeating the call continues it.
    cbor_operation delete_experiment_run, "DeleteExperimentRun", ::AWS::CloudWatchOmni::DeleteExperimentRunRequest, ::AWS::CloudWatchOmni::DeleteExperimentRunResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEXPERIMENTRUN, throttling_error_codes: THROTTLING_ERRORS_DELETEEXPERIMENTRUN}

    # Retrieves the details of a run.
    #
    # The response includes the run's status, progress, case summary,
    # evaluator metrics and, when it has a rule, its verdict and the checks
    # behind it. For a hosted run, it also includes the batch evaluation's
    # progress.
    cbor_operation get_experiment_run, "GetExperimentRun", ::AWS::CloudWatchOmni::GetExperimentRunRequest, ::AWS::CloudWatchOmni::GetExperimentRunResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETEXPERIMENTRUN, throttling_error_codes: THROTTLING_ERRORS_GETEXPERIMENTRUN}

    # Lists the runs of an experiment.
    #
    # Returns a summary for each run, newest first. Use GetExperimentRun to
    # retrieve a single run's full details.
    cbor_operation list_experiment_runs, "ListExperimentRuns", ::AWS::CloudWatchOmni::ListExperimentRunsRequest, ::AWS::CloudWatchOmni::ListExperimentRunsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTEXPERIMENTRUNS, throttling_error_codes: THROTTLING_ERRORS_LISTEXPERIMENTRUNS}

    # Reports a batch of scored cases for a run.
    #
    # Applies to runs reported from the caller's code (REPORTED runs). Each
    # call reports up to 25 cases. The first call with a new runId creates
    # the run and must include the run block. Repeat the call to report more
    # cases, then call CompleteExperimentRun to end the run. Fails with a
    # ConflictException (RUN_TERMINAL) for a run that has ended, and
    # (RUN_ID_DELETED) for the runId of a deleted run.
    #
    # The batch is atomic: an invalid item fails the whole request with a
    # ValidationException that names the item and field (for example,
    # results[3].caseId), and nothing is written. A request is at most 1 MB,
    # and each results item at most 256 KB as canonical JSON. A larger item
    # fails with a ValidationException, and a larger request is rejected
    # before it reaches the API.
    cbor_operation put_experiment_run_results, "PutExperimentRunResults", ::AWS::CloudWatchOmni::PutExperimentRunResultsRequest, ::AWS::CloudWatchOmni::PutExperimentRunResultsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTEXPERIMENTRUNRESULTS, throttling_error_codes: THROTTLING_ERRORS_PUTEXPERIMENTRUNRESULTS},
      idempotency_token: true

    # Starts a hosted run of an experiment.
    #
    # The service runs the dataset's cases against the given version of the
    # experiment's target with an Amazon Bedrock AgentCore batch evaluation
    # and scores them with the given evaluators. The run starts as RUNNING
    # and ends as COMPLETED, or as DID_NOT_FINISH when it is stopped or
    # fails. Use GetExperimentRun to check the run's progress.
    #
    # When the run has a rule, it gets a verdict when it ends. A target
    # control starts a second, live control run alongside this one.
    cbor_operation start_experiment_run, "StartExperimentRun", ::AWS::CloudWatchOmni::StartExperimentRunRequest, ::AWS::CloudWatchOmni::StartExperimentRunResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTEXPERIMENTRUN, throttling_error_codes: THROTTLING_ERRORS_STARTEXPERIMENTRUN},
      idempotency_token: true

    # Stops a run.
    #
    # Applies to runs reported from the caller's code and to hosted runs.
    # The run ends as DID_NOT_FINISH with statusReason STOPPED; a hosted run
    # is STOPPING until its batch evaluation has stopped. Stopping a run
    # that is STOPPING or has ended returns its current state.
    #
    # Fails with a ConflictException (RUN_TERMINAL) while a
    # CompleteExperimentRun call is finishing the run; retry
    # CompleteExperimentRun instead.
    cbor_operation stop_experiment_run, "StopExperimentRun", ::AWS::CloudWatchOmni::StopExperimentRunRequest, ::AWS::CloudWatchOmni::StopExperimentRunResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STOPEXPERIMENTRUN, throttling_error_codes: THROTTLING_ERRORS_STOPEXPERIMENTRUN}

    def get_context_graph_pages(input : GetContextGraphRequest) : ::Iterator(GetContextGraphResponse)
      Paginators::GetContextGraph.new(self, input)
    end

    define_kwargs_overload(:get_context_graph_pages, GetContextGraphRequest, ::Iterator(GetContextGraphResponse))

    def get_context_graph_each_item(input : GetContextGraphRequest) : ::Iterator(Node)
      get_context_graph_pages(input).flat_map do |page|
        page.nodes || ::Array(Node?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_context_graph_each_item, GetContextGraphRequest, ::Iterator(Node))

    def get_telemetry_query_results_pages(input : GetTelemetryQueryResultsRequest) : ::Iterator(GetTelemetryQueryResultsResponse)
      Paginators::GetTelemetryQueryResults.new(self, input)
    end

    define_kwargs_overload(:get_telemetry_query_results_pages, GetTelemetryQueryResultsRequest, ::Iterator(GetTelemetryQueryResultsResponse))

    def get_telemetry_query_results_each_item(input : GetTelemetryQueryResultsRequest) : ::Iterator(::Hash(::String, ::String))
      get_telemetry_query_results_pages(input).flat_map do |page|
        page.rows || ::Array(::Hash(::String, ::String)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_telemetry_query_results_each_item, GetTelemetryQueryResultsRequest, ::Iterator(::Hash(::String, ::String)))

    def list_access_grants_pages(input : ListAccessGrantsRequest) : ::Iterator(ListAccessGrantsResponse)
      Paginators::ListAccessGrants.new(self, input)
    end

    define_kwargs_overload(:list_access_grants_pages, ListAccessGrantsRequest, ::Iterator(ListAccessGrantsResponse))

    def list_access_grants_each_item(input : ListAccessGrantsRequest) : ::Iterator(AccessGrantSummary)
      list_access_grants_pages(input).flat_map do |page|
        page.items || ::Array(AccessGrantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_grants_each_item, ListAccessGrantsRequest, ::Iterator(AccessGrantSummary))

    def list_access_profiles_pages(input : ListAccessProfilesRequest) : ::Iterator(ListAccessProfilesResponse)
      Paginators::ListAccessProfiles.new(self, input)
    end

    define_kwargs_overload(:list_access_profiles_pages, ListAccessProfilesRequest, ::Iterator(ListAccessProfilesResponse))

    def list_access_profiles_each_item(input : ListAccessProfilesRequest) : ::Iterator(AccessProfileSummary)
      list_access_profiles_pages(input).flat_map do |page|
        page.items || ::Array(AccessProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_profiles_each_item, ListAccessProfilesRequest, ::Iterator(AccessProfileSummary))

    def list_alerts_pages(input : ListAlertsRequest) : ::Iterator(ListAlertsResponse)
      Paginators::ListAlerts.new(self, input)
    end

    define_kwargs_overload(:list_alerts_pages, ListAlertsRequest, ::Iterator(ListAlertsResponse))

    def list_alerts_each_item(input : ListAlertsRequest) : ::Iterator(AlertSummary)
      list_alerts_pages(input).flat_map do |page|
        page.items || ::Array(AlertSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_alerts_each_item, ListAlertsRequest, ::Iterator(AlertSummary))

    def list_anomalies_pages(input : ListAnomaliesRequest) : ::Iterator(ListAnomaliesResponse)
      Paginators::ListAnomalies.new(self, input)
    end

    define_kwargs_overload(:list_anomalies_pages, ListAnomaliesRequest, ::Iterator(ListAnomaliesResponse))

    def list_anomalies_each_item(input : ListAnomaliesRequest) : ::Iterator(Anomaly)
      list_anomalies_pages(input).flat_map do |page|
        page.items || ::Array(Anomaly?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_anomalies_each_item, ListAnomaliesRequest, ::Iterator(Anomaly))

    def list_domain_access_grants_for_organization_pages(input : ListDomainAccessGrantsForOrganizationRequest) : ::Iterator(ListDomainAccessGrantsForOrganizationResponse)
      Paginators::ListDomainAccessGrantsForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_domain_access_grants_for_organization_pages, ListDomainAccessGrantsForOrganizationRequest, ::Iterator(ListDomainAccessGrantsForOrganizationResponse))

    def list_domain_access_grants_for_organization_each_item(input : ListDomainAccessGrantsForOrganizationRequest) : ::Iterator(OrganizationAccessGrantSummary)
      list_domain_access_grants_for_organization_pages(input).flat_map do |page|
        page.items || ::Array(OrganizationAccessGrantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_access_grants_for_organization_each_item, ListDomainAccessGrantsForOrganizationRequest, ::Iterator(OrganizationAccessGrantSummary))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.items || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))

    def list_integrations_pages(input : ListIntegrationsRequest) : ::Iterator(ListIntegrationsResponse)
      Paginators::ListIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_integrations_pages, ListIntegrationsRequest, ::Iterator(ListIntegrationsResponse))

    def list_integrations_each_item(input : ListIntegrationsRequest) : ::Iterator(Integration)
      list_integrations_pages(input).flat_map do |page|
        page.items || ::Array(Integration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integrations_each_item, ListIntegrationsRequest, ::Iterator(Integration))

    def list_lookups_pages(input : ListLookupsRequest) : ::Iterator(ListLookupsResponse)
      Paginators::ListLookups.new(self, input)
    end

    define_kwargs_overload(:list_lookups_pages, ListLookupsRequest, ::Iterator(ListLookupsResponse))

    def list_lookups_each_item(input : ListLookupsRequest) : ::Iterator(LookupSummary)
      list_lookups_pages(input).flat_map do |page|
        page.items || ::Array(LookupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lookups_each_item, ListLookupsRequest, ::Iterator(LookupSummary))

    def list_observations_pages(input : ListObservationsRequest) : ::Iterator(ListObservationsResponse)
      Paginators::ListObservations.new(self, input)
    end

    define_kwargs_overload(:list_observations_pages, ListObservationsRequest, ::Iterator(ListObservationsResponse))

    def list_observations_each_item(input : ListObservationsRequest) : ::Iterator(Observation)
      list_observations_pages(input).flat_map do |page|
        page.items || ::Array(Observation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_observations_each_item, ListObservationsRequest, ::Iterator(Observation))

    def list_omni_dashboards_pages(input : ListOmniDashboardsRequest) : ::Iterator(ListOmniDashboardsResponse)
      Paginators::ListOmniDashboards.new(self, input)
    end

    define_kwargs_overload(:list_omni_dashboards_pages, ListOmniDashboardsRequest, ::Iterator(ListOmniDashboardsResponse))

    def list_omni_dashboards_each_item(input : ListOmniDashboardsRequest) : ::Iterator(OmniDashboardSummary)
      list_omni_dashboards_pages(input).flat_map do |page|
        page.items || ::Array(OmniDashboardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_omni_dashboards_each_item, ListOmniDashboardsRequest, ::Iterator(OmniDashboardSummary))

    def list_omni_slos_pages(input : ListOmniSlosRequest) : ::Iterator(ListOmniSlosResponse)
      Paginators::ListOmniSlos.new(self, input)
    end

    define_kwargs_overload(:list_omni_slos_pages, ListOmniSlosRequest, ::Iterator(ListOmniSlosResponse))

    def list_omni_slos_each_item(input : ListOmniSlosRequest) : ::Iterator(OmniSloSummary)
      list_omni_slos_pages(input).flat_map do |page|
        page.items || ::Array(OmniSloSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_omni_slos_each_item, ListOmniSlosRequest, ::Iterator(OmniSloSummary))

    def list_spaces_pages(input : ListSpacesRequest) : ::Iterator(ListSpacesResponse)
      Paginators::ListSpaces.new(self, input)
    end

    define_kwargs_overload(:list_spaces_pages, ListSpacesRequest, ::Iterator(ListSpacesResponse))

    def list_spaces_each_item(input : ListSpacesRequest) : ::Iterator(SpaceSummary)
      list_spaces_pages(input).flat_map do |page|
        page.items || ::Array(SpaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spaces_each_item, ListSpacesRequest, ::Iterator(SpaceSummary))

    def list_spaces_for_organization_pages(input : ListSpacesForOrganizationRequest) : ::Iterator(ListSpacesForOrganizationResponse)
      Paginators::ListSpacesForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_spaces_for_organization_pages, ListSpacesForOrganizationRequest, ::Iterator(ListSpacesForOrganizationResponse))

    def list_spaces_for_organization_each_item(input : ListSpacesForOrganizationRequest) : ::Iterator(SpaceSummary)
      list_spaces_for_organization_pages(input).flat_map do |page|
        page.items || ::Array(SpaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spaces_for_organization_each_item, ListSpacesForOrganizationRequest, ::Iterator(SpaceSummary))

    def list_telemetry_fields_pages(input : ListTelemetryFieldsRequest) : ::Iterator(ListTelemetryFieldsResponse)
      Paginators::ListTelemetryFields.new(self, input)
    end

    define_kwargs_overload(:list_telemetry_fields_pages, ListTelemetryFieldsRequest, ::Iterator(ListTelemetryFieldsResponse))

    def list_telemetry_fields_each_item(input : ListTelemetryFieldsRequest) : ::Iterator(Field)
      list_telemetry_fields_pages(input).flat_map do |page|
        page.fields || ::Array(Field?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_telemetry_fields_each_item, ListTelemetryFieldsRequest, ::Iterator(Field))

    def list_telemetry_query_sessions_pages(input : ListTelemetryQuerySessionsRequest) : ::Iterator(ListTelemetryQuerySessionsResponse)
      Paginators::ListTelemetryQuerySessions.new(self, input)
    end

    define_kwargs_overload(:list_telemetry_query_sessions_pages, ListTelemetryQuerySessionsRequest, ::Iterator(ListTelemetryQuerySessionsResponse))

    def list_telemetry_query_sessions_each_item(input : ListTelemetryQuerySessionsRequest) : ::Iterator(SessionSummary)
      list_telemetry_query_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_telemetry_query_sessions_each_item, ListTelemetryQuerySessionsRequest, ::Iterator(SessionSummary))

    def list_views_pages(input : ListViewsRequest) : ::Iterator(ListViewsResponse)
      Paginators::ListViews.new(self, input)
    end

    define_kwargs_overload(:list_views_pages, ListViewsRequest, ::Iterator(ListViewsResponse))

    def list_views_each_item(input : ListViewsRequest) : ::Iterator(ViewSummary)
      list_views_pages(input).flat_map do |page|
        page.items || ::Array(ViewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_views_each_item, ListViewsRequest, ::Iterator(ViewSummary))

    def search_principals_pages(input : SearchPrincipalsRequest) : ::Iterator(SearchPrincipalsResponse)
      Paginators::SearchPrincipals.new(self, input)
    end

    define_kwargs_overload(:search_principals_pages, SearchPrincipalsRequest, ::Iterator(SearchPrincipalsResponse))

    def search_principals_each_item(input : SearchPrincipalsRequest) : ::Iterator(PrincipalSearchResult)
      search_principals_pages(input).flat_map do |page|
        page.results || ::Array(PrincipalSearchResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_principals_each_item, SearchPrincipalsRequest, ::Iterator(PrincipalSearchResult))

    def list_experiments_pages(input : ListExperimentsRequest) : ::Iterator(ListExperimentsResponse)
      Paginators::ListExperiments.new(self, input)
    end

    define_kwargs_overload(:list_experiments_pages, ListExperimentsRequest, ::Iterator(ListExperimentsResponse))

    def list_experiments_each_item(input : ListExperimentsRequest) : ::Iterator(ExperimentSummary)
      list_experiments_pages(input).flat_map do |page|
        page.items || ::Array(ExperimentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiments_each_item, ListExperimentsRequest, ::Iterator(ExperimentSummary))

    def list_experiment_runs_pages(input : ListExperimentRunsRequest) : ::Iterator(ListExperimentRunsResponse)
      Paginators::ListExperimentRuns.new(self, input)
    end

    define_kwargs_overload(:list_experiment_runs_pages, ListExperimentRunsRequest, ::Iterator(ListExperimentRunsResponse))

    def list_experiment_runs_each_item(input : ListExperimentRunsRequest) : ::Iterator(ExperimentRunSummary)
      list_experiment_runs_pages(input).flat_map do |page|
        page.items || ::Array(ExperimentRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiment_runs_each_item, ListExperimentRunsRequest, ::Iterator(ExperimentRunSummary))
    OPERATIONS = {
      {name: :batch_get_omni_slo_report, input: BatchGetOmniSloReportRequest, output: BatchGetOmniSloReportResponse, kind: :request},
      {name: :create_access_grant, input: CreateAccessGrantRequest, output: CreateAccessGrantResponse, kind: :request},
      {name: :create_access_profile, input: CreateAccessProfileRequest, output: CreateAccessProfileResponse, kind: :request},
      {name: :create_alert, input: CreateAlertRequest, output: CreateAlertResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_domain_access_grant_for_organization, input: CreateDomainAccessGrantForOrganizationRequest, output: CreateDomainAccessGrantForOrganizationResponse, kind: :request},
      {name: :create_domain_for_organization, input: CreateDomainForOrganizationRequest, output: CreateDomainForOrganizationResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationRequest, output: CreateIntegrationResponse, kind: :request},
      {name: :create_lookup, input: CreateLookupRequest, output: CreateLookupResponse, kind: :request},
      {name: :create_omni_dashboard, input: CreateOmniDashboardRequest, output: CreateOmniDashboardResponse, kind: :request},
      {name: :create_omni_slo, input: CreateOmniSloRequest, output: CreateOmniSloResponse, kind: :request},
      {name: :create_one_time_deep_link_code, input: CreateOneTimeDeepLinkCodeRequest, output: CreateOneTimeDeepLinkCodeResponse, kind: :request},
      {name: :create_provisioning_roles_for_organization, input: CreateProvisioningRolesForOrganizationRequest, output: CreateProvisioningRolesForOrganizationResponse, kind: :request},
      {name: :create_space, input: CreateSpaceRequest, output: CreateSpaceResponse, kind: :request},
      {name: :create_view, input: CreateViewRequest, output: CreateViewResponse, kind: :request},
      {name: :delete_access_grant, input: DeleteAccessGrantRequest, output: DeleteAccessGrantResponse, kind: :request},
      {name: :delete_access_profile, input: DeleteAccessProfileRequest, output: DeleteAccessProfileResponse, kind: :request},
      {name: :delete_alert, input: DeleteAlertRequest, output: DeleteAlertResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_domain_access_grant_for_organization, input: DeleteDomainAccessGrantForOrganizationRequest, output: DeleteDomainAccessGrantForOrganizationResponse, kind: :request},
      {name: :delete_domain_for_organization, input: DeleteDomainForOrganizationRequest, output: DeleteDomainForOrganizationResponse, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: DeleteIntegrationResponse, kind: :request},
      {name: :delete_lookup, input: DeleteLookupRequest, output: DeleteLookupResponse, kind: :request},
      {name: :delete_omni_dashboard, input: DeleteOmniDashboardRequest, output: DeleteOmniDashboardResponse, kind: :request},
      {name: :delete_omni_slo, input: DeleteOmniSloRequest, output: DeleteOmniSloResponse, kind: :request},
      {name: :delete_space, input: DeleteSpaceRequest, output: DeleteSpaceResponse, kind: :request},
      {name: :delete_view, input: DeleteViewRequest, output: DeleteViewResponse, kind: :request},
      {name: :get_access_grant, input: GetAccessGrantRequest, output: GetAccessGrantResponse, kind: :request},
      {name: :get_access_profile, input: GetAccessProfileRequest, output: GetAccessProfileResponse, kind: :request},
      {name: :get_alert, input: GetAlertRequest, output: GetAlertResponse, kind: :request},
      {name: :get_context_graph, input: GetContextGraphRequest, output: GetContextGraphResponse, kind: :request},
      {name: :get_domain, input: GetDomainRequest, output: GetDomainResponse, kind: :request},
      {name: :get_domain_access_grant_for_organization, input: GetDomainAccessGrantForOrganizationRequest, output: GetDomainAccessGrantForOrganizationResponse, kind: :request},
      {name: :get_domain_for_organization, input: GetDomainForOrganizationRequest, output: GetDomainForOrganizationResponse, kind: :request},
      {name: :get_integration, input: GetIntegrationRequest, output: GetIntegrationResponse, kind: :request},
      {name: :get_intelligence_configuration, input: GetIntelligenceConfigurationRequest, output: GetIntelligenceConfigurationResponse, kind: :request},
      {name: :get_lookup, input: GetLookupRequest, output: GetLookupResponse, kind: :request},
      {name: :get_lookup_data, input: GetLookupDataRequest, output: GetLookupDataResponse, kind: :request},
      {name: :get_omni_dashboard, input: GetOmniDashboardRequest, output: GetOmniDashboardResponse, kind: :request},
      {name: :get_omni_slo, input: GetOmniSloRequest, output: GetOmniSloResponse, kind: :request},
      {name: :get_space, input: GetSpaceRequest, output: GetSpaceResponse, kind: :request},
      {name: :get_space_credentials_for_organization, input: GetSpaceCredentialsForOrganizationRequest, output: GetSpaceCredentialsForOrganizationResponse, kind: :request},
      {name: :get_space_data_access, input: GetSpaceDataAccessRequest, output: GetSpaceDataAccessResponse, kind: :request},
      {name: :get_telemetry_query_results, input: GetTelemetryQueryResultsRequest, output: GetTelemetryQueryResultsResponse, kind: :request},
      {name: :get_view, input: GetViewRequest, output: GetViewResponse, kind: :request},
      {name: :list_access_grants, input: ListAccessGrantsRequest, output: ListAccessGrantsResponse, kind: :request},
      {name: :list_access_profiles, input: ListAccessProfilesRequest, output: ListAccessProfilesResponse, kind: :request},
      {name: :list_alerts, input: ListAlertsRequest, output: ListAlertsResponse, kind: :request},
      {name: :list_anomalies, input: ListAnomaliesRequest, output: ListAnomaliesResponse, kind: :request},
      {name: :list_domain_access_grants_for_organization, input: ListDomainAccessGrantsForOrganizationRequest, output: ListDomainAccessGrantsForOrganizationResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_integrations, input: ListIntegrationsRequest, output: ListIntegrationsResponse, kind: :request},
      {name: :list_lookups, input: ListLookupsRequest, output: ListLookupsResponse, kind: :request},
      {name: :list_observations, input: ListObservationsRequest, output: ListObservationsResponse, kind: :request},
      {name: :list_omni_dashboards, input: ListOmniDashboardsRequest, output: ListOmniDashboardsResponse, kind: :request},
      {name: :list_omni_slos, input: ListOmniSlosRequest, output: ListOmniSlosResponse, kind: :request},
      {name: :list_spaces, input: ListSpacesRequest, output: ListSpacesResponse, kind: :request},
      {name: :list_spaces_for_organization, input: ListSpacesForOrganizationRequest, output: ListSpacesForOrganizationResponse, kind: :request},
      {name: :list_telemetry_fields, input: ListTelemetryFieldsRequest, output: ListTelemetryFieldsResponse, kind: :request},
      {name: :list_telemetry_query_sessions, input: ListTelemetryQuerySessionsRequest, output: ListTelemetryQuerySessionsResponse, kind: :request},
      {name: :list_views, input: ListViewsRequest, output: ListViewsResponse, kind: :request},
      {name: :put_intelligence_configuration, input: PutIntelligenceConfigurationRequest, output: PutIntelligenceConfigurationResponse, kind: :request},
      {name: :search_principals, input: SearchPrincipalsRequest, output: SearchPrincipalsResponse, kind: :request},
      {name: :start_telemetry_query, input: StartTelemetryQueryRequest, output: StartTelemetryQueryResponse, kind: :request},
      {name: :start_telemetry_query_session, input: StartTelemetryQuerySessionRequest, output: StartTelemetryQuerySessionResponse, kind: :request},
      {name: :stop_telemetry_query, input: StopTelemetryQueryRequest, output: StopTelemetryQueryResponse, kind: :request},
      {name: :stop_telemetry_query_session, input: StopTelemetryQuerySessionRequest, output: StopTelemetryQuerySessionResponse, kind: :request},
      {name: :submit_feedback, input: SubmitFeedbackRequest, output: SubmitFeedbackResponse, kind: :request},
      {name: :update_access_profile, input: UpdateAccessProfileRequest, output: UpdateAccessProfileResponse, kind: :request},
      {name: :update_alert, input: UpdateAlertRequest, output: UpdateAlertResponse, kind: :request},
      {name: :update_domain, input: UpdateDomainRequest, output: UpdateDomainResponse, kind: :request},
      {name: :update_domain_for_organization, input: UpdateDomainForOrganizationRequest, output: UpdateDomainForOrganizationResponse, kind: :request},
      {name: :update_integration, input: UpdateIntegrationRequest, output: UpdateIntegrationResponse, kind: :request},
      {name: :update_lookup, input: UpdateLookupRequest, output: UpdateLookupResponse, kind: :request},
      {name: :update_omni_dashboard, input: UpdateOmniDashboardRequest, output: UpdateOmniDashboardResponse, kind: :request},
      {name: :update_omni_slo, input: UpdateOmniSloRequest, output: UpdateOmniSloResponse, kind: :request},
      {name: :update_space, input: UpdateSpaceRequest, output: UpdateSpaceResponse, kind: :request},
      {name: :update_view, input: UpdateViewRequest, output: UpdateViewResponse, kind: :request},
      {name: :create_experiment, input: CreateExperimentRequest, output: CreateExperimentResponse, kind: :request},
      {name: :get_experiment, input: GetExperimentRequest, output: GetExperimentResponse, kind: :request},
      {name: :update_experiment, input: UpdateExperimentRequest, output: UpdateExperimentResponse, kind: :request},
      {name: :delete_experiment, input: DeleteExperimentRequest, output: DeleteExperimentResponse, kind: :request},
      {name: :list_experiments, input: ListExperimentsRequest, output: ListExperimentsResponse, kind: :request},
      {name: :complete_experiment_run, input: CompleteExperimentRunRequest, output: CompleteExperimentRunResponse, kind: :request},
      {name: :delete_experiment_run, input: DeleteExperimentRunRequest, output: DeleteExperimentRunResponse, kind: :request},
      {name: :get_experiment_run, input: GetExperimentRunRequest, output: GetExperimentRunResponse, kind: :request},
      {name: :list_experiment_runs, input: ListExperimentRunsRequest, output: ListExperimentRunsResponse, kind: :request},
      {name: :put_experiment_run_results, input: PutExperimentRunResultsRequest, output: PutExperimentRunResultsResponse, kind: :request},
      {name: :start_experiment_run, input: StartExperimentRunRequest, output: StartExperimentRunResponse, kind: :request},
      {name: :stop_experiment_run, input: StopExperimentRunRequest, output: StopExperimentRunResponse, kind: :request},
    }
  end
end
