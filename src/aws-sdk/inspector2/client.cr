require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Inspector2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "inspector2", sdk_id: "Inspector2")
    end

    private RETRYABLE_ERRORS_ASSOCIATEMEMBER                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMEMBER                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHASSOCIATECODESECURITYSCANCONFIGURATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHASSOCIATECODESECURITYSCANCONFIGURATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDISASSOCIATECODESECURITYSCANCONFIGURATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDISASSOCIATECODESECURITYSCANCONFIGURATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETACCOUNTSTATUS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETACCOUNTSTATUS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETCODESNIPPET                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETCODESNIPPET                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETFINDINGDETAILS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETFINDINGDETAILS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETFREETRIALINFO                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETFREETRIALINFO                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETMEMBEREC2DEEPINSPECTIONSTATUS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETMEMBEREC2DEEPINSPECTIONSTATUS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATEMEMBEREC2DEEPINSPECTIONSTATUS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATEMEMBEREC2DEEPINSPECTIONSTATUS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELFINDINGSREPORT                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELFINDINGSREPORT                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELSBOMEXPORT                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELSBOMEXPORT                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECISSCANCONFIGURATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECISSCANCONFIGURATION                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECODESECURITYINTEGRATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECODESECURITYINTEGRATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECODESECURITYSCANCONFIGURATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECODESECURITYSCANCONFIGURATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONNECTOR                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECONNECTOR                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFILTER                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEFILTER                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFINDINGSREPORT                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEFINDINGSREPORT                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESBOMEXPORT                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESBOMEXPORT                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECISSCANCONFIGURATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECISSCANCONFIGURATION                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECODESECURITYINTEGRATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECODESECURITYINTEGRATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECODESECURITYSCANCONFIGURATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECODESECURITYSCANCONFIGURATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONNECTOR                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECONNECTOR                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFILTER                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEFILTER                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEORGANIZATIONCONFIGURATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEORGANIZATIONCONFIGURATION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLE                                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLE                                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLEDELEGATEDADMINACCOUNT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLEDELEGATEDADMINACCOUNT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMEMBER                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMEMBER                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLE                                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLE                                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLEDELEGATEDADMINACCOUNT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLEDELEGATEDADMINACCOUNT                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCISSCANREPORT                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCISSCANREPORT                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCISSCANRESULTDETAILS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCISSCANRESULTDETAILS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCLUSTERSFORIMAGE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCLUSTERSFORIMAGE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODESECURITYINTEGRATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODESECURITYINTEGRATION                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODESECURITYSCAN                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODESECURITYSCAN                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODESECURITYSCANCONFIGURATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODESECURITYSCANCONFIGURATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONFIGURATION                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONFIGURATION                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDELEGATEDADMINACCOUNT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDELEGATEDADMINACCOUNT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEC2DEEPINSPECTIONCONFIGURATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEC2DEEPINSPECTIONCONFIGURATION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENCRYPTIONKEY                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENCRYPTIONKEY                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDINGSREPORTSTATUS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDINGSREPORTSTATUS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMEMBER                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMEMBER                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETONDEMANDSCANSTATUS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETONDEMANDSCANSTATUS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSBOMEXPORT                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSBOMEXPORT                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCOUNTPERMISSIONS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCOUNTPERMISSIONS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCISSCANCONFIGURATIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCISSCANCONFIGURATIONS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYCHECKS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYCHECKS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYTARGETRESOURCE    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYTARGETRESOURCE   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCISSCANS                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCISSCANS                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODESECURITYINTEGRATIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODESECURITYINTEGRATIONS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODESECURITYSCANCONFIGURATIONASSOCIATIONS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODESECURITYSCANCONFIGURATIONASSOCIATIONS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODESECURITYSCANCONFIGURATIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODESECURITYSCANCONFIGURATIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTORS                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONNECTORS                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTORSCANCONFIGURATIONS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONNECTORSCANCONFIGURATIONS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOVERAGE                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOVERAGE                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOVERAGESTATISTICS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOVERAGESTATISTICS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDELEGATEDADMINACCOUNTS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDELEGATEDADMINACCOUNTS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFILTERS                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFILTERS                                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINDINGAGGREGATIONS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFINDINGAGGREGATIONS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINDINGS                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFINDINGS                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMEMBERS                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMEMBERS                                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTONDEMANDSCANS                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTONDEMANDSCANS                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTUSAGETOTALS                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTUSAGETOTALS                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESETENCRYPTIONKEY                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESETENCRYPTIONKEY                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHVULNERABILITIES                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHVULNERABILITIES                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDCISSESSIONHEALTH                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDCISSESSIONHEALTH                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDCISSESSIONTELEMETRY                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDCISSESSIONTELEMETRY                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCISSESSION                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTCISSESSION                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCODESECURITYSCAN                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTCODESECURITYSCAN                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTONDEMANDSCAN                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTONDEMANDSCAN                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPCISSESSION                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPCISSESSION                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECISSCANCONFIGURATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECISSCANCONFIGURATION                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECODESECURITYINTEGRATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECODESECURITYINTEGRATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECODESECURITYSCANCONFIGURATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECODESECURITYSCANCONFIGURATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONFIGURATION                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECONFIGURATION                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONNECTOR                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECONNECTOR                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONNECTORSCANCONFIGURATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECONNECTORSCANCONFIGURATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEEC2DEEPINSPECTIONCONFIGURATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEEC2DEEPINSPECTIONCONFIGURATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENCRYPTIONKEY                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENCRYPTIONKEY                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFILTER                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEFILTER                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEORGANIZATIONCONFIGURATION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEORGANIZATIONCONFIGURATION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEORGEC2DEEPINSPECTIONCONFIGURATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEORGEC2DEEPINSPECTIONCONFIGURATION        = ::Set(::String){"ThrottlingException"}
    # Associates an Amazon Web Services account with an Amazon Inspector
    # delegated administrator. An HTTP 200 response indicates the
    # association was successfully started, but doesn’t indicate whether
    # it was completed. You can check if the association completed by using
    # [ListMembers](https://docs.aws.amazon.com/inspector/v2/APIReference/API_ListMembers.html)
    # for multiple accounts or
    # [GetMembers](https://docs.aws.amazon.com/inspector/v2/APIReference/API_GetMember.html)
    # for a single account.
    rest_operation associate_member, "AssociateMember", ::AWS::Inspector2::AssociateMemberRequest, ::AWS::Inspector2::AssociateMemberResponse, "POST", "/members/associate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMEMBER, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMEMBER}

    # Associates multiple code repositories with an Amazon Inspector code
    # security scan configuration.
    rest_operation batch_associate_code_security_scan_configuration, "BatchAssociateCodeSecurityScanConfiguration", ::AWS::Inspector2::BatchAssociateCodeSecurityScanConfigurationRequest, ::AWS::Inspector2::BatchAssociateCodeSecurityScanConfigurationResponse, "POST", "/codesecurity/scan-configuration/batch/associate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHASSOCIATECODESECURITYSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_BATCHASSOCIATECODESECURITYSCANCONFIGURATION}

    # Disassociates multiple code repositories from an Amazon Inspector code
    # security scan configuration.
    rest_operation batch_disassociate_code_security_scan_configuration, "BatchDisassociateCodeSecurityScanConfiguration", ::AWS::Inspector2::BatchDisassociateCodeSecurityScanConfigurationRequest, ::AWS::Inspector2::BatchDisassociateCodeSecurityScanConfigurationResponse, "POST", "/codesecurity/scan-configuration/batch/disassociate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDISASSOCIATECODESECURITYSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_BATCHDISASSOCIATECODESECURITYSCANCONFIGURATION}

    # Retrieves the Amazon Inspector status of multiple Amazon Web Services
    # accounts within your environment.
    rest_operation batch_get_account_status, "BatchGetAccountStatus", ::AWS::Inspector2::BatchGetAccountStatusRequest, ::AWS::Inspector2::BatchGetAccountStatusResponse, "POST", "/status/batch/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETACCOUNTSTATUS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETACCOUNTSTATUS}

    # Retrieves code snippets from findings that Amazon Inspector detected
    # code vulnerabilities in.
    rest_operation batch_get_code_snippet, "BatchGetCodeSnippet", ::AWS::Inspector2::BatchGetCodeSnippetRequest, ::AWS::Inspector2::BatchGetCodeSnippetResponse, "POST", "/codesnippet/batchget",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETCODESNIPPET, throttling_error_codes: THROTTLING_ERRORS_BATCHGETCODESNIPPET}

    # Gets vulnerability details for findings.
    rest_operation batch_get_finding_details, "BatchGetFindingDetails", ::AWS::Inspector2::BatchGetFindingDetailsRequest, ::AWS::Inspector2::BatchGetFindingDetailsResponse, "POST", "/findings/details/batch/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETFINDINGDETAILS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETFINDINGDETAILS}

    # Gets free trial status for multiple Amazon Web Services accounts.
    rest_operation batch_get_free_trial_info, "BatchGetFreeTrialInfo", ::AWS::Inspector2::BatchGetFreeTrialInfoRequest, ::AWS::Inspector2::BatchGetFreeTrialInfoResponse, "POST", "/freetrialinfo/batchget",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETFREETRIALINFO, throttling_error_codes: THROTTLING_ERRORS_BATCHGETFREETRIALINFO}

    # Retrieves Amazon Inspector deep inspection activation status of
    # multiple member accounts within your organization. You must be the
    # delegated administrator of an organization in Amazon Inspector to use
    # this API.
    rest_operation batch_get_member_ec2_deep_inspection_status, "BatchGetMemberEc2DeepInspectionStatus", ::AWS::Inspector2::BatchGetMemberEc2DeepInspectionStatusRequest, ::AWS::Inspector2::BatchGetMemberEc2DeepInspectionStatusResponse, "POST", "/ec2deepinspectionstatus/member/batch/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETMEMBEREC2DEEPINSPECTIONSTATUS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETMEMBEREC2DEEPINSPECTIONSTATUS}

    # Activates or deactivates Amazon Inspector deep inspection for the
    # provided member accounts in your organization. You must be the
    # delegated administrator of an organization in Amazon Inspector to use
    # this API.
    rest_operation batch_update_member_ec2_deep_inspection_status, "BatchUpdateMemberEc2DeepInspectionStatus", ::AWS::Inspector2::BatchUpdateMemberEc2DeepInspectionStatusRequest, ::AWS::Inspector2::BatchUpdateMemberEc2DeepInspectionStatusResponse, "POST", "/ec2deepinspectionstatus/member/batch/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATEMEMBEREC2DEEPINSPECTIONSTATUS, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATEMEMBEREC2DEEPINSPECTIONSTATUS}

    # Cancels the given findings report.
    rest_operation cancel_findings_report, "CancelFindingsReport", ::AWS::Inspector2::CancelFindingsReportRequest, ::AWS::Inspector2::CancelFindingsReportResponse, "POST", "/reporting/cancel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELFINDINGSREPORT, throttling_error_codes: THROTTLING_ERRORS_CANCELFINDINGSREPORT}

    # Cancels a software bill of materials (SBOM) report.
    rest_operation cancel_sbom_export, "CancelSbomExport", ::AWS::Inspector2::CancelSbomExportRequest, ::AWS::Inspector2::CancelSbomExportResponse, "POST", "/sbomexport/cancel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELSBOMEXPORT, throttling_error_codes: THROTTLING_ERRORS_CANCELSBOMEXPORT}

    # Creates a CIS scan configuration.
    rest_operation create_cis_scan_configuration, "CreateCisScanConfiguration", ::AWS::Inspector2::CreateCisScanConfigurationRequest, ::AWS::Inspector2::CreateCisScanConfigurationResponse, "POST", "/cis/scan-configuration/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECISSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATECISSCANCONFIGURATION}

    # Creates a code security integration with a source code repository
    # provider.
    #
    # After calling the `CreateCodeSecurityIntegration` operation, you
    # complete authentication and authorization with your provider. Next you
    # call the `UpdateCodeSecurityIntegration` operation to provide the
    # `details` to complete the integration setup
    rest_operation create_code_security_integration, "CreateCodeSecurityIntegration", ::AWS::Inspector2::CreateCodeSecurityIntegrationRequest, ::AWS::Inspector2::CreateCodeSecurityIntegrationResponse, "POST", "/codesecurity/integration/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATECODESECURITYINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_CREATECODESECURITYINTEGRATION}

    # Creates a scan configuration for code security scanning.
    rest_operation create_code_security_scan_configuration, "CreateCodeSecurityScanConfiguration", ::AWS::Inspector2::CreateCodeSecurityScanConfigurationRequest, ::AWS::Inspector2::CreateCodeSecurityScanConfigurationResponse, "POST", "/codesecurity/scan-configuration/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECODESECURITYSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATECODESECURITYSCANCONFIGURATION}

    # Creates a connector that links an external cloud provider to Amazon
    # Inspector for vulnerability scanning.
    rest_operation create_connector, "CreateConnector", ::AWS::Inspector2::CreateConnectorRequest, ::AWS::Inspector2::CreateConnectorResponse, "POST", "/connector/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_CREATECONNECTOR},
      idempotency_token: true

    # Creates a filter resource using specified filter criteria. When the
    # filter action is set to `SUPPRESS` this action creates a suppression
    # rule.
    rest_operation create_filter, "CreateFilter", ::AWS::Inspector2::CreateFilterRequest, ::AWS::Inspector2::CreateFilterResponse, "POST", "/filters/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFILTER, throttling_error_codes: THROTTLING_ERRORS_CREATEFILTER}

    # Creates a finding report. By default only `ACTIVE` findings are
    # returned in the report. To see `SUPRESSED` or `CLOSED` findings you
    # must specify a value for the `findingStatus` filter criteria.
    rest_operation create_findings_report, "CreateFindingsReport", ::AWS::Inspector2::CreateFindingsReportRequest, ::AWS::Inspector2::CreateFindingsReportResponse, "POST", "/reporting/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFINDINGSREPORT, throttling_error_codes: THROTTLING_ERRORS_CREATEFINDINGSREPORT}

    # Creates a software bill of materials (SBOM) report.
    rest_operation create_sbom_export, "CreateSbomExport", ::AWS::Inspector2::CreateSbomExportRequest, ::AWS::Inspector2::CreateSbomExportResponse, "POST", "/sbomexport/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESBOMEXPORT, throttling_error_codes: THROTTLING_ERRORS_CREATESBOMEXPORT}

    # Deletes a CIS scan configuration.
    rest_operation delete_cis_scan_configuration, "DeleteCisScanConfiguration", ::AWS::Inspector2::DeleteCisScanConfigurationRequest, ::AWS::Inspector2::DeleteCisScanConfigurationResponse, "POST", "/cis/scan-configuration/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECISSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETECISSCANCONFIGURATION}

    # Deletes a code security integration.
    rest_operation delete_code_security_integration, "DeleteCodeSecurityIntegration", ::AWS::Inspector2::DeleteCodeSecurityIntegrationRequest, ::AWS::Inspector2::DeleteCodeSecurityIntegrationResponse, "POST", "/codesecurity/integration/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECODESECURITYINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_DELETECODESECURITYINTEGRATION}

    # Deletes a code security scan configuration.
    rest_operation delete_code_security_scan_configuration, "DeleteCodeSecurityScanConfiguration", ::AWS::Inspector2::DeleteCodeSecurityScanConfigurationRequest, ::AWS::Inspector2::DeleteCodeSecurityScanConfigurationResponse, "POST", "/codesecurity/scan-configuration/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECODESECURITYSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETECODESECURITYSCANCONFIGURATION}

    # Deletes a connector from your account.
    rest_operation delete_connector, "DeleteConnector", ::AWS::Inspector2::DeleteConnectorRequest, ::AWS::Inspector2::DeleteConnectorResponse, "POST", "/connector/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_DELETECONNECTOR}

    # Deletes a filter resource.
    rest_operation delete_filter, "DeleteFilter", ::AWS::Inspector2::DeleteFilterRequest, ::AWS::Inspector2::DeleteFilterResponse, "POST", "/filters/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFILTER, throttling_error_codes: THROTTLING_ERRORS_DELETEFILTER}

    # Describe Amazon Inspector configuration settings for an Amazon Web
    # Services organization.
    rest_operation describe_organization_configuration, "DescribeOrganizationConfiguration", ::AWS::Inspector2::DescribeOrganizationConfigurationRequest, ::AWS::Inspector2::DescribeOrganizationConfigurationResponse, "POST", "/organizationconfiguration/describe",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEORGANIZATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEORGANIZATIONCONFIGURATION}

    # Disables Amazon Inspector scans for one or more Amazon Web Services
    # accounts. Disabling all scan types in an account disables the Amazon
    # Inspector service.
    rest_operation disable, "Disable", ::AWS::Inspector2::DisableRequest, ::AWS::Inspector2::DisableResponse, "POST", "/disable",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLE, throttling_error_codes: THROTTLING_ERRORS_DISABLE}

    # Disables the Amazon Inspector delegated administrator for your
    # organization.
    rest_operation disable_delegated_admin_account, "DisableDelegatedAdminAccount", ::AWS::Inspector2::DisableDelegatedAdminAccountRequest, ::AWS::Inspector2::DisableDelegatedAdminAccountResponse, "POST", "/delegatedadminaccounts/disable",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEDELEGATEDADMINACCOUNT, throttling_error_codes: THROTTLING_ERRORS_DISABLEDELEGATEDADMINACCOUNT}

    # Disassociates a member account from an Amazon Inspector delegated
    # administrator.
    rest_operation disassociate_member, "DisassociateMember", ::AWS::Inspector2::DisassociateMemberRequest, ::AWS::Inspector2::DisassociateMemberResponse, "POST", "/members/disassociate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMEMBER, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMEMBER}

    # Enables Amazon Inspector scans for one or more Amazon Web Services
    # accounts.
    rest_operation enable, "Enable", ::AWS::Inspector2::EnableRequest, ::AWS::Inspector2::EnableResponse, "POST", "/enable",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLE, throttling_error_codes: THROTTLING_ERRORS_ENABLE},
      idempotency_token: true

    # Enables the Amazon Inspector delegated administrator for your
    # Organizations organization.
    rest_operation enable_delegated_admin_account, "EnableDelegatedAdminAccount", ::AWS::Inspector2::EnableDelegatedAdminAccountRequest, ::AWS::Inspector2::EnableDelegatedAdminAccountResponse, "POST", "/delegatedadminaccounts/enable",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLEDELEGATEDADMINACCOUNT, throttling_error_codes: THROTTLING_ERRORS_ENABLEDELEGATEDADMINACCOUNT},
      idempotency_token: true

    # Retrieves a CIS scan report.
    rest_operation get_cis_scan_report, "GetCisScanReport", ::AWS::Inspector2::GetCisScanReportRequest, ::AWS::Inspector2::GetCisScanReportResponse, "POST", "/cis/scan/report/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCISSCANREPORT, throttling_error_codes: THROTTLING_ERRORS_GETCISSCANREPORT}

    # Retrieves CIS scan result details.
    rest_operation get_cis_scan_result_details, "GetCisScanResultDetails", ::AWS::Inspector2::GetCisScanResultDetailsRequest, ::AWS::Inspector2::GetCisScanResultDetailsResponse, "POST", "/cis/scan-result/details/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCISSCANRESULTDETAILS, throttling_error_codes: THROTTLING_ERRORS_GETCISSCANRESULTDETAILS}

    # Returns a list of clusters and metadata associated with an image.
    rest_operation get_clusters_for_image, "GetClustersForImage", ::AWS::Inspector2::GetClustersForImageRequest, ::AWS::Inspector2::GetClustersForImageResponse, "POST", "/cluster/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLUSTERSFORIMAGE, throttling_error_codes: THROTTLING_ERRORS_GETCLUSTERSFORIMAGE}

    # Retrieves information about a code security integration.
    rest_operation get_code_security_integration, "GetCodeSecurityIntegration", ::AWS::Inspector2::GetCodeSecurityIntegrationRequest, ::AWS::Inspector2::GetCodeSecurityIntegrationResponse, "POST", "/codesecurity/integration/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCODESECURITYINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_GETCODESECURITYINTEGRATION}

    # Retrieves information about a specific code security scan.
    rest_operation get_code_security_scan, "GetCodeSecurityScan", ::AWS::Inspector2::GetCodeSecurityScanRequest, ::AWS::Inspector2::GetCodeSecurityScanResponse, "POST", "/codesecurity/scan/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCODESECURITYSCAN, throttling_error_codes: THROTTLING_ERRORS_GETCODESECURITYSCAN}

    # Retrieves information about a code security scan configuration.
    rest_operation get_code_security_scan_configuration, "GetCodeSecurityScanConfiguration", ::AWS::Inspector2::GetCodeSecurityScanConfigurationRequest, ::AWS::Inspector2::GetCodeSecurityScanConfigurationResponse, "POST", "/codesecurity/scan-configuration/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCODESECURITYSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETCODESECURITYSCANCONFIGURATION}

    # Retrieves setting configurations for Amazon Inspector scans. If you
    # specify an `accountId`, this operation returns the scan configuration
    # for that member account. You must be the delegated administrator for
    # the specified member account. If you do not specify an `accountId`,
    # this operation returns your own scan configuration.
    rest_operation get_configuration, "GetConfiguration", ::AWS::Inspector2::GetConfigurationRequest, ::AWS::Inspector2::GetConfigurationResponse, "POST", "/configuration/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETCONFIGURATION}

    # Retrieves information about the Amazon Inspector delegated
    # administrator for your organization.
    rest_operation get_delegated_admin_account, "GetDelegatedAdminAccount", ::AWS::Inspector2::GetDelegatedAdminAccountRequest, ::AWS::Inspector2::GetDelegatedAdminAccountResponse, "POST", "/delegatedadminaccounts/get",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDELEGATEDADMINACCOUNT, throttling_error_codes: THROTTLING_ERRORS_GETDELEGATEDADMINACCOUNT}

    # Retrieves the activation status of Amazon Inspector deep inspection
    # and custom paths associated with your account.
    rest_operation get_ec2_deep_inspection_configuration, "GetEc2DeepInspectionConfiguration", ::AWS::Inspector2::GetEc2DeepInspectionConfigurationRequest, ::AWS::Inspector2::GetEc2DeepInspectionConfigurationResponse, "POST", "/ec2deepinspectionconfiguration/get",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEC2DEEPINSPECTIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETEC2DEEPINSPECTIONCONFIGURATION}

    # Gets an encryption key.
    rest_operation get_encryption_key, "GetEncryptionKey", ::AWS::Inspector2::GetEncryptionKeyRequest, ::AWS::Inspector2::GetEncryptionKeyResponse, "GET", "/encryptionkey/get",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENCRYPTIONKEY, throttling_error_codes: THROTTLING_ERRORS_GETENCRYPTIONKEY}

    # Gets the status of a findings report.
    rest_operation get_findings_report_status, "GetFindingsReportStatus", ::AWS::Inspector2::GetFindingsReportStatusRequest, ::AWS::Inspector2::GetFindingsReportStatusResponse, "POST", "/reporting/status/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGSREPORTSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETFINDINGSREPORTSTATUS}

    # Gets member information for your organization.
    rest_operation get_member, "GetMember", ::AWS::Inspector2::GetMemberRequest, ::AWS::Inspector2::GetMemberResponse, "POST", "/members/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMEMBER, throttling_error_codes: THROTTLING_ERRORS_GETMEMBER}

    # Retrieves the status of a specific on-demand scan for a resource.
    rest_operation get_on_demand_scan_status, "GetOnDemandScanStatus", ::AWS::Inspector2::GetOnDemandScanStatusRequest, ::AWS::Inspector2::GetOnDemandScanStatusResponse, "POST", "/ondemand/scan/status",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETONDEMANDSCANSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETONDEMANDSCANSTATUS}

    # Gets details of a software bill of materials (SBOM) report.
    rest_operation get_sbom_export, "GetSbomExport", ::AWS::Inspector2::GetSbomExportRequest, ::AWS::Inspector2::GetSbomExportResponse, "POST", "/sbomexport/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSBOMEXPORT, throttling_error_codes: THROTTLING_ERRORS_GETSBOMEXPORT}

    # Lists the permissions an account has to configure Amazon Inspector. If
    # the account is a member account or standalone account with resources
    # managed by an Organizations policy, the operation returns fewer
    # permissions.
    rest_operation list_account_permissions, "ListAccountPermissions", ::AWS::Inspector2::ListAccountPermissionsRequest, ::AWS::Inspector2::ListAccountPermissionsResponse, "POST", "/accountpermissions/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCOUNTPERMISSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTACCOUNTPERMISSIONS}

    # Lists CIS scan configurations.
    rest_operation list_cis_scan_configurations, "ListCisScanConfigurations", ::AWS::Inspector2::ListCisScanConfigurationsRequest, ::AWS::Inspector2::ListCisScanConfigurationsResponse, "POST", "/cis/scan-configuration/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCISSCANCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCISSCANCONFIGURATIONS}

    # Lists scan results aggregated by checks.
    rest_operation list_cis_scan_results_aggregated_by_checks, "ListCisScanResultsAggregatedByChecks", ::AWS::Inspector2::ListCisScanResultsAggregatedByChecksRequest, ::AWS::Inspector2::ListCisScanResultsAggregatedByChecksResponse, "POST", "/cis/scan-result/check/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYCHECKS, throttling_error_codes: THROTTLING_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYCHECKS}

    # Lists scan results aggregated by a target resource.
    rest_operation list_cis_scan_results_aggregated_by_target_resource, "ListCisScanResultsAggregatedByTargetResource", ::AWS::Inspector2::ListCisScanResultsAggregatedByTargetResourceRequest, ::AWS::Inspector2::ListCisScanResultsAggregatedByTargetResourceResponse, "POST", "/cis/scan-result/resource/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYTARGETRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTCISSCANRESULTSAGGREGATEDBYTARGETRESOURCE}

    # Returns a CIS scan list.
    rest_operation list_cis_scans, "ListCisScans", ::AWS::Inspector2::ListCisScansRequest, ::AWS::Inspector2::ListCisScansResponse, "POST", "/cis/scan/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCISSCANS, throttling_error_codes: THROTTLING_ERRORS_LISTCISSCANS}

    # Lists all code security integrations in your account.
    rest_operation list_code_security_integrations, "ListCodeSecurityIntegrations", ::AWS::Inspector2::ListCodeSecurityIntegrationsRequest, ::AWS::Inspector2::ListCodeSecurityIntegrationsResponse, "POST", "/codesecurity/integration/list",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODESECURITYINTEGRATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCODESECURITYINTEGRATIONS}

    # Lists the associations between code repositories and Amazon Inspector
    # code security scan configurations.
    rest_operation list_code_security_scan_configuration_associations, "ListCodeSecurityScanConfigurationAssociations", ::AWS::Inspector2::ListCodeSecurityScanConfigurationAssociationsRequest, ::AWS::Inspector2::ListCodeSecurityScanConfigurationAssociationsResponse, "POST", "/codesecurity/scan-configuration/associations/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODESECURITYSCANCONFIGURATIONASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCODESECURITYSCANCONFIGURATIONASSOCIATIONS}

    # Lists all code security scan configurations in your account.
    rest_operation list_code_security_scan_configurations, "ListCodeSecurityScanConfigurations", ::AWS::Inspector2::ListCodeSecurityScanConfigurationsRequest, ::AWS::Inspector2::ListCodeSecurityScanConfigurationsResponse, "POST", "/codesecurity/scan-configuration/list",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODESECURITYSCANCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCODESECURITYSCANCONFIGURATIONS}

    # Lists connectors in your account. Results are paginated. Use the
    # `nextToken` parameter to retrieve the next page of results.
    rest_operation list_connectors, "ListConnectors", ::AWS::Inspector2::ListConnectorsRequest, ::AWS::Inspector2::ListConnectorsResponse, "POST", "/connector/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTCONNECTORS}

    # Lists scan configurations for Amazon Web Services Config connectors.
    # Results are paginated. Use the `nextToken` parameter to retrieve the
    # next page of results.
    rest_operation list_connector_scan_configurations, "ListConnectorScanConfigurations", ::AWS::Inspector2::ListConnectorScanConfigurationsRequest, ::AWS::Inspector2::ListConnectorScanConfigurationsResponse, "POST", "/connectorscanconfigurations/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTORSCANCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCONNECTORSCANCONFIGURATIONS}

    # Lists coverage details for your environment.
    rest_operation list_coverage, "ListCoverage", ::AWS::Inspector2::ListCoverageRequest, ::AWS::Inspector2::ListCoverageResponse, "POST", "/coverage/list",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOVERAGE, throttling_error_codes: THROTTLING_ERRORS_LISTCOVERAGE}

    # Lists Amazon Inspector coverage statistics for your environment.
    rest_operation list_coverage_statistics, "ListCoverageStatistics", ::AWS::Inspector2::ListCoverageStatisticsRequest, ::AWS::Inspector2::ListCoverageStatisticsResponse, "POST", "/coverage/statistics/list",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOVERAGESTATISTICS, throttling_error_codes: THROTTLING_ERRORS_LISTCOVERAGESTATISTICS}

    # Lists information about the Amazon Inspector delegated administrator
    # of your organization.
    rest_operation list_delegated_admin_accounts, "ListDelegatedAdminAccounts", ::AWS::Inspector2::ListDelegatedAdminAccountsRequest, ::AWS::Inspector2::ListDelegatedAdminAccountsResponse, "POST", "/delegatedadminaccounts/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDELEGATEDADMINACCOUNTS, throttling_error_codes: THROTTLING_ERRORS_LISTDELEGATEDADMINACCOUNTS}

    # Lists the filters associated with your account.
    rest_operation list_filters, "ListFilters", ::AWS::Inspector2::ListFiltersRequest, ::AWS::Inspector2::ListFiltersResponse, "POST", "/filters/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFILTERS, throttling_error_codes: THROTTLING_ERRORS_LISTFILTERS}

    # Lists aggregated finding data for your environment based on specific
    # criteria.
    rest_operation list_finding_aggregations, "ListFindingAggregations", ::AWS::Inspector2::ListFindingAggregationsRequest, ::AWS::Inspector2::ListFindingAggregationsResponse, "POST", "/findings/aggregation/list",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINDINGAGGREGATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTFINDINGAGGREGATIONS}

    # Lists findings for your environment.
    rest_operation list_findings, "ListFindings", ::AWS::Inspector2::ListFindingsRequest, ::AWS::Inspector2::ListFindingsResponse, "POST", "/findings/list",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINDINGS, throttling_error_codes: THROTTLING_ERRORS_LISTFINDINGS}

    # List members associated with the Amazon Inspector delegated
    # administrator for your organization.
    rest_operation list_members, "ListMembers", ::AWS::Inspector2::ListMembersRequest, ::AWS::Inspector2::ListMembersResponse, "POST", "/members/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMEMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTMEMBERS}

    # Lists the on-demand scans for a resource.
    rest_operation list_on_demand_scans, "ListOnDemandScans", ::AWS::Inspector2::ListOnDemandScansRequest, ::AWS::Inspector2::ListOnDemandScansResponse, "POST", "/ondemand/scans",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTONDEMANDSCANS, throttling_error_codes: THROTTLING_ERRORS_LISTONDEMANDSCANS}

    # Lists all tags attached to a given resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Inspector2::ListTagsForResourceRequest, ::AWS::Inspector2::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Lists the Amazon Inspector usage totals over the last 30 days.
    rest_operation list_usage_totals, "ListUsageTotals", ::AWS::Inspector2::ListUsageTotalsRequest, ::AWS::Inspector2::ListUsageTotalsResponse, "POST", "/usage/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTUSAGETOTALS, throttling_error_codes: THROTTLING_ERRORS_LISTUSAGETOTALS}

    # Resets an encryption key. After the key is reset your resources will
    # be encrypted by an Amazon Web Services owned key.
    rest_operation reset_encryption_key, "ResetEncryptionKey", ::AWS::Inspector2::ResetEncryptionKeyRequest, ::AWS::Inspector2::ResetEncryptionKeyResponse, "PUT", "/encryptionkey/reset",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETENCRYPTIONKEY, throttling_error_codes: THROTTLING_ERRORS_RESETENCRYPTIONKEY}

    # Lists Amazon Inspector coverage details for a specific vulnerability.
    rest_operation search_vulnerabilities, "SearchVulnerabilities", ::AWS::Inspector2::SearchVulnerabilitiesRequest, ::AWS::Inspector2::SearchVulnerabilitiesResponse, "POST", "/vulnerabilities/search",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHVULNERABILITIES, throttling_error_codes: THROTTLING_ERRORS_SEARCHVULNERABILITIES}

    # Sends a CIS session health. This API is used by the Amazon Inspector
    # SSM plugin to communicate with the Amazon Inspector service. The
    # Amazon Inspector SSM plugin calls this API to start a CIS scan session
    # for the scan ID supplied by the service.
    rest_operation send_cis_session_health, "SendCisSessionHealth", ::AWS::Inspector2::SendCisSessionHealthRequest, ::AWS::Inspector2::SendCisSessionHealthResponse, "PUT", "/cissession/health/send",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDCISSESSIONHEALTH, throttling_error_codes: THROTTLING_ERRORS_SENDCISSESSIONHEALTH}

    # Sends a CIS session telemetry. This API is used by the Amazon
    # Inspector SSM plugin to communicate with the Amazon Inspector service.
    # The Amazon Inspector SSM plugin calls this API to start a CIS scan
    # session for the scan ID supplied by the service.
    rest_operation send_cis_session_telemetry, "SendCisSessionTelemetry", ::AWS::Inspector2::SendCisSessionTelemetryRequest, ::AWS::Inspector2::SendCisSessionTelemetryResponse, "PUT", "/cissession/telemetry/send",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDCISSESSIONTELEMETRY, throttling_error_codes: THROTTLING_ERRORS_SENDCISSESSIONTELEMETRY}

    # Starts a CIS session. This API is used by the Amazon Inspector SSM
    # plugin to communicate with the Amazon Inspector service. The Amazon
    # Inspector SSM plugin calls this API to start a CIS scan session for
    # the scan ID supplied by the service.
    rest_operation start_cis_session, "StartCisSession", ::AWS::Inspector2::StartCisSessionRequest, ::AWS::Inspector2::StartCisSessionResponse, "PUT", "/cissession/start",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCISSESSION, throttling_error_codes: THROTTLING_ERRORS_STARTCISSESSION}

    # Initiates a code security scan on a specified repository.
    rest_operation start_code_security_scan, "StartCodeSecurityScan", ::AWS::Inspector2::StartCodeSecurityScanRequest, ::AWS::Inspector2::StartCodeSecurityScanResponse, "POST", "/codesecurity/scan/start",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCODESECURITYSCAN, throttling_error_codes: THROTTLING_ERRORS_STARTCODESECURITYSCAN},
      idempotency_token: true

    # Starts an on-demand scan of the specified resource, such as an Amazon
    # Machine Image (AMI).
    rest_operation start_on_demand_scan, "StartOnDemandScan", ::AWS::Inspector2::StartOnDemandScanRequest, ::AWS::Inspector2::StartOnDemandScanResponse, "POST", "/ondemand/scan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTONDEMANDSCAN, throttling_error_codes: THROTTLING_ERRORS_STARTONDEMANDSCAN},
      idempotency_token: true

    # Stops a CIS session. This API is used by the Amazon Inspector SSM
    # plugin to communicate with the Amazon Inspector service. The Amazon
    # Inspector SSM plugin calls this API to stop a CIS scan session for the
    # scan ID supplied by the service.
    rest_operation stop_cis_session, "StopCisSession", ::AWS::Inspector2::StopCisSessionRequest, ::AWS::Inspector2::StopCisSessionResponse, "PUT", "/cissession/stop",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPCISSESSION, throttling_error_codes: THROTTLING_ERRORS_STOPCISSESSION}

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Inspector2::TagResourceRequest, ::AWS::Inspector2::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Inspector2::UntagResourceRequest, ::AWS::Inspector2::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates a CIS scan configuration.
    rest_operation update_cis_scan_configuration, "UpdateCisScanConfiguration", ::AWS::Inspector2::UpdateCisScanConfigurationRequest, ::AWS::Inspector2::UpdateCisScanConfigurationResponse, "POST", "/cis/scan-configuration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECISSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATECISSCANCONFIGURATION}

    # Updates an existing code security integration.
    #
    # After calling the `CreateCodeSecurityIntegration` operation, you
    # complete authentication and authorization with your provider. Next you
    # call the `UpdateCodeSecurityIntegration` operation to provide the
    # `details` to complete the integration setup
    rest_operation update_code_security_integration, "UpdateCodeSecurityIntegration", ::AWS::Inspector2::UpdateCodeSecurityIntegrationRequest, ::AWS::Inspector2::UpdateCodeSecurityIntegrationResponse, "POST", "/codesecurity/integration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECODESECURITYINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_UPDATECODESECURITYINTEGRATION}

    # Updates an existing code security scan configuration.
    rest_operation update_code_security_scan_configuration, "UpdateCodeSecurityScanConfiguration", ::AWS::Inspector2::UpdateCodeSecurityScanConfigurationRequest, ::AWS::Inspector2::UpdateCodeSecurityScanConfigurationResponse, "POST", "/codesecurity/scan-configuration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECODESECURITYSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATECODESECURITYSCANCONFIGURATION}

    # Updates the scan configuration for your Amazon Inspector account. If
    # you don't specify an `accountId`, this operation updates the delegated
    # administrator's configuration and propagates it to member accounts
    # that have not been individually configured. If you specify an
    # `accountId`, this operation updates that member account's
    # configuration. Only the delegated administrator can specify an
    # `accountId`; member accounts cannot call this operation.
    rest_operation update_configuration, "UpdateConfiguration", ::AWS::Inspector2::UpdateConfigurationRequest, ::AWS::Inspector2::UpdateConfigurationResponse, "POST", "/configuration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATECONFIGURATION}

    # Updates the description or provider-specific configuration details of
    # an existing connector.
    rest_operation update_connector, "UpdateConnector", ::AWS::Inspector2::UpdateConnectorRequest, ::AWS::Inspector2::UpdateConnectorResponse, "POST", "/connector/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_UPDATECONNECTOR}

    # Updates scan configuration settings for resources associated with an
    # Amazon Web Services Config connector.
    rest_operation update_connector_scan_configuration, "UpdateConnectorScanConfiguration", ::AWS::Inspector2::UpdateConnectorScanConfigurationRequest, ::AWS::Inspector2::UpdateConnectorScanConfigurationResponse, "POST", "/connectorscanconfiguration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONNECTORSCANCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATECONNECTORSCANCONFIGURATION}

    # Activates, deactivates Amazon Inspector deep inspection, or updates
    # custom paths for your account.
    rest_operation update_ec2_deep_inspection_configuration, "UpdateEc2DeepInspectionConfiguration", ::AWS::Inspector2::UpdateEc2DeepInspectionConfigurationRequest, ::AWS::Inspector2::UpdateEc2DeepInspectionConfigurationResponse, "POST", "/ec2deepinspectionconfiguration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEC2DEEPINSPECTIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEEC2DEEPINSPECTIONCONFIGURATION}

    # Updates an encryption key. A `ResourceNotFoundException` means that an
    # Amazon Web Services owned key is being used for encryption.
    rest_operation update_encryption_key, "UpdateEncryptionKey", ::AWS::Inspector2::UpdateEncryptionKeyRequest, ::AWS::Inspector2::UpdateEncryptionKeyResponse, "PUT", "/encryptionkey/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENCRYPTIONKEY, throttling_error_codes: THROTTLING_ERRORS_UPDATEENCRYPTIONKEY}

    # Specifies the action that is to be applied to the findings that match
    # the filter.
    rest_operation update_filter, "UpdateFilter", ::AWS::Inspector2::UpdateFilterRequest, ::AWS::Inspector2::UpdateFilterResponse, "POST", "/filters/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFILTER, throttling_error_codes: THROTTLING_ERRORS_UPDATEFILTER}

    # Updates the configurations for your Amazon Inspector organization.
    rest_operation update_organization_configuration, "UpdateOrganizationConfiguration", ::AWS::Inspector2::UpdateOrganizationConfigurationRequest, ::AWS::Inspector2::UpdateOrganizationConfigurationResponse, "POST", "/organizationconfiguration/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEORGANIZATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEORGANIZATIONCONFIGURATION}

    # Updates the Amazon Inspector deep inspection custom paths for your
    # organization. You must be an Amazon Inspector delegated administrator
    # to use this API.
    rest_operation update_org_ec2_deep_inspection_configuration, "UpdateOrgEc2DeepInspectionConfiguration", ::AWS::Inspector2::UpdateOrgEc2DeepInspectionConfigurationRequest, ::AWS::Inspector2::UpdateOrgEc2DeepInspectionConfigurationResponse, "POST", "/ec2deepinspectionconfiguration/org/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEORGEC2DEEPINSPECTIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEORGEC2DEEPINSPECTIONCONFIGURATION}

    def get_cis_scan_result_details_pages(input : GetCisScanResultDetailsRequest) : ::Iterator(GetCisScanResultDetailsResponse)
      Paginators::GetCisScanResultDetails.new(self, input)
    end

    define_kwargs_overload(:get_cis_scan_result_details_pages, GetCisScanResultDetailsRequest, ::Iterator(GetCisScanResultDetailsResponse))

    def get_cis_scan_result_details_each_item(input : GetCisScanResultDetailsRequest) : ::Iterator(CisScanResultDetails)
      get_cis_scan_result_details_pages(input).flat_map do |page|
        page.scan_result_details || ::Array(CisScanResultDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_cis_scan_result_details_each_item, GetCisScanResultDetailsRequest, ::Iterator(CisScanResultDetails))

    def get_clusters_for_image_pages(input : GetClustersForImageRequest) : ::Iterator(GetClustersForImageResponse)
      Paginators::GetClustersForImage.new(self, input)
    end

    define_kwargs_overload(:get_clusters_for_image_pages, GetClustersForImageRequest, ::Iterator(GetClustersForImageResponse))

    def get_clusters_for_image_each_item(input : GetClustersForImageRequest) : ::Iterator(ClusterInformation)
      get_clusters_for_image_pages(input).flat_map do |page|
        page.cluster || ::Array(ClusterInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_clusters_for_image_each_item, GetClustersForImageRequest, ::Iterator(ClusterInformation))

    def list_account_permissions_pages(input : ListAccountPermissionsRequest) : ::Iterator(ListAccountPermissionsResponse)
      Paginators::ListAccountPermissions.new(self, input)
    end

    define_kwargs_overload(:list_account_permissions_pages, ListAccountPermissionsRequest, ::Iterator(ListAccountPermissionsResponse))

    def list_account_permissions_each_item(input : ListAccountPermissionsRequest) : ::Iterator(Permission)
      list_account_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(Permission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_permissions_each_item, ListAccountPermissionsRequest, ::Iterator(Permission))

    def list_cis_scan_configurations_pages(input : ListCisScanConfigurationsRequest) : ::Iterator(ListCisScanConfigurationsResponse)
      Paginators::ListCisScanConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_cis_scan_configurations_pages, ListCisScanConfigurationsRequest, ::Iterator(ListCisScanConfigurationsResponse))

    def list_cis_scan_configurations_each_item(input : ListCisScanConfigurationsRequest) : ::Iterator(CisScanConfiguration)
      list_cis_scan_configurations_pages(input).flat_map do |page|
        page.scan_configurations || ::Array(CisScanConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cis_scan_configurations_each_item, ListCisScanConfigurationsRequest, ::Iterator(CisScanConfiguration))

    def list_cis_scan_results_aggregated_by_checks_pages(input : ListCisScanResultsAggregatedByChecksRequest) : ::Iterator(ListCisScanResultsAggregatedByChecksResponse)
      Paginators::ListCisScanResultsAggregatedByChecks.new(self, input)
    end

    define_kwargs_overload(:list_cis_scan_results_aggregated_by_checks_pages, ListCisScanResultsAggregatedByChecksRequest, ::Iterator(ListCisScanResultsAggregatedByChecksResponse))

    def list_cis_scan_results_aggregated_by_checks_each_item(input : ListCisScanResultsAggregatedByChecksRequest) : ::Iterator(CisCheckAggregation)
      list_cis_scan_results_aggregated_by_checks_pages(input).flat_map do |page|
        page.check_aggregations || ::Array(CisCheckAggregation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cis_scan_results_aggregated_by_checks_each_item, ListCisScanResultsAggregatedByChecksRequest, ::Iterator(CisCheckAggregation))

    def list_cis_scan_results_aggregated_by_target_resource_pages(input : ListCisScanResultsAggregatedByTargetResourceRequest) : ::Iterator(ListCisScanResultsAggregatedByTargetResourceResponse)
      Paginators::ListCisScanResultsAggregatedByTargetResource.new(self, input)
    end

    define_kwargs_overload(:list_cis_scan_results_aggregated_by_target_resource_pages, ListCisScanResultsAggregatedByTargetResourceRequest, ::Iterator(ListCisScanResultsAggregatedByTargetResourceResponse))

    def list_cis_scan_results_aggregated_by_target_resource_each_item(input : ListCisScanResultsAggregatedByTargetResourceRequest) : ::Iterator(CisTargetResourceAggregation)
      list_cis_scan_results_aggregated_by_target_resource_pages(input).flat_map do |page|
        page.target_resource_aggregations || ::Array(CisTargetResourceAggregation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cis_scan_results_aggregated_by_target_resource_each_item, ListCisScanResultsAggregatedByTargetResourceRequest, ::Iterator(CisTargetResourceAggregation))

    def list_cis_scans_pages(input : ListCisScansRequest) : ::Iterator(ListCisScansResponse)
      Paginators::ListCisScans.new(self, input)
    end

    define_kwargs_overload(:list_cis_scans_pages, ListCisScansRequest, ::Iterator(ListCisScansResponse))

    def list_cis_scans_each_item(input : ListCisScansRequest) : ::Iterator(CisScan)
      list_cis_scans_pages(input).flat_map do |page|
        page.scans || ::Array(CisScan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cis_scans_each_item, ListCisScansRequest, ::Iterator(CisScan))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(Connector)
      list_connectors_pages(input).flat_map do |page|
        page.items || ::Array(Connector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(Connector))

    def list_connector_scan_configurations_pages(input : ListConnectorScanConfigurationsRequest) : ::Iterator(ListConnectorScanConfigurationsResponse)
      Paginators::ListConnectorScanConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_connector_scan_configurations_pages, ListConnectorScanConfigurationsRequest, ::Iterator(ListConnectorScanConfigurationsResponse))

    def list_connector_scan_configurations_each_item(input : ListConnectorScanConfigurationsRequest) : ::Iterator(ConnectorScanConfigurationItem)
      list_connector_scan_configurations_pages(input).flat_map do |page|
        page.scan_configurations || ::Array(ConnectorScanConfigurationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connector_scan_configurations_each_item, ListConnectorScanConfigurationsRequest, ::Iterator(ConnectorScanConfigurationItem))

    def list_coverage_pages(input : ListCoverageRequest) : ::Iterator(ListCoverageResponse)
      Paginators::ListCoverage.new(self, input)
    end

    define_kwargs_overload(:list_coverage_pages, ListCoverageRequest, ::Iterator(ListCoverageResponse))

    def list_coverage_each_item(input : ListCoverageRequest) : ::Iterator(CoveredResource)
      list_coverage_pages(input).flat_map do |page|
        page.covered_resources || ::Array(CoveredResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_coverage_each_item, ListCoverageRequest, ::Iterator(CoveredResource))

    def list_coverage_statistics_pages(input : ListCoverageStatisticsRequest) : ::Iterator(ListCoverageStatisticsResponse)
      Paginators::ListCoverageStatistics.new(self, input)
    end

    define_kwargs_overload(:list_coverage_statistics_pages, ListCoverageStatisticsRequest, ::Iterator(ListCoverageStatisticsResponse))

    def list_coverage_statistics_each_item(input : ListCoverageStatisticsRequest) : ::Iterator(Counts)
      list_coverage_statistics_pages(input).flat_map do |page|
        page.counts_by_group || ::Array(Counts?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_coverage_statistics_each_item, ListCoverageStatisticsRequest, ::Iterator(Counts))

    def list_delegated_admin_accounts_pages(input : ListDelegatedAdminAccountsRequest) : ::Iterator(ListDelegatedAdminAccountsResponse)
      Paginators::ListDelegatedAdminAccounts.new(self, input)
    end

    define_kwargs_overload(:list_delegated_admin_accounts_pages, ListDelegatedAdminAccountsRequest, ::Iterator(ListDelegatedAdminAccountsResponse))

    def list_delegated_admin_accounts_each_item(input : ListDelegatedAdminAccountsRequest) : ::Iterator(DelegatedAdminAccount)
      list_delegated_admin_accounts_pages(input).flat_map do |page|
        page.delegated_admin_accounts || ::Array(DelegatedAdminAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_delegated_admin_accounts_each_item, ListDelegatedAdminAccountsRequest, ::Iterator(DelegatedAdminAccount))

    def list_filters_pages(input : ListFiltersRequest) : ::Iterator(ListFiltersResponse)
      Paginators::ListFilters.new(self, input)
    end

    define_kwargs_overload(:list_filters_pages, ListFiltersRequest, ::Iterator(ListFiltersResponse))

    def list_filters_each_item(input : ListFiltersRequest) : ::Iterator(Filter)
      list_filters_pages(input).flat_map do |page|
        page.filters || ::Array(Filter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_filters_each_item, ListFiltersRequest, ::Iterator(Filter))

    def list_finding_aggregations_pages(input : ListFindingAggregationsRequest) : ::Iterator(ListFindingAggregationsResponse)
      Paginators::ListFindingAggregations.new(self, input)
    end

    define_kwargs_overload(:list_finding_aggregations_pages, ListFindingAggregationsRequest, ::Iterator(ListFindingAggregationsResponse))

    def list_finding_aggregations_each_item(input : ListFindingAggregationsRequest) : ::Iterator(AggregationResponse::Type)
      list_finding_aggregations_pages(input).flat_map do |page|
        page.responses || ::Array(AggregationResponse::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_finding_aggregations_each_item, ListFindingAggregationsRequest, ::Iterator(AggregationResponse::Type))

    def list_findings_pages(input : ListFindingsRequest) : ::Iterator(ListFindingsResponse)
      Paginators::ListFindings.new(self, input)
    end

    define_kwargs_overload(:list_findings_pages, ListFindingsRequest, ::Iterator(ListFindingsResponse))

    def list_findings_each_item(input : ListFindingsRequest) : ::Iterator(Finding)
      list_findings_pages(input).flat_map do |page|
        page.findings || ::Array(Finding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_each_item, ListFindingsRequest, ::Iterator(Finding))

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(Member)
      list_members_pages(input).flat_map do |page|
        page.members || ::Array(Member?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(Member))

    def list_on_demand_scans_pages(input : ListOnDemandScansRequest) : ::Iterator(ListOnDemandScansResponse)
      Paginators::ListOnDemandScans.new(self, input)
    end

    define_kwargs_overload(:list_on_demand_scans_pages, ListOnDemandScansRequest, ::Iterator(ListOnDemandScansResponse))

    def list_on_demand_scans_each_item(input : ListOnDemandScansRequest) : ::Iterator(OnDemandScan)
      list_on_demand_scans_pages(input).flat_map do |page|
        page.items || ::Array(OnDemandScan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_on_demand_scans_each_item, ListOnDemandScansRequest, ::Iterator(OnDemandScan))

    def list_usage_totals_pages(input : ListUsageTotalsRequest) : ::Iterator(ListUsageTotalsResponse)
      Paginators::ListUsageTotals.new(self, input)
    end

    define_kwargs_overload(:list_usage_totals_pages, ListUsageTotalsRequest, ::Iterator(ListUsageTotalsResponse))

    def list_usage_totals_each_item(input : ListUsageTotalsRequest) : ::Iterator(UsageTotal)
      list_usage_totals_pages(input).flat_map do |page|
        page.totals || ::Array(UsageTotal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_usage_totals_each_item, ListUsageTotalsRequest, ::Iterator(UsageTotal))

    def search_vulnerabilities_pages(input : SearchVulnerabilitiesRequest) : ::Iterator(SearchVulnerabilitiesResponse)
      Paginators::SearchVulnerabilities.new(self, input)
    end

    define_kwargs_overload(:search_vulnerabilities_pages, SearchVulnerabilitiesRequest, ::Iterator(SearchVulnerabilitiesResponse))

    def search_vulnerabilities_each_item(input : SearchVulnerabilitiesRequest) : ::Iterator(Vulnerability)
      search_vulnerabilities_pages(input).flat_map do |page|
        page.vulnerabilities || ::Array(Vulnerability?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_vulnerabilities_each_item, SearchVulnerabilitiesRequest, ::Iterator(Vulnerability))

    # Wait until a connector reaches the ENABLED state, whether after
    # CreateConnector or UpdateConnector. Caller MUST filter ListConnectors
    # by the specific connector ARN so the matchers apply only to the target
    # connector. Success when all returned items have enablementStatus ==
    # ENABLED. Failure when any item is in FAILED_TO_ENABLE or
    # FAILED_TO_UPDATE.
    def wait_until_connector_enabled(input : ListConnectorsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ListConnectorsResponse
      AWS::Waiters.poll(
        waiter_name: "ConnectorEnabled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ListConnectorsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = list_connectors(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.enablement_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "ENABLED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.enablement_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED_TO_ENABLE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.enablement_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED_TO_UPDATE" }))))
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
      end.as(ListConnectorsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_connector_enabled, ListConnectorsRequest, ListConnectorsResponse)

    # Wait until a connector is no longer returned by ListConnectors. Caller
    # MUST filter ListConnectors by the specific connector ARN; success is
    # reached when the filtered result returns zero items. Failure when the
    # deletion terminally fails (FAILED_TO_DELETE).
    def wait_until_connector_deleted(input : ListConnectorsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ListConnectorsResponse
      AWS::Waiters.poll(
        waiter_name: "ConnectorDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ListConnectorsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = list_connectors(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.items)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.enablement_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED_TO_DELETE" }))))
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
      end.as(ListConnectorsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_connector_deleted, ListConnectorsRequest, ListConnectorsResponse)

    # Wait until a connector reaches the CONNECTED health status, typically
    # after CreateConnector or UpdateConnector + ConnectorEnabled. Caller
    # MUST filter ListConnectors by the specific connector ARN so the
    # matchers apply only to the target connector. Success when all returned
    # items have health.connectorStatus == CONNECTED. Failure when any item
    # is in health.connectorStatus == FAILED_TO_CONNECT or enablementStatus
    # == FAILED_TO_ENABLE.
    def wait_until_connector_connected(input : ListConnectorsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ListConnectorsResponse
      AWS::Waiters.poll(
        waiter_name: "ConnectorConnected",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ListConnectorsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = list_connectors(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.health) }).try(&.map { |__el| __el.try(&.connector_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "CONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.health) }).try(&.map { |__el| __el.try(&.connector_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED_TO_CONNECT" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.items).try(&.map { |__el| __el.try(&.enablement_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED_TO_ENABLE" }))))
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
      end.as(ListConnectorsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_connector_connected, ListConnectorsRequest, ListConnectorsResponse)
    OPERATIONS = {
      {name: :associate_member, input: AssociateMemberRequest, output: AssociateMemberResponse, kind: :request},
      {name: :batch_associate_code_security_scan_configuration, input: BatchAssociateCodeSecurityScanConfigurationRequest, output: BatchAssociateCodeSecurityScanConfigurationResponse, kind: :request},
      {name: :batch_disassociate_code_security_scan_configuration, input: BatchDisassociateCodeSecurityScanConfigurationRequest, output: BatchDisassociateCodeSecurityScanConfigurationResponse, kind: :request},
      {name: :batch_get_account_status, input: BatchGetAccountStatusRequest, output: BatchGetAccountStatusResponse, kind: :request},
      {name: :batch_get_code_snippet, input: BatchGetCodeSnippetRequest, output: BatchGetCodeSnippetResponse, kind: :request},
      {name: :batch_get_finding_details, input: BatchGetFindingDetailsRequest, output: BatchGetFindingDetailsResponse, kind: :request},
      {name: :batch_get_free_trial_info, input: BatchGetFreeTrialInfoRequest, output: BatchGetFreeTrialInfoResponse, kind: :request},
      {name: :batch_get_member_ec2_deep_inspection_status, input: BatchGetMemberEc2DeepInspectionStatusRequest, output: BatchGetMemberEc2DeepInspectionStatusResponse, kind: :request},
      {name: :batch_update_member_ec2_deep_inspection_status, input: BatchUpdateMemberEc2DeepInspectionStatusRequest, output: BatchUpdateMemberEc2DeepInspectionStatusResponse, kind: :request},
      {name: :cancel_findings_report, input: CancelFindingsReportRequest, output: CancelFindingsReportResponse, kind: :request},
      {name: :cancel_sbom_export, input: CancelSbomExportRequest, output: CancelSbomExportResponse, kind: :request},
      {name: :create_cis_scan_configuration, input: CreateCisScanConfigurationRequest, output: CreateCisScanConfigurationResponse, kind: :request},
      {name: :create_code_security_integration, input: CreateCodeSecurityIntegrationRequest, output: CreateCodeSecurityIntegrationResponse, kind: :request},
      {name: :create_code_security_scan_configuration, input: CreateCodeSecurityScanConfigurationRequest, output: CreateCodeSecurityScanConfigurationResponse, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :create_filter, input: CreateFilterRequest, output: CreateFilterResponse, kind: :request},
      {name: :create_findings_report, input: CreateFindingsReportRequest, output: CreateFindingsReportResponse, kind: :request},
      {name: :create_sbom_export, input: CreateSbomExportRequest, output: CreateSbomExportResponse, kind: :request},
      {name: :delete_cis_scan_configuration, input: DeleteCisScanConfigurationRequest, output: DeleteCisScanConfigurationResponse, kind: :request},
      {name: :delete_code_security_integration, input: DeleteCodeSecurityIntegrationRequest, output: DeleteCodeSecurityIntegrationResponse, kind: :request},
      {name: :delete_code_security_scan_configuration, input: DeleteCodeSecurityScanConfigurationRequest, output: DeleteCodeSecurityScanConfigurationResponse, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: DeleteConnectorResponse, kind: :request},
      {name: :delete_filter, input: DeleteFilterRequest, output: DeleteFilterResponse, kind: :request},
      {name: :describe_organization_configuration, input: DescribeOrganizationConfigurationRequest, output: DescribeOrganizationConfigurationResponse, kind: :request},
      {name: :disable, input: DisableRequest, output: DisableResponse, kind: :request},
      {name: :disable_delegated_admin_account, input: DisableDelegatedAdminAccountRequest, output: DisableDelegatedAdminAccountResponse, kind: :request},
      {name: :disassociate_member, input: DisassociateMemberRequest, output: DisassociateMemberResponse, kind: :request},
      {name: :enable, input: EnableRequest, output: EnableResponse, kind: :request},
      {name: :enable_delegated_admin_account, input: EnableDelegatedAdminAccountRequest, output: EnableDelegatedAdminAccountResponse, kind: :request},
      {name: :get_cis_scan_report, input: GetCisScanReportRequest, output: GetCisScanReportResponse, kind: :request},
      {name: :get_cis_scan_result_details, input: GetCisScanResultDetailsRequest, output: GetCisScanResultDetailsResponse, kind: :request},
      {name: :get_clusters_for_image, input: GetClustersForImageRequest, output: GetClustersForImageResponse, kind: :request},
      {name: :get_code_security_integration, input: GetCodeSecurityIntegrationRequest, output: GetCodeSecurityIntegrationResponse, kind: :request},
      {name: :get_code_security_scan, input: GetCodeSecurityScanRequest, output: GetCodeSecurityScanResponse, kind: :request},
      {name: :get_code_security_scan_configuration, input: GetCodeSecurityScanConfigurationRequest, output: GetCodeSecurityScanConfigurationResponse, kind: :request},
      {name: :get_configuration, input: GetConfigurationRequest, output: GetConfigurationResponse, kind: :request},
      {name: :get_delegated_admin_account, input: GetDelegatedAdminAccountRequest, output: GetDelegatedAdminAccountResponse, kind: :request},
      {name: :get_ec2_deep_inspection_configuration, input: GetEc2DeepInspectionConfigurationRequest, output: GetEc2DeepInspectionConfigurationResponse, kind: :request},
      {name: :get_encryption_key, input: GetEncryptionKeyRequest, output: GetEncryptionKeyResponse, kind: :request},
      {name: :get_findings_report_status, input: GetFindingsReportStatusRequest, output: GetFindingsReportStatusResponse, kind: :request},
      {name: :get_member, input: GetMemberRequest, output: GetMemberResponse, kind: :request},
      {name: :get_on_demand_scan_status, input: GetOnDemandScanStatusRequest, output: GetOnDemandScanStatusResponse, kind: :request},
      {name: :get_sbom_export, input: GetSbomExportRequest, output: GetSbomExportResponse, kind: :request},
      {name: :list_account_permissions, input: ListAccountPermissionsRequest, output: ListAccountPermissionsResponse, kind: :request},
      {name: :list_cis_scan_configurations, input: ListCisScanConfigurationsRequest, output: ListCisScanConfigurationsResponse, kind: :request},
      {name: :list_cis_scan_results_aggregated_by_checks, input: ListCisScanResultsAggregatedByChecksRequest, output: ListCisScanResultsAggregatedByChecksResponse, kind: :request},
      {name: :list_cis_scan_results_aggregated_by_target_resource, input: ListCisScanResultsAggregatedByTargetResourceRequest, output: ListCisScanResultsAggregatedByTargetResourceResponse, kind: :request},
      {name: :list_cis_scans, input: ListCisScansRequest, output: ListCisScansResponse, kind: :request},
      {name: :list_code_security_integrations, input: ListCodeSecurityIntegrationsRequest, output: ListCodeSecurityIntegrationsResponse, kind: :request},
      {name: :list_code_security_scan_configuration_associations, input: ListCodeSecurityScanConfigurationAssociationsRequest, output: ListCodeSecurityScanConfigurationAssociationsResponse, kind: :request},
      {name: :list_code_security_scan_configurations, input: ListCodeSecurityScanConfigurationsRequest, output: ListCodeSecurityScanConfigurationsResponse, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :list_connector_scan_configurations, input: ListConnectorScanConfigurationsRequest, output: ListConnectorScanConfigurationsResponse, kind: :request},
      {name: :list_coverage, input: ListCoverageRequest, output: ListCoverageResponse, kind: :request},
      {name: :list_coverage_statistics, input: ListCoverageStatisticsRequest, output: ListCoverageStatisticsResponse, kind: :request},
      {name: :list_delegated_admin_accounts, input: ListDelegatedAdminAccountsRequest, output: ListDelegatedAdminAccountsResponse, kind: :request},
      {name: :list_filters, input: ListFiltersRequest, output: ListFiltersResponse, kind: :request},
      {name: :list_finding_aggregations, input: ListFindingAggregationsRequest, output: ListFindingAggregationsResponse, kind: :request},
      {name: :list_findings, input: ListFindingsRequest, output: ListFindingsResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_on_demand_scans, input: ListOnDemandScansRequest, output: ListOnDemandScansResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_usage_totals, input: ListUsageTotalsRequest, output: ListUsageTotalsResponse, kind: :request},
      {name: :reset_encryption_key, input: ResetEncryptionKeyRequest, output: ResetEncryptionKeyResponse, kind: :request},
      {name: :search_vulnerabilities, input: SearchVulnerabilitiesRequest, output: SearchVulnerabilitiesResponse, kind: :request},
      {name: :send_cis_session_health, input: SendCisSessionHealthRequest, output: SendCisSessionHealthResponse, kind: :request},
      {name: :send_cis_session_telemetry, input: SendCisSessionTelemetryRequest, output: SendCisSessionTelemetryResponse, kind: :request},
      {name: :start_cis_session, input: StartCisSessionRequest, output: StartCisSessionResponse, kind: :request},
      {name: :start_code_security_scan, input: StartCodeSecurityScanRequest, output: StartCodeSecurityScanResponse, kind: :request},
      {name: :start_on_demand_scan, input: StartOnDemandScanRequest, output: StartOnDemandScanResponse, kind: :request},
      {name: :stop_cis_session, input: StopCisSessionRequest, output: StopCisSessionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_cis_scan_configuration, input: UpdateCisScanConfigurationRequest, output: UpdateCisScanConfigurationResponse, kind: :request},
      {name: :update_code_security_integration, input: UpdateCodeSecurityIntegrationRequest, output: UpdateCodeSecurityIntegrationResponse, kind: :request},
      {name: :update_code_security_scan_configuration, input: UpdateCodeSecurityScanConfigurationRequest, output: UpdateCodeSecurityScanConfigurationResponse, kind: :request},
      {name: :update_configuration, input: UpdateConfigurationRequest, output: UpdateConfigurationResponse, kind: :request},
      {name: :update_connector, input: UpdateConnectorRequest, output: UpdateConnectorResponse, kind: :request},
      {name: :update_connector_scan_configuration, input: UpdateConnectorScanConfigurationRequest, output: UpdateConnectorScanConfigurationResponse, kind: :request},
      {name: :update_ec2_deep_inspection_configuration, input: UpdateEc2DeepInspectionConfigurationRequest, output: UpdateEc2DeepInspectionConfigurationResponse, kind: :request},
      {name: :update_encryption_key, input: UpdateEncryptionKeyRequest, output: UpdateEncryptionKeyResponse, kind: :request},
      {name: :update_filter, input: UpdateFilterRequest, output: UpdateFilterResponse, kind: :request},
      {name: :update_organization_configuration, input: UpdateOrganizationConfigurationRequest, output: UpdateOrganizationConfigurationResponse, kind: :request},
      {name: :update_org_ec2_deep_inspection_configuration, input: UpdateOrgEc2DeepInspectionConfigurationRequest, output: UpdateOrgEc2DeepInspectionConfigurationResponse, kind: :request},
    }
  end
end
