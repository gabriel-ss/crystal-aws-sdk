require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Continuum
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("continuum", config, sdk_id: "Continuum")
    end

    private RETRYABLE_ERRORS_BATCHDELETEPENTESTS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDELETEPENTESTS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPENTESTFINDINGS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPENTESTFINDINGS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPENTESTJOBS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPENTESTJOBS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPENTESTJOBTASKS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPENTESTJOBTASKS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPENTESTS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPENTESTS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPENTESTTHREATMODELRUNS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPENTESTTHREATMODELRUNS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETPENTESTTHREATS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETPENTESTTHREATS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETTARGETDOMAINS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETTARGETDOMAINS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPACKAGEDECISION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPACKAGEDECISION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPENTEST                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPENTEST                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUPPLYCHAINPOLICY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUPPLYCHAINPOLICY             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUPPLYCHAINPOLICYEXCEPTION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUPPLYCHAINPOLICYEXCEPTION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETARGETDOMAIN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETARGETDOMAIN                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUPPLYCHAINPOLICY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESUPPLYCHAINPOLICY             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUPPLYCHAINPOLICYEXCEPTION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESUPPLYCHAINPOLICYEXCEPTION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETARGETDOMAIN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETARGETDOMAIN                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPACKAGEDECISION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPACKAGEDECISION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUPPLYCHAINMANAGEDPOLICY          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUPPLYCHAINMANAGEDPOLICY         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUPPLYCHAINPOLICY                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUPPLYCHAINPOLICY                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUPPLYCHAINPOLICYEXCEPTION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUPPLYCHAINPOLICYEXCEPTION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETVULNERABILITY                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETVULNERABILITY                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDECISIONEVIDENCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDECISIONEVIDENCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPACKAGEDECISIONS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPACKAGEDECISIONS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTACTORMESSAGES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTACTORMESSAGES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTDISCOVEREDENDPOINTS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTDISCOVEREDENDPOINTS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTFINDINGS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTFINDINGS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTINTEGRATEDRESOURCES       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTINTEGRATEDRESOURCES      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTJOBS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTJOBS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTJOBTASKS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTJOBTASKS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTTHREATMODELRUNS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTTHREATMODELRUNS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENTESTTHREATS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPENTESTTHREATS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUPPLYCHAINPOLICIES              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUPPLYCHAINPOLICIES             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUPPLYCHAINPOLICYEXCEPTIONS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUPPLYCHAINPOLICYEXCEPTIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTARGETDOMAINS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTARGETDOMAINS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTINTEGRATIONAUTHORIZATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTINTEGRATIONAUTHORIZATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTPENTESTCODEREMEDIATION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTPENTESTCODEREMEDIATION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTPENTESTJOB                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTPENTESTJOB                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTPENTESTTHREATMODELRUN           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTPENTESTTHREATMODELRUN          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPPENTESTJOB                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPPENTESTJOB                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPPENTESTTHREATMODELRUN            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPPENTESTTHREATMODELRUN           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPENTEST                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPENTEST                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPENTESTFINDING                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPENTESTFINDING                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPENTESTINTEGRATEDRESOURCES     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPENTESTINTEGRATEDRESOURCES    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUPPLYCHAINPOLICY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESUPPLYCHAINPOLICY             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUPPLYCHAINPOLICYEXCEPTION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESUPPLYCHAINPOLICYEXCEPTION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETARGETDOMAIN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETARGETDOMAIN                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_VERIFYTARGETDOMAIN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_VERIFYTARGETDOMAIN                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECOLLECTOR                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECOLLECTOR                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCOLLECTOR                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCOLLECTOR                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECOLLECTOR                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECOLLECTOR                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECOLLECTOR                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECOLLECTOR                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOLLECTORS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOLLECTORS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCOLLECTORDATAACCESSAUTHORIZATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCOLLECTORDATAACCESSAUTHORIZATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSOCIATEDENVIRONMENTS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTASSOCIATEDENVIRONMENTS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATECOLLECTOR                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATECOLLECTOR                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATECOLLECTOR                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATECOLLECTOR               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSOCIATEDCOLLECTORS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTASSOCIATEDCOLLECTORS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECODEFINDING                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECODEFINDING                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODEFINDING                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODEFINDING                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODEFINDINGS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODEFINDINGS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODEISSUE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODEISSUE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODEISSUES                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODEISSUES                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODEISSUEARTIFACT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODEISSUEARTIFACT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODEISSUEARTIFACTS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODEISSUEARTIFACTS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECODESCAN                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECODESCAN                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCODESCAN                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCODESCAN                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCODESCANS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCODESCANS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINTEGRATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINTEGRATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINTEGRATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINTEGRATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEINTEGRATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEINTEGRATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINTEGRATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINTEGRATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINTEGRATIONS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINTEGRATIONS                    = ::Set(::String){"ThrottlingException"}
    # Deletes multiple penetration tests in a single request.
    rest_operation batch_delete_pentests, "BatchDeletePentests", ::AWS::Continuum::BatchDeletePentestsRequest, ::AWS::Continuum::BatchDeletePentestsResponse, "POST", "/pentests:batch-delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETEPENTESTS, throttling_error_codes: THROTTLING_ERRORS_BATCHDELETEPENTESTS}

    # Retrieves multiple security testing findings in a single request.
    rest_operation batch_get_pentest_findings, "BatchGetPentestFindings", ::AWS::Continuum::BatchGetPentestFindingsRequest, ::AWS::Continuum::BatchGetPentestFindingsResponse, "POST", "/pentest-findings:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPENTESTFINDINGS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPENTESTFINDINGS}

    # Retrieves multiple security testing jobs in a single request.
    rest_operation batch_get_pentest_jobs, "BatchGetPentestJobs", ::AWS::Continuum::BatchGetPentestJobsRequest, ::AWS::Continuum::BatchGetPentestJobsResponse, "POST", "/pentest-jobs:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPENTESTJOBS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPENTESTJOBS}

    # Retrieves multiple security testing tasks for a pentest job in a
    # single request.
    rest_operation batch_get_pentest_job_tasks, "BatchGetPentestJobTasks", ::AWS::Continuum::BatchGetPentestJobTasksRequest, ::AWS::Continuum::BatchGetPentestJobTasksResponse, "POST", "/pentest-job-tasks:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPENTESTJOBTASKS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPENTESTJOBTASKS}

    # Retrieves multiple penetration tests in a single request.
    rest_operation batch_get_pentests, "BatchGetPentests", ::AWS::Continuum::BatchGetPentestsRequest, ::AWS::Continuum::BatchGetPentestsResponse, "POST", "/pentests:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPENTESTS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPENTESTS}

    # Retrieves details for one or more pentest threat model runs.
    rest_operation batch_get_pentest_threat_model_runs, "BatchGetPentestThreatModelRuns", ::AWS::Continuum::BatchGetPentestThreatModelRunsRequest, ::AWS::Continuum::BatchGetPentestThreatModelRunsResponse, "POST", "/pentest-threat-model-runs:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPENTESTTHREATMODELRUNS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPENTESTTHREATMODELRUNS}

    # Retrieves details for one or more threats.
    rest_operation batch_get_pentest_threats, "BatchGetPentestThreats", ::AWS::Continuum::BatchGetPentestThreatsRequest, ::AWS::Continuum::BatchGetPentestThreatsResponse, "POST", "/pentest-threats:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETPENTESTTHREATS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETPENTESTTHREATS}

    # Retrieves multiple target domains in a single request.
    rest_operation batch_get_target_domains, "BatchGetTargetDomains", ::AWS::Continuum::BatchGetTargetDomainsRequest, ::AWS::Continuum::BatchGetTargetDomainsResponse, "POST", "/target-domains:batch-get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETTARGETDOMAINS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETTARGETDOMAINS}

    # Evaluates one package against the service-managed malicious-package
    # baseline and the calling account's policies, and records an immutable
    # decision. Call it before installing a package to learn whether to
    # allow or deny it.
    rest_operation create_package_decision, "CreatePackageDecision", ::AWS::Continuum::CreatePackageDecisionRequest, ::AWS::Continuum::CreatePackageDecisionResponse, "POST", "/supplychain/package-decisions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPACKAGEDECISION, throttling_error_codes: THROTTLING_ERRORS_CREATEPACKAGEDECISION},
      host_prefix: "data-",
      idempotency_token: true

    # Creates a new penetration test configuration.
    rest_operation create_pentest, "CreatePentest", ::AWS::Continuum::CreatePentestRequest, ::AWS::Continuum::CreatePentestResponse, "POST", "/pentests",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPENTEST, throttling_error_codes: THROTTLING_ERRORS_CREATEPENTEST}

    # Creates a Supply Chain policy in the calling account and Region. A
    # policy holds up to five deny rules, which CreatePackageDecision
    # evaluates for every package.
    rest_operation create_supply_chain_policy, "CreateSupplyChainPolicy", ::AWS::Continuum::CreateSupplyChainPolicyRequest, ::AWS::Continuum::CreateSupplyChainPolicyResponse, "POST", "/supplychain/policies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUPPLYCHAINPOLICY, throttling_error_codes: THROTTLING_ERRORS_CREATESUPPLYCHAINPOLICY},
      idempotency_token: true

    # Creates a policy exception that suppresses specific rules of one
    # policy, customer-managed or service-managed, for packages that match a
    # package identity, until the exception expires. An exception never
    # produces an allow decision on its own.
    rest_operation create_supply_chain_policy_exception, "CreateSupplyChainPolicyException", ::AWS::Continuum::CreateSupplyChainPolicyExceptionRequest, ::AWS::Continuum::CreateSupplyChainPolicyExceptionResponse, "POST", "/supplychain/policy-exceptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUPPLYCHAINPOLICYEXCEPTION, throttling_error_codes: THROTTLING_ERRORS_CREATESUPPLYCHAINPOLICYEXCEPTION},
      idempotency_token: true

    # Creates a target domain.
    rest_operation create_target_domain, "CreateTargetDomain", ::AWS::Continuum::CreateTargetDomainRequest, ::AWS::Continuum::CreateTargetDomainResponse, "POST", "/target-domains",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETARGETDOMAIN, throttling_error_codes: THROTTLING_ERRORS_CREATETARGETDOMAIN}

    # Deletes a policy and every policy exception that references it.
    rest_operation delete_supply_chain_policy, "DeleteSupplyChainPolicy", ::AWS::Continuum::DeleteSupplyChainPolicyRequest, nil, "DELETE", "/supplychain/policies/{id}", return_type: Nil, path_shape: "DeleteSupplyChainPolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUPPLYCHAINPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETESUPPLYCHAINPOLICY}

    # Deletes a policy exception. Subsequent decisions no longer consider
    # this exception.
    rest_operation delete_supply_chain_policy_exception, "DeleteSupplyChainPolicyException", ::AWS::Continuum::DeleteSupplyChainPolicyExceptionRequest, nil, "DELETE", "/supplychain/policy-exceptions/{id}", return_type: Nil, path_shape: "DeleteSupplyChainPolicyExceptionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUPPLYCHAINPOLICYEXCEPTION, throttling_error_codes: THROTTLING_ERRORS_DELETESUPPLYCHAINPOLICYEXCEPTION}

    # Deletes a target domain record.
    rest_operation delete_target_domain, "DeleteTargetDomain", ::AWS::Continuum::DeleteTargetDomainRequest, ::AWS::Continuum::DeleteTargetDomainResponse, "DELETE", "/target-domains/{targetDomainId}", path_shape: "DeleteTargetDomainInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETARGETDOMAIN, throttling_error_codes: THROTTLING_ERRORS_DELETETARGETDOMAIN}

    # Returns one package decision owned by the calling account. Never
    # re-evaluates. Use ListDecisionEvidence to read the evidence recorded
    # for the decision.
    rest_operation get_package_decision, "GetPackageDecision", ::AWS::Continuum::GetPackageDecisionRequest, ::AWS::Continuum::GetPackageDecisionResponse, "GET", "/supplychain/package-decisions/{decisionId}", path_shape: "GetPackageDecisionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPACKAGEDECISION, throttling_error_codes: THROTTLING_ERRORS_GETPACKAGEDECISION},
      host_prefix: "data-"

    # Retrieves the resource policy attached to a Continuum resource.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::Continuum::GetResourcePolicyRequest, ::AWS::Continuum::GetResourcePolicyResponse, "GET", "/resourcepolicy",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY}

    # Returns one read-only policy created and managed by an AWS service,
    # such as the malicious-package baseline. You can read a service-managed
    # policy and create policy exceptions for it, but you can't change or
    # delete it.
    rest_operation get_supply_chain_managed_policy, "GetSupplyChainManagedPolicy", ::AWS::Continuum::GetSupplyChainManagedPolicyRequest, ::AWS::Continuum::GetSupplyChainManagedPolicyResponse, "GET", "/supplychain/managed-policies/{id}", path_shape: "GetSupplyChainManagedPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUPPLYCHAINMANAGEDPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETSUPPLYCHAINMANAGEDPOLICY}

    # Returns one policy owned by the calling account. The path identifier
    # is the opaque ID returned by CreateSupplyChainPolicy.
    rest_operation get_supply_chain_policy, "GetSupplyChainPolicy", ::AWS::Continuum::GetSupplyChainPolicyRequest, ::AWS::Continuum::GetSupplyChainPolicyResponse, "GET", "/supplychain/policies/{id}", path_shape: "GetSupplyChainPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUPPLYCHAINPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETSUPPLYCHAINPOLICY}

    # Returns one policy exception owned by the calling account, with its
    # status computed from expiresAt. The path identifier is the opaque ID
    # returned by CreateSupplyChainPolicyException.
    rest_operation get_supply_chain_policy_exception, "GetSupplyChainPolicyException", ::AWS::Continuum::GetSupplyChainPolicyExceptionRequest, ::AWS::Continuum::GetSupplyChainPolicyExceptionResponse, "GET", "/supplychain/policy-exceptions/{id}", path_shape: "GetSupplyChainPolicyExceptionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUPPLYCHAINPOLICYEXCEPTION, throttling_error_codes: THROTTLING_ERRORS_GETSUPPLYCHAINPOLICYEXCEPTION}

    # Returns metadata for one vulnerability ID, such as an ID from
    # MandatoryBaselineEvidence.vulnerabilityIds.
    rest_operation get_vulnerability, "GetVulnerability", ::AWS::Continuum::GetVulnerabilityRequest, ::AWS::Continuum::GetVulnerabilityResponse, "GET", "/supplychain/vulnerabilities/{vulnerabilityId}", path_shape: "GetVulnerabilityRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVULNERABILITY, throttling_error_codes: THROTTLING_ERRORS_GETVULNERABILITY},
      host_prefix: "data-"

    # Returns the immutable evidence recorded for one decision: which
    # baseline, rules, and policy exceptions applied to the package. Never
    # re-evaluates.
    rest_operation list_decision_evidence, "ListDecisionEvidence", ::AWS::Continuum::ListDecisionEvidenceRequest, ::AWS::Continuum::ListDecisionEvidenceResponse, "GET", "/supplychain/package-decisions/{decisionId}/evidence", path_shape: "ListDecisionEvidenceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDECISIONEVIDENCE, throttling_error_codes: THROTTLING_ERRORS_LISTDECISIONEVIDENCE},
      host_prefix: "data-"

    # Lists the package decisions made for the calling account, newest first
    # by completedAt. Decisions are retained for 45 days.
    rest_operation list_package_decisions, "ListPackageDecisions", ::AWS::Continuum::ListPackageDecisionsRequest, ::AWS::Continuum::ListPackageDecisionsResponse, "GET", "/supplychain/package-decisions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPACKAGEDECISIONS, throttling_error_codes: THROTTLING_ERRORS_LISTPACKAGEDECISIONS},
      host_prefix: "data-"

    # Lists the MFA messages received for an actor at its server-generated
    # address.
    rest_operation list_pentest_actor_messages, "ListPentestActorMessages", ::AWS::Continuum::ListPentestActorMessagesRequest, ::AWS::Continuum::ListPentestActorMessagesResponse, "GET", "/pentests/{pentestId}/actor-messages", path_shape: "ListPentestActorMessagesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTACTORMESSAGES, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTACTORMESSAGES}

    # Lists discovered endpoints associated with a pentest job with optional
    # URI prefix filtering.
    rest_operation list_pentest_discovered_endpoints, "ListPentestDiscoveredEndpoints", ::AWS::Continuum::ListPentestDiscoveredEndpointsRequest, ::AWS::Continuum::ListPentestDiscoveredEndpointsResponse, "GET", "/pentest-discovered-endpoints",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTDISCOVEREDENDPOINTS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTDISCOVEREDENDPOINTS}

    # Lists findings with filtering and pagination support. When filters are
    # applied, the actual number of results returned may be less than the
    # specified limit.
    rest_operation list_pentest_findings, "ListPentestFindings", ::AWS::Continuum::ListPentestFindingsRequest, ::AWS::Continuum::ListPentestFindingsResponse, "GET", "/pentest-findings",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTFINDINGS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTFINDINGS}

    # Lists the integrated resources for an Environment.
    rest_operation list_pentest_integrated_resources, "ListPentestIntegratedResources", ::AWS::Continuum::ListPentestIntegratedResourcesRequest, ::AWS::Continuum::ListPentestIntegratedResourcesResponse, "GET", "/pentest-integrated-resources",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTINTEGRATEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTINTEGRATEDRESOURCES}

    # Lists penetration test jobs associated with a penetration test.
    rest_operation list_pentest_jobs, "ListPentestJobs", ::AWS::Continuum::ListPentestJobsRequest, ::AWS::Continuum::ListPentestJobsResponse, "GET", "/pentest-jobs",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTJOBS}

    # Lists tasks associated with a specific pentest job.
    rest_operation list_pentest_job_tasks, "ListPentestJobTasks", ::AWS::Continuum::ListPentestJobTasksRequest, ::AWS::Continuum::ListPentestJobTasksResponse, "GET", "/pentest-jobs/{pentestJobId}/tasks", path_shape: "ListPentestJobTasksInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTJOBTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTJOBTASKS}

    # Lists penetration tests in an Environment.
    rest_operation list_pentests, "ListPentests", ::AWS::Continuum::ListPentestsRequest, ::AWS::Continuum::ListPentestsResponse, "GET", "/pentests",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTS}

    # Lists pentest threat model runs for a pentest.
    rest_operation list_pentest_threat_model_runs, "ListPentestThreatModelRuns", ::AWS::Continuum::ListPentestThreatModelRunsRequest, ::AWS::Continuum::ListPentestThreatModelRunsResponse, "GET", "/pentest-threat-model-runs",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTTHREATMODELRUNS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTTHREATMODELRUNS}

    # Lists the threats from a pentest threat model run.
    rest_operation list_pentest_threats, "ListPentestThreats", ::AWS::Continuum::ListPentestThreatsRequest, ::AWS::Continuum::ListPentestThreatsResponse, "GET", "/pentest-threats",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPENTESTTHREATS, throttling_error_codes: THROTTLING_ERRORS_LISTPENTESTTHREATS}

    # Lists customer-managed and service-managed policies visible to the
    # calling account in the current Region.
    rest_operation list_supply_chain_policies, "ListSupplyChainPolicies", ::AWS::Continuum::ListSupplyChainPoliciesRequest, ::AWS::Continuum::ListSupplyChainPoliciesResponse, "GET", "/supplychain/policies",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUPPLYCHAINPOLICIES, throttling_error_codes: THROTTLING_ERRORS_LISTSUPPLYCHAINPOLICIES}

    # Lists policy exceptions owned by the calling account in the current
    # Region.
    rest_operation list_supply_chain_policy_exceptions, "ListSupplyChainPolicyExceptions", ::AWS::Continuum::ListSupplyChainPolicyExceptionsRequest, ::AWS::Continuum::ListSupplyChainPolicyExceptionsResponse, "GET", "/supplychain/policy-exceptions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUPPLYCHAINPOLICYEXCEPTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSUPPLYCHAINPOLICYEXCEPTIONS}

    # Returns the tags on a Continuum resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Continuum::ListTagsForResourceRequest, ::AWS::Continuum::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Lists target domains.
    rest_operation list_target_domains, "ListTargetDomains", ::AWS::Continuum::ListTargetDomainsRequest, ::AWS::Continuum::ListTargetDomainsResponse, "GET", "/target-domains",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTARGETDOMAINS, throttling_error_codes: THROTTLING_ERRORS_LISTTARGETDOMAINS}

    # Creates or replaces the resource policy attached to a Continuum
    # resource.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::Continuum::PutResourcePolicyRequest, ::AWS::Continuum::PutResourcePolicyResponse, "PUT", "/resourcepolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY}

    # Starts an OAuth authorization for a new integration and returns the
    # values the caller sends to the provider's authorization endpoint. The
    # authorization belongs to the calling AWS account, can be redeemed once
    # by CreateIntegration from that same account, and expires after ten
    # minutes.
    rest_operation start_integration_authorization, "StartIntegrationAuthorization", ::AWS::Continuum::StartIntegrationAuthorizationRequest, ::AWS::Continuum::StartIntegrationAuthorizationResponse, "POST", "/integration-authorizations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTINTEGRATIONAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_STARTINTEGRATIONAUTHORIZATION}

    # Start code remediation for the findings.
    rest_operation start_pentest_code_remediation, "StartPentestCodeRemediation", ::AWS::Continuum::StartPentestCodeRemediationRequest, ::AWS::Continuum::StartPentestCodeRemediationResponse, "POST", "/pentest-code-remediations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTPENTESTCODEREMEDIATION, throttling_error_codes: THROTTLING_ERRORS_STARTPENTESTCODEREMEDIATION}

    # Initiates the execution of a penetration test.
    rest_operation start_pentest_job, "StartPentestJob", ::AWS::Continuum::StartPentestJobRequest, ::AWS::Continuum::StartPentestJobResponse, "POST", "/pentests/{pentestId}/jobs", path_shape: "StartPentestJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTPENTESTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTPENTESTJOB}

    # Starts a threat model run for a pentest.
    rest_operation start_pentest_threat_model_run, "StartPentestThreatModelRun", ::AWS::Continuum::StartPentestThreatModelRunRequest, ::AWS::Continuum::StartPentestThreatModelRunResponse, "POST", "/pentests/{pentestId}/threat-model-runs", path_shape: "StartPentestThreatModelRunInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTPENTESTTHREATMODELRUN, throttling_error_codes: THROTTLING_ERRORS_STARTPENTESTTHREATMODELRUN}

    # Stops the execution of a running penetration test.
    rest_operation stop_pentest_job, "StopPentestJob", ::AWS::Continuum::StopPentestJobRequest, ::AWS::Continuum::StopPentestJobResponse, "POST", "/pentest-jobs/{pentestJobId}/stop", path_shape: "StopPentestJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPPENTESTJOB, throttling_error_codes: THROTTLING_ERRORS_STOPPENTESTJOB}

    # Stops a running pentest threat model run.
    rest_operation stop_pentest_threat_model_run, "StopPentestThreatModelRun", ::AWS::Continuum::StopPentestThreatModelRunRequest, ::AWS::Continuum::StopPentestThreatModelRunResponse, "POST", "/pentest-threat-model-runs/{pentestThreatModelRunId}/stop", path_shape: "StopPentestThreatModelRunInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPPENTESTTHREATMODELRUN, throttling_error_codes: THROTTLING_ERRORS_STOPPENTESTTHREATMODELRUN}

    # Adds tags to a Continuum resource, or changes the values of tags that
    # it already has. Tags that the request doesn't name stay as they are.
    rest_operation tag_resource, "TagResource", ::AWS::Continuum::TagResourceRequest, ::AWS::Continuum::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a Continuum resource. A key that the resource
    # doesn't have is ignored.
    rest_operation untag_resource, "UntagResource", ::AWS::Continuum::UntagResourceRequest, ::AWS::Continuum::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates an existing penetration test with new configuration or
    # settings.
    rest_operation update_pentest, "UpdatePentest", ::AWS::Continuum::UpdatePentestRequest, ::AWS::Continuum::UpdatePentestResponse, "PATCH", "/pentests/{pentestId}", path_shape: "UpdatePentestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPENTEST, throttling_error_codes: THROTTLING_ERRORS_UPDATEPENTEST}

    # Updates an existing security finding with new details or status.
    rest_operation update_pentest_finding, "UpdatePentestFinding", ::AWS::Continuum::UpdatePentestFindingRequest, ::AWS::Continuum::UpdatePentestFindingResponse, "PATCH", "/pentest-findings/{findingId}", path_shape: "UpdatePentestFindingInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPENTESTFINDING, throttling_error_codes: THROTTLING_ERRORS_UPDATEPENTESTFINDING}

    # Updates the integrated resources for an Environment.
    rest_operation update_pentest_integrated_resources, "UpdatePentestIntegratedResources", ::AWS::Continuum::UpdatePentestIntegratedResourcesRequest, ::AWS::Continuum::UpdatePentestIntegratedResourcesResponse, "PATCH", "/pentest-integrated-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPENTESTINTEGRATEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_UPDATEPENTESTINTEGRATEDRESOURCES}

    # Updates an existing policy. You can change the description, add rules,
    # and change rules that have no active policy exception. The name can't
    # be changed, existing rules can't be removed, and rules with an active
    # policy exception can't be changed until the exception expires or is
    # deleted. The policy's ID, ARN, and tags don't change.
    rest_operation update_supply_chain_policy, "UpdateSupplyChainPolicy", ::AWS::Continuum::UpdateSupplyChainPolicyRequest, ::AWS::Continuum::UpdateSupplyChainPolicyResponse, "PATCH", "/supplychain/policies/{id}", path_shape: "UpdateSupplyChainPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESUPPLYCHAINPOLICY, throttling_error_codes: THROTTLING_ERRORS_UPDATESUPPLYCHAINPOLICY}

    # Replaces the mutable fields of an active policy exception: the rules
    # it suppresses, the package it applies to, the justification, and the
    # expiry time. The name and the referenced policy can't be changed, and
    # an expired exception can't be updated. The exception's ID, ARN, and
    # tags don't change.
    rest_operation update_supply_chain_policy_exception, "UpdateSupplyChainPolicyException", ::AWS::Continuum::UpdateSupplyChainPolicyExceptionRequest, ::AWS::Continuum::UpdateSupplyChainPolicyExceptionResponse, "PATCH", "/supplychain/policy-exceptions/{id}", path_shape: "UpdateSupplyChainPolicyExceptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESUPPLYCHAINPOLICYEXCEPTION, throttling_error_codes: THROTTLING_ERRORS_UPDATESUPPLYCHAINPOLICYEXCEPTION}

    # Updates a target domain record.
    rest_operation update_target_domain, "UpdateTargetDomain", ::AWS::Continuum::UpdateTargetDomainRequest, ::AWS::Continuum::UpdateTargetDomainResponse, "PATCH", "/target-domains/{targetDomainId}", path_shape: "UpdateTargetDomainInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETARGETDOMAIN, throttling_error_codes: THROTTLING_ERRORS_UPDATETARGETDOMAIN}

    # Verify ownership for a registered target domain.
    rest_operation verify_target_domain, "VerifyTargetDomain", ::AWS::Continuum::VerifyTargetDomainRequest, ::AWS::Continuum::VerifyTargetDomainResponse, "POST", "/target-domains/verify",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VERIFYTARGETDOMAIN, throttling_error_codes: THROTTLING_ERRORS_VERIFYTARGETDOMAIN}

    # Creates the Collector for the caller's account. Provisions an AWS
    # Config service-linked recorder using the caller's federated access
    # session and begins recording infrastructure changes.
    rest_operation create_collector, "CreateCollector", ::AWS::Continuum::CreateCollectorRequest, ::AWS::Continuum::CreateCollectorResponse, "POST", "/collectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECOLLECTOR, throttling_error_codes: THROTTLING_ERRORS_CREATECOLLECTOR},
      idempotency_token: true

    # Retrieves the current state of the Collector for the caller's account.
    rest_operation get_collector, "GetCollector", ::AWS::Continuum::GetCollectorRequest, ::AWS::Continuum::GetCollectorResponse, "GET", "/collectors/{collectorId}", path_shape: "GetCollectorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCOLLECTOR, throttling_error_codes: THROTTLING_ERRORS_GETCOLLECTOR}

    # Updates the customer-controlled mutable properties of a Collector.
    # Only the name and Kubernetes cluster IAM role can be changed.
    rest_operation update_collector, "UpdateCollector", ::AWS::Continuum::UpdateCollectorRequest, ::AWS::Continuum::UpdateCollectorResponse, "PATCH", "/collectors/{collectorId}", path_shape: "UpdateCollectorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECOLLECTOR, throttling_error_codes: THROTTLING_ERRORS_UPDATECOLLECTOR}

    # Deletes the Collector for the caller's account. The Collector first
    # enters PENDING_DELETION, then the service removes its schedule, AWS
    # Config service-linked recorder, versioned S3 bucket, KMS key, and
    # persisted record.
    rest_operation delete_collector, "DeleteCollector", ::AWS::Continuum::DeleteCollectorRequest, nil, "DELETE", "/collectors/{collectorId}", return_type: Nil, path_shape: "DeleteCollectorInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECOLLECTOR, throttling_error_codes: THROTTLING_ERRORS_DELETECOLLECTOR}

    # Lists the Collectors owned by the authenticated caller's account,
    # including a Collector whose deletion is in progress. A Collector that
    # is still being created is omitted. The account-scoped Collector quota
    # currently permits at most one result, so no result ordering applies.
    rest_operation list_collectors, "ListCollectors", ::AWS::Continuum::ListCollectorsRequest, ::AWS::Continuum::ListCollectorsResponse, "GET", "/collectors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOLLECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTCOLLECTORS}

    # Authorizes an Environment's access to a Collector's data. Continuum
    # calls this operation with the Environment's Collector data-access role
    # before it reads the Collector's inventory, so grant
    # continuum:GetCollectorDataAccessAuthorization to that role and, for a
    # Collector in another account, in the Collector's resource policy. The
    # operation evaluates the action against the exact Collector ARN and the
    # Collector's current resource policy using IAM and the caller's
    # authenticated request context, with environmentArn as the
    # continuum:EnvironmentArn condition key. A successful request returns
    # HTTP 200 with no response members. If access is not granted, the
    # operation returns AccessDeniedException without disclosing Collector
    # existence, ownership, or the policy layer that denied access. The
    # service does not reinterpret the policy using only an account ID.
    rest_operation get_collector_data_access_authorization, "GetCollectorDataAccessAuthorization", ::AWS::Continuum::GetCollectorDataAccessAuthorizationRequest, ::AWS::Continuum::GetCollectorDataAccessAuthorizationResponse, "GET", "/collectors/{collectorId}/data-access-authorization", path_shape: "GetCollectorDataAccessAuthorizationInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCOLLECTORDATAACCESSAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_GETCOLLECTORDATAACCESSAUTHORIZATION}

    # Lists the Environments currently associated with one Collector in
    # lexicographically ascending environmentArn order. The ARN identifies
    # each Environment across accounts within the Collector's Region.
    rest_operation list_associated_environments, "ListAssociatedEnvironments", ::AWS::Continuum::ListAssociatedEnvironmentsRequest, ::AWS::Continuum::ListAssociatedEnvironmentsResponse, "GET", "/collectors/{collectorId}/environments", path_shape: "ListAssociatedEnvironmentsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSOCIATEDENVIRONMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTASSOCIATEDENVIRONMENTS}

    # Creates an environment and starts its validation and any requested
    # provisioning. Storage provisioning and dependency checks may continue
    # after the initial 201 response; use GetEnvironment to observe
    # completion.
    rest_operation create_environment, "CreateEnvironment", ::AWS::Continuum::CreateEnvironmentRequest, ::AWS::Continuum::CreateEnvironmentResponse, "POST", "/environments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENT}

    # Retrieves the current state and configuration of an environment.
    rest_operation get_environment, "GetEnvironment", ::AWS::Continuum::GetEnvironmentRequest, ::AWS::Continuum::GetEnvironmentResponse, "GET", "/environments/{environmentId}", path_shape: "GetEnvironmentInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENT}

    # Updates the customer-controlled mutable properties of an environment.
    # Only the name, the environment's S3 integration source and repository
    # selections, its scan frequency, its network policy, and its patch
    # creation policy can be changed.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::Continuum::UpdateEnvironmentRequest, ::AWS::Continuum::UpdateEnvironmentResponse, "PATCH", "/environments/{environmentId}", path_shape: "UpdateEnvironmentInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENT}

    # Deletes an environment and its associated resources.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::Continuum::DeleteEnvironmentRequest, nil, "DELETE", "/environments/{environmentId}", return_type: Nil, path_shape: "DeleteEnvironmentInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENT}

    # Lists all environments in your account in descending environmentId
    # order.
    rest_operation list_environments, "ListEnvironments", ::AWS::Continuum::ListEnvironmentsRequest, ::AWS::Continuum::ListEnvironmentsResponse, "GET", "/environments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTS}

    # Associates one Collector with this Environment and configures the
    # customer role Continuum uses to authorize access to associated
    # Collector data. The caller must have permission on the Environment and
    # permission to pass the role. Continuum assumes the supplied role and
    # calls GetCollectorDataAccessAuthorization on the requested Collector;
    # only a successful authorization response permits the association. The
    # caller does not need Collector data-access permission. The Environment
    # retains its other Collector associations. Calling again with an
    # existing association is safe and does not create a duplicate.
    rest_operation associate_collector, "AssociateCollector", ::AWS::Continuum::AssociateCollectorRequest, ::AWS::Continuum::AssociateCollectorResponse, "POST", "/environments/{environmentId}/collectors", path_shape: "AssociateCollectorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATECOLLECTOR, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATECOLLECTOR},
      idempotency_token: true

    # Removes one Collector association from this Environment, preserving
    # its other associations. The stored Collector data-access role is
    # cleared when no Collector associations remain. The Environment owner
    # must have permission to disassociate. A current Collector access grant
    # is not required, and the Collector does not need to remain active or
    # present, so stale or revoked associations can be cleaned up.
    rest_operation disassociate_collector, "DisassociateCollector", ::AWS::Continuum::DisassociateCollectorRequest, nil, "POST", "/environments/{environmentId}/collectors/disassociate", return_type: Nil, path_shape: "DisassociateCollectorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATECOLLECTOR, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATECOLLECTOR}

    # Lists the Collectors currently associated with one Environment in
    # ascending collectorId order. Each entry carries the Collector ARN, so
    # a listed association can be passed straight to DisassociateCollector,
    # including when the Collector belongs to another account. An
    # association recorded before Continuum persisted the ARN is omitted
    # from the response, because without the ARN it cannot be acted on.
    rest_operation list_associated_collectors, "ListAssociatedCollectors", ::AWS::Continuum::ListAssociatedCollectorsRequest, ::AWS::Continuum::ListAssociatedCollectorsResponse, "GET", "/environments/{environmentId}/collectors", path_shape: "ListAssociatedCollectorsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSOCIATEDCOLLECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTASSOCIATEDCOLLECTORS}

    # Ingests a customer-supplied security finding into an environment.
    # Continuum validates the document synchronously against the required
    # overlay fields for the declared format; invalid documents are rejected
    # with a ValidationException. The maximum accepted document size is 256
    # KB. The environment must have a source configured, and the finding
    # must identify a code location so Continuum can tie it to a repository
    # in the environment's build. Continuum assigns a findingId and stores
    # the verbatim document. When no successful build yet contains the
    # finding's repository, the finding stays SUBMITTED until the next
    # successful build; if that build does not contain it either, the
    # finding is DISCARDED with discardReason SOURCE_REPO_NOT_FOUND.
    rest_operation create_code_finding, "CreateCodeFinding", ::AWS::Continuum::CreateCodeFindingRequest, ::AWS::Continuum::CreateCodeFindingResponse, "POST", "/environments/{environmentId}/code-findings", path_shape: "CreateCodeFindingInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECODEFINDING, throttling_error_codes: THROTTLING_ERRORS_CREATECODEFINDING},
      idempotency_token: true

    # Retrieves the current state and details of a finding.
    rest_operation get_code_finding, "GetCodeFinding", ::AWS::Continuum::GetCodeFindingRequest, ::AWS::Continuum::GetCodeFindingResponse, "GET", "/environments/{environmentId}/code-findings/{findingId}", path_shape: "GetCodeFindingInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCODEFINDING, throttling_error_codes: THROTTLING_ERRORS_GETCODEFINDING}

    # Lists the findings in an environment in descending findingId order.
    rest_operation list_code_findings, "ListCodeFindings", ::AWS::Continuum::ListCodeFindingsRequest, ::AWS::Continuum::ListCodeFindingsResponse, "GET", "/environments/{environmentId}/code-findings", path_shape: "ListCodeFindingsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODEFINDINGS, throttling_error_codes: THROTTLING_ERRORS_LISTCODEFINDINGS}

    # Retrieves the current state and details of an issue.
    rest_operation get_code_issue, "GetCodeIssue", ::AWS::Continuum::GetCodeIssueRequest, ::AWS::Continuum::GetCodeIssueResponse, "GET", "/environments/{environmentId}/code-issues/{issueId}", path_shape: "GetCodeIssueInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCODEISSUE, throttling_error_codes: THROTTLING_ERRORS_GETCODEISSUE}

    # Lists the issues in an environment in descending issueId order.
    rest_operation list_code_issues, "ListCodeIssues", ::AWS::Continuum::ListCodeIssuesRequest, ::AWS::Continuum::ListCodeIssuesResponse, "GET", "/environments/{environmentId}/code-issues", path_shape: "ListCodeIssuesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODEISSUES, throttling_error_codes: THROTTLING_ERRORS_LISTCODEISSUES}

    # Retrieves one immutable artifact attached to an issue, including its
    # content.
    rest_operation get_code_issue_artifact, "GetCodeIssueArtifact", ::AWS::Continuum::GetCodeIssueArtifactRequest, ::AWS::Continuum::GetCodeIssueArtifactResponse, "GET", "/environments/{environmentId}/code-issues/{issueId}/artifacts/{artifactId}", path_shape: "GetCodeIssueArtifactInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCODEISSUEARTIFACT, throttling_error_codes: THROTTLING_ERRORS_GETCODEISSUEARTIFACT}

    # Lists the artifacts attached to an issue in descending artifactId
    # order. Content is returned by GetCodeIssueArtifact.
    rest_operation list_code_issue_artifacts, "ListCodeIssueArtifacts", ::AWS::Continuum::ListCodeIssueArtifactsRequest, ::AWS::Continuum::ListCodeIssueArtifactsResponse, "GET", "/environments/{environmentId}/code-issues/{issueId}/artifacts", path_shape: "ListCodeIssueArtifactsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODEISSUEARTIFACTS, throttling_error_codes: THROTTLING_ERRORS_LISTCODEISSUEARTIFACTS}

    # Creates an explicit scan request for one environment. CP creates
    # durable work before any queue delivery occurs.
    #
    # Retrying a request that succeeded, with the same clientToken on the
    # same environment, returns the original scan instead of starting
    # another one. Token handling is not yet atomic: requests with the same
    # token that run at the same time, or a retry after a request that
    # failed partway through, can leave an additional scan, which may end in
    # the FAILED state with a message that it was superseded. Deleting the
    # environment makes its tokens unusable; a later request with one of
    # them returns ResourceNotFoundException.
    #
    # Each environment can have a limited number of scans in progress at the
    # same time. Once that limit is enforced, a request that would exceed it
    # returns ServiceQuotaExceededException; wait for a scan to finish
    # (ListCodeScans shows each scan's status), then retry.
    rest_operation create_code_scan, "CreateCodeScan", ::AWS::Continuum::CreateCodeScanRequest, ::AWS::Continuum::CreateCodeScanResponse, "POST", "/environments/{environmentId}/code-scans", path_shape: "CreateCodeScanInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECODESCAN, throttling_error_codes: THROTTLING_ERRORS_CREATECODESCAN},
      idempotency_token: true

    # Retrieves one customer-visible environment scan.
    rest_operation get_code_scan, "GetCodeScan", ::AWS::Continuum::GetCodeScanRequest, ::AWS::Continuum::GetCodeScanResponse, "GET", "/environments/{environmentId}/code-scans/{scanRunId}", path_shape: "GetCodeScanInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCODESCAN, throttling_error_codes: THROTTLING_ERRORS_GETCODESCAN}

    # Lists customer-visible scans for one environment in descending
    # scanRunId order.
    rest_operation list_code_scans, "ListCodeScans", ::AWS::Continuum::ListCodeScansRequest, ::AWS::Continuum::ListCodeScansResponse, "GET", "/environments/{environmentId}/code-scans", path_shape: "ListCodeScansInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCODESCANS, throttling_error_codes: THROTTLING_ERRORS_LISTCODESCANS}

    # Creates a new integration with an external source provider. Repeating
    # an identical request with the same clientToken returns the original
    # integrationId, integrationArn, and createdAt. Token records are
    # retained for eight hours after success or terminal failure, including
    # after the integration is deleted; replaying a deleted integration's
    # token does not recreate it. An identical request with a retained
    # terminal failure returns the recorded error.
    #
    # Reusing a token with different parameters returns ValidationException.
    # A fresh token starts a new create attempt; if the name is already
    # owned by another integration, ConflictException includes that
    # integration's identifier. An attempt still in progress may return
    # ThrottlingException with retryAfterSeconds set to 1; retry with the
    # same token and identical parameters.
    #
    # GitHub authorization codes are single use. Retry an unresolved attempt
    # with its original token and unchanged parameters first. If the service
    # reports a terminal failure, an expired attempt, or a successful token
    # exchange whose integration could not be saved, restart GitHub
    # authorization with a fresh token and authorization code. The service
    # does not checkpoint provider results for recovery by another request.
    rest_operation create_integration, "CreateIntegration", ::AWS::Continuum::CreateIntegrationRequest, ::AWS::Continuum::CreateIntegrationResponse, "POST", "/integrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_CREATEINTEGRATION},
      idempotency_token: true

    # Retrieves information about an integration.
    rest_operation get_integration, "GetIntegration", ::AWS::Continuum::GetIntegrationRequest, ::AWS::Continuum::GetIntegrationResponse, "GET", "/integrations/{integrationId}", path_shape: "GetIntegrationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_GETINTEGRATION}

    # Rotates the credentials used by an Amazon S3 integration. Only S3
    # integrations can be updated; GitHub integrations cannot be modified.
    # The integration's name, provider type, and bucket remain fixed.
    #
    # The caller must have iam:PassRole permission for the supplied role,
    # including when only the external ID changes. Continuum verifies that
    # the role can be assumed with the requested external ID and can access
    # the existing bucket before saving both credentials atomically.
    # Omitting externalId preserves its current value. Repeating both
    # current credentials leaves updatedAt unchanged, but still requires
    # authorization and access validation.
    rest_operation update_integration, "UpdateIntegration", ::AWS::Continuum::UpdateIntegrationRequest, ::AWS::Continuum::UpdateIntegrationResponse, "PATCH", "/integrations/{integrationId}", path_shape: "UpdateIntegrationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEINTEGRATION}

    # Deletes an integration and releases its name and account quota. Its
    # retained CreateIntegration token receipt can still replay the original
    # result without recreating the integration. Shared provider
    # registrations are retained: deleting one integration does not remove
    # provider access used by another integration. A fresh GitHub
    # CreateIntegration attempt requires a fresh OAuth authorization code
    # and a new clientToken.
    rest_operation delete_integration, "DeleteIntegration", ::AWS::Continuum::DeleteIntegrationRequest, nil, "DELETE", "/integrations/{integrationId}", return_type: Nil, path_shape: "DeleteIntegrationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINTEGRATION, throttling_error_codes: THROTTLING_ERRORS_DELETEINTEGRATION}

    # Lists the integrations in your account in descending integrationId
    # order.
    rest_operation list_integrations, "ListIntegrations", ::AWS::Continuum::ListIntegrationsRequest, ::AWS::Continuum::ListIntegrationsResponse, "GET", "/integrations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINTEGRATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINTEGRATIONS}

    def list_decision_evidence_pages(input : ListDecisionEvidenceRequest) : ::Iterator(ListDecisionEvidenceResponse)
      Paginators::ListDecisionEvidence.new(self, input)
    end

    define_kwargs_overload(:list_decision_evidence_pages, ListDecisionEvidenceRequest, ::Iterator(ListDecisionEvidenceResponse))

    def list_decision_evidence_each_item(input : ListDecisionEvidenceRequest) : ::Iterator(DecisionEvidence::Type)
      list_decision_evidence_pages(input).flat_map do |page|
        page.evidence || ::Array(DecisionEvidence::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_decision_evidence_each_item, ListDecisionEvidenceRequest, ::Iterator(DecisionEvidence::Type))

    def list_package_decisions_pages(input : ListPackageDecisionsRequest) : ::Iterator(ListPackageDecisionsResponse)
      Paginators::ListPackageDecisions.new(self, input)
    end

    define_kwargs_overload(:list_package_decisions_pages, ListPackageDecisionsRequest, ::Iterator(ListPackageDecisionsResponse))

    def list_package_decisions_each_item(input : ListPackageDecisionsRequest) : ::Iterator(PackageDecisionSummary)
      list_package_decisions_pages(input).flat_map do |page|
        page.decisions || ::Array(PackageDecisionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_package_decisions_each_item, ListPackageDecisionsRequest, ::Iterator(PackageDecisionSummary))

    def list_pentest_actor_messages_pages(input : ListPentestActorMessagesRequest) : ::Iterator(ListPentestActorMessagesResponse)
      Paginators::ListPentestActorMessages.new(self, input)
    end

    define_kwargs_overload(:list_pentest_actor_messages_pages, ListPentestActorMessagesRequest, ::Iterator(ListPentestActorMessagesResponse))

    def list_pentest_actor_messages_each_item(input : ListPentestActorMessagesRequest) : ::Iterator(PentestActorMessage)
      list_pentest_actor_messages_pages(input).flat_map do |page|
        page.messages || ::Array(PentestActorMessage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_actor_messages_each_item, ListPentestActorMessagesRequest, ::Iterator(PentestActorMessage))

    def list_pentest_discovered_endpoints_pages(input : ListPentestDiscoveredEndpointsRequest) : ::Iterator(ListPentestDiscoveredEndpointsResponse)
      Paginators::ListPentestDiscoveredEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_pentest_discovered_endpoints_pages, ListPentestDiscoveredEndpointsRequest, ::Iterator(ListPentestDiscoveredEndpointsResponse))

    def list_pentest_discovered_endpoints_each_item(input : ListPentestDiscoveredEndpointsRequest) : ::Iterator(PentestDiscoveredEndpoint)
      list_pentest_discovered_endpoints_pages(input).flat_map do |page|
        page.discovered_endpoints || ::Array(PentestDiscoveredEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_discovered_endpoints_each_item, ListPentestDiscoveredEndpointsRequest, ::Iterator(PentestDiscoveredEndpoint))

    def list_pentest_findings_pages(input : ListPentestFindingsRequest) : ::Iterator(ListPentestFindingsResponse)
      Paginators::ListPentestFindings.new(self, input)
    end

    define_kwargs_overload(:list_pentest_findings_pages, ListPentestFindingsRequest, ::Iterator(ListPentestFindingsResponse))

    def list_pentest_findings_each_item(input : ListPentestFindingsRequest) : ::Iterator(PentestFindingSummary)
      list_pentest_findings_pages(input).flat_map do |page|
        page.findings_summaries || ::Array(PentestFindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_findings_each_item, ListPentestFindingsRequest, ::Iterator(PentestFindingSummary))

    def list_pentest_integrated_resources_pages(input : ListPentestIntegratedResourcesRequest) : ::Iterator(ListPentestIntegratedResourcesResponse)
      Paginators::ListPentestIntegratedResources.new(self, input)
    end

    define_kwargs_overload(:list_pentest_integrated_resources_pages, ListPentestIntegratedResourcesRequest, ::Iterator(ListPentestIntegratedResourcesResponse))

    def list_pentest_integrated_resources_each_item(input : ListPentestIntegratedResourcesRequest) : ::Iterator(PentestIntegratedResourceSummary)
      list_pentest_integrated_resources_pages(input).flat_map do |page|
        page.integrated_resource_summaries || ::Array(PentestIntegratedResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_integrated_resources_each_item, ListPentestIntegratedResourcesRequest, ::Iterator(PentestIntegratedResourceSummary))

    def list_pentest_jobs_pages(input : ListPentestJobsRequest) : ::Iterator(ListPentestJobsResponse)
      Paginators::ListPentestJobs.new(self, input)
    end

    define_kwargs_overload(:list_pentest_jobs_pages, ListPentestJobsRequest, ::Iterator(ListPentestJobsResponse))

    def list_pentest_jobs_each_item(input : ListPentestJobsRequest) : ::Iterator(PentestJobSummary)
      list_pentest_jobs_pages(input).flat_map do |page|
        page.pentest_job_summaries || ::Array(PentestJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_jobs_each_item, ListPentestJobsRequest, ::Iterator(PentestJobSummary))

    def list_pentest_job_tasks_pages(input : ListPentestJobTasksRequest) : ::Iterator(ListPentestJobTasksResponse)
      Paginators::ListPentestJobTasks.new(self, input)
    end

    define_kwargs_overload(:list_pentest_job_tasks_pages, ListPentestJobTasksRequest, ::Iterator(ListPentestJobTasksResponse))

    def list_pentest_job_tasks_each_item(input : ListPentestJobTasksRequest) : ::Iterator(PentestTaskSummary)
      list_pentest_job_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(PentestTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_job_tasks_each_item, ListPentestJobTasksRequest, ::Iterator(PentestTaskSummary))

    def list_pentests_pages(input : ListPentestsRequest) : ::Iterator(ListPentestsResponse)
      Paginators::ListPentests.new(self, input)
    end

    define_kwargs_overload(:list_pentests_pages, ListPentestsRequest, ::Iterator(ListPentestsResponse))

    def list_pentests_each_item(input : ListPentestsRequest) : ::Iterator(PentestSummary)
      list_pentests_pages(input).flat_map do |page|
        page.pentest_summaries || ::Array(PentestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentests_each_item, ListPentestsRequest, ::Iterator(PentestSummary))

    def list_pentest_threat_model_runs_pages(input : ListPentestThreatModelRunsRequest) : ::Iterator(ListPentestThreatModelRunsResponse)
      Paginators::ListPentestThreatModelRuns.new(self, input)
    end

    define_kwargs_overload(:list_pentest_threat_model_runs_pages, ListPentestThreatModelRunsRequest, ::Iterator(ListPentestThreatModelRunsResponse))

    def list_pentest_threat_model_runs_each_item(input : ListPentestThreatModelRunsRequest) : ::Iterator(PentestThreatModelRunSummary)
      list_pentest_threat_model_runs_pages(input).flat_map do |page|
        page.pentest_threat_model_run_summaries || ::Array(PentestThreatModelRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_threat_model_runs_each_item, ListPentestThreatModelRunsRequest, ::Iterator(PentestThreatModelRunSummary))

    def list_pentest_threats_pages(input : ListPentestThreatsRequest) : ::Iterator(ListPentestThreatsResponse)
      Paginators::ListPentestThreats.new(self, input)
    end

    define_kwargs_overload(:list_pentest_threats_pages, ListPentestThreatsRequest, ::Iterator(ListPentestThreatsResponse))

    def list_pentest_threats_each_item(input : ListPentestThreatsRequest) : ::Iterator(PentestThreatSummary)
      list_pentest_threats_pages(input).flat_map do |page|
        page.threats || ::Array(PentestThreatSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_threats_each_item, ListPentestThreatsRequest, ::Iterator(PentestThreatSummary))

    def list_supply_chain_policies_pages(input : ListSupplyChainPoliciesRequest) : ::Iterator(ListSupplyChainPoliciesResponse)
      Paginators::ListSupplyChainPolicies.new(self, input)
    end

    define_kwargs_overload(:list_supply_chain_policies_pages, ListSupplyChainPoliciesRequest, ::Iterator(ListSupplyChainPoliciesResponse))

    def list_supply_chain_policies_each_item(input : ListSupplyChainPoliciesRequest) : ::Iterator(PolicyListEntry::Type)
      list_supply_chain_policies_pages(input).flat_map do |page|
        page.policies || ::Array(PolicyListEntry::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_supply_chain_policies_each_item, ListSupplyChainPoliciesRequest, ::Iterator(PolicyListEntry::Type))

    def list_supply_chain_policy_exceptions_pages(input : ListSupplyChainPolicyExceptionsRequest) : ::Iterator(ListSupplyChainPolicyExceptionsResponse)
      Paginators::ListSupplyChainPolicyExceptions.new(self, input)
    end

    define_kwargs_overload(:list_supply_chain_policy_exceptions_pages, ListSupplyChainPolicyExceptionsRequest, ::Iterator(ListSupplyChainPolicyExceptionsResponse))

    def list_supply_chain_policy_exceptions_each_item(input : ListSupplyChainPolicyExceptionsRequest) : ::Iterator(PolicyExceptionSummary)
      list_supply_chain_policy_exceptions_pages(input).flat_map do |page|
        page.exceptions || ::Array(PolicyExceptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_supply_chain_policy_exceptions_each_item, ListSupplyChainPolicyExceptionsRequest, ::Iterator(PolicyExceptionSummary))

    def list_target_domains_pages(input : ListTargetDomainsRequest) : ::Iterator(ListTargetDomainsResponse)
      Paginators::ListTargetDomains.new(self, input)
    end

    define_kwargs_overload(:list_target_domains_pages, ListTargetDomainsRequest, ::Iterator(ListTargetDomainsResponse))

    def list_target_domains_each_item(input : ListTargetDomainsRequest) : ::Iterator(TargetDomainSummary)
      list_target_domains_pages(input).flat_map do |page|
        page.target_domain_summaries || ::Array(TargetDomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_target_domains_each_item, ListTargetDomainsRequest, ::Iterator(TargetDomainSummary))

    def list_associated_environments_pages(input : ListAssociatedEnvironmentsRequest) : ::Iterator(ListAssociatedEnvironmentsResponse)
      Paginators::ListAssociatedEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_associated_environments_pages, ListAssociatedEnvironmentsRequest, ::Iterator(ListAssociatedEnvironmentsResponse))

    def list_associated_environments_each_item(input : ListAssociatedEnvironmentsRequest) : ::Iterator(AssociatedEnvironment)
      list_associated_environments_pages(input).flat_map do |page|
        page.associated_environments || ::Array(AssociatedEnvironment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_environments_each_item, ListAssociatedEnvironmentsRequest, ::Iterator(AssociatedEnvironment))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentListEntry)
      list_environments_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentListEntry))

    def list_associated_collectors_pages(input : ListAssociatedCollectorsRequest) : ::Iterator(ListAssociatedCollectorsResponse)
      Paginators::ListAssociatedCollectors.new(self, input)
    end

    define_kwargs_overload(:list_associated_collectors_pages, ListAssociatedCollectorsRequest, ::Iterator(ListAssociatedCollectorsResponse))

    def list_associated_collectors_each_item(input : ListAssociatedCollectorsRequest) : ::Iterator(AssociatedCollector)
      list_associated_collectors_pages(input).flat_map do |page|
        page.associated_collectors || ::Array(AssociatedCollector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_collectors_each_item, ListAssociatedCollectorsRequest, ::Iterator(AssociatedCollector))

    def list_code_findings_pages(input : ListCodeFindingsRequest) : ::Iterator(ListCodeFindingsResponse)
      Paginators::ListCodeFindings.new(self, input)
    end

    define_kwargs_overload(:list_code_findings_pages, ListCodeFindingsRequest, ::Iterator(ListCodeFindingsResponse))

    def list_code_findings_each_item(input : ListCodeFindingsRequest) : ::Iterator(FindingSummary)
      list_code_findings_pages(input).flat_map do |page|
        page.items || ::Array(FindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_findings_each_item, ListCodeFindingsRequest, ::Iterator(FindingSummary))

    def list_code_issues_pages(input : ListCodeIssuesRequest) : ::Iterator(ListCodeIssuesResponse)
      Paginators::ListCodeIssues.new(self, input)
    end

    define_kwargs_overload(:list_code_issues_pages, ListCodeIssuesRequest, ::Iterator(ListCodeIssuesResponse))

    def list_code_issues_each_item(input : ListCodeIssuesRequest) : ::Iterator(IssueSummary)
      list_code_issues_pages(input).flat_map do |page|
        page.items || ::Array(IssueSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_issues_each_item, ListCodeIssuesRequest, ::Iterator(IssueSummary))

    def list_code_issue_artifacts_pages(input : ListCodeIssueArtifactsRequest) : ::Iterator(ListCodeIssueArtifactsResponse)
      Paginators::ListCodeIssueArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_code_issue_artifacts_pages, ListCodeIssueArtifactsRequest, ::Iterator(ListCodeIssueArtifactsResponse))

    def list_code_issue_artifacts_each_item(input : ListCodeIssueArtifactsRequest) : ::Iterator(IssueArtifactItem)
      list_code_issue_artifacts_pages(input).flat_map do |page|
        page.items || ::Array(IssueArtifactItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_issue_artifacts_each_item, ListCodeIssueArtifactsRequest, ::Iterator(IssueArtifactItem))

    def list_code_scans_pages(input : ListCodeScansRequest) : ::Iterator(ListCodeScansResponse)
      Paginators::ListCodeScans.new(self, input)
    end

    define_kwargs_overload(:list_code_scans_pages, ListCodeScansRequest, ::Iterator(ListCodeScansResponse))

    def list_code_scans_each_item(input : ListCodeScansRequest) : ::Iterator(CodeScanSummary)
      list_code_scans_pages(input).flat_map do |page|
        page.scans || ::Array(CodeScanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_scans_each_item, ListCodeScansRequest, ::Iterator(CodeScanSummary))

    def list_integrations_pages(input : ListIntegrationsRequest) : ::Iterator(ListIntegrationsResponse)
      Paginators::ListIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_integrations_pages, ListIntegrationsRequest, ::Iterator(ListIntegrationsResponse))

    def list_integrations_each_item(input : ListIntegrationsRequest) : ::Iterator(IntegrationSummary)
      list_integrations_pages(input).flat_map do |page|
        page.items || ::Array(IntegrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integrations_each_item, ListIntegrationsRequest, ::Iterator(IntegrationSummary))

    # Waits until the scan reaches SUCCEEDED, at which point the scan has
    # finished and its findings are available from ListCodeFindings (filter
    # on scanRunId). Triage of those findings and creation of issues
    # continue asynchronously after the scan succeeds. Fails if the scan
    # reaches FAILED. Scans run a build followed by analysis and can take
    # from minutes to several hours. SDKs that use exponential backoff wait
    # at least 60 seconds between polls and back off to at most 8 hours
    # between polls, until the caller's maximum wait time elapses. SDKs and
    # the AWS CLI that use a fixed delay poll every 60 seconds for up to 480
    # attempts (8 hours).
    def wait_until_code_scan_succeeded(input : GetCodeScanRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCodeScanResponse
      AWS::Waiters.poll(
        waiter_name: "CodeScanSucceeded",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 28800.seconds,
      ) do
        __output : GetCodeScanResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_code_scan(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.scan).try(&.status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.scan).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetCodeScanResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_code_scan_succeeded, GetCodeScanRequest, GetCodeScanResponse)
    OPERATIONS = {
      {name: :batch_delete_pentests, input: BatchDeletePentestsRequest, output: BatchDeletePentestsResponse, kind: :request},
      {name: :batch_get_pentest_findings, input: BatchGetPentestFindingsRequest, output: BatchGetPentestFindingsResponse, kind: :request},
      {name: :batch_get_pentest_jobs, input: BatchGetPentestJobsRequest, output: BatchGetPentestJobsResponse, kind: :request},
      {name: :batch_get_pentest_job_tasks, input: BatchGetPentestJobTasksRequest, output: BatchGetPentestJobTasksResponse, kind: :request},
      {name: :batch_get_pentests, input: BatchGetPentestsRequest, output: BatchGetPentestsResponse, kind: :request},
      {name: :batch_get_pentest_threat_model_runs, input: BatchGetPentestThreatModelRunsRequest, output: BatchGetPentestThreatModelRunsResponse, kind: :request},
      {name: :batch_get_pentest_threats, input: BatchGetPentestThreatsRequest, output: BatchGetPentestThreatsResponse, kind: :request},
      {name: :batch_get_target_domains, input: BatchGetTargetDomainsRequest, output: BatchGetTargetDomainsResponse, kind: :request},
      {name: :create_package_decision, input: CreatePackageDecisionRequest, output: CreatePackageDecisionResponse, kind: :request},
      {name: :create_pentest, input: CreatePentestRequest, output: CreatePentestResponse, kind: :request},
      {name: :create_supply_chain_policy, input: CreateSupplyChainPolicyRequest, output: CreateSupplyChainPolicyResponse, kind: :request},
      {name: :create_supply_chain_policy_exception, input: CreateSupplyChainPolicyExceptionRequest, output: CreateSupplyChainPolicyExceptionResponse, kind: :request},
      {name: :create_target_domain, input: CreateTargetDomainRequest, output: CreateTargetDomainResponse, kind: :request},
      {name: :delete_supply_chain_policy, input: DeleteSupplyChainPolicyRequest, output: Nil, kind: :request},
      {name: :delete_supply_chain_policy_exception, input: DeleteSupplyChainPolicyExceptionRequest, output: Nil, kind: :request},
      {name: :delete_target_domain, input: DeleteTargetDomainRequest, output: DeleteTargetDomainResponse, kind: :request},
      {name: :get_package_decision, input: GetPackageDecisionRequest, output: GetPackageDecisionResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_supply_chain_managed_policy, input: GetSupplyChainManagedPolicyRequest, output: GetSupplyChainManagedPolicyResponse, kind: :request},
      {name: :get_supply_chain_policy, input: GetSupplyChainPolicyRequest, output: GetSupplyChainPolicyResponse, kind: :request},
      {name: :get_supply_chain_policy_exception, input: GetSupplyChainPolicyExceptionRequest, output: GetSupplyChainPolicyExceptionResponse, kind: :request},
      {name: :get_vulnerability, input: GetVulnerabilityRequest, output: GetVulnerabilityResponse, kind: :request},
      {name: :list_decision_evidence, input: ListDecisionEvidenceRequest, output: ListDecisionEvidenceResponse, kind: :request},
      {name: :list_package_decisions, input: ListPackageDecisionsRequest, output: ListPackageDecisionsResponse, kind: :request},
      {name: :list_pentest_actor_messages, input: ListPentestActorMessagesRequest, output: ListPentestActorMessagesResponse, kind: :request},
      {name: :list_pentest_discovered_endpoints, input: ListPentestDiscoveredEndpointsRequest, output: ListPentestDiscoveredEndpointsResponse, kind: :request},
      {name: :list_pentest_findings, input: ListPentestFindingsRequest, output: ListPentestFindingsResponse, kind: :request},
      {name: :list_pentest_integrated_resources, input: ListPentestIntegratedResourcesRequest, output: ListPentestIntegratedResourcesResponse, kind: :request},
      {name: :list_pentest_jobs, input: ListPentestJobsRequest, output: ListPentestJobsResponse, kind: :request},
      {name: :list_pentest_job_tasks, input: ListPentestJobTasksRequest, output: ListPentestJobTasksResponse, kind: :request},
      {name: :list_pentests, input: ListPentestsRequest, output: ListPentestsResponse, kind: :request},
      {name: :list_pentest_threat_model_runs, input: ListPentestThreatModelRunsRequest, output: ListPentestThreatModelRunsResponse, kind: :request},
      {name: :list_pentest_threats, input: ListPentestThreatsRequest, output: ListPentestThreatsResponse, kind: :request},
      {name: :list_supply_chain_policies, input: ListSupplyChainPoliciesRequest, output: ListSupplyChainPoliciesResponse, kind: :request},
      {name: :list_supply_chain_policy_exceptions, input: ListSupplyChainPolicyExceptionsRequest, output: ListSupplyChainPolicyExceptionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_target_domains, input: ListTargetDomainsRequest, output: ListTargetDomainsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :start_integration_authorization, input: StartIntegrationAuthorizationRequest, output: StartIntegrationAuthorizationResponse, kind: :request},
      {name: :start_pentest_code_remediation, input: StartPentestCodeRemediationRequest, output: StartPentestCodeRemediationResponse, kind: :request},
      {name: :start_pentest_job, input: StartPentestJobRequest, output: StartPentestJobResponse, kind: :request},
      {name: :start_pentest_threat_model_run, input: StartPentestThreatModelRunRequest, output: StartPentestThreatModelRunResponse, kind: :request},
      {name: :stop_pentest_job, input: StopPentestJobRequest, output: StopPentestJobResponse, kind: :request},
      {name: :stop_pentest_threat_model_run, input: StopPentestThreatModelRunRequest, output: StopPentestThreatModelRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_pentest, input: UpdatePentestRequest, output: UpdatePentestResponse, kind: :request},
      {name: :update_pentest_finding, input: UpdatePentestFindingRequest, output: UpdatePentestFindingResponse, kind: :request},
      {name: :update_pentest_integrated_resources, input: UpdatePentestIntegratedResourcesRequest, output: UpdatePentestIntegratedResourcesResponse, kind: :request},
      {name: :update_supply_chain_policy, input: UpdateSupplyChainPolicyRequest, output: UpdateSupplyChainPolicyResponse, kind: :request},
      {name: :update_supply_chain_policy_exception, input: UpdateSupplyChainPolicyExceptionRequest, output: UpdateSupplyChainPolicyExceptionResponse, kind: :request},
      {name: :update_target_domain, input: UpdateTargetDomainRequest, output: UpdateTargetDomainResponse, kind: :request},
      {name: :verify_target_domain, input: VerifyTargetDomainRequest, output: VerifyTargetDomainResponse, kind: :request},
      {name: :create_collector, input: CreateCollectorRequest, output: CreateCollectorResponse, kind: :request},
      {name: :get_collector, input: GetCollectorRequest, output: GetCollectorResponse, kind: :request},
      {name: :update_collector, input: UpdateCollectorRequest, output: UpdateCollectorResponse, kind: :request},
      {name: :delete_collector, input: DeleteCollectorRequest, output: Nil, kind: :request},
      {name: :list_collectors, input: ListCollectorsRequest, output: ListCollectorsResponse, kind: :request},
      {name: :get_collector_data_access_authorization, input: GetCollectorDataAccessAuthorizationRequest, output: GetCollectorDataAccessAuthorizationResponse, kind: :request},
      {name: :list_associated_environments, input: ListAssociatedEnvironmentsRequest, output: ListAssociatedEnvironmentsResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: Nil, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :associate_collector, input: AssociateCollectorRequest, output: AssociateCollectorResponse, kind: :request},
      {name: :disassociate_collector, input: DisassociateCollectorRequest, output: Nil, kind: :request},
      {name: :list_associated_collectors, input: ListAssociatedCollectorsRequest, output: ListAssociatedCollectorsResponse, kind: :request},
      {name: :create_code_finding, input: CreateCodeFindingRequest, output: CreateCodeFindingResponse, kind: :request},
      {name: :get_code_finding, input: GetCodeFindingRequest, output: GetCodeFindingResponse, kind: :request},
      {name: :list_code_findings, input: ListCodeFindingsRequest, output: ListCodeFindingsResponse, kind: :request},
      {name: :get_code_issue, input: GetCodeIssueRequest, output: GetCodeIssueResponse, kind: :request},
      {name: :list_code_issues, input: ListCodeIssuesRequest, output: ListCodeIssuesResponse, kind: :request},
      {name: :get_code_issue_artifact, input: GetCodeIssueArtifactRequest, output: GetCodeIssueArtifactResponse, kind: :request},
      {name: :list_code_issue_artifacts, input: ListCodeIssueArtifactsRequest, output: ListCodeIssueArtifactsResponse, kind: :request},
      {name: :create_code_scan, input: CreateCodeScanRequest, output: CreateCodeScanResponse, kind: :request},
      {name: :get_code_scan, input: GetCodeScanRequest, output: GetCodeScanResponse, kind: :request},
      {name: :list_code_scans, input: ListCodeScansRequest, output: ListCodeScansResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationRequest, output: CreateIntegrationResponse, kind: :request},
      {name: :get_integration, input: GetIntegrationRequest, output: GetIntegrationResponse, kind: :request},
      {name: :update_integration, input: UpdateIntegrationRequest, output: UpdateIntegrationResponse, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: Nil, kind: :request},
      {name: :list_integrations, input: ListIntegrationsRequest, output: ListIntegrationsResponse, kind: :request},
    }
  end
end
