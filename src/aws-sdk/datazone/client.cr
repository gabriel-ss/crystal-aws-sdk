require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DataZone
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "datazone", sdk_id: "DataZone")
    end

    private RETRYABLE_ERRORS_ACCEPTPREDICTIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTSUBSCRIPTIONREQUEST               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ADDENTITYOWNER                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ADDPOLICYGRANT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEENVIRONMENTROLE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEGOVERNEDTERMS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETATTRIBUTESMETADATA              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHPUTATTRIBUTESMETADATA              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELSUBSCRIPTION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCOUNTPOOL                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEASSETFILTER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONNECTION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDESIGNATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTACTION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTBLUEPRINT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGROUPPROFILE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELISTINGCHANGESET                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROJECT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROJECTMEMBERSHIP                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROJECTPROFILE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIPTIONGRANT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIPTIONREQUEST               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIPTIONTARGET                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEUSERPROFILE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCOUNTPOOL                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEASSETFILTER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONNECTION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATAEXPORTCONFIGURATION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDESIGNATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTACTION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTBLUEPRINT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELINEAGEEVENT                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROJECT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROJECTMEMBERSHIP                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROJECTPROFILE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUBSCRIPTIONGRANT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUBSCRIPTIONREQUEST               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUBSCRIPTIONTARGET                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETIMESERIESDATAPOINTS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEENVIRONMENTROLE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEGOVERNEDTERMS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCOUNTPOOL                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSETFILTER                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTION                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATAEXPORTCONFIGURATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDESIGNATION                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTACTION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTBLUEPRINT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTCREDENTIALS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTPROFILE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETGROUPPROFILE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETIAMPORTALLOGINURL                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETJOBRUN                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETLINEAGEEVENT                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETLINEAGENODE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROJECT                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROJECTPROFILE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTION                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTIONGRANT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTIONREQUESTDETAILS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTIONTARGET                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETTIMESERIESDATAPOINT                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETUSERPROFILE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCOUNTPOOLS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCOUNTSINACCOUNTPOOL               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETFILTERS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETREVISIONS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTIONS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATAPRODUCTREVISIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATASOURCERUNACTIVITIES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDESIGNATIONS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENTITYOWNERS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTACTIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTBLUEPRINTS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTPROFILES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOBRUNS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLINEAGEEVENTS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLINEAGENODEHISTORY                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTIFICATIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICYGRANTS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROJECTMEMBERSHIPS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROJECTPROFILES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROJECTS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIPTIONGRANTS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIPTIONREQUESTS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIPTIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIPTIONTARGETS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTIMESERIESDATAPOINTS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_POSTLINEAGEEVENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_POSTTIMESERIESDATAPOINTS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTDATAEXPORTCONFIGURATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_QUERYGRAPH                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTPREDICTIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTSUBSCRIPTIONREQUEST               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVEENTITYOWNER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVEPOLICYGRANT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REVOKESUBSCRIPTION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCH                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHGROUPPROFILES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHLISTINGS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHTYPES                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHUSERPROFILES                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTNOTEBOOKIMPORT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTNOTEBOOKSYNC                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCOUNTPOOL                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSETFILTER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONNECTION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDESIGNATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTACTION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTBLUEPRINT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGROUPPROFILE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROJECT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROJECTPROFILE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEROOTDOMAINUNITOWNER               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUBSCRIPTIONGRANTSTATUS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUBSCRIPTIONREQUEST               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUBSCRIPTIONTARGET                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEUSERPROFILE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEASSET                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSET                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEASSET                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEASSETREVISION                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSETOWNER                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEASSETTYPE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEASSETTYPE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSETTYPE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATAPRODUCT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATAPRODUCT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATAPRODUCT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATAPRODUCTREVISION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATASOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATASOURCE                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDATASOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATASOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATASOURCES                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTDATASOURCERUN                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATASOURCERUN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATASOURCERUNS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAIN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAIN                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDOMAIN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAIN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAINUNIT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAINUNIT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDOMAINUNIT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAINUNIT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINUNITSFORPARENT                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTBLUEPRINTCONFIGURATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTBLUEPRINTCONFIGURATION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTENVIRONMENTBLUEPRINTCONFIGURATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTBLUEPRINTCONFIGURATIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFORMTYPE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFORMTYPE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETFORMTYPE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGLOSSARY                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETGLOSSARY                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGLOSSARY                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGLOSSARY                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGLOSSARYTERM                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETGLOSSARYTERM                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGLOSSARYTERM                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGLOSSARYTERM                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETLISTING                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELISTING                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTMETADATAGENERATIONRUN              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMETADATAGENERATIONRUN                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELMETADATAGENERATIONRUN             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMETADATAGENERATIONRUNS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATENOTEBOOK                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTEBOOK                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATENOTEBOOK                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENOTEBOOK                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTEBOOKS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTNOTEBOOKEXPORT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTEBOOKEXPORT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTNOTEBOOKRUN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTEBOOKRUN                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTEBOOKRUNS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STOPNOTEBOOKRUN                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERULE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRULE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERULE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERULE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRULES                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Accepts automatically generated business-friendly metadata for your
    # Amazon DataZone assets.
    rest_operation accept_predictions, "AcceptPredictions", ::AWS::DataZone::AcceptPredictionsRequest, ::AWS::DataZone::AcceptPredictionsResponse, "PUT", "/v2/domains/{domainIdentifier}/assets/{identifier}/accept-predictions", path_shape: "AcceptPredictionsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTPREDICTIONS},
      idempotency_token: true

    # Accepts a subscription request to a specific asset.
    rest_operation accept_subscription_request, "AcceptSubscriptionRequest", ::AWS::DataZone::AcceptSubscriptionRequestRequest, ::AWS::DataZone::AcceptSubscriptionRequestResponse, "PUT", "/v2/domains/{domainIdentifier}/subscription-requests/{identifier}/accept", path_shape: "AcceptSubscriptionRequestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ACCEPTSUBSCRIPTIONREQUEST}

    # Adds the owner of an entity (a domain unit).
    rest_operation add_entity_owner, "AddEntityOwner", ::AWS::DataZone::AddEntityOwnerRequest, ::AWS::DataZone::AddEntityOwnerResponse, "POST", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/addOwner", path_shape: "AddEntityOwnerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDENTITYOWNER},
      idempotency_token: true

    # Adds a policy grant (an authorization policy) to a specified entity,
    # including domain units, environment blueprint configurations, or
    # environment profiles.
    rest_operation add_policy_grant, "AddPolicyGrant", ::AWS::DataZone::AddPolicyGrantRequest, ::AWS::DataZone::AddPolicyGrantResponse, "POST", "/v2/domains/{domainIdentifier}/policies/managed/{entityType}/{entityIdentifier}/addGrant", path_shape: "AddPolicyGrantInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDPOLICYGRANT},
      idempotency_token: true

    # Associates the environment role in Amazon DataZone.
    rest_operation associate_environment_role, "AssociateEnvironmentRole", ::AWS::DataZone::AssociateEnvironmentRoleRequest, ::AWS::DataZone::AssociateEnvironmentRoleResponse, "PUT", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/roles/{environmentRoleArn}", path_shape: "AssociateEnvironmentRoleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEENVIRONMENTROLE}

    # Associates governed terms with an asset.
    rest_operation associate_governed_terms, "AssociateGovernedTerms", ::AWS::DataZone::AssociateGovernedTermsRequest, ::AWS::DataZone::AssociateGovernedTermsResponse, "PATCH", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/associate-governed-terms", path_shape: "AssociateGovernedTermsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEGOVERNEDTERMS}

    # Gets the attribute metadata.
    rest_operation batch_get_attributes_metadata, "BatchGetAttributesMetadata", ::AWS::DataZone::BatchGetAttributesMetadataRequest, ::AWS::DataZone::BatchGetAttributesMetadataResponse, "GET", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/attributes-metadata", path_shape: "BatchGetAttributesMetadataInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETATTRIBUTESMETADATA}

    # Writes the attribute metadata.
    rest_operation batch_put_attributes_metadata, "BatchPutAttributesMetadata", ::AWS::DataZone::BatchPutAttributesMetadataRequest, ::AWS::DataZone::BatchPutAttributesMetadataResponse, "PUT", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/attributes-metadata", path_shape: "BatchPutAttributesMetadataInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHPUTATTRIBUTESMETADATA},
      idempotency_token: true

    # Cancels the subscription to the specified asset.
    rest_operation cancel_subscription, "CancelSubscription", ::AWS::DataZone::CancelSubscriptionRequest, ::AWS::DataZone::CancelSubscriptionResponse, "PUT", "/v2/domains/{domainIdentifier}/subscriptions/{identifier}/cancel", path_shape: "CancelSubscriptionInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELSUBSCRIPTION}

    # Creates an account pool.
    rest_operation create_account_pool, "CreateAccountPool", ::AWS::DataZone::CreateAccountPoolRequest, ::AWS::DataZone::CreateAccountPoolResponse, "POST", "/v2/domains/{domainIdentifier}/account-pools", path_shape: "CreateAccountPoolInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEACCOUNTPOOL}

    # Creates a data asset filter.
    #
    # Asset filters provide a sophisticated way to create controlled views
    # of data assets by selecting specific columns or applying row-level
    # filters. This capability is crucial for organizations that need to
    # share data while maintaining security and privacy controls. For
    # example, your database might be filtered to show only non-PII fields
    # to certain users, or sales data might be filtered by region for
    # different regional teams. Asset filters enable fine-grained access
    # control while maintaining a single source of truth.
    #
    # Prerequisites:
    #
    # - A valid domain (`--domain-identifier`) must exist.
    # - A data asset (`--asset-identifier`) must already be created under
    #   that domain.
    # - The asset must have the referenced columns available in its schema
    #   for column-based filtering.
    # - You cannot specify both (`columnConfiguration`,
    #   `rowConfiguration`)at the same time.
    rest_operation create_asset_filter, "CreateAssetFilter", ::AWS::DataZone::CreateAssetFilterRequest, ::AWS::DataZone::CreateAssetFilterResponse, "POST", "/v2/domains/{domainIdentifier}/assets/{assetIdentifier}/filters", path_shape: "CreateAssetFilterInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEASSETFILTER},
      idempotency_token: true

    # Creates a new connection. In Amazon DataZone, a connection enables you
    # to connect your resources (domains, projects, and environments) to
    # external resources and services.
    rest_operation create_connection, "CreateConnection", ::AWS::DataZone::CreateConnectionRequest, ::AWS::DataZone::CreateConnectionResponse, "POST", "/v2/domains/{domainIdentifier}/connections", path_shape: "CreateConnectionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATECONNECTION},
      idempotency_token: true

    # Creates a new user-defined designation with a Cedar permit policy. The
    # designation defines a named role that can be assigned to project
    # members through `CreateProjectMembership` or granted through
    # `AddPolicyGrant`.
    rest_operation create_designation, "CreateDesignation", ::AWS::DataZone::CreateDesignationRequest, ::AWS::DataZone::CreateDesignationResponse, "POST", "/v2/domains/{domainIdentifier}/designations", path_shape: "CreateDesignationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDESIGNATION}

    # Create an Amazon DataZone environment.
    rest_operation create_environment, "CreateEnvironment", ::AWS::DataZone::CreateEnvironmentRequest, ::AWS::DataZone::CreateEnvironmentResponse, "POST", "/v2/domains/{domainIdentifier}/environments", path_shape: "CreateEnvironmentInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENT}

    # Creates an action for the environment, for example, creates a console
    # link for an analytics tool that is available in this environment.
    rest_operation create_environment_action, "CreateEnvironmentAction", ::AWS::DataZone::CreateEnvironmentActionRequest, ::AWS::DataZone::CreateEnvironmentActionResponse, "POST", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/actions", path_shape: "CreateEnvironmentActionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTACTION}

    # Creates a Amazon DataZone blueprint.
    rest_operation create_environment_blueprint, "CreateEnvironmentBlueprint", ::AWS::DataZone::CreateEnvironmentBlueprintRequest, ::AWS::DataZone::CreateEnvironmentBlueprintResponse, "POST", "/v2/domains/{domainIdentifier}/environment-blueprints", path_shape: "CreateEnvironmentBlueprintInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTBLUEPRINT}

    # Creates an Amazon DataZone environment profile.
    rest_operation create_environment_profile, "CreateEnvironmentProfile", ::AWS::DataZone::CreateEnvironmentProfileRequest, ::AWS::DataZone::CreateEnvironmentProfileResponse, "POST", "/v2/domains/{domainIdentifier}/environment-profiles", path_shape: "CreateEnvironmentProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTPROFILE}

    # Creates a group profile in Amazon DataZone.
    rest_operation create_group_profile, "CreateGroupProfile", ::AWS::DataZone::CreateGroupProfileRequest, ::AWS::DataZone::CreateGroupProfileResponse, "POST", "/v2/domains/{domainIdentifier}/group-profiles", path_shape: "CreateGroupProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEGROUPPROFILE},
      idempotency_token: true

    # Publishes a listing (a record of an asset at a given time) or removes
    # a listing from the catalog.
    rest_operation create_listing_change_set, "CreateListingChangeSet", ::AWS::DataZone::CreateListingChangeSetRequest, ::AWS::DataZone::CreateListingChangeSetResponse, "POST", "/v2/domains/{domainIdentifier}/listings/change-set", path_shape: "CreateListingChangeSetInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELISTINGCHANGESET},
      idempotency_token: true

    # Creates an Amazon DataZone project.
    rest_operation create_project, "CreateProject", ::AWS::DataZone::CreateProjectRequest, ::AWS::DataZone::CreateProjectResponse, "POST", "/v2/domains/{domainIdentifier}/projects", path_shape: "CreateProjectInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPROJECT}

    # Creates a project membership in Amazon DataZone.
    rest_operation create_project_membership, "CreateProjectMembership", ::AWS::DataZone::CreateProjectMembershipRequest, ::AWS::DataZone::CreateProjectMembershipResponse, "POST", "/v2/domains/{domainIdentifier}/projects/{projectIdentifier}/createMembership", path_shape: "CreateProjectMembershipInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROJECTMEMBERSHIP}

    # Creates a project profile.
    rest_operation create_project_profile, "CreateProjectProfile", ::AWS::DataZone::CreateProjectProfileRequest, ::AWS::DataZone::CreateProjectProfileResponse, "POST", "/v2/domains/{domainIdentifier}/project-profiles", path_shape: "CreateProjectProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPROJECTPROFILE}

    # Creates a subsscription grant in Amazon DataZone.
    rest_operation create_subscription_grant, "CreateSubscriptionGrant", ::AWS::DataZone::CreateSubscriptionGrantRequest, ::AWS::DataZone::CreateSubscriptionGrantResponse, "POST", "/v2/domains/{domainIdentifier}/subscription-grants", path_shape: "CreateSubscriptionGrantInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIPTIONGRANT},
      idempotency_token: true

    # Creates a subscription request in Amazon DataZone.
    rest_operation create_subscription_request, "CreateSubscriptionRequest", ::AWS::DataZone::CreateSubscriptionRequestRequest, ::AWS::DataZone::CreateSubscriptionRequestResponse, "POST", "/v2/domains/{domainIdentifier}/subscription-requests", path_shape: "CreateSubscriptionRequestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIPTIONREQUEST},
      idempotency_token: true

    # Creates a subscription target in Amazon DataZone.
    rest_operation create_subscription_target, "CreateSubscriptionTarget", ::AWS::DataZone::CreateSubscriptionTargetRequest, ::AWS::DataZone::CreateSubscriptionTargetResponse, "POST", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/subscription-targets", path_shape: "CreateSubscriptionTargetInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIPTIONTARGET},
      idempotency_token: true

    # Creates a user profile in Amazon DataZone.
    rest_operation create_user_profile, "CreateUserProfile", ::AWS::DataZone::CreateUserProfileRequest, ::AWS::DataZone::CreateUserProfileResponse, "POST", "/v2/domains/{domainIdentifier}/user-profiles", path_shape: "CreateUserProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEUSERPROFILE},
      idempotency_token: true

    # Deletes an account pool.
    rest_operation delete_account_pool, "DeleteAccountPool", ::AWS::DataZone::DeleteAccountPoolRequest, ::AWS::DataZone::DeleteAccountPoolResponse, "DELETE", "/v2/domains/{domainIdentifier}/account-pools/{identifier}", path_shape: "DeleteAccountPoolInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCOUNTPOOL}

    # Deletes an asset filter.
    #
    # Prerequisites:
    #
    # - The asset filter must exist.
    # - The domain and asset must not have been deleted.
    # - Ensure the --identifier refers to a valid filter ID.
    rest_operation delete_asset_filter, "DeleteAssetFilter", ::AWS::DataZone::DeleteAssetFilterRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/assets/{assetIdentifier}/filters/{identifier}", return_type: Nil, path_shape: "DeleteAssetFilterInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEASSETFILTER}

    # Deletes and connection. In Amazon DataZone, a connection enables you
    # to connect your resources (domains, projects, and environments) to
    # external resources and services.
    rest_operation delete_connection, "DeleteConnection", ::AWS::DataZone::DeleteConnectionRequest, ::AWS::DataZone::DeleteConnectionResponse, "DELETE", "/v2/domains/{domainIdentifier}/connections/{identifier}", path_shape: "DeleteConnectionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTION}

    # Deletes data export configuration for a domain.
    #
    # This operation does not delete the S3 table created by the
    # PutDataExportConfiguration operation.
    #
    # To temporarily disable export without deleting the configuration, use
    # the PutDataExportConfiguration operation with the `--no-enable-export`
    # flag instead. This allows you to re-enable export for the same domain
    # using the `--enable-export` flag without deleting S3 table.
    rest_operation delete_data_export_configuration, "DeleteDataExportConfiguration", ::AWS::DataZone::DeleteDataExportConfigurationRequest, ::AWS::DataZone::DeleteDataExportConfigurationResponse, "DELETE", "/v2/domains/{domainIdentifier}/data-export-configuration", path_shape: "DeleteDataExportConfigurationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATAEXPORTCONFIGURATION}

    # Deletes a user-created designation. Managed designations cannot be
    # deleted. The call fails if the designation has `deletionProtection`
    # enabled or if any project member still holds it. This operation is
    # idempotent.
    rest_operation delete_designation, "DeleteDesignation", ::AWS::DataZone::DeleteDesignationRequest, ::AWS::DataZone::DeleteDesignationResponse, "DELETE", "/v2/domains/{domainIdentifier}/designations/{identifier}", path_shape: "DeleteDesignationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDESIGNATION}

    # Deletes an environment in Amazon DataZone.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::DataZone::DeleteEnvironmentRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/environments/{identifier}", return_type: Nil, path_shape: "DeleteEnvironmentInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENT}

    # Deletes an action for the environment, for example, deletes a console
    # link for an analytics tool that is available in this environment.
    rest_operation delete_environment_action, "DeleteEnvironmentAction", ::AWS::DataZone::DeleteEnvironmentActionRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/actions/{identifier}", return_type: Nil, path_shape: "DeleteEnvironmentActionInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTACTION}

    # Deletes a blueprint in Amazon DataZone.
    rest_operation delete_environment_blueprint, "DeleteEnvironmentBlueprint", ::AWS::DataZone::DeleteEnvironmentBlueprintRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/environment-blueprints/{identifier}", return_type: Nil, path_shape: "DeleteEnvironmentBlueprintInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTBLUEPRINT}

    # Deletes an environment profile in Amazon DataZone.
    rest_operation delete_environment_profile, "DeleteEnvironmentProfile", ::AWS::DataZone::DeleteEnvironmentProfileRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/environment-profiles/{identifier}", return_type: Nil, path_shape: "DeleteEnvironmentProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTPROFILE}

    # Deletes the specified lineage event.
    rest_operation delete_lineage_event, "DeleteLineageEvent", ::AWS::DataZone::DeleteLineageEventRequest, ::AWS::DataZone::DeleteLineageEventResponse, "DELETE", "/v2/domains/{domainIdentifier}/lineage/events/{identifier}", path_shape: "DeleteLineageEventInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELINEAGEEVENT}

    # Deletes a project in Amazon DataZone.
    rest_operation delete_project, "DeleteProject", ::AWS::DataZone::DeleteProjectRequest, ::AWS::DataZone::DeleteProjectResponse, "DELETE", "/v2/domains/{domainIdentifier}/projects/{identifier}", path_shape: "DeleteProjectInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROJECT}

    # Deletes project membership in Amazon DataZone.
    rest_operation delete_project_membership, "DeleteProjectMembership", ::AWS::DataZone::DeleteProjectMembershipRequest, ::AWS::DataZone::DeleteProjectMembershipResponse, "POST", "/v2/domains/{domainIdentifier}/projects/{projectIdentifier}/deleteMembership", path_shape: "DeleteProjectMembershipInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROJECTMEMBERSHIP}

    # Deletes a project profile.
    rest_operation delete_project_profile, "DeleteProjectProfile", ::AWS::DataZone::DeleteProjectProfileRequest, ::AWS::DataZone::DeleteProjectProfileResponse, "DELETE", "/v2/domains/{domainIdentifier}/project-profiles/{identifier}", path_shape: "DeleteProjectProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROJECTPROFILE}

    # Deletes and subscription grant in Amazon DataZone.
    rest_operation delete_subscription_grant, "DeleteSubscriptionGrant", ::AWS::DataZone::DeleteSubscriptionGrantRequest, ::AWS::DataZone::DeleteSubscriptionGrantResponse, "DELETE", "/v2/domains/{domainIdentifier}/subscription-grants/{identifier}", path_shape: "DeleteSubscriptionGrantInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETESUBSCRIPTIONGRANT}

    # Deletes a subscription request in Amazon DataZone.
    rest_operation delete_subscription_request, "DeleteSubscriptionRequest", ::AWS::DataZone::DeleteSubscriptionRequestRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/subscription-requests/{identifier}", return_type: Nil, path_shape: "DeleteSubscriptionRequestInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUBSCRIPTIONREQUEST}

    # Deletes a subscription target in Amazon DataZone.
    rest_operation delete_subscription_target, "DeleteSubscriptionTarget", ::AWS::DataZone::DeleteSubscriptionTargetRequest, nil, "DELETE", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/subscription-targets/{identifier}", return_type: Nil, path_shape: "DeleteSubscriptionTargetInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUBSCRIPTIONTARGET}

    # Deletes the specified time series form for the specified asset.
    rest_operation delete_time_series_data_points, "DeleteTimeSeriesDataPoints", ::AWS::DataZone::DeleteTimeSeriesDataPointsRequest, ::AWS::DataZone::DeleteTimeSeriesDataPointsResponse, "DELETE", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/time-series-data-points", path_shape: "DeleteTimeSeriesDataPointsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETIMESERIESDATAPOINTS},
      idempotency_token: true

    # Disassociates the environment role in Amazon DataZone.
    rest_operation disassociate_environment_role, "DisassociateEnvironmentRole", ::AWS::DataZone::DisassociateEnvironmentRoleRequest, ::AWS::DataZone::DisassociateEnvironmentRoleResponse, "DELETE", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/roles/{environmentRoleArn}", path_shape: "DisassociateEnvironmentRoleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEENVIRONMENTROLE}

    # Disassociates restricted terms from an asset.
    rest_operation disassociate_governed_terms, "DisassociateGovernedTerms", ::AWS::DataZone::DisassociateGovernedTermsRequest, ::AWS::DataZone::DisassociateGovernedTermsResponse, "PATCH", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/disassociate-governed-terms", path_shape: "DisassociateGovernedTermsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEGOVERNEDTERMS}

    # Gets the details of the account pool.
    rest_operation get_account_pool, "GetAccountPool", ::AWS::DataZone::GetAccountPoolRequest, ::AWS::DataZone::GetAccountPoolResponse, "GET", "/v2/domains/{domainIdentifier}/account-pools/{identifier}", path_shape: "GetAccountPoolInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTPOOL}

    # Gets an asset filter.
    #
    # Prerequisites:
    #
    # - Domain (`--domain-identifier`), asset (`--asset-identifier`), and
    #   filter (`--identifier`) must all exist.
    # - The asset filter should not have been deleted.
    # - The asset must still exist (since the filter is linked to it).
    rest_operation get_asset_filter, "GetAssetFilter", ::AWS::DataZone::GetAssetFilterRequest, ::AWS::DataZone::GetAssetFilterResponse, "GET", "/v2/domains/{domainIdentifier}/assets/{assetIdentifier}/filters/{identifier}", path_shape: "GetAssetFilterInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETASSETFILTER}

    # Gets a connection. In Amazon DataZone, a connection enables you to
    # connect your resources (domains, projects, and environments) to
    # external resources and services.
    rest_operation get_connection, "GetConnection", ::AWS::DataZone::GetConnectionRequest, ::AWS::DataZone::GetConnectionResponse, "GET", "/v2/domains/{domainIdentifier}/connections/{identifier}", path_shape: "GetConnectionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTION}

    # Gets data export configuration details.
    rest_operation get_data_export_configuration, "GetDataExportConfiguration", ::AWS::DataZone::GetDataExportConfigurationRequest, ::AWS::DataZone::GetDataExportConfigurationResponse, "GET", "/v2/domains/{domainIdentifier}/data-export-configuration", path_shape: "GetDataExportConfigurationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATAEXPORTCONFIGURATION}

    # Gets the details of a designation, including its Cedar permit policy.
    # Returns the full designation record for both system-managed and
    # user-created designations.
    rest_operation get_designation, "GetDesignation", ::AWS::DataZone::GetDesignationRequest, ::AWS::DataZone::GetDesignationResponse, "GET", "/v2/domains/{domainIdentifier}/designations/{identifier}", path_shape: "GetDesignationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDESIGNATION}

    # Gets an Amazon DataZone environment.
    rest_operation get_environment, "GetEnvironment", ::AWS::DataZone::GetEnvironmentRequest, ::AWS::DataZone::GetEnvironmentResponse, "GET", "/v2/domains/{domainIdentifier}/environments/{identifier}", path_shape: "GetEnvironmentInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENT}

    # Gets the specified environment action.
    rest_operation get_environment_action, "GetEnvironmentAction", ::AWS::DataZone::GetEnvironmentActionRequest, ::AWS::DataZone::GetEnvironmentActionResponse, "GET", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/actions/{identifier}", path_shape: "GetEnvironmentActionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTACTION}

    # Gets an Amazon DataZone blueprint.
    rest_operation get_environment_blueprint, "GetEnvironmentBlueprint", ::AWS::DataZone::GetEnvironmentBlueprintRequest, ::AWS::DataZone::GetEnvironmentBlueprintResponse, "GET", "/v2/domains/{domainIdentifier}/environment-blueprints/{identifier}", path_shape: "GetEnvironmentBlueprintInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTBLUEPRINT}

    # Gets the credentials of an environment in Amazon DataZone.
    rest_operation get_environment_credentials, "GetEnvironmentCredentials", ::AWS::DataZone::GetEnvironmentCredentialsRequest, ::AWS::DataZone::GetEnvironmentCredentialsResponse, "GET", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/credentials", path_shape: "GetEnvironmentCredentialsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTCREDENTIALS}

    # Gets an evinronment profile in Amazon DataZone.
    rest_operation get_environment_profile, "GetEnvironmentProfile", ::AWS::DataZone::GetEnvironmentProfileRequest, ::AWS::DataZone::GetEnvironmentProfileResponse, "GET", "/v2/domains/{domainIdentifier}/environment-profiles/{identifier}", path_shape: "GetEnvironmentProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTPROFILE}

    # Gets a group profile in Amazon DataZone.
    rest_operation get_group_profile, "GetGroupProfile", ::AWS::DataZone::GetGroupProfileRequest, ::AWS::DataZone::GetGroupProfileResponse, "GET", "/v2/domains/{domainIdentifier}/group-profiles/{groupIdentifier}", path_shape: "GetGroupProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETGROUPPROFILE}

    # Gets the data portal URL for the specified Amazon DataZone domain.
    rest_operation get_iam_portal_login_url, "GetIamPortalLoginUrl", ::AWS::DataZone::GetIamPortalLoginUrlRequest, ::AWS::DataZone::GetIamPortalLoginUrlResponse, "POST", "/v2/domains/{domainIdentifier}/get-portal-login-url", path_shape: "GetIamPortalLoginUrlInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIAMPORTALLOGINURL}

    # The details of the job run.
    rest_operation get_job_run, "GetJobRun", ::AWS::DataZone::GetJobRunRequest, ::AWS::DataZone::GetJobRunResponse, "GET", "/v2/domains/{domainIdentifier}/jobRuns/{identifier}", path_shape: "GetJobRunInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETJOBRUN}

    # Describes the lineage event.
    rest_operation get_lineage_event, "GetLineageEvent", ::AWS::DataZone::GetLineageEventRequest, ::AWS::DataZone::GetLineageEventResponse, "GET", "/v2/domains/{domainIdentifier}/lineage/events/{identifier}", path_shape: "GetLineageEventInput", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETLINEAGEEVENT}

    # Gets the data lineage node.
    rest_operation get_lineage_node, "GetLineageNode", ::AWS::DataZone::GetLineageNodeRequest, ::AWS::DataZone::GetLineageNodeResponse, "GET", "/v2/domains/{domainIdentifier}/lineage/nodes/{identifier}", path_shape: "GetLineageNodeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETLINEAGENODE}

    # Gets a project in Amazon DataZone.
    rest_operation get_project, "GetProject", ::AWS::DataZone::GetProjectRequest, ::AWS::DataZone::GetProjectResponse, "GET", "/v2/domains/{domainIdentifier}/projects/{identifier}", path_shape: "GetProjectInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPROJECT}

    # The details of the project profile.
    rest_operation get_project_profile, "GetProjectProfile", ::AWS::DataZone::GetProjectProfileRequest, ::AWS::DataZone::GetProjectProfileResponse, "GET", "/v2/domains/{domainIdentifier}/project-profiles/{identifier}", path_shape: "GetProjectProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPROJECTPROFILE}

    # Gets a subscription in Amazon DataZone.
    rest_operation get_subscription, "GetSubscription", ::AWS::DataZone::GetSubscriptionRequest, ::AWS::DataZone::GetSubscriptionResponse, "GET", "/v2/domains/{domainIdentifier}/subscriptions/{identifier}", path_shape: "GetSubscriptionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTION}

    # Gets the subscription grant in Amazon DataZone.
    rest_operation get_subscription_grant, "GetSubscriptionGrant", ::AWS::DataZone::GetSubscriptionGrantRequest, ::AWS::DataZone::GetSubscriptionGrantResponse, "GET", "/v2/domains/{domainIdentifier}/subscription-grants/{identifier}", path_shape: "GetSubscriptionGrantInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTIONGRANT}

    # Gets the details of the specified subscription request.
    rest_operation get_subscription_request_details, "GetSubscriptionRequestDetails", ::AWS::DataZone::GetSubscriptionRequestDetailsRequest, ::AWS::DataZone::GetSubscriptionRequestDetailsResponse, "GET", "/v2/domains/{domainIdentifier}/subscription-requests/{identifier}", path_shape: "GetSubscriptionRequestDetailsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTIONREQUESTDETAILS}

    # Gets the subscription target in Amazon DataZone.
    rest_operation get_subscription_target, "GetSubscriptionTarget", ::AWS::DataZone::GetSubscriptionTargetRequest, ::AWS::DataZone::GetSubscriptionTargetResponse, "GET", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/subscription-targets/{identifier}", path_shape: "GetSubscriptionTargetInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTIONTARGET}

    # Gets the existing data point for the asset.
    rest_operation get_time_series_data_point, "GetTimeSeriesDataPoint", ::AWS::DataZone::GetTimeSeriesDataPointRequest, ::AWS::DataZone::GetTimeSeriesDataPointResponse, "GET", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/time-series-data-points/{identifier}", path_shape: "GetTimeSeriesDataPointInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTIMESERIESDATAPOINT}

    # Gets a user profile in Amazon DataZone.
    rest_operation get_user_profile, "GetUserProfile", ::AWS::DataZone::GetUserProfileRequest, ::AWS::DataZone::GetUserProfileResponse, "GET", "/v2/domains/{domainIdentifier}/user-profiles/{userIdentifier}", path_shape: "GetUserProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETUSERPROFILE}

    # Lists existing account pools.
    rest_operation list_account_pools, "ListAccountPools", ::AWS::DataZone::ListAccountPoolsRequest, ::AWS::DataZone::ListAccountPoolsResponse, "GET", "/v2/domains/{domainIdentifier}/account-pools", path_shape: "ListAccountPoolsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTACCOUNTPOOLS}

    # Lists the accounts in the specified account pool.
    rest_operation list_accounts_in_account_pool, "ListAccountsInAccountPool", ::AWS::DataZone::ListAccountsInAccountPoolRequest, ::AWS::DataZone::ListAccountsInAccountPoolResponse, "GET", "/v2/domains/{domainIdentifier}/account-pools/{identifier}/accounts", path_shape: "ListAccountsInAccountPoolInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTACCOUNTSINACCOUNTPOOL}

    # Lists asset filters.
    #
    # Prerequisites:
    #
    # - A valid domain and asset must exist.
    # - The asset must have at least one filter created to return results.
    rest_operation list_asset_filters, "ListAssetFilters", ::AWS::DataZone::ListAssetFiltersRequest, ::AWS::DataZone::ListAssetFiltersResponse, "GET", "/v2/domains/{domainIdentifier}/assets/{assetIdentifier}/filters", path_shape: "ListAssetFiltersInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTASSETFILTERS}

    # Lists the revisions for the asset.
    #
    # Prerequisites:
    #
    # - The asset must exist in the domain.
    # - There must be at least one revision of the asset (which happens
    #   automatically after creation).
    # - The domain must be valid and active.
    # - User must have permissions on the asset and domain.
    rest_operation list_asset_revisions, "ListAssetRevisions", ::AWS::DataZone::ListAssetRevisionsRequest, ::AWS::DataZone::ListAssetRevisionsResponse, "GET", "/v2/domains/{domainIdentifier}/assets/{identifier}/revisions", path_shape: "ListAssetRevisionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSETREVISIONS}

    # Lists connections. In Amazon DataZone, a connection enables you to
    # connect your resources (domains, projects, and environments) to
    # external resources and services.
    rest_operation list_connections, "ListConnections", ::AWS::DataZone::ListConnectionsRequest, ::AWS::DataZone::ListConnectionsResponse, "GET", "/v2/domains/{domainIdentifier}/connections", path_shape: "ListConnectionsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTIONS}

    # Lists data product revisions.
    #
    # Prerequisites:
    #
    # - The data product ID must exist within the domain.
    # - User must have view permissions on the data product.
    # - The domain must be in a valid and accessible state.
    rest_operation list_data_product_revisions, "ListDataProductRevisions", ::AWS::DataZone::ListDataProductRevisionsRequest, ::AWS::DataZone::ListDataProductRevisionsResponse, "GET", "/v2/domains/{domainIdentifier}/data-products/{identifier}/revisions", path_shape: "ListDataProductRevisionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATAPRODUCTREVISIONS}

    # Lists data source run activities.
    rest_operation list_data_source_run_activities, "ListDataSourceRunActivities", ::AWS::DataZone::ListDataSourceRunActivitiesRequest, ::AWS::DataZone::ListDataSourceRunActivitiesResponse, "GET", "/v2/domains/{domainIdentifier}/data-source-runs/{identifier}/activities", path_shape: "ListDataSourceRunActivitiesInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDATASOURCERUNACTIVITIES}

    # Lists the designations in a domain. The response returns
    # system-managed designations first, followed by user-created
    # designations in alphabetical order by name. Results are paginated. Use
    # `nextToken` to retrieve additional pages of results.
    rest_operation list_designations, "ListDesignations", ::AWS::DataZone::ListDesignationsRequest, ::AWS::DataZone::ListDesignationsResponse, "GET", "/v2/domains/{domainIdentifier}/designations", path_shape: "ListDesignationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDESIGNATIONS}

    # Lists the entity (domain units) owners.
    rest_operation list_entity_owners, "ListEntityOwners", ::AWS::DataZone::ListEntityOwnersRequest, ::AWS::DataZone::ListEntityOwnersResponse, "GET", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/owners", path_shape: "ListEntityOwnersInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENTITYOWNERS}

    # Lists existing environment actions.
    rest_operation list_environment_actions, "ListEnvironmentActions", ::AWS::DataZone::ListEnvironmentActionsRequest, ::AWS::DataZone::ListEnvironmentActionsResponse, "GET", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/actions", path_shape: "ListEnvironmentActionsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTACTIONS}

    # Lists blueprints in an Amazon DataZone environment.
    rest_operation list_environment_blueprints, "ListEnvironmentBlueprints", ::AWS::DataZone::ListEnvironmentBlueprintsRequest, ::AWS::DataZone::ListEnvironmentBlueprintsResponse, "GET", "/v2/domains/{domainIdentifier}/environment-blueprints", path_shape: "ListEnvironmentBlueprintsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTBLUEPRINTS}

    # Lists Amazon DataZone environment profiles.
    rest_operation list_environment_profiles, "ListEnvironmentProfiles", ::AWS::DataZone::ListEnvironmentProfilesRequest, ::AWS::DataZone::ListEnvironmentProfilesResponse, "GET", "/v2/domains/{domainIdentifier}/environment-profiles", path_shape: "ListEnvironmentProfilesInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTPROFILES}

    # Lists Amazon DataZone environments.
    rest_operation list_environments, "ListEnvironments", ::AWS::DataZone::ListEnvironmentsRequest, ::AWS::DataZone::ListEnvironmentsResponse, "GET", "/v2/domains/{domainIdentifier}/environments", path_shape: "ListEnvironmentsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTS}

    # Lists job runs.
    rest_operation list_job_runs, "ListJobRuns", ::AWS::DataZone::ListJobRunsRequest, ::AWS::DataZone::ListJobRunsResponse, "GET", "/v2/domains/{domainIdentifier}/jobs/{jobIdentifier}/runs", path_shape: "ListJobRunsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTJOBRUNS}

    # Lists lineage events.
    rest_operation list_lineage_events, "ListLineageEvents", ::AWS::DataZone::ListLineageEventsRequest, ::AWS::DataZone::ListLineageEventsResponse, "GET", "/v2/domains/{domainIdentifier}/lineage/events", path_shape: "ListLineageEventsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLINEAGEEVENTS}

    # Lists the history of the specified data lineage node.
    rest_operation list_lineage_node_history, "ListLineageNodeHistory", ::AWS::DataZone::ListLineageNodeHistoryRequest, ::AWS::DataZone::ListLineageNodeHistoryResponse, "GET", "/v2/domains/{domainIdentifier}/lineage/nodes/{identifier}/history", path_shape: "ListLineageNodeHistoryInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLINEAGENODEHISTORY}

    # Lists all Amazon DataZone notifications.
    rest_operation list_notifications, "ListNotifications", ::AWS::DataZone::ListNotificationsRequest, ::AWS::DataZone::ListNotificationsResponse, "GET", "/v2/domains/{domainIdentifier}/notifications", path_shape: "ListNotificationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTNOTIFICATIONS}

    # Lists policy grants.
    rest_operation list_policy_grants, "ListPolicyGrants", ::AWS::DataZone::ListPolicyGrantsRequest, ::AWS::DataZone::ListPolicyGrantsResponse, "GET", "/v2/domains/{domainIdentifier}/policies/managed/{entityType}/{entityIdentifier}/grants", path_shape: "ListPolicyGrantsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYGRANTS}

    # Lists all members of the specified project.
    rest_operation list_project_memberships, "ListProjectMemberships", ::AWS::DataZone::ListProjectMembershipsRequest, ::AWS::DataZone::ListProjectMembershipsResponse, "GET", "/v2/domains/{domainIdentifier}/projects/{projectIdentifier}/memberships", path_shape: "ListProjectMembershipsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROJECTMEMBERSHIPS}

    # Lists project profiles.
    rest_operation list_project_profiles, "ListProjectProfiles", ::AWS::DataZone::ListProjectProfilesRequest, ::AWS::DataZone::ListProjectProfilesResponse, "GET", "/v2/domains/{domainIdentifier}/project-profiles", path_shape: "ListProjectProfilesInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPROJECTPROFILES}

    # Lists Amazon DataZone projects.
    rest_operation list_projects, "ListProjects", ::AWS::DataZone::ListProjectsRequest, ::AWS::DataZone::ListProjectsResponse, "GET", "/v2/domains/{domainIdentifier}/projects", path_shape: "ListProjectsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPROJECTS}

    # Lists subscription grants.
    rest_operation list_subscription_grants, "ListSubscriptionGrants", ::AWS::DataZone::ListSubscriptionGrantsRequest, ::AWS::DataZone::ListSubscriptionGrantsResponse, "GET", "/v2/domains/{domainIdentifier}/subscription-grants", path_shape: "ListSubscriptionGrantsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIPTIONGRANTS}

    # Lists Amazon DataZone subscription requests.
    rest_operation list_subscription_requests, "ListSubscriptionRequests", ::AWS::DataZone::ListSubscriptionRequestsRequest, ::AWS::DataZone::ListSubscriptionRequestsResponse, "GET", "/v2/domains/{domainIdentifier}/subscription-requests", path_shape: "ListSubscriptionRequestsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIPTIONREQUESTS}

    # Lists subscriptions in Amazon DataZone.
    rest_operation list_subscriptions, "ListSubscriptions", ::AWS::DataZone::ListSubscriptionsRequest, ::AWS::DataZone::ListSubscriptionsResponse, "GET", "/v2/domains/{domainIdentifier}/subscriptions", path_shape: "ListSubscriptionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIPTIONS}

    # Lists subscription targets in Amazon DataZone.
    rest_operation list_subscription_targets, "ListSubscriptionTargets", ::AWS::DataZone::ListSubscriptionTargetsRequest, ::AWS::DataZone::ListSubscriptionTargetsResponse, "GET", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/subscription-targets", path_shape: "ListSubscriptionTargetsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIPTIONTARGETS}

    # Lists tags for the specified resource in Amazon DataZone.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DataZone::ListTagsForResourceRequest, ::AWS::DataZone::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Lists time series data points.
    rest_operation list_time_series_data_points, "ListTimeSeriesDataPoints", ::AWS::DataZone::ListTimeSeriesDataPointsRequest, ::AWS::DataZone::ListTimeSeriesDataPointsResponse, "GET", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/time-series-data-points", path_shape: "ListTimeSeriesDataPointsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTIMESERIESDATAPOINTS}

    # Posts a data lineage event.
    rest_operation post_lineage_event, "PostLineageEvent", ::AWS::DataZone::PostLineageEventRequest, ::AWS::DataZone::PostLineageEventResponse, "POST", "/v2/domains/{domainIdentifier}/lineage/events", path_shape: "PostLineageEventInput",
      body: input.event, content_type: "application/octet-stream",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_POSTLINEAGEEVENT},
      idempotency_token: true

    # Posts time series data points to Amazon DataZone for the specified
    # asset.
    rest_operation post_time_series_data_points, "PostTimeSeriesDataPoints", ::AWS::DataZone::PostTimeSeriesDataPointsRequest, ::AWS::DataZone::PostTimeSeriesDataPointsResponse, "POST", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/time-series-data-points", path_shape: "PostTimeSeriesDataPointsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_POSTTIMESERIESDATAPOINTS},
      idempotency_token: true

    # Creates data export configuration details.
    #
    # If you want to temporarily disable export and later re-enable it for
    # the same domain, use the `--no-enable-export` flag to disable and the
    # `--enable-export` flag to re-enable. This preserves the configuration
    # and allows you to re-enable export without deleting S3 table.
    #
    # **Note:**
    #
    # You can enable asset metadata export for only one domain per account
    # per Region. To enable export for a different domain, complete the
    # following steps:
    #
    # - Delete the export configuration for the currently enabled domain
    #   using the DeleteDataExportConfiguration operation.
    # - Delete the asset S3 table under the aws-sagemaker-catalog S3 table
    #   bucket. We recommend backing up the S3 table before deletion.
    # - Call the PutDataExportConfiguration API to enable export for the new
    #   domain.
    rest_operation put_data_export_configuration, "PutDataExportConfiguration", ::AWS::DataZone::PutDataExportConfigurationRequest, ::AWS::DataZone::PutDataExportConfigurationResponse, "PUT", "/v2/domains/{domainIdentifier}/data-export-configuration", path_shape: "PutDataExportConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTDATAEXPORTCONFIGURATION},
      idempotency_token: true

    # Queries entities in the graph store.
    rest_operation query_graph, "QueryGraph", ::AWS::DataZone::QueryGraphRequest, ::AWS::DataZone::QueryGraphResponse, "POST", "/v2/domains/{domainIdentifier}/graph/query", path_shape: "QueryGraphInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_QUERYGRAPH}

    # Rejects automatically generated business-friendly metadata for your
    # Amazon DataZone assets.
    rest_operation reject_predictions, "RejectPredictions", ::AWS::DataZone::RejectPredictionsRequest, ::AWS::DataZone::RejectPredictionsResponse, "PUT", "/v2/domains/{domainIdentifier}/assets/{identifier}/reject-predictions", path_shape: "RejectPredictionsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTPREDICTIONS},
      idempotency_token: true

    # Rejects the specified subscription request.
    rest_operation reject_subscription_request, "RejectSubscriptionRequest", ::AWS::DataZone::RejectSubscriptionRequestRequest, ::AWS::DataZone::RejectSubscriptionRequestResponse, "PUT", "/v2/domains/{domainIdentifier}/subscription-requests/{identifier}/reject", path_shape: "RejectSubscriptionRequestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REJECTSUBSCRIPTIONREQUEST}

    # Removes an owner from an entity.
    rest_operation remove_entity_owner, "RemoveEntityOwner", ::AWS::DataZone::RemoveEntityOwnerRequest, ::AWS::DataZone::RemoveEntityOwnerResponse, "POST", "/v2/domains/{domainIdentifier}/entities/{entityType}/{entityIdentifier}/removeOwner", path_shape: "RemoveEntityOwnerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEENTITYOWNER},
      idempotency_token: true

    # Removes a policy grant.
    rest_operation remove_policy_grant, "RemovePolicyGrant", ::AWS::DataZone::RemovePolicyGrantRequest, ::AWS::DataZone::RemovePolicyGrantResponse, "POST", "/v2/domains/{domainIdentifier}/policies/managed/{entityType}/{entityIdentifier}/removeGrant", path_shape: "RemovePolicyGrantInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEPOLICYGRANT},
      idempotency_token: true

    # Revokes a specified subscription in Amazon DataZone.
    rest_operation revoke_subscription, "RevokeSubscription", ::AWS::DataZone::RevokeSubscriptionRequest, ::AWS::DataZone::RevokeSubscriptionResponse, "PUT", "/v2/domains/{domainIdentifier}/subscriptions/{identifier}/revoke", path_shape: "RevokeSubscriptionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REVOKESUBSCRIPTION}

    # Searches for assets in Amazon DataZone.
    #
    # Search in Amazon DataZone is a powerful capability that enables users
    # to discover and explore data assets, glossary terms, and data products
    # across their organization. It provides both basic and advanced search
    # functionality, allowing users to find resources based on names,
    # descriptions, metadata, and other attributes. Search can be scoped to
    # specific types of resources (like assets, glossary terms, or data
    # products) and can be filtered using various criteria such as creation
    # date, owner, or status. The search functionality is essential for
    # making the wealth of data resources in an organization discoverable
    # and usable, helping users find the right data for their needs quickly
    # and efficiently.
    #
    # Many search commands in Amazon DataZone are paginated, including
    # `search` and `search-types`. When the result set is large, Amazon
    # DataZone returns a `nextToken` in the response. This token can be used
    # to retrieve the next page of results.
    #
    # Prerequisites:
    #
    # - The --domain-identifier must refer to an existing Amazon DataZone
    #   domain.
    # - --search-scope must be one of: ASSET, GLOSSARY_TERM, DATA_PRODUCT,
    #   or GLOSSARY.
    # - The user must have search permissions in the specified domain.
    # - If using --filters, ensure that the JSON is well-formed and that
    #   each filter includes valid attribute and value keys.
    # - For paginated results, be prepared to use --next-token to fetch
    #   additional pages.
    #
    # To run a standard free-text search, the `searchText` parameter must be
    # supplied. By default, all searchable fields are indexed for semantic
    # search and will return semantic matches for SearchListings queries. To
    # prevent semantic search indexing for a custom form attribute, see the
    # [CreateFormType API
    # documentation](https://docs.aws.amazon.com/datazone/latest/APIReference/API_CreateFormType.html).
    # To run a lexical search query, enclose the query with double quotes
    # (""). This will disable semantic search even for fields that have
    # semantic search enabled and will only return results that contain the
    # keywords wrapped by double quotes (order of tokens in the query is not
    # enforced). Free-text search is supported for all attributes annotated
    # with @amazon.datazone#searchable.
    #
    # To run a filtered search, provide filter clause using the `filters`
    # parameter. To filter on glossary terms, use the special attribute
    # `__DataZoneGlossaryTerms`. To filter on an indexed numeric attribute
    # (i.e., a numeric attribute annotated with
    # `@amazon.datazone#sortable`), provide a filter using the `intValue`
    # parameter. The filters parameter can also be used to run more advanced
    # free-text searches that target specific attributes (attributes must be
    # annotated with `@amazon.datazone#searchable` for free-text search).
    # Create/update timestamp filtering is supported using the special
    # `creationTime`/`lastUpdatedTime` attributes. Filter types can be mixed
    # and matched to power complex queries.
    #
    # To find out whether an attribute has been annotated and indexed for a
    # given search type, use the GetFormType API to retrieve the form
    # containing the attribute.
    rest_operation search, "Search", ::AWS::DataZone::SearchRequest, ::AWS::DataZone::SearchResponse, "POST", "/v2/domains/{domainIdentifier}/search", path_shape: "SearchInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCH}

    # Searches group profiles in Amazon DataZone.
    rest_operation search_group_profiles, "SearchGroupProfiles", ::AWS::DataZone::SearchGroupProfilesRequest, ::AWS::DataZone::SearchGroupProfilesResponse, "POST", "/v2/domains/{domainIdentifier}/search-group-profiles", path_shape: "SearchGroupProfilesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHGROUPPROFILES}

    # Searches listings in Amazon DataZone.
    #
    # SearchListings is a powerful capability that enables users to discover
    # and explore published assets and data products across their
    # organization. It provides both basic and advanced search
    # functionality, allowing users to find resources based on names,
    # descriptions, metadata, and other attributes. SearchListings also
    # supports filtering using various criteria such as creation date,
    # owner, or status. This API is essential for making the wealth of data
    # resources in an organization discoverable and usable, helping users
    # find the right data for their needs quickly and efficiently.
    #
    # SearchListings returns results in a paginated format. When the result
    # set is large, the response will include a nextToken, which can be used
    # to retrieve the next page of results.
    #
    # The SearchListings API gives users flexibility in specifying what kind
    # of search is run.
    #
    # To run a standard free-text search, the `searchText` parameter must be
    # supplied. By default, all searchable fields are indexed for semantic
    # search and will return semantic matches for SearchListings queries. To
    # prevent semantic search indexing for a custom form attribute, see the
    # [CreateFormType API
    # documentation](https://docs.aws.amazon.com/datazone/latest/APIReference/API_CreateFormType.html).
    # To run a lexical search query, enclose the query with double quotes
    # (""). This will disable semantic search even for fields that have
    # semantic search enabled and will only return results that contain the
    # keywords wrapped by double quotes (order of tokens in the query is not
    # enforced). Free-text search is supported for all attributes annotated
    # with @amazon.datazone#searchable.
    #
    # To run a filtered search, provide filter clause using the `filters`
    # parameter. To filter on glossary terms, use the special attribute
    # `__DataZoneGlossaryTerms`. To filter on an indexed numeric attribute
    # (i.e., a numeric attribute annotated with
    # `@amazon.datazone#sortable`), provide a filter using the `intValue`
    # parameter. The filters parameter can also be used to run more advanced
    # free-text searches that target specific attributes (attributes must be
    # annotated with `@amazon.datazone#searchable` for free-text search).
    # Create/update timestamp filtering is supported using the special
    # `creationTime`/`lastUpdatedTime` attributes. Filter types can be mixed
    # and matched to power complex queries.
    #
    # To find out whether an attribute has been annotated and indexed for a
    # given search type, use the GetFormType API to retrieve the form
    # containing the attribute.
    rest_operation search_listings, "SearchListings", ::AWS::DataZone::SearchListingsRequest, ::AWS::DataZone::SearchListingsResponse, "POST", "/v2/domains/{domainIdentifier}/listings/search", path_shape: "SearchListingsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHLISTINGS}

    # Searches for types in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The --domain-identifier must refer to an existing Amazon DataZone
    #   domain.
    # - --search-scope must be one of the valid values including:
    #   ASSET_TYPE, GLOSSARY_TERM_TYPE, DATA_PRODUCT_TYPE.
    # - The --managed flag must be present without a value.
    # - The user must have permissions for form or asset types in the
    #   domain.
    # - If using --filters, ensure that the JSON is valid.
    # - Filters contain correct structure (attribute, value, operator).
    rest_operation search_types, "SearchTypes", ::AWS::DataZone::SearchTypesRequest, ::AWS::DataZone::SearchTypesResponse, "POST", "/v2/domains/{domainIdentifier}/types-search", path_shape: "SearchTypesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHTYPES}

    # Searches user profiles in Amazon DataZone.
    rest_operation search_user_profiles, "SearchUserProfiles", ::AWS::DataZone::SearchUserProfilesRequest, ::AWS::DataZone::SearchUserProfilesResponse, "POST", "/v2/domains/{domainIdentifier}/search-user-profiles", path_shape: "SearchUserProfilesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHUSERPROFILES}

    # Starts a notebook import in Amazon SageMaker Unified Studio. This
    # operation imports a notebook from an Amazon Simple Storage Service
    # location into a project.
    rest_operation start_notebook_import, "StartNotebookImport", ::AWS::DataZone::StartNotebookImportRequest, ::AWS::DataZone::StartNotebookImportResponse, "POST", "/v2/domains/{domainIdentifier}/notebook-imports", path_shape: "StartNotebookImportInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTNOTEBOOKIMPORT},
      idempotency_token: true

    # Starts a notebook sync in Amazon SageMaker Unified Studio. This
    # operation syncs a notebook from a Git repository into a project.
    rest_operation start_notebook_sync, "StartNotebookSync", ::AWS::DataZone::StartNotebookSyncRequest, ::AWS::DataZone::StartNotebookSyncResponse, "POST", "/v2/domains/{domainIdentifier}/notebook-syncs", path_shape: "StartNotebookSyncInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTNOTEBOOKSYNC},
      idempotency_token: true

    # Tags a resource in Amazon DataZone.
    rest_operation tag_resource, "TagResource", ::AWS::DataZone::TagResourceRequest, ::AWS::DataZone::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Untags a resource in Amazon DataZone.
    rest_operation untag_resource, "UntagResource", ::AWS::DataZone::UntagResourceRequest, ::AWS::DataZone::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, AccessDeniedException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates the account pool.
    rest_operation update_account_pool, "UpdateAccountPool", ::AWS::DataZone::UpdateAccountPoolRequest, ::AWS::DataZone::UpdateAccountPoolResponse, "PATCH", "/v2/domains/{domainIdentifier}/account-pools/{identifier}", path_shape: "UpdateAccountPoolInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCOUNTPOOL}

    # Updates an asset filter.
    #
    # Prerequisites:
    #
    # - The domain, asset, and asset filter identifier must all exist.
    # - The asset must contain the columns being referenced in the update.
    # - If applying a row filter, ensure the column referenced in the
    #   expression exists in the asset schema.
    rest_operation update_asset_filter, "UpdateAssetFilter", ::AWS::DataZone::UpdateAssetFilterRequest, ::AWS::DataZone::UpdateAssetFilterResponse, "PATCH", "/v2/domains/{domainIdentifier}/assets/{assetIdentifier}/filters/{identifier}", path_shape: "UpdateAssetFilterInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSETFILTER}

    # Updates a connection. In Amazon DataZone, a connection enables you to
    # connect your resources (domains, projects, and environments) to
    # external resources and services.
    rest_operation update_connection, "UpdateConnection", ::AWS::DataZone::UpdateConnectionRequest, ::AWS::DataZone::UpdateConnectionResponse, "PATCH", "/v2/domains/{domainIdentifier}/connections/{identifier}", path_shape: "UpdateConnectionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATECONNECTION}

    # Updates an existing user-created designation. Managed designations
    # cannot be modified. Omit a field to leave its current value unchanged.
    rest_operation update_designation, "UpdateDesignation", ::AWS::DataZone::UpdateDesignationRequest, ::AWS::DataZone::UpdateDesignationResponse, "PATCH", "/v2/domains/{domainIdentifier}/designations/{identifier}", path_shape: "UpdateDesignationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEDESIGNATION}

    # Updates the specified environment in Amazon DataZone.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::DataZone::UpdateEnvironmentRequest, ::AWS::DataZone::UpdateEnvironmentResponse, "PATCH", "/v2/domains/{domainIdentifier}/environments/{identifier}", path_shape: "UpdateEnvironmentInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENT}

    # Updates an environment action.
    rest_operation update_environment_action, "UpdateEnvironmentAction", ::AWS::DataZone::UpdateEnvironmentActionRequest, ::AWS::DataZone::UpdateEnvironmentActionResponse, "PATCH", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/actions/{identifier}", path_shape: "UpdateEnvironmentActionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTACTION}

    # Updates an environment blueprint in Amazon DataZone.
    rest_operation update_environment_blueprint, "UpdateEnvironmentBlueprint", ::AWS::DataZone::UpdateEnvironmentBlueprintRequest, ::AWS::DataZone::UpdateEnvironmentBlueprintResponse, "PATCH", "/v2/domains/{domainIdentifier}/environment-blueprints/{identifier}", path_shape: "UpdateEnvironmentBlueprintInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTBLUEPRINT}

    # Updates the specified environment profile in Amazon DataZone.
    rest_operation update_environment_profile, "UpdateEnvironmentProfile", ::AWS::DataZone::UpdateEnvironmentProfileRequest, ::AWS::DataZone::UpdateEnvironmentProfileResponse, "PATCH", "/v2/domains/{domainIdentifier}/environment-profiles/{identifier}", path_shape: "UpdateEnvironmentProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTPROFILE}

    # Updates the specified group profile in Amazon DataZone.
    rest_operation update_group_profile, "UpdateGroupProfile", ::AWS::DataZone::UpdateGroupProfileRequest, ::AWS::DataZone::UpdateGroupProfileResponse, "PUT", "/v2/domains/{domainIdentifier}/group-profiles/{groupIdentifier}", path_shape: "UpdateGroupProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEGROUPPROFILE}

    # Updates the specified project in Amazon DataZone.
    rest_operation update_project, "UpdateProject", ::AWS::DataZone::UpdateProjectRequest, ::AWS::DataZone::UpdateProjectResponse, "PATCH", "/v2/domains/{domainIdentifier}/projects/{identifier}", path_shape: "UpdateProjectInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROJECT}

    # Updates a project profile.
    rest_operation update_project_profile, "UpdateProjectProfile", ::AWS::DataZone::UpdateProjectProfileRequest, ::AWS::DataZone::UpdateProjectProfileResponse, "PATCH", "/v2/domains/{domainIdentifier}/project-profiles/{identifier}", path_shape: "UpdateProjectProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROJECTPROFILE}

    # Updates the owner of the root domain unit.
    rest_operation update_root_domain_unit_owner, "UpdateRootDomainUnitOwner", ::AWS::DataZone::UpdateRootDomainUnitOwnerRequest, ::AWS::DataZone::UpdateRootDomainUnitOwnerResponse, "PATCH", "/v2/domains/{domainIdentifier}/root-domain-unit-owner", path_shape: "UpdateRootDomainUnitOwnerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEROOTDOMAINUNITOWNER},
      idempotency_token: true

    # Updates the status of the specified subscription grant status in
    # Amazon DataZone.
    rest_operation update_subscription_grant_status, "UpdateSubscriptionGrantStatus", ::AWS::DataZone::UpdateSubscriptionGrantStatusRequest, ::AWS::DataZone::UpdateSubscriptionGrantStatusResponse, "PATCH", "/v2/domains/{domainIdentifier}/subscription-grants/{identifier}/status/{assetIdentifier}", path_shape: "UpdateSubscriptionGrantStatusInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESUBSCRIPTIONGRANTSTATUS}

    # Updates a specified subscription request in Amazon DataZone.
    rest_operation update_subscription_request, "UpdateSubscriptionRequest", ::AWS::DataZone::UpdateSubscriptionRequestRequest, ::AWS::DataZone::UpdateSubscriptionRequestResponse, "PATCH", "/v2/domains/{domainIdentifier}/subscription-requests/{identifier}", path_shape: "UpdateSubscriptionRequestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESUBSCRIPTIONREQUEST}

    # Updates the specified subscription target in Amazon DataZone.
    rest_operation update_subscription_target, "UpdateSubscriptionTarget", ::AWS::DataZone::UpdateSubscriptionTargetRequest, ::AWS::DataZone::UpdateSubscriptionTargetResponse, "PATCH", "/v2/domains/{domainIdentifier}/environments/{environmentIdentifier}/subscription-targets/{identifier}", path_shape: "UpdateSubscriptionTargetInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESUBSCRIPTIONTARGET}

    # Updates the specified user profile in Amazon DataZone.
    rest_operation update_user_profile, "UpdateUserProfile", ::AWS::DataZone::UpdateUserProfileRequest, ::AWS::DataZone::UpdateUserProfileResponse, "PUT", "/v2/domains/{domainIdentifier}/user-profiles/{userIdentifier}", path_shape: "UpdateUserProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEUSERPROFILE}

    # Creates an asset in Amazon DataZone catalog.
    #
    # Before creating assets, make sure that the following requirements are
    # met:
    #
    # - `--domain-identifier` must refer to an existing domain.
    # - `--owning-project-identifier` must be a valid project within the
    #   domain.
    # - Asset type must be created beforehand using `create-asset-type`, or
    #   be a supported system-defined type. For more information, see
    #   [create-asset-type](https://docs.aws.amazon.com/cli/latest/reference/datazone/create-asset-type.html).
    # - `--type-revision` (if used) must match a valid revision of the asset
    #   type.
    # - `formsInput` is required when it is associated as required in the
    #   `asset-type`. For more information, see
    #   [create-form-type](https://docs.aws.amazon.com/cli/latest/reference/datazone/create-form-type.html).
    # - Form content must include all required fields as per the form schema
    #   (e.g., `bucketArn`).
    #
    # You must invoke the following pre-requisite commands before invoking
    # this API:
    #
    # - [CreateFormType](https://docs.aws.amazon.com/datazone/latest/APIReference/API_CreateFormType.html)
    # - [CreateAssetType](https://docs.aws.amazon.com/datazone/latest/APIReference/API_CreateAssetType.html)
    rest_operation create_asset, "CreateAsset", ::AWS::DataZone::CreateAssetRequest, ::AWS::DataZone::CreateAssetResponse, "POST", "/v2/domains/{domainIdentifier}/assets", path_shape: "CreateAssetInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEASSET},
      idempotency_token: true

    # Gets an Amazon DataZone asset.
    #
    # An asset is the fundamental building block in Amazon DataZone,
    # representing any data resource that needs to be cataloged and managed.
    # It can take many forms, from Amazon S3 buckets and database tables to
    # dashboards and machine learning models. Each asset contains
    # comprehensive metadata about the resource, including its location,
    # schema, ownership, and lineage information. Assets are essential for
    # organizing and managing data resources across an organization, making
    # them discoverable and usable while maintaining proper governance.
    #
    # Before using the Amazon DataZone GetAsset command, ensure the
    # following prerequisites are met:
    #
    # - Domain identifier must exist and be valid
    # - Asset identifier must exist
    # - User must have the required permissions to perform the action
    rest_operation get_asset, "GetAsset", ::AWS::DataZone::GetAssetRequest, ::AWS::DataZone::GetAssetResponse, "GET", "/v2/domains/{domainIdentifier}/assets/{identifier}", path_shape: "GetAssetInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETASSET}

    # Deletes an asset in Amazon DataZone.
    #
    # - --domain-identifier must refer to a valid and existing domain.
    # - --identifier must refer to an existing asset in the specified
    #   domain.
    # - Asset must not be referenced in any existing asset filters.
    # - Asset must not be linked to any draft or published data product.
    # - User must have delete permissions for the domain and project.
    rest_operation delete_asset, "DeleteAsset", ::AWS::DataZone::DeleteAssetRequest, ::AWS::DataZone::DeleteAssetResponse, "DELETE", "/v2/domains/{domainIdentifier}/assets/{identifier}", path_shape: "DeleteAssetInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEASSET}

    # Creates a revision of the asset.
    #
    # Asset revisions represent new versions of existing assets, capturing
    # changes to either the underlying data or its metadata. They maintain a
    # historical record of how assets evolve over time, who made changes,
    # and when those changes occurred. This versioning capability is crucial
    # for governance and compliance, allowing organizations to track
    # changes, understand their impact, and roll back if necessary.
    #
    # Prerequisites:
    #
    # - Asset must already exist in the domain with identifier.
    # - `formsInput` is required when asset has the form type.
    #   `typeRevision` should be the latest version of form type.
    # - The form content must include all required fields (e.g., `bucketArn`
    #   for `S3ObjectCollectionForm`).
    # - The owning project of the original asset must still exist and be
    #   active.
    # - User must have write access to the project and domain.
    rest_operation create_asset_revision, "CreateAssetRevision", ::AWS::DataZone::CreateAssetRevisionRequest, ::AWS::DataZone::CreateAssetRevisionResponse, "POST", "/v2/domains/{domainIdentifier}/assets/{identifier}/revisions", path_shape: "CreateAssetRevisionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEASSETREVISION},
      idempotency_token: true

    # Transfers the ownership of an asset to another project in the same
    # Amazon DataZone domain. The transfer changes the asset's owning
    # project and moves its published listing, subscriptions, and
    # subscription grants to the target project.
    #
    # The transfer runs asynchronously, and the operation returns HTTP
    # status code 202. To follow the transfer, call `GetAsset` and check
    # `ownershipTransfer.status` until it is `SUCCEEDED` or `FAILED`.
    #
    # You need to be an owner of the project that currently owns the asset.
    # You can transfer an asset from the domain's administration project to
    # any project. You can also transfer an asset from any project to the
    # administration project.
    #
    # An asset can have only one ownership transfer in progress at a time.
    # While a transfer is in progress, requests that change the asset or its
    # listing fail with a `ConflictException`.
    rest_operation update_asset_owner, "UpdateAssetOwner", ::AWS::DataZone::UpdateAssetOwnerRequest, ::AWS::DataZone::UpdateAssetOwnerResponse, "PATCH", "/v2/domains/{domainIdentifier}/assets/{identifier}", path_shape: "UpdateAssetOwnerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSETOWNER},
      idempotency_token: true

    # Creates a custom asset type.
    #
    # Prerequisites:
    #
    # - The `formsInput` field is required, however, can be passed as empty
    #   (e.g. `-forms-input {})`.
    # - You must have `CreateAssetType` permissions.
    # - The domain-identifier and owning-project-identifier must be valid
    #   and active.
    # - The name of the asset type must be unique within the domain —
    #   duplicate names will cause failure.
    # - JSON input must be valid — incorrect formatting causes Invalid
    #   JSON errors.
    rest_operation create_asset_type, "CreateAssetType", ::AWS::DataZone::CreateAssetTypeRequest, ::AWS::DataZone::CreateAssetTypeResponse, "POST", "/v2/domains/{domainIdentifier}/asset-types", path_shape: "CreateAssetTypeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEASSETTYPE}

    # Deletes an asset type in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The asset type must exist in the domain.
    # - You must have DeleteAssetType permission.
    # - The asset type must not be in use (e.g., assigned to any asset). If
    #   used, deletion will fail.
    # - You should retrieve the asset type using get-asset-type to confirm
    #   its presence before deletion.
    rest_operation delete_asset_type, "DeleteAssetType", ::AWS::DataZone::DeleteAssetTypeRequest, ::AWS::DataZone::DeleteAssetTypeResponse, "DELETE", "/v2/domains/{domainIdentifier}/asset-types/{identifier}", path_shape: "DeleteAssetTypeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEASSETTYPE}

    # Gets an Amazon DataZone asset type.
    #
    # Asset types define the categories and characteristics of different
    # kinds of data assets within Amazon DataZone.. They determine what
    # metadata fields are required, what operations are possible, and how
    # the asset integrates with other Amazon Web Services services. Asset
    # types can range from built-in types like Amazon S3 buckets and Amazon
    # Web Services Glue tables to custom types defined for specific
    # organizational needs. Understanding asset types is crucial for
    # properly organizing and managing different kinds of data resources.
    #
    # Prerequisites:
    #
    # - The asset type with identifier must exist in the domain.
    #   ResourceNotFoundException.
    # - You must have the GetAssetType permission.
    # - Ensure the domain-identifier value is correct and accessible.
    rest_operation get_asset_type, "GetAssetType", ::AWS::DataZone::GetAssetTypeRequest, ::AWS::DataZone::GetAssetTypeResponse, "GET", "/v2/domains/{domainIdentifier}/asset-types/{identifier}", path_shape: "GetAssetTypeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETASSETTYPE}

    # Creates a data product.
    #
    # A data product is a comprehensive package that combines data assets
    # with their associated metadata, documentation, and access controls.
    # It's designed to serve specific business needs or use cases, making it
    # easier for users to find and consume data appropriately. Data products
    # include important information about data quality, freshness, and usage
    # guidelines, effectively bridging the gap between data producers and
    # consumers while ensuring proper governance.
    #
    # Prerequisites:
    #
    # - The domain must exist and be accessible.
    # - The owning project must be valid and active.
    # - The name must be unique within the domain (no existing data product
    #   with the same name).
    # - User must have create permissions for data products in the project.
    rest_operation create_data_product, "CreateDataProduct", ::AWS::DataZone::CreateDataProductRequest, ::AWS::DataZone::CreateDataProductResponse, "POST", "/v2/domains/{domainIdentifier}/data-products", path_shape: "CreateDataProductInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDATAPRODUCT},
      idempotency_token: true

    # Gets the data product.
    #
    # Prerequisites:
    #
    # - The data product ID must exist.
    # - The domain must be valid and accessible.
    # - User must have read or discovery permissions for the data product.
    rest_operation get_data_product, "GetDataProduct", ::AWS::DataZone::GetDataProductRequest, ::AWS::DataZone::GetDataProductResponse, "GET", "/v2/domains/{domainIdentifier}/data-products/{identifier}", path_shape: "GetDataProductInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDATAPRODUCT}

    # Deletes a data product in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The data product must exist and not be deleted or archived.
    # - The user must have delete permissions for the data product.
    # - Domain and project must be active.
    rest_operation delete_data_product, "DeleteDataProduct", ::AWS::DataZone::DeleteDataProductRequest, ::AWS::DataZone::DeleteDataProductResponse, "DELETE", "/v2/domains/{domainIdentifier}/data-products/{identifier}", path_shape: "DeleteDataProductInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATAPRODUCT}

    # Creates a data product revision.
    #
    # Prerequisites:
    #
    # - The original data product must exist in the given domain.
    # - User must have permissions on the data product.
    # - The domain must be valid and accessible.
    # - The new revision name must comply with naming constraints (if
    #   required).
    rest_operation create_data_product_revision, "CreateDataProductRevision", ::AWS::DataZone::CreateDataProductRevisionRequest, ::AWS::DataZone::CreateDataProductRevisionResponse, "POST", "/v2/domains/{domainIdentifier}/data-products/{identifier}/revisions", path_shape: "CreateDataProductRevisionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDATAPRODUCTREVISION},
      idempotency_token: true

    # Creates an Amazon DataZone data source.
    rest_operation create_data_source, "CreateDataSource", ::AWS::DataZone::CreateDataSourceRequest, ::AWS::DataZone::CreateDataSourceResponse, "POST", "/v2/domains/{domainIdentifier}/data-sources", path_shape: "CreateDataSourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDATASOURCE},
      idempotency_token: true

    # Gets an Amazon DataZone data source.
    rest_operation get_data_source, "GetDataSource", ::AWS::DataZone::GetDataSourceRequest, ::AWS::DataZone::GetDataSourceResponse, "GET", "/v2/domains/{domainIdentifier}/data-sources/{identifier}", path_shape: "GetDataSourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDATASOURCE}

    # Updates the specified data source in Amazon DataZone.
    rest_operation update_data_source, "UpdateDataSource", ::AWS::DataZone::UpdateDataSourceRequest, ::AWS::DataZone::UpdateDataSourceResponse, "PATCH", "/v2/domains/{domainIdentifier}/data-sources/{identifier}", path_shape: "UpdateDataSourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEDATASOURCE}

    # Deletes a data source in Amazon DataZone.
    rest_operation delete_data_source, "DeleteDataSource", ::AWS::DataZone::DeleteDataSourceRequest, ::AWS::DataZone::DeleteDataSourceResponse, "DELETE", "/v2/domains/{domainIdentifier}/data-sources/{identifier}", path_shape: "DeleteDataSourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEDATASOURCE},
      idempotency_token: true

    # Lists data sources in Amazon DataZone.
    rest_operation list_data_sources, "ListDataSources", ::AWS::DataZone::ListDataSourcesRequest, ::AWS::DataZone::ListDataSourcesResponse, "GET", "/v2/domains/{domainIdentifier}/data-sources", path_shape: "ListDataSourcesInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDATASOURCES}

    # Start the run of the specified data source in Amazon DataZone.
    rest_operation start_data_source_run, "StartDataSourceRun", ::AWS::DataZone::StartDataSourceRunRequest, ::AWS::DataZone::StartDataSourceRunResponse, "POST", "/v2/domains/{domainIdentifier}/data-sources/{dataSourceIdentifier}/runs", path_shape: "StartDataSourceRunInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTDATASOURCERUN},
      idempotency_token: true

    # Gets an Amazon DataZone data source run.
    rest_operation get_data_source_run, "GetDataSourceRun", ::AWS::DataZone::GetDataSourceRunRequest, ::AWS::DataZone::GetDataSourceRunResponse, "GET", "/v2/domains/{domainIdentifier}/data-source-runs/{identifier}", path_shape: "GetDataSourceRunInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATASOURCERUN}

    # Lists data source runs in Amazon DataZone.
    rest_operation list_data_source_runs, "ListDataSourceRuns", ::AWS::DataZone::ListDataSourceRunsRequest, ::AWS::DataZone::ListDataSourceRunsResponse, "GET", "/v2/domains/{domainIdentifier}/data-sources/{dataSourceIdentifier}/runs", path_shape: "ListDataSourceRunsInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATASOURCERUNS}

    # Creates an Amazon DataZone domain.
    rest_operation create_domain, "CreateDomain", ::AWS::DataZone::CreateDomainRequest, ::AWS::DataZone::CreateDomainResponse, "POST", "/v2/domains",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAIN},
      idempotency_token: true

    # Gets an Amazon DataZone domain.
    rest_operation get_domain, "GetDomain", ::AWS::DataZone::GetDomainRequest, ::AWS::DataZone::GetDomainResponse, "GET", "/v2/domains/{identifier}", path_shape: "GetDomainInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAIN}

    # Updates a Amazon DataZone domain.
    rest_operation update_domain, "UpdateDomain", ::AWS::DataZone::UpdateDomainRequest, ::AWS::DataZone::UpdateDomainResponse, "PUT", "/v2/domains/{identifier}", path_shape: "UpdateDomainInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDOMAIN},
      idempotency_token: true

    # Deletes a Amazon DataZone domain.
    rest_operation delete_domain, "DeleteDomain", ::AWS::DataZone::DeleteDomainRequest, ::AWS::DataZone::DeleteDomainResponse, "DELETE", "/v2/domains/{identifier}", path_shape: "DeleteDomainInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAIN},
      idempotency_token: true

    # Lists Amazon DataZone domains.
    rest_operation list_domains, "ListDomains", ::AWS::DataZone::ListDomainsRequest, ::AWS::DataZone::ListDomainsResponse, "GET", "/v2/domains",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINS}

    # Creates a domain unit in Amazon DataZone.
    rest_operation create_domain_unit, "CreateDomainUnit", ::AWS::DataZone::CreateDomainUnitRequest, ::AWS::DataZone::CreateDomainUnitResponse, "POST", "/v2/domains/{domainIdentifier}/domain-units", path_shape: "CreateDomainUnitInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAINUNIT},
      idempotency_token: true

    # Gets the details of the specified domain unit.
    rest_operation get_domain_unit, "GetDomainUnit", ::AWS::DataZone::GetDomainUnitRequest, ::AWS::DataZone::GetDomainUnitResponse, "GET", "/v2/domains/{domainIdentifier}/domain-units/{identifier}", path_shape: "GetDomainUnitInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDOMAINUNIT}

    # Updates the domain unit.
    rest_operation update_domain_unit, "UpdateDomainUnit", ::AWS::DataZone::UpdateDomainUnitRequest, ::AWS::DataZone::UpdateDomainUnitResponse, "PUT", "/v2/domains/{domainIdentifier}/domain-units/{identifier}", path_shape: "UpdateDomainUnitInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEDOMAINUNIT}

    # Deletes a domain unit.
    rest_operation delete_domain_unit, "DeleteDomainUnit", ::AWS::DataZone::DeleteDomainUnitRequest, ::AWS::DataZone::DeleteDomainUnitResponse, "DELETE", "/v2/domains/{domainIdentifier}/domain-units/{identifier}", path_shape: "DeleteDomainUnitInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAINUNIT}

    # Lists child domain units for the specified parent domain unit.
    rest_operation list_domain_units_for_parent, "ListDomainUnitsForParent", ::AWS::DataZone::ListDomainUnitsForParentRequest, ::AWS::DataZone::ListDomainUnitsForParentResponse, "GET", "/v2/domains/{domainIdentifier}/domain-units", path_shape: "ListDomainUnitsForParentInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINUNITSFORPARENT}

    # Gets the blueprint configuration in Amazon DataZone.
    rest_operation get_environment_blueprint_configuration, "GetEnvironmentBlueprintConfiguration", ::AWS::DataZone::GetEnvironmentBlueprintConfigurationRequest, ::AWS::DataZone::GetEnvironmentBlueprintConfigurationResponse, "GET", "/v2/domains/{domainIdentifier}/environment-blueprint-configurations/{environmentBlueprintIdentifier}", path_shape: "GetEnvironmentBlueprintConfigurationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTBLUEPRINTCONFIGURATION}

    # Deletes the blueprint configuration in Amazon DataZone.
    rest_operation delete_environment_blueprint_configuration, "DeleteEnvironmentBlueprintConfiguration", ::AWS::DataZone::DeleteEnvironmentBlueprintConfigurationRequest, ::AWS::DataZone::DeleteEnvironmentBlueprintConfigurationResponse, "DELETE", "/v2/domains/{domainIdentifier}/environment-blueprint-configurations/{environmentBlueprintIdentifier}", path_shape: "DeleteEnvironmentBlueprintConfigurationInput",
      errors: [AccessDeniedException, InternalServerException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTBLUEPRINTCONFIGURATION}

    # Writes the configuration for the specified environment blueprint in
    # Amazon DataZone.
    rest_operation put_environment_blueprint_configuration, "PutEnvironmentBlueprintConfiguration", ::AWS::DataZone::PutEnvironmentBlueprintConfigurationRequest, ::AWS::DataZone::PutEnvironmentBlueprintConfigurationResponse, "PUT", "/v2/domains/{domainIdentifier}/environment-blueprint-configurations/{environmentBlueprintIdentifier}", path_shape: "PutEnvironmentBlueprintConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTENVIRONMENTBLUEPRINTCONFIGURATION}

    # Lists blueprint configurations for a Amazon DataZone environment.
    rest_operation list_environment_blueprint_configurations, "ListEnvironmentBlueprintConfigurations", ::AWS::DataZone::ListEnvironmentBlueprintConfigurationsRequest, ::AWS::DataZone::ListEnvironmentBlueprintConfigurationsResponse, "GET", "/v2/domains/{domainIdentifier}/environment-blueprint-configurations", path_shape: "ListEnvironmentBlueprintConfigurationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTBLUEPRINTCONFIGURATIONS}

    # Creates a metadata form type.
    #
    # Prerequisites:
    #
    # - The domain must exist and be in an `ENABLED` state.
    # - The owning project must exist and be accessible.
    # - The name must be unique within the domain.
    #
    # For custom form types, to indicate that a field should be searchable,
    # annotate it with `@amazon.datazone#searchable`. By default, searchable
    # fields are indexed for semantic search, where related query terms will
    # match the attribute value even if they are not stemmed or keyword
    # matches. To indicate that a field should be indexed for lexical search
    # (which disables semantic search but supports stemmed and partial
    # matches), annotate it with
    # `@amazon.datazone#searchable(modes:["LEXICAL"])`. To indicate that a
    # field should be indexed for technical identifier search (for more
    # information on technical identifier search, see:
    # [https://aws.amazon.com/blogs/big-data/streamline-data-discovery-with-precise-technical-identifier-search-in-amazon-sagemaker-unified-studio/](https://aws.amazon.com/blogs/big-data/streamline-data-discovery-with-precise-technical-identifier-search-in-amazon-sagemaker-unified-studio/)),
    # annotate it with `@amazon.datazone#searchable(modes:["TECHNICAL"])`.
    #
    # To denote that a field will store glossary term ids (which are
    # filterable via the Search/SearchListings APIs), annotate it with
    # `@amazon.datazone#glossaryterm("${GLOSSARY_ID}")`, where
    # `${GLOSSARY_ID}` is the id of the glossary that the glossary terms
    # stored in the field belong to.
    rest_operation create_form_type, "CreateFormType", ::AWS::DataZone::CreateFormTypeRequest, ::AWS::DataZone::CreateFormTypeResponse, "POST", "/v2/domains/{domainIdentifier}/form-types", path_shape: "CreateFormTypeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEFORMTYPE}

    # Deletes and metadata form type in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The form type must exist in the domain.
    # - The form type must not be in use by any asset types or assets.
    # - The domain must be valid and accessible.
    # - User must have delete permissions on the form type.
    # - Any dependencies (such as linked asset types) must be removed first.
    rest_operation delete_form_type, "DeleteFormType", ::AWS::DataZone::DeleteFormTypeRequest, ::AWS::DataZone::DeleteFormTypeResponse, "DELETE", "/v2/domains/{domainIdentifier}/form-types/{formTypeIdentifier}", path_shape: "DeleteFormTypeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFORMTYPE}

    # Gets a metadata form type in Amazon DataZone.
    #
    # Form types define the structure and validation rules for collecting
    # metadata about assets in Amazon DataZone. They act as templates that
    # ensure consistent metadata capture across similar types of assets,
    # while allowing for customization to meet specific organizational
    # needs. Form types can include required fields, validation rules, and
    # dependencies, helping maintain high-quality metadata that makes data
    # assets more discoverable and usable.
    #
    # - The form type with the specified identifier must exist in the given
    #   domain.
    # - The domain must be valid and active.
    # - User must have permission on the form type.
    # - The form type should not be deleted or in an invalid state.
    #
    # One use case for this API is to determine whether a form field is
    # indexed for search.
    #
    # A searchable field will be annotated with
    # `@amazon.datazone#searchable`. By default, searchable fields are
    # indexed for semantic search, where related query terms will match the
    # attribute value even if they are not stemmed or keyword matches. If a
    # field is indexed technical identifier search, it will be annotated
    # with `@amazon.datazone#searchable(modes:["TECHNICAL"])`. If a field is
    # indexed for lexical search (supports stemmed and prefix matches but
    # not semantic matches), it will be annotated with
    # `@amazon.datazone#searchable(modes:["LEXICAL"])`.
    #
    # A field storing glossary term IDs (which is filterable) will be
    # annotated with `@amazon.datazone#glossaryterm("${glossaryId}")`.
    rest_operation get_form_type, "GetFormType", ::AWS::DataZone::GetFormTypeRequest, ::AWS::DataZone::GetFormTypeResponse, "GET", "/v2/domains/{domainIdentifier}/form-types/{formTypeIdentifier}", path_shape: "GetFormTypeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETFORMTYPE}

    # Creates an Amazon DataZone business glossary.
    #
    # Specifies that this is a create glossary policy.
    #
    # A glossary serves as the central repository for business terminology
    # and definitions within an organization. It helps establish and
    # maintain a common language across different departments and teams,
    # reducing miscommunication and ensuring consistent interpretation of
    # business concepts. Glossaries can include hierarchical relationships
    # between terms, cross-references, and links to actual data assets,
    # making them invaluable for both business users and technical teams
    # trying to understand and use data correctly.
    #
    # Prerequisites:
    #
    # - Domain must exist and be in an active state.
    # - Owning project must exist and be accessible by the caller.
    # - The glossary name must be unique within the domain.
    rest_operation create_glossary, "CreateGlossary", ::AWS::DataZone::CreateGlossaryRequest, ::AWS::DataZone::CreateGlossaryResponse, "POST", "/v2/domains/{domainIdentifier}/glossaries", path_shape: "CreateGlossaryInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEGLOSSARY},
      idempotency_token: true

    # Gets a business glossary in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The specified glossary ID must exist and be associated with the
    #   given domain.
    # - The caller must have the `datazone:GetGlossary` permission on the
    #   domain.
    rest_operation get_glossary, "GetGlossary", ::AWS::DataZone::GetGlossaryRequest, ::AWS::DataZone::GetGlossaryResponse, "GET", "/v2/domains/{domainIdentifier}/glossaries/{identifier}", path_shape: "GetGlossaryInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETGLOSSARY}

    # Updates the business glossary in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The glossary must exist in the given domain.
    # - The caller must have the `datazone:UpdateGlossary` permission to
    #   update it.
    # - When updating the name, the new name must be unique within the
    #   domain.
    # - The glossary must not be deleted or in a terminal state.
    rest_operation update_glossary, "UpdateGlossary", ::AWS::DataZone::UpdateGlossaryRequest, ::AWS::DataZone::UpdateGlossaryResponse, "PATCH", "/v2/domains/{domainIdentifier}/glossaries/{identifier}", path_shape: "UpdateGlossaryInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEGLOSSARY},
      idempotency_token: true

    # Deletes a business glossary in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - The glossary must be in DISABLED state.
    # - The glossary must not have any glossary terms associated with it.
    # - The glossary must exist in the specified domain.
    # - The caller must have the `datazone:DeleteGlossary` permission in the
    #   domain and glossary.
    # - Glossary should not be linked to any active metadata forms.
    rest_operation delete_glossary, "DeleteGlossary", ::AWS::DataZone::DeleteGlossaryRequest, ::AWS::DataZone::DeleteGlossaryResponse, "DELETE", "/v2/domains/{domainIdentifier}/glossaries/{identifier}", path_shape: "DeleteGlossaryInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGLOSSARY}

    # Creates a business glossary term.
    #
    # A glossary term represents an individual entry within the Amazon
    # DataZone glossary, serving as a standardized definition for a specific
    # business concept or data element. Each term can include rich metadata
    # such as detailed definitions, synonyms, related terms, and usage
    # examples. Glossary terms can be linked directly to data assets,
    # providing business context to technical data elements. This linking
    # capability helps users understand the business meaning of data fields
    # and ensures consistent interpretation across different systems and
    # teams. Terms can also have relationships with other terms, creating a
    # semantic network that reflects the complexity of business concepts.
    #
    # Prerequisites:
    #
    # - Domain must exist.
    # - Glossary must exist.
    # - The term name must be unique within the glossary.
    # - Ensure term does not conflict with existing terms in hierarchy.
    rest_operation create_glossary_term, "CreateGlossaryTerm", ::AWS::DataZone::CreateGlossaryTermRequest, ::AWS::DataZone::CreateGlossaryTermResponse, "POST", "/v2/domains/{domainIdentifier}/glossary-terms", path_shape: "CreateGlossaryTermInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEGLOSSARYTERM},
      idempotency_token: true

    # Gets a business glossary term in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - Glossary term with identifier must exist in the domain.
    # - User must have permission on the glossary term.
    # - Domain must be accessible and active.
    rest_operation get_glossary_term, "GetGlossaryTerm", ::AWS::DataZone::GetGlossaryTermRequest, ::AWS::DataZone::GetGlossaryTermResponse, "GET", "/v2/domains/{domainIdentifier}/glossary-terms/{identifier}", path_shape: "GetGlossaryTermInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETGLOSSARYTERM}

    # Updates a business glossary term in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - Glossary term must exist in the specified domain.
    # - New name must not conflict with existing terms in the same glossary.
    # - User must have permissions on the term.
    # - The term must not be in DELETED status.
    rest_operation update_glossary_term, "UpdateGlossaryTerm", ::AWS::DataZone::UpdateGlossaryTermRequest, ::AWS::DataZone::UpdateGlossaryTermResponse, "PATCH", "/v2/domains/{domainIdentifier}/glossary-terms/{identifier}", path_shape: "UpdateGlossaryTermInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEGLOSSARYTERM}

    # Deletes a business glossary term in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - Glossary term must exist and be active.
    # - The term must not be linked to other assets or child terms.
    # - Caller must have delete permissions in the domain/glossary.
    # - Ensure all associations (such as to assets or parent terms) are
    #   removed before deletion.
    rest_operation delete_glossary_term, "DeleteGlossaryTerm", ::AWS::DataZone::DeleteGlossaryTermRequest, ::AWS::DataZone::DeleteGlossaryTermResponse, "DELETE", "/v2/domains/{domainIdentifier}/glossary-terms/{identifier}", path_shape: "DeleteGlossaryTermInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGLOSSARYTERM}

    # Gets a listing (a record of an asset at a given time). If you specify
    # a listing version, only details that are specific to that version are
    # returned.
    rest_operation get_listing, "GetListing", ::AWS::DataZone::GetListingRequest, ::AWS::DataZone::GetListingResponse, "GET", "/v2/domains/{domainIdentifier}/listings/{identifier}", path_shape: "GetListingInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETLISTING}

    # Deletes a listing (a record of an asset at a given time).
    rest_operation delete_listing, "DeleteListing", ::AWS::DataZone::DeleteListingRequest, ::AWS::DataZone::DeleteListingResponse, "DELETE", "/v2/domains/{domainIdentifier}/listings/{identifier}", path_shape: "DeleteListingInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELISTING}

    # Starts the metadata generation run.
    #
    # Prerequisites:
    #
    # - Asset must be created and belong to the specified domain and
    #   project.
    # - Asset type must be supported for metadata generation (e.g., Amazon
    #   Web Services Glue table).
    # - Asset must have a structured schema with valid rows and columns.
    # - Valid values for --type: BUSINESS_DESCRIPTIONS, BUSINESS_NAMES,
    #   BUSINESS_GLOSSARY_ASSOCIATIONS.
    # - The user must have permission to run metadata generation in the
    #   domain/project.
    rest_operation start_metadata_generation_run, "StartMetadataGenerationRun", ::AWS::DataZone::StartMetadataGenerationRunRequest, ::AWS::DataZone::StartMetadataGenerationRunResponse, "POST", "/v2/domains/{domainIdentifier}/metadata-generation-runs", path_shape: "StartMetadataGenerationRunInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMETADATAGENERATIONRUN},
      idempotency_token: true

    # Gets a metadata generation run in Amazon DataZone.
    #
    # Prerequisites:
    #
    # - Valid domain and run identifier.
    # - The metadata generation run must exist.
    # - User must have read access to the metadata run.
    rest_operation get_metadata_generation_run, "GetMetadataGenerationRun", ::AWS::DataZone::GetMetadataGenerationRunRequest, ::AWS::DataZone::GetMetadataGenerationRunResponse, "GET", "/v2/domains/{domainIdentifier}/metadata-generation-runs/{identifier}", path_shape: "GetMetadataGenerationRunInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMETADATAGENERATIONRUN}

    # Cancels the metadata generation run.
    #
    # Prerequisites:
    #
    # - The run must exist and be in a cancelable status (e.g., SUBMITTED,
    #   IN_PROGRESS).
    # - Runs in SUCCEEDED status cannot be cancelled.
    # - User must have access to the run and cancel permissions.
    rest_operation cancel_metadata_generation_run, "CancelMetadataGenerationRun", ::AWS::DataZone::CancelMetadataGenerationRunRequest, ::AWS::DataZone::CancelMetadataGenerationRunResponse, "POST", "/v2/domains/{domainIdentifier}/metadata-generation-runs/{identifier}/cancel", path_shape: "CancelMetadataGenerationRunInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELMETADATAGENERATIONRUN}

    # Lists all metadata generation runs.
    #
    # Metadata generation runs represent automated processes that leverage
    # AI/ML capabilities to create or enhance asset metadata at scale. This
    # feature helps organizations maintain comprehensive and consistent
    # metadata across large numbers of assets without manual intervention.
    # It can automatically generate business descriptions, tags, and other
    # metadata elements, significantly reducing the time and effort required
    # for metadata management while improving consistency and completeness.
    #
    # Prerequisites:
    #
    # - Valid domain identifier.
    # - User must have access to metadata generation runs in the domain.
    rest_operation list_metadata_generation_runs, "ListMetadataGenerationRuns", ::AWS::DataZone::ListMetadataGenerationRunsRequest, ::AWS::DataZone::ListMetadataGenerationRunsResponse, "GET", "/v2/domains/{domainIdentifier}/metadata-generation-runs", path_shape: "ListMetadataGenerationRunsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMETADATAGENERATIONRUNS}

    # Creates a
    # [notebook](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio. A notebook is a collaborative
    # document within a project that contains code cells for interactive
    # computing.
    rest_operation create_notebook, "CreateNotebook", ::AWS::DataZone::CreateNotebookRequest, ::AWS::DataZone::CreateNotebookResponse, "POST", "/v2/domains/{domainIdentifier}/notebooks", path_shape: "CreateNotebookInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATENOTEBOOK},
      idempotency_token: true

    # Gets the details of a
    # [notebook](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation get_notebook, "GetNotebook", ::AWS::DataZone::GetNotebookRequest, ::AWS::DataZone::GetNotebookResponse, "GET", "/v2/domains/{domainIdentifier}/notebooks/{identifier}", path_shape: "GetNotebookInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETNOTEBOOK}

    # Updates a
    # [notebook](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation update_notebook, "UpdateNotebook", ::AWS::DataZone::UpdateNotebookRequest, ::AWS::DataZone::UpdateNotebookResponse, "PATCH", "/v2/domains/{domainIdentifier}/notebooks/{identifier}", path_shape: "UpdateNotebookInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATENOTEBOOK},
      idempotency_token: true

    # Deletes a
    # [notebook](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation delete_notebook, "DeleteNotebook", ::AWS::DataZone::DeleteNotebookRequest, ::AWS::DataZone::DeleteNotebookResponse, "DELETE", "/v2/domains/{domainIdentifier}/notebooks/{identifier}", path_shape: "DeleteNotebookInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENOTEBOOK}

    # Lists
    # [notebooks](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation list_notebooks, "ListNotebooks", ::AWS::DataZone::ListNotebooksRequest, ::AWS::DataZone::ListNotebooksResponse, "GET", "/v2/domains/{domainIdentifier}/notebooks", path_shape: "ListNotebooksInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTNOTEBOOKS}

    # Starts a notebook export in Amazon SageMaker Unified Studio. This
    # operation exports a notebook to a specified file format and stores the
    # output in Amazon Simple Storage Service.
    rest_operation start_notebook_export, "StartNotebookExport", ::AWS::DataZone::StartNotebookExportRequest, ::AWS::DataZone::StartNotebookExportResponse, "POST", "/v2/domains/{domainIdentifier}/notebook-exports", path_shape: "StartNotebookExportInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTNOTEBOOKEXPORT},
      idempotency_token: true

    # Gets the details of a notebook export in Amazon SageMaker Unified
    # Studio.
    rest_operation get_notebook_export, "GetNotebookExport", ::AWS::DataZone::GetNotebookExportRequest, ::AWS::DataZone::GetNotebookExportResponse, "GET", "/v2/domains/{domainIdentifier}/notebook-exports/{identifier}", path_shape: "GetNotebookExportInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETNOTEBOOKEXPORT}

    # Starts a notebook run in Amazon SageMaker Unified Studio. A notebook
    # run represents the execution of an [Amazon SageMaker
    # notebook](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # within a project. You can configure compute, network, timeout, and
    # environment settings for the run.
    rest_operation start_notebook_run, "StartNotebookRun", ::AWS::DataZone::StartNotebookRunRequest, ::AWS::DataZone::StartNotebookRunResponse, "POST", "/v2/domains/{domainIdentifier}/notebook-runs", path_shape: "StartNotebookRunInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTNOTEBOOKRUN},
      idempotency_token: true

    # Gets the details of a [notebook
    # run](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation get_notebook_run, "GetNotebookRun", ::AWS::DataZone::GetNotebookRunRequest, ::AWS::DataZone::GetNotebookRunResponse, "GET", "/v2/domains/{domainIdentifier}/notebook-runs/{identifier}", path_shape: "GetNotebookRunInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETNOTEBOOKRUN}

    # Lists [notebook
    # runs](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation list_notebook_runs, "ListNotebookRuns", ::AWS::DataZone::ListNotebookRunsRequest, ::AWS::DataZone::ListNotebookRunsResponse, "GET", "/v2/domains/{domainIdentifier}/notebook-runs", path_shape: "ListNotebookRunsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNOTEBOOKRUNS}

    # Stops a running [notebook
    # run](https://docs.aws.amazon.com/sagemaker-unified-studio/latest/userguide/notebooks.html)
    # in Amazon SageMaker Unified Studio.
    rest_operation stop_notebook_run, "StopNotebookRun", ::AWS::DataZone::StopNotebookRunRequest, ::AWS::DataZone::StopNotebookRunResponse, "PUT", "/v2/domains/{domainIdentifier}/notebook-runs/{identifier}/stop", path_shape: "StopNotebookRunInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPNOTEBOOKRUN},
      idempotency_token: true

    # Creates a rule in Amazon DataZone. A rule is a formal agreement that
    # enforces specific requirements across user workflows (e.g., publishing
    # assets to the catalog, requesting subscriptions, creating projects)
    # within the Amazon DataZone data portal. These rules help maintain
    # consistency, ensure compliance, and uphold governance standards in
    # data management processes. For instance, a metadata enforcement rule
    # can specify the required information for creating a subscription
    # request or publishing a data asset to the catalog, ensuring alignment
    # with organizational standards.
    rest_operation create_rule, "CreateRule", ::AWS::DataZone::CreateRuleRequest, ::AWS::DataZone::CreateRuleResponse, "POST", "/v2/domains/{domainIdentifier}/rules", path_shape: "CreateRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATERULE},
      idempotency_token: true

    # Gets the details of a rule in Amazon DataZone. A rule is a formal
    # agreement that enforces specific requirements across user workflows
    # (e.g., publishing assets to the catalog, requesting subscriptions,
    # creating projects) within the Amazon DataZone data portal. These rules
    # help maintain consistency, ensure compliance, and uphold governance
    # standards in data management processes. For instance, a metadata
    # enforcement rule can specify the required information for creating a
    # subscription request or publishing a data asset to the catalog,
    # ensuring alignment with organizational standards.
    rest_operation get_rule, "GetRule", ::AWS::DataZone::GetRuleRequest, ::AWS::DataZone::GetRuleResponse, "GET", "/v2/domains/{domainIdentifier}/rules/{identifier}", path_shape: "GetRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRULE}

    # Updates a rule. In Amazon DataZone, a rule is a formal agreement that
    # enforces specific requirements across user workflows (e.g., publishing
    # assets to the catalog, requesting subscriptions, creating projects)
    # within the Amazon DataZone data portal. These rules help maintain
    # consistency, ensure compliance, and uphold governance standards in
    # data management processes. For instance, a metadata enforcement rule
    # can specify the required information for creating a subscription
    # request or publishing a data asset to the catalog, ensuring alignment
    # with organizational standards.
    rest_operation update_rule, "UpdateRule", ::AWS::DataZone::UpdateRuleRequest, ::AWS::DataZone::UpdateRuleResponse, "PATCH", "/v2/domains/{domainIdentifier}/rules/{identifier}", path_shape: "UpdateRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATERULE}

    # Deletes a rule in Amazon DataZone. A rule is a formal agreement that
    # enforces specific requirements across user workflows (e.g., publishing
    # assets to the catalog, requesting subscriptions, creating projects)
    # within the Amazon DataZone data portal. These rules help maintain
    # consistency, ensure compliance, and uphold governance standards in
    # data management processes. For instance, a metadata enforcement rule
    # can specify the required information for creating a subscription
    # request or publishing a data asset to the catalog, ensuring alignment
    # with organizational standards.
    rest_operation delete_rule, "DeleteRule", ::AWS::DataZone::DeleteRuleRequest, ::AWS::DataZone::DeleteRuleResponse, "DELETE", "/v2/domains/{domainIdentifier}/rules/{identifier}", path_shape: "DeleteRuleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERULE}

    # Lists existing rules. In Amazon DataZone, a rule is a formal agreement
    # that enforces specific requirements across user workflows (e.g.,
    # publishing assets to the catalog, requesting subscriptions, creating
    # projects) within the Amazon DataZone data portal. These rules help
    # maintain consistency, ensure compliance, and uphold governance
    # standards in data management processes. For instance, a metadata
    # enforcement rule can specify the required information for creating a
    # subscription request or publishing a data asset to the catalog,
    # ensuring alignment with organizational standards.
    rest_operation list_rules, "ListRules", ::AWS::DataZone::ListRulesRequest, ::AWS::DataZone::ListRulesResponse, "GET", "/v2/domains/{domainIdentifier}/list-rules/{targetType}/{targetIdentifier}", path_shape: "ListRulesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, UnauthorizedException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTRULES}

    def list_account_pools_pages(input : ListAccountPoolsRequest) : ::Iterator(ListAccountPoolsResponse)
      Paginators::ListAccountPools.new(self, input)
    end

    define_kwargs_overload(:list_account_pools_pages, ListAccountPoolsRequest, ::Iterator(ListAccountPoolsResponse))

    def list_account_pools_each_item(input : ListAccountPoolsRequest) : ::Iterator(AccountPoolSummary)
      list_account_pools_pages(input).flat_map do |page|
        page.items || ::Array(AccountPoolSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_pools_each_item, ListAccountPoolsRequest, ::Iterator(AccountPoolSummary))

    def list_accounts_in_account_pool_pages(input : ListAccountsInAccountPoolRequest) : ::Iterator(ListAccountsInAccountPoolResponse)
      Paginators::ListAccountsInAccountPool.new(self, input)
    end

    define_kwargs_overload(:list_accounts_in_account_pool_pages, ListAccountsInAccountPoolRequest, ::Iterator(ListAccountsInAccountPoolResponse))

    def list_accounts_in_account_pool_each_item(input : ListAccountsInAccountPoolRequest) : ::Iterator(AccountInfo)
      list_accounts_in_account_pool_pages(input).flat_map do |page|
        page.items || ::Array(AccountInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_in_account_pool_each_item, ListAccountsInAccountPoolRequest, ::Iterator(AccountInfo))

    def list_asset_filters_pages(input : ListAssetFiltersRequest) : ::Iterator(ListAssetFiltersResponse)
      Paginators::ListAssetFilters.new(self, input)
    end

    define_kwargs_overload(:list_asset_filters_pages, ListAssetFiltersRequest, ::Iterator(ListAssetFiltersResponse))

    def list_asset_filters_each_item(input : ListAssetFiltersRequest) : ::Iterator(AssetFilterSummary)
      list_asset_filters_pages(input).flat_map do |page|
        page.items || ::Array(AssetFilterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_filters_each_item, ListAssetFiltersRequest, ::Iterator(AssetFilterSummary))

    def list_asset_revisions_pages(input : ListAssetRevisionsRequest) : ::Iterator(ListAssetRevisionsResponse)
      Paginators::ListAssetRevisions.new(self, input)
    end

    define_kwargs_overload(:list_asset_revisions_pages, ListAssetRevisionsRequest, ::Iterator(ListAssetRevisionsResponse))

    def list_asset_revisions_each_item(input : ListAssetRevisionsRequest) : ::Iterator(AssetRevision)
      list_asset_revisions_pages(input).flat_map do |page|
        page.items || ::Array(AssetRevision?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_revisions_each_item, ListAssetRevisionsRequest, ::Iterator(AssetRevision))

    def list_connections_pages(input : ListConnectionsRequest) : ::Iterator(ListConnectionsResponse)
      Paginators::ListConnections.new(self, input)
    end

    define_kwargs_overload(:list_connections_pages, ListConnectionsRequest, ::Iterator(ListConnectionsResponse))

    def list_connections_each_item(input : ListConnectionsRequest) : ::Iterator(ConnectionSummary)
      list_connections_pages(input).flat_map do |page|
        page.items || ::Array(ConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connections_each_item, ListConnectionsRequest, ::Iterator(ConnectionSummary))

    def list_data_product_revisions_pages(input : ListDataProductRevisionsRequest) : ::Iterator(ListDataProductRevisionsResponse)
      Paginators::ListDataProductRevisions.new(self, input)
    end

    define_kwargs_overload(:list_data_product_revisions_pages, ListDataProductRevisionsRequest, ::Iterator(ListDataProductRevisionsResponse))

    def list_data_product_revisions_each_item(input : ListDataProductRevisionsRequest) : ::Iterator(DataProductRevision)
      list_data_product_revisions_pages(input).flat_map do |page|
        page.items || ::Array(DataProductRevision?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_product_revisions_each_item, ListDataProductRevisionsRequest, ::Iterator(DataProductRevision))

    def list_data_source_run_activities_pages(input : ListDataSourceRunActivitiesRequest) : ::Iterator(ListDataSourceRunActivitiesResponse)
      Paginators::ListDataSourceRunActivities.new(self, input)
    end

    define_kwargs_overload(:list_data_source_run_activities_pages, ListDataSourceRunActivitiesRequest, ::Iterator(ListDataSourceRunActivitiesResponse))

    def list_data_source_run_activities_each_item(input : ListDataSourceRunActivitiesRequest) : ::Iterator(DataSourceRunActivity)
      list_data_source_run_activities_pages(input).flat_map do |page|
        page.items || ::Array(DataSourceRunActivity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_source_run_activities_each_item, ListDataSourceRunActivitiesRequest, ::Iterator(DataSourceRunActivity))

    def list_designations_pages(input : ListDesignationsRequest) : ::Iterator(ListDesignationsResponse)
      Paginators::ListDesignations.new(self, input)
    end

    define_kwargs_overload(:list_designations_pages, ListDesignationsRequest, ::Iterator(ListDesignationsResponse))

    def list_designations_each_item(input : ListDesignationsRequest) : ::Iterator(DesignationSummary)
      list_designations_pages(input).flat_map do |page|
        page.items || ::Array(DesignationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_designations_each_item, ListDesignationsRequest, ::Iterator(DesignationSummary))

    def list_entity_owners_pages(input : ListEntityOwnersRequest) : ::Iterator(ListEntityOwnersResponse)
      Paginators::ListEntityOwners.new(self, input)
    end

    define_kwargs_overload(:list_entity_owners_pages, ListEntityOwnersRequest, ::Iterator(ListEntityOwnersResponse))

    def list_entity_owners_each_item(input : ListEntityOwnersRequest) : ::Iterator(OwnerPropertiesOutput::Type)
      list_entity_owners_pages(input).flat_map do |page|
        page.owners || ::Array(OwnerPropertiesOutput::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_owners_each_item, ListEntityOwnersRequest, ::Iterator(OwnerPropertiesOutput::Type))

    def list_environment_actions_pages(input : ListEnvironmentActionsRequest) : ::Iterator(ListEnvironmentActionsResponse)
      Paginators::ListEnvironmentActions.new(self, input)
    end

    define_kwargs_overload(:list_environment_actions_pages, ListEnvironmentActionsRequest, ::Iterator(ListEnvironmentActionsResponse))

    def list_environment_actions_each_item(input : ListEnvironmentActionsRequest) : ::Iterator(EnvironmentActionSummary)
      list_environment_actions_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_actions_each_item, ListEnvironmentActionsRequest, ::Iterator(EnvironmentActionSummary))

    def list_environment_blueprints_pages(input : ListEnvironmentBlueprintsRequest) : ::Iterator(ListEnvironmentBlueprintsResponse)
      Paginators::ListEnvironmentBlueprints.new(self, input)
    end

    define_kwargs_overload(:list_environment_blueprints_pages, ListEnvironmentBlueprintsRequest, ::Iterator(ListEnvironmentBlueprintsResponse))

    def list_environment_blueprints_each_item(input : ListEnvironmentBlueprintsRequest) : ::Iterator(EnvironmentBlueprintSummary)
      list_environment_blueprints_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentBlueprintSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_blueprints_each_item, ListEnvironmentBlueprintsRequest, ::Iterator(EnvironmentBlueprintSummary))

    def list_environment_profiles_pages(input : ListEnvironmentProfilesRequest) : ::Iterator(ListEnvironmentProfilesResponse)
      Paginators::ListEnvironmentProfiles.new(self, input)
    end

    define_kwargs_overload(:list_environment_profiles_pages, ListEnvironmentProfilesRequest, ::Iterator(ListEnvironmentProfilesResponse))

    def list_environment_profiles_each_item(input : ListEnvironmentProfilesRequest) : ::Iterator(EnvironmentProfileSummary)
      list_environment_profiles_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_profiles_each_item, ListEnvironmentProfilesRequest, ::Iterator(EnvironmentProfileSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_job_runs_pages(input : ListJobRunsRequest) : ::Iterator(ListJobRunsResponse)
      Paginators::ListJobRuns.new(self, input)
    end

    define_kwargs_overload(:list_job_runs_pages, ListJobRunsRequest, ::Iterator(ListJobRunsResponse))

    def list_job_runs_each_item(input : ListJobRunsRequest) : ::Iterator(JobRunSummary)
      list_job_runs_pages(input).flat_map do |page|
        page.items || ::Array(JobRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_runs_each_item, ListJobRunsRequest, ::Iterator(JobRunSummary))

    def list_lineage_events_pages(input : ListLineageEventsRequest) : ::Iterator(ListLineageEventsResponse)
      Paginators::ListLineageEvents.new(self, input)
    end

    define_kwargs_overload(:list_lineage_events_pages, ListLineageEventsRequest, ::Iterator(ListLineageEventsResponse))

    def list_lineage_events_each_item(input : ListLineageEventsRequest) : ::Iterator(LineageEventSummary)
      list_lineage_events_pages(input).flat_map do |page|
        page.items || ::Array(LineageEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lineage_events_each_item, ListLineageEventsRequest, ::Iterator(LineageEventSummary))

    def list_lineage_node_history_pages(input : ListLineageNodeHistoryRequest) : ::Iterator(ListLineageNodeHistoryResponse)
      Paginators::ListLineageNodeHistory.new(self, input)
    end

    define_kwargs_overload(:list_lineage_node_history_pages, ListLineageNodeHistoryRequest, ::Iterator(ListLineageNodeHistoryResponse))

    def list_lineage_node_history_each_item(input : ListLineageNodeHistoryRequest) : ::Iterator(LineageNodeSummary)
      list_lineage_node_history_pages(input).flat_map do |page|
        page.nodes || ::Array(LineageNodeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lineage_node_history_each_item, ListLineageNodeHistoryRequest, ::Iterator(LineageNodeSummary))

    def list_notifications_pages(input : ListNotificationsRequest) : ::Iterator(ListNotificationsResponse)
      Paginators::ListNotifications.new(self, input)
    end

    define_kwargs_overload(:list_notifications_pages, ListNotificationsRequest, ::Iterator(ListNotificationsResponse))

    def list_notifications_each_item(input : ListNotificationsRequest) : ::Iterator(NotificationOutput)
      list_notifications_pages(input).flat_map do |page|
        page.notifications || ::Array(NotificationOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notifications_each_item, ListNotificationsRequest, ::Iterator(NotificationOutput))

    def list_policy_grants_pages(input : ListPolicyGrantsRequest) : ::Iterator(ListPolicyGrantsResponse)
      Paginators::ListPolicyGrants.new(self, input)
    end

    define_kwargs_overload(:list_policy_grants_pages, ListPolicyGrantsRequest, ::Iterator(ListPolicyGrantsResponse))

    def list_policy_grants_each_item(input : ListPolicyGrantsRequest) : ::Iterator(PolicyGrantMember)
      list_policy_grants_pages(input).flat_map do |page|
        page.grant_list || ::Array(PolicyGrantMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_grants_each_item, ListPolicyGrantsRequest, ::Iterator(PolicyGrantMember))

    def list_project_memberships_pages(input : ListProjectMembershipsRequest) : ::Iterator(ListProjectMembershipsResponse)
      Paginators::ListProjectMemberships.new(self, input)
    end

    define_kwargs_overload(:list_project_memberships_pages, ListProjectMembershipsRequest, ::Iterator(ListProjectMembershipsResponse))

    def list_project_memberships_each_item(input : ListProjectMembershipsRequest) : ::Iterator(ProjectMember)
      list_project_memberships_pages(input).flat_map do |page|
        page.members || ::Array(ProjectMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_project_memberships_each_item, ListProjectMembershipsRequest, ::Iterator(ProjectMember))

    def list_project_profiles_pages(input : ListProjectProfilesRequest) : ::Iterator(ListProjectProfilesResponse)
      Paginators::ListProjectProfiles.new(self, input)
    end

    define_kwargs_overload(:list_project_profiles_pages, ListProjectProfilesRequest, ::Iterator(ListProjectProfilesResponse))

    def list_project_profiles_each_item(input : ListProjectProfilesRequest) : ::Iterator(ProjectProfileSummary)
      list_project_profiles_pages(input).flat_map do |page|
        page.items || ::Array(ProjectProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_project_profiles_each_item, ListProjectProfilesRequest, ::Iterator(ProjectProfileSummary))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.items || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))

    def list_subscription_grants_pages(input : ListSubscriptionGrantsRequest) : ::Iterator(ListSubscriptionGrantsResponse)
      Paginators::ListSubscriptionGrants.new(self, input)
    end

    define_kwargs_overload(:list_subscription_grants_pages, ListSubscriptionGrantsRequest, ::Iterator(ListSubscriptionGrantsResponse))

    def list_subscription_grants_each_item(input : ListSubscriptionGrantsRequest) : ::Iterator(SubscriptionGrantSummary)
      list_subscription_grants_pages(input).flat_map do |page|
        page.items || ::Array(SubscriptionGrantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscription_grants_each_item, ListSubscriptionGrantsRequest, ::Iterator(SubscriptionGrantSummary))

    def list_subscription_requests_pages(input : ListSubscriptionRequestsRequest) : ::Iterator(ListSubscriptionRequestsResponse)
      Paginators::ListSubscriptionRequests.new(self, input)
    end

    define_kwargs_overload(:list_subscription_requests_pages, ListSubscriptionRequestsRequest, ::Iterator(ListSubscriptionRequestsResponse))

    def list_subscription_requests_each_item(input : ListSubscriptionRequestsRequest) : ::Iterator(SubscriptionRequestSummary)
      list_subscription_requests_pages(input).flat_map do |page|
        page.items || ::Array(SubscriptionRequestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscription_requests_each_item, ListSubscriptionRequestsRequest, ::Iterator(SubscriptionRequestSummary))

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(SubscriptionSummary)
      list_subscriptions_pages(input).flat_map do |page|
        page.items || ::Array(SubscriptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(SubscriptionSummary))

    def list_subscription_targets_pages(input : ListSubscriptionTargetsRequest) : ::Iterator(ListSubscriptionTargetsResponse)
      Paginators::ListSubscriptionTargets.new(self, input)
    end

    define_kwargs_overload(:list_subscription_targets_pages, ListSubscriptionTargetsRequest, ::Iterator(ListSubscriptionTargetsResponse))

    def list_subscription_targets_each_item(input : ListSubscriptionTargetsRequest) : ::Iterator(SubscriptionTargetSummary)
      list_subscription_targets_pages(input).flat_map do |page|
        page.items || ::Array(SubscriptionTargetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscription_targets_each_item, ListSubscriptionTargetsRequest, ::Iterator(SubscriptionTargetSummary))

    def list_time_series_data_points_pages(input : ListTimeSeriesDataPointsRequest) : ::Iterator(ListTimeSeriesDataPointsResponse)
      Paginators::ListTimeSeriesDataPoints.new(self, input)
    end

    define_kwargs_overload(:list_time_series_data_points_pages, ListTimeSeriesDataPointsRequest, ::Iterator(ListTimeSeriesDataPointsResponse))

    def list_time_series_data_points_each_item(input : ListTimeSeriesDataPointsRequest) : ::Iterator(TimeSeriesDataPointSummaryFormOutput)
      list_time_series_data_points_pages(input).flat_map do |page|
        page.items || ::Array(TimeSeriesDataPointSummaryFormOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_time_series_data_points_each_item, ListTimeSeriesDataPointsRequest, ::Iterator(TimeSeriesDataPointSummaryFormOutput))

    def query_graph_pages(input : QueryGraphRequest) : ::Iterator(QueryGraphResponse)
      Paginators::QueryGraph.new(self, input)
    end

    define_kwargs_overload(:query_graph_pages, QueryGraphRequest, ::Iterator(QueryGraphResponse))

    def query_graph_each_item(input : QueryGraphRequest) : ::Iterator(ResultItem::Type)
      query_graph_pages(input).flat_map do |page|
        page.items || ::Array(ResultItem::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:query_graph_each_item, QueryGraphRequest, ::Iterator(ResultItem::Type))

    def search_pages(input : SearchRequest) : ::Iterator(SearchResponse)
      Paginators::Search.new(self, input)
    end

    define_kwargs_overload(:search_pages, SearchRequest, ::Iterator(SearchResponse))

    def search_each_item(input : SearchRequest) : ::Iterator(SearchInventoryResultItem::Type)
      search_pages(input).flat_map do |page|
        page.items || ::Array(SearchInventoryResultItem::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_each_item, SearchRequest, ::Iterator(SearchInventoryResultItem::Type))

    def search_group_profiles_pages(input : SearchGroupProfilesRequest) : ::Iterator(SearchGroupProfilesResponse)
      Paginators::SearchGroupProfiles.new(self, input)
    end

    define_kwargs_overload(:search_group_profiles_pages, SearchGroupProfilesRequest, ::Iterator(SearchGroupProfilesResponse))

    def search_group_profiles_each_item(input : SearchGroupProfilesRequest) : ::Iterator(GroupProfileSummary)
      search_group_profiles_pages(input).flat_map do |page|
        page.items || ::Array(GroupProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_group_profiles_each_item, SearchGroupProfilesRequest, ::Iterator(GroupProfileSummary))

    def search_listings_pages(input : SearchListingsRequest) : ::Iterator(SearchListingsResponse)
      Paginators::SearchListings.new(self, input)
    end

    define_kwargs_overload(:search_listings_pages, SearchListingsRequest, ::Iterator(SearchListingsResponse))

    def search_listings_each_item(input : SearchListingsRequest) : ::Iterator(SearchResultItem::Type)
      search_listings_pages(input).flat_map do |page|
        page.items || ::Array(SearchResultItem::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_listings_each_item, SearchListingsRequest, ::Iterator(SearchResultItem::Type))

    def search_types_pages(input : SearchTypesRequest) : ::Iterator(SearchTypesResponse)
      Paginators::SearchTypes.new(self, input)
    end

    define_kwargs_overload(:search_types_pages, SearchTypesRequest, ::Iterator(SearchTypesResponse))

    def search_types_each_item(input : SearchTypesRequest) : ::Iterator(SearchTypesResultItem::Type)
      search_types_pages(input).flat_map do |page|
        page.items || ::Array(SearchTypesResultItem::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_types_each_item, SearchTypesRequest, ::Iterator(SearchTypesResultItem::Type))

    def search_user_profiles_pages(input : SearchUserProfilesRequest) : ::Iterator(SearchUserProfilesResponse)
      Paginators::SearchUserProfiles.new(self, input)
    end

    define_kwargs_overload(:search_user_profiles_pages, SearchUserProfilesRequest, ::Iterator(SearchUserProfilesResponse))

    def search_user_profiles_each_item(input : SearchUserProfilesRequest) : ::Iterator(UserProfileSummary)
      search_user_profiles_pages(input).flat_map do |page|
        page.items || ::Array(UserProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_user_profiles_each_item, SearchUserProfilesRequest, ::Iterator(UserProfileSummary))

    def list_data_sources_pages(input : ListDataSourcesRequest) : ::Iterator(ListDataSourcesResponse)
      Paginators::ListDataSources.new(self, input)
    end

    define_kwargs_overload(:list_data_sources_pages, ListDataSourcesRequest, ::Iterator(ListDataSourcesResponse))

    def list_data_sources_each_item(input : ListDataSourcesRequest) : ::Iterator(DataSourceSummary)
      list_data_sources_pages(input).flat_map do |page|
        page.items || ::Array(DataSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sources_each_item, ListDataSourcesRequest, ::Iterator(DataSourceSummary))

    def list_data_source_runs_pages(input : ListDataSourceRunsRequest) : ::Iterator(ListDataSourceRunsResponse)
      Paginators::ListDataSourceRuns.new(self, input)
    end

    define_kwargs_overload(:list_data_source_runs_pages, ListDataSourceRunsRequest, ::Iterator(ListDataSourceRunsResponse))

    def list_data_source_runs_each_item(input : ListDataSourceRunsRequest) : ::Iterator(DataSourceRunSummary)
      list_data_source_runs_pages(input).flat_map do |page|
        page.items || ::Array(DataSourceRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_source_runs_each_item, ListDataSourceRunsRequest, ::Iterator(DataSourceRunSummary))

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

    def list_domain_units_for_parent_pages(input : ListDomainUnitsForParentRequest) : ::Iterator(ListDomainUnitsForParentResponse)
      Paginators::ListDomainUnitsForParent.new(self, input)
    end

    define_kwargs_overload(:list_domain_units_for_parent_pages, ListDomainUnitsForParentRequest, ::Iterator(ListDomainUnitsForParentResponse))

    def list_domain_units_for_parent_each_item(input : ListDomainUnitsForParentRequest) : ::Iterator(DomainUnitSummary)
      list_domain_units_for_parent_pages(input).flat_map do |page|
        page.items || ::Array(DomainUnitSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_units_for_parent_each_item, ListDomainUnitsForParentRequest, ::Iterator(DomainUnitSummary))

    def list_environment_blueprint_configurations_pages(input : ListEnvironmentBlueprintConfigurationsRequest) : ::Iterator(ListEnvironmentBlueprintConfigurationsResponse)
      Paginators::ListEnvironmentBlueprintConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_environment_blueprint_configurations_pages, ListEnvironmentBlueprintConfigurationsRequest, ::Iterator(ListEnvironmentBlueprintConfigurationsResponse))

    def list_environment_blueprint_configurations_each_item(input : ListEnvironmentBlueprintConfigurationsRequest) : ::Iterator(EnvironmentBlueprintConfigurationItem)
      list_environment_blueprint_configurations_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentBlueprintConfigurationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_blueprint_configurations_each_item, ListEnvironmentBlueprintConfigurationsRequest, ::Iterator(EnvironmentBlueprintConfigurationItem))

    def list_metadata_generation_runs_pages(input : ListMetadataGenerationRunsRequest) : ::Iterator(ListMetadataGenerationRunsResponse)
      Paginators::ListMetadataGenerationRuns.new(self, input)
    end

    define_kwargs_overload(:list_metadata_generation_runs_pages, ListMetadataGenerationRunsRequest, ::Iterator(ListMetadataGenerationRunsResponse))

    def list_metadata_generation_runs_each_item(input : ListMetadataGenerationRunsRequest) : ::Iterator(MetadataGenerationRunItem)
      list_metadata_generation_runs_pages(input).flat_map do |page|
        page.items || ::Array(MetadataGenerationRunItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metadata_generation_runs_each_item, ListMetadataGenerationRunsRequest, ::Iterator(MetadataGenerationRunItem))

    def list_notebooks_pages(input : ListNotebooksRequest) : ::Iterator(ListNotebooksResponse)
      Paginators::ListNotebooks.new(self, input)
    end

    define_kwargs_overload(:list_notebooks_pages, ListNotebooksRequest, ::Iterator(ListNotebooksResponse))

    def list_notebooks_each_item(input : ListNotebooksRequest) : ::Iterator(NotebookSummary)
      list_notebooks_pages(input).flat_map do |page|
        page.items || ::Array(NotebookSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notebooks_each_item, ListNotebooksRequest, ::Iterator(NotebookSummary))

    def list_notebook_runs_pages(input : ListNotebookRunsRequest) : ::Iterator(ListNotebookRunsResponse)
      Paginators::ListNotebookRuns.new(self, input)
    end

    define_kwargs_overload(:list_notebook_runs_pages, ListNotebookRunsRequest, ::Iterator(ListNotebookRunsResponse))

    def list_notebook_runs_each_item(input : ListNotebookRunsRequest) : ::Iterator(NotebookRunSummary)
      list_notebook_runs_pages(input).flat_map do |page|
        page.items || ::Array(NotebookRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notebook_runs_each_item, ListNotebookRunsRequest, ::Iterator(NotebookRunSummary))

    def list_rules_pages(input : ListRulesRequest) : ::Iterator(ListRulesResponse)
      Paginators::ListRules.new(self, input)
    end

    define_kwargs_overload(:list_rules_pages, ListRulesRequest, ::Iterator(ListRulesResponse))

    def list_rules_each_item(input : ListRulesRequest) : ::Iterator(RuleSummary)
      list_rules_pages(input).flat_map do |page|
        page.items || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rules_each_item, ListRulesRequest, ::Iterator(RuleSummary))
    OPERATIONS = {
      {name: :accept_predictions, input: AcceptPredictionsRequest, output: AcceptPredictionsResponse, kind: :request},
      {name: :accept_subscription_request, input: AcceptSubscriptionRequestRequest, output: AcceptSubscriptionRequestResponse, kind: :request},
      {name: :add_entity_owner, input: AddEntityOwnerRequest, output: AddEntityOwnerResponse, kind: :request},
      {name: :add_policy_grant, input: AddPolicyGrantRequest, output: AddPolicyGrantResponse, kind: :request},
      {name: :associate_environment_role, input: AssociateEnvironmentRoleRequest, output: AssociateEnvironmentRoleResponse, kind: :request},
      {name: :associate_governed_terms, input: AssociateGovernedTermsRequest, output: AssociateGovernedTermsResponse, kind: :request},
      {name: :batch_get_attributes_metadata, input: BatchGetAttributesMetadataRequest, output: BatchGetAttributesMetadataResponse, kind: :request},
      {name: :batch_put_attributes_metadata, input: BatchPutAttributesMetadataRequest, output: BatchPutAttributesMetadataResponse, kind: :request},
      {name: :cancel_subscription, input: CancelSubscriptionRequest, output: CancelSubscriptionResponse, kind: :request},
      {name: :create_account_pool, input: CreateAccountPoolRequest, output: CreateAccountPoolResponse, kind: :request},
      {name: :create_asset_filter, input: CreateAssetFilterRequest, output: CreateAssetFilterResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :create_designation, input: CreateDesignationRequest, output: CreateDesignationResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :create_environment_action, input: CreateEnvironmentActionRequest, output: CreateEnvironmentActionResponse, kind: :request},
      {name: :create_environment_blueprint, input: CreateEnvironmentBlueprintRequest, output: CreateEnvironmentBlueprintResponse, kind: :request},
      {name: :create_environment_profile, input: CreateEnvironmentProfileRequest, output: CreateEnvironmentProfileResponse, kind: :request},
      {name: :create_group_profile, input: CreateGroupProfileRequest, output: CreateGroupProfileResponse, kind: :request},
      {name: :create_listing_change_set, input: CreateListingChangeSetRequest, output: CreateListingChangeSetResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :create_project_membership, input: CreateProjectMembershipRequest, output: CreateProjectMembershipResponse, kind: :request},
      {name: :create_project_profile, input: CreateProjectProfileRequest, output: CreateProjectProfileResponse, kind: :request},
      {name: :create_subscription_grant, input: CreateSubscriptionGrantRequest, output: CreateSubscriptionGrantResponse, kind: :request},
      {name: :create_subscription_request, input: CreateSubscriptionRequestRequest, output: CreateSubscriptionRequestResponse, kind: :request},
      {name: :create_subscription_target, input: CreateSubscriptionTargetRequest, output: CreateSubscriptionTargetResponse, kind: :request},
      {name: :create_user_profile, input: CreateUserProfileRequest, output: CreateUserProfileResponse, kind: :request},
      {name: :delete_account_pool, input: DeleteAccountPoolRequest, output: DeleteAccountPoolResponse, kind: :request},
      {name: :delete_asset_filter, input: DeleteAssetFilterRequest, output: Nil, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_data_export_configuration, input: DeleteDataExportConfigurationRequest, output: DeleteDataExportConfigurationResponse, kind: :request},
      {name: :delete_designation, input: DeleteDesignationRequest, output: DeleteDesignationResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: Nil, kind: :request},
      {name: :delete_environment_action, input: DeleteEnvironmentActionRequest, output: Nil, kind: :request},
      {name: :delete_environment_blueprint, input: DeleteEnvironmentBlueprintRequest, output: Nil, kind: :request},
      {name: :delete_environment_profile, input: DeleteEnvironmentProfileRequest, output: Nil, kind: :request},
      {name: :delete_lineage_event, input: DeleteLineageEventRequest, output: DeleteLineageEventResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :delete_project_membership, input: DeleteProjectMembershipRequest, output: DeleteProjectMembershipResponse, kind: :request},
      {name: :delete_project_profile, input: DeleteProjectProfileRequest, output: DeleteProjectProfileResponse, kind: :request},
      {name: :delete_subscription_grant, input: DeleteSubscriptionGrantRequest, output: DeleteSubscriptionGrantResponse, kind: :request},
      {name: :delete_subscription_request, input: DeleteSubscriptionRequestRequest, output: Nil, kind: :request},
      {name: :delete_subscription_target, input: DeleteSubscriptionTargetRequest, output: Nil, kind: :request},
      {name: :delete_time_series_data_points, input: DeleteTimeSeriesDataPointsRequest, output: DeleteTimeSeriesDataPointsResponse, kind: :request},
      {name: :disassociate_environment_role, input: DisassociateEnvironmentRoleRequest, output: DisassociateEnvironmentRoleResponse, kind: :request},
      {name: :disassociate_governed_terms, input: DisassociateGovernedTermsRequest, output: DisassociateGovernedTermsResponse, kind: :request},
      {name: :get_account_pool, input: GetAccountPoolRequest, output: GetAccountPoolResponse, kind: :request},
      {name: :get_asset_filter, input: GetAssetFilterRequest, output: GetAssetFilterResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :get_data_export_configuration, input: GetDataExportConfigurationRequest, output: GetDataExportConfigurationResponse, kind: :request},
      {name: :get_designation, input: GetDesignationRequest, output: GetDesignationResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :get_environment_action, input: GetEnvironmentActionRequest, output: GetEnvironmentActionResponse, kind: :request},
      {name: :get_environment_blueprint, input: GetEnvironmentBlueprintRequest, output: GetEnvironmentBlueprintResponse, kind: :request},
      {name: :get_environment_credentials, input: GetEnvironmentCredentialsRequest, output: GetEnvironmentCredentialsResponse, kind: :request},
      {name: :get_environment_profile, input: GetEnvironmentProfileRequest, output: GetEnvironmentProfileResponse, kind: :request},
      {name: :get_group_profile, input: GetGroupProfileRequest, output: GetGroupProfileResponse, kind: :request},
      {name: :get_iam_portal_login_url, input: GetIamPortalLoginUrlRequest, output: GetIamPortalLoginUrlResponse, kind: :request},
      {name: :get_job_run, input: GetJobRunRequest, output: GetJobRunResponse, kind: :request},
      {name: :get_lineage_event, input: GetLineageEventRequest, output: GetLineageEventResponse, kind: :request},
      {name: :get_lineage_node, input: GetLineageNodeRequest, output: GetLineageNodeResponse, kind: :request},
      {name: :get_project, input: GetProjectRequest, output: GetProjectResponse, kind: :request},
      {name: :get_project_profile, input: GetProjectProfileRequest, output: GetProjectProfileResponse, kind: :request},
      {name: :get_subscription, input: GetSubscriptionRequest, output: GetSubscriptionResponse, kind: :request},
      {name: :get_subscription_grant, input: GetSubscriptionGrantRequest, output: GetSubscriptionGrantResponse, kind: :request},
      {name: :get_subscription_request_details, input: GetSubscriptionRequestDetailsRequest, output: GetSubscriptionRequestDetailsResponse, kind: :request},
      {name: :get_subscription_target, input: GetSubscriptionTargetRequest, output: GetSubscriptionTargetResponse, kind: :request},
      {name: :get_time_series_data_point, input: GetTimeSeriesDataPointRequest, output: GetTimeSeriesDataPointResponse, kind: :request},
      {name: :get_user_profile, input: GetUserProfileRequest, output: GetUserProfileResponse, kind: :request},
      {name: :list_account_pools, input: ListAccountPoolsRequest, output: ListAccountPoolsResponse, kind: :request},
      {name: :list_accounts_in_account_pool, input: ListAccountsInAccountPoolRequest, output: ListAccountsInAccountPoolResponse, kind: :request},
      {name: :list_asset_filters, input: ListAssetFiltersRequest, output: ListAssetFiltersResponse, kind: :request},
      {name: :list_asset_revisions, input: ListAssetRevisionsRequest, output: ListAssetRevisionsResponse, kind: :request},
      {name: :list_connections, input: ListConnectionsRequest, output: ListConnectionsResponse, kind: :request},
      {name: :list_data_product_revisions, input: ListDataProductRevisionsRequest, output: ListDataProductRevisionsResponse, kind: :request},
      {name: :list_data_source_run_activities, input: ListDataSourceRunActivitiesRequest, output: ListDataSourceRunActivitiesResponse, kind: :request},
      {name: :list_designations, input: ListDesignationsRequest, output: ListDesignationsResponse, kind: :request},
      {name: :list_entity_owners, input: ListEntityOwnersRequest, output: ListEntityOwnersResponse, kind: :request},
      {name: :list_environment_actions, input: ListEnvironmentActionsRequest, output: ListEnvironmentActionsResponse, kind: :request},
      {name: :list_environment_blueprints, input: ListEnvironmentBlueprintsRequest, output: ListEnvironmentBlueprintsResponse, kind: :request},
      {name: :list_environment_profiles, input: ListEnvironmentProfilesRequest, output: ListEnvironmentProfilesResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :list_job_runs, input: ListJobRunsRequest, output: ListJobRunsResponse, kind: :request},
      {name: :list_lineage_events, input: ListLineageEventsRequest, output: ListLineageEventsResponse, kind: :request},
      {name: :list_lineage_node_history, input: ListLineageNodeHistoryRequest, output: ListLineageNodeHistoryResponse, kind: :request},
      {name: :list_notifications, input: ListNotificationsRequest, output: ListNotificationsResponse, kind: :request},
      {name: :list_policy_grants, input: ListPolicyGrantsRequest, output: ListPolicyGrantsResponse, kind: :request},
      {name: :list_project_memberships, input: ListProjectMembershipsRequest, output: ListProjectMembershipsResponse, kind: :request},
      {name: :list_project_profiles, input: ListProjectProfilesRequest, output: ListProjectProfilesResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_subscription_grants, input: ListSubscriptionGrantsRequest, output: ListSubscriptionGrantsResponse, kind: :request},
      {name: :list_subscription_requests, input: ListSubscriptionRequestsRequest, output: ListSubscriptionRequestsResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :list_subscription_targets, input: ListSubscriptionTargetsRequest, output: ListSubscriptionTargetsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_time_series_data_points, input: ListTimeSeriesDataPointsRequest, output: ListTimeSeriesDataPointsResponse, kind: :request},
      {name: :post_lineage_event, input: PostLineageEventRequest, output: PostLineageEventResponse, kind: :request},
      {name: :post_time_series_data_points, input: PostTimeSeriesDataPointsRequest, output: PostTimeSeriesDataPointsResponse, kind: :request},
      {name: :put_data_export_configuration, input: PutDataExportConfigurationRequest, output: PutDataExportConfigurationResponse, kind: :request},
      {name: :query_graph, input: QueryGraphRequest, output: QueryGraphResponse, kind: :request},
      {name: :reject_predictions, input: RejectPredictionsRequest, output: RejectPredictionsResponse, kind: :request},
      {name: :reject_subscription_request, input: RejectSubscriptionRequestRequest, output: RejectSubscriptionRequestResponse, kind: :request},
      {name: :remove_entity_owner, input: RemoveEntityOwnerRequest, output: RemoveEntityOwnerResponse, kind: :request},
      {name: :remove_policy_grant, input: RemovePolicyGrantRequest, output: RemovePolicyGrantResponse, kind: :request},
      {name: :revoke_subscription, input: RevokeSubscriptionRequest, output: RevokeSubscriptionResponse, kind: :request},
      {name: :search, input: SearchRequest, output: SearchResponse, kind: :request},
      {name: :search_group_profiles, input: SearchGroupProfilesRequest, output: SearchGroupProfilesResponse, kind: :request},
      {name: :search_listings, input: SearchListingsRequest, output: SearchListingsResponse, kind: :request},
      {name: :search_types, input: SearchTypesRequest, output: SearchTypesResponse, kind: :request},
      {name: :search_user_profiles, input: SearchUserProfilesRequest, output: SearchUserProfilesResponse, kind: :request},
      {name: :start_notebook_import, input: StartNotebookImportRequest, output: StartNotebookImportResponse, kind: :request},
      {name: :start_notebook_sync, input: StartNotebookSyncRequest, output: StartNotebookSyncResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_account_pool, input: UpdateAccountPoolRequest, output: UpdateAccountPoolResponse, kind: :request},
      {name: :update_asset_filter, input: UpdateAssetFilterRequest, output: UpdateAssetFilterResponse, kind: :request},
      {name: :update_connection, input: UpdateConnectionRequest, output: UpdateConnectionResponse, kind: :request},
      {name: :update_designation, input: UpdateDesignationRequest, output: UpdateDesignationResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :update_environment_action, input: UpdateEnvironmentActionRequest, output: UpdateEnvironmentActionResponse, kind: :request},
      {name: :update_environment_blueprint, input: UpdateEnvironmentBlueprintRequest, output: UpdateEnvironmentBlueprintResponse, kind: :request},
      {name: :update_environment_profile, input: UpdateEnvironmentProfileRequest, output: UpdateEnvironmentProfileResponse, kind: :request},
      {name: :update_group_profile, input: UpdateGroupProfileRequest, output: UpdateGroupProfileResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_project_profile, input: UpdateProjectProfileRequest, output: UpdateProjectProfileResponse, kind: :request},
      {name: :update_root_domain_unit_owner, input: UpdateRootDomainUnitOwnerRequest, output: UpdateRootDomainUnitOwnerResponse, kind: :request},
      {name: :update_subscription_grant_status, input: UpdateSubscriptionGrantStatusRequest, output: UpdateSubscriptionGrantStatusResponse, kind: :request},
      {name: :update_subscription_request, input: UpdateSubscriptionRequestRequest, output: UpdateSubscriptionRequestResponse, kind: :request},
      {name: :update_subscription_target, input: UpdateSubscriptionTargetRequest, output: UpdateSubscriptionTargetResponse, kind: :request},
      {name: :update_user_profile, input: UpdateUserProfileRequest, output: UpdateUserProfileResponse, kind: :request},
      {name: :create_asset, input: CreateAssetRequest, output: CreateAssetResponse, kind: :request},
      {name: :get_asset, input: GetAssetRequest, output: GetAssetResponse, kind: :request},
      {name: :delete_asset, input: DeleteAssetRequest, output: DeleteAssetResponse, kind: :request},
      {name: :create_asset_revision, input: CreateAssetRevisionRequest, output: CreateAssetRevisionResponse, kind: :request},
      {name: :update_asset_owner, input: UpdateAssetOwnerRequest, output: UpdateAssetOwnerResponse, kind: :request},
      {name: :create_asset_type, input: CreateAssetTypeRequest, output: CreateAssetTypeResponse, kind: :request},
      {name: :delete_asset_type, input: DeleteAssetTypeRequest, output: DeleteAssetTypeResponse, kind: :request},
      {name: :get_asset_type, input: GetAssetTypeRequest, output: GetAssetTypeResponse, kind: :request},
      {name: :create_data_product, input: CreateDataProductRequest, output: CreateDataProductResponse, kind: :request},
      {name: :get_data_product, input: GetDataProductRequest, output: GetDataProductResponse, kind: :request},
      {name: :delete_data_product, input: DeleteDataProductRequest, output: DeleteDataProductResponse, kind: :request},
      {name: :create_data_product_revision, input: CreateDataProductRevisionRequest, output: CreateDataProductRevisionResponse, kind: :request},
      {name: :create_data_source, input: CreateDataSourceRequest, output: CreateDataSourceResponse, kind: :request},
      {name: :get_data_source, input: GetDataSourceRequest, output: GetDataSourceResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :start_data_source_run, input: StartDataSourceRunRequest, output: StartDataSourceRunResponse, kind: :request},
      {name: :get_data_source_run, input: GetDataSourceRunRequest, output: GetDataSourceRunResponse, kind: :request},
      {name: :list_data_source_runs, input: ListDataSourceRunsRequest, output: ListDataSourceRunsResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :get_domain, input: GetDomainRequest, output: GetDomainResponse, kind: :request},
      {name: :update_domain, input: UpdateDomainRequest, output: UpdateDomainResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :create_domain_unit, input: CreateDomainUnitRequest, output: CreateDomainUnitResponse, kind: :request},
      {name: :get_domain_unit, input: GetDomainUnitRequest, output: GetDomainUnitResponse, kind: :request},
      {name: :update_domain_unit, input: UpdateDomainUnitRequest, output: UpdateDomainUnitResponse, kind: :request},
      {name: :delete_domain_unit, input: DeleteDomainUnitRequest, output: DeleteDomainUnitResponse, kind: :request},
      {name: :list_domain_units_for_parent, input: ListDomainUnitsForParentRequest, output: ListDomainUnitsForParentResponse, kind: :request},
      {name: :get_environment_blueprint_configuration, input: GetEnvironmentBlueprintConfigurationRequest, output: GetEnvironmentBlueprintConfigurationResponse, kind: :request},
      {name: :delete_environment_blueprint_configuration, input: DeleteEnvironmentBlueprintConfigurationRequest, output: DeleteEnvironmentBlueprintConfigurationResponse, kind: :request},
      {name: :put_environment_blueprint_configuration, input: PutEnvironmentBlueprintConfigurationRequest, output: PutEnvironmentBlueprintConfigurationResponse, kind: :request},
      {name: :list_environment_blueprint_configurations, input: ListEnvironmentBlueprintConfigurationsRequest, output: ListEnvironmentBlueprintConfigurationsResponse, kind: :request},
      {name: :create_form_type, input: CreateFormTypeRequest, output: CreateFormTypeResponse, kind: :request},
      {name: :delete_form_type, input: DeleteFormTypeRequest, output: DeleteFormTypeResponse, kind: :request},
      {name: :get_form_type, input: GetFormTypeRequest, output: GetFormTypeResponse, kind: :request},
      {name: :create_glossary, input: CreateGlossaryRequest, output: CreateGlossaryResponse, kind: :request},
      {name: :get_glossary, input: GetGlossaryRequest, output: GetGlossaryResponse, kind: :request},
      {name: :update_glossary, input: UpdateGlossaryRequest, output: UpdateGlossaryResponse, kind: :request},
      {name: :delete_glossary, input: DeleteGlossaryRequest, output: DeleteGlossaryResponse, kind: :request},
      {name: :create_glossary_term, input: CreateGlossaryTermRequest, output: CreateGlossaryTermResponse, kind: :request},
      {name: :get_glossary_term, input: GetGlossaryTermRequest, output: GetGlossaryTermResponse, kind: :request},
      {name: :update_glossary_term, input: UpdateGlossaryTermRequest, output: UpdateGlossaryTermResponse, kind: :request},
      {name: :delete_glossary_term, input: DeleteGlossaryTermRequest, output: DeleteGlossaryTermResponse, kind: :request},
      {name: :get_listing, input: GetListingRequest, output: GetListingResponse, kind: :request},
      {name: :delete_listing, input: DeleteListingRequest, output: DeleteListingResponse, kind: :request},
      {name: :start_metadata_generation_run, input: StartMetadataGenerationRunRequest, output: StartMetadataGenerationRunResponse, kind: :request},
      {name: :get_metadata_generation_run, input: GetMetadataGenerationRunRequest, output: GetMetadataGenerationRunResponse, kind: :request},
      {name: :cancel_metadata_generation_run, input: CancelMetadataGenerationRunRequest, output: CancelMetadataGenerationRunResponse, kind: :request},
      {name: :list_metadata_generation_runs, input: ListMetadataGenerationRunsRequest, output: ListMetadataGenerationRunsResponse, kind: :request},
      {name: :create_notebook, input: CreateNotebookRequest, output: CreateNotebookResponse, kind: :request},
      {name: :get_notebook, input: GetNotebookRequest, output: GetNotebookResponse, kind: :request},
      {name: :update_notebook, input: UpdateNotebookRequest, output: UpdateNotebookResponse, kind: :request},
      {name: :delete_notebook, input: DeleteNotebookRequest, output: DeleteNotebookResponse, kind: :request},
      {name: :list_notebooks, input: ListNotebooksRequest, output: ListNotebooksResponse, kind: :request},
      {name: :start_notebook_export, input: StartNotebookExportRequest, output: StartNotebookExportResponse, kind: :request},
      {name: :get_notebook_export, input: GetNotebookExportRequest, output: GetNotebookExportResponse, kind: :request},
      {name: :start_notebook_run, input: StartNotebookRunRequest, output: StartNotebookRunResponse, kind: :request},
      {name: :get_notebook_run, input: GetNotebookRunRequest, output: GetNotebookRunResponse, kind: :request},
      {name: :list_notebook_runs, input: ListNotebookRunsRequest, output: ListNotebookRunsResponse, kind: :request},
      {name: :stop_notebook_run, input: StopNotebookRunRequest, output: StopNotebookRunResponse, kind: :request},
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :get_rule, input: GetRuleRequest, output: GetRuleResponse, kind: :request},
      {name: :update_rule, input: UpdateRuleRequest, output: UpdateRuleResponse, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: DeleteRuleResponse, kind: :request},
      {name: :list_rules, input: ListRulesRequest, output: ListRulesResponse, kind: :request},
    }
  end
end
