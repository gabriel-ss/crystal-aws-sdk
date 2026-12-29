require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoT
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("iot", config, sdk_id: "IoT")
    end

    # Accepts a pending certificate transfer. The default state of the
    # certificate is INACTIVE.
    #
    # To check for pending certificate transfers, call ListCertificates to
    # enumerate your certificates.
    #
    # Requires permission to access the
    # [AcceptCertificateTransfer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation accept_certificate_transfer, "AcceptCertificateTransfer", ::AWS::IoT::AcceptCertificateTransferRequest, nil, "PATCH", "/accept-certificate-transfer/{certificateId}", return_type: Nil, path_shape: "AcceptCertificateTransferRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, TransferAlreadyCompletedException, UnauthorizedException]

    # Adds a thing to a billing group.
    #
    # Requires permission to access the
    # [AddThingToBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation add_thing_to_billing_group, "AddThingToBillingGroup", ::AWS::IoT::AddThingToBillingGroupRequest, ::AWS::IoT::AddThingToBillingGroupResponse, "PUT", "/billing-groups/addThingToBillingGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Adds a thing to a thing group.
    #
    # Requires permission to access the
    # [AddThingToThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation add_thing_to_thing_group, "AddThingToThingGroup", ::AWS::IoT::AddThingToThingGroupRequest, ::AWS::IoT::AddThingToThingGroupResponse, "PUT", "/thing-groups/addThingToThingGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates the selected software bill of materials (SBOM) with a
    # specific software package version.
    #
    # Requires permission to access the
    # [AssociateSbomWithPackageVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation associate_sbom_with_package_version, "AssociateSbomWithPackageVersion", ::AWS::IoT::AssociateSbomWithPackageVersionRequest, ::AWS::IoT::AssociateSbomWithPackageVersionResponse, "PUT", "/packages/{packageName}/versions/{versionName}/sbom", path_shape: "AssociateSbomWithPackageVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Associates a group with a continuous job. The following criteria must
    # be met:
    #
    # - The job must have been created with the `targetSelection` field set
    #   to "CONTINUOUS".
    # - The job status must currently be "IN_PROGRESS".
    # - The total number of targets associated with a job must not exceed
    #   100.
    #
    # Requires permission to access the
    # [AssociateTargetsWithJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation associate_targets_with_job, "AssociateTargetsWithJob", ::AWS::IoT::AssociateTargetsWithJobRequest, ::AWS::IoT::AssociateTargetsWithJobResponse, "POST", "/jobs/{jobId}/targets", path_shape: "AssociateTargetsWithJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Attaches the specified policy to the specified principal (certificate
    # or other credential).
    #
    # Requires permission to access the
    # [AttachPolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation attach_policy, "AttachPolicy", ::AWS::IoT::AttachPolicyRequest, nil, "PUT", "/target-policies/{policyName}", return_type: Nil, path_shape: "AttachPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Deprecated.**
    #
    # Attaches the specified policy to the specified principal (certificate
    # or other credential).
    #
    # **Note:** This action is deprecated and works as expected for backward
    # compatibility, but we won't add enhancements. Use AttachPolicy
    # instead.
    #
    # Requires permission to access the
    # [AttachPrincipalPolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    @[Deprecated("deprecated")]
    rest_operation attach_principal_policy, "AttachPrincipalPolicy", ::AWS::IoT::AttachPrincipalPolicyRequest, nil, "PUT", "/principal-policies/{policyName}", return_type: Nil, path_shape: "AttachPrincipalPolicyRequest",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Associates a Device Defender security profile with a thing group or
    # this account. Each thing group or account can have up to five security
    # profiles associated with it.
    #
    # Requires permission to access the
    # [AttachSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation attach_security_profile, "AttachSecurityProfile", ::AWS::IoT::AttachSecurityProfileRequest, ::AWS::IoT::AttachSecurityProfileResponse, "PUT", "/security-profiles/{securityProfileName}/targets", path_shape: "AttachSecurityProfileRequest",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException, VersionConflictException]

    # Attaches the specified principal to the specified thing. A principal
    # can be X.509 			certificates, Amazon Cognito identities or federated
    # identities.
    #
    # Requires permission to access the
    # [AttachThingPrincipal](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation attach_thing_principal, "AttachThingPrincipal", ::AWS::IoT::AttachThingPrincipalRequest, ::AWS::IoT::AttachThingPrincipalResponse, "PUT", "/things/{thingName}/principals", path_shape: "AttachThingPrincipalRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Cancels a mitigation action task that is in progress. If the task is
    # not in progress, an InvalidRequestException occurs.
    #
    # Requires permission to access the
    # [CancelAuditMitigationActionsTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation cancel_audit_mitigation_actions_task, "CancelAuditMitigationActionsTask", ::AWS::IoT::CancelAuditMitigationActionsTaskRequest, ::AWS::IoT::CancelAuditMitigationActionsTaskResponse, "PUT", "/audit/mitigationactions/tasks/{taskId}/cancel", path_shape: "CancelAuditMitigationActionsTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Cancels an audit that is in progress. The audit can be either
    # scheduled or on demand. If the audit isn't in progress, an
    # "InvalidRequestException" occurs.
    #
    # Requires permission to access the
    # [CancelAuditTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation cancel_audit_task, "CancelAuditTask", ::AWS::IoT::CancelAuditTaskRequest, ::AWS::IoT::CancelAuditTaskResponse, "PUT", "/audit/tasks/{taskId}/cancel", path_shape: "CancelAuditTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Cancels a pending transfer for the specified certificate.
    #
    # **Note** Only the transfer source account can use this operation to
    # cancel a transfer. (Transfer destinations can use
    # RejectCertificateTransfer instead.) After transfer, IoT returns the
    # certificate to the source account in the INACTIVE state. After the
    # destination account has accepted the transfer, the transfer cannot be
    # cancelled.
    #
    # After a certificate transfer is cancelled, the status of the
    # certificate changes from PENDING_TRANSFER to INACTIVE.
    #
    # Requires permission to access the
    # [CancelCertificateTransfer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation cancel_certificate_transfer, "CancelCertificateTransfer", ::AWS::IoT::CancelCertificateTransferRequest, nil, "PATCH", "/cancel-certificate-transfer/{certificateId}", return_type: Nil, path_shape: "CancelCertificateTransferRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, TransferAlreadyCompletedException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Cancels a Device Defender ML Detect mitigation action.
    #
    # Requires permission to access the
    # [CancelDetectMitigationActionsTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation cancel_detect_mitigation_actions_task, "CancelDetectMitigationActionsTask", ::AWS::IoT::CancelDetectMitigationActionsTaskRequest, ::AWS::IoT::CancelDetectMitigationActionsTaskResponse, "PUT", "/detect/mitigationactions/tasks/{taskId}/cancel", path_shape: "CancelDetectMitigationActionsTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Cancels a job.
    #
    # Requires permission to access the
    # [CancelJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation cancel_job, "CancelJob", ::AWS::IoT::CancelJobRequest, ::AWS::IoT::CancelJobResponse, "PUT", "/jobs/{jobId}/cancel", path_shape: "CancelJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Cancels the execution of a job for a given thing.
    #
    # Requires permission to access the
    # [CancelJobExecution](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation cancel_job_execution, "CancelJobExecution", ::AWS::IoT::CancelJobExecutionRequest, nil, "PUT", "/things/{thingName}/jobs/{jobId}/cancel", return_type: Nil, path_shape: "CancelJobExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, InvalidStateTransitionException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, VersionConflictException]

    # Clears the default authorizer.
    #
    # Requires permission to access the
    # [ClearDefaultAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation clear_default_authorizer, "ClearDefaultAuthorizer", ::AWS::IoT::ClearDefaultAuthorizerRequest, ::AWS::IoT::ClearDefaultAuthorizerResponse, "DELETE", "/default-authorizer",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Confirms a topic rule destination. When you create a rule requiring a
    # destination, IoT sends a confirmation message to the endpoint or base
    # address you specify. The message includes a token which you pass back
    # when calling `ConfirmTopicRuleDestination` to confirm that you own or
    # have access to the endpoint.
    #
    # Requires permission to access the
    # [ConfirmTopicRuleDestination](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation confirm_topic_rule_destination, "ConfirmTopicRuleDestination", ::AWS::IoT::ConfirmTopicRuleDestinationRequest, ::AWS::IoT::ConfirmTopicRuleDestinationResponse, "GET", "/confirmdestination/{confirmationToken+}", path_shape: "ConfirmTopicRuleDestinationRequest",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Creates a Device Defender audit suppression.
    #
    # Requires permission to access the
    # [CreateAuditSuppression](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_audit_suppression, "CreateAuditSuppression", ::AWS::IoT::CreateAuditSuppressionRequest, ::AWS::IoT::CreateAuditSuppressionResponse, "POST", "/audit/suppressions/create",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException],
      idempotency_token: true

    # Creates an authorizer.
    #
    # Requires permission to access the
    # [CreateAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_authorizer, "CreateAuthorizer", ::AWS::IoT::CreateAuthorizerRequest, ::AWS::IoT::CreateAuthorizerResponse, "POST", "/authorizer/{authorizerName}", path_shape: "CreateAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a billing group. If this call is made multiple times using
    # 			the same billing group name and configuration, the call will
    # succeed. If this call is made with 			the same billing group name but
    # different configuration a `ResourceAlreadyExistsException` is thrown.
    #
    # Requires permission to access the
    # [CreateBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_billing_group, "CreateBillingGroup", ::AWS::IoT::CreateBillingGroupRequest, ::AWS::IoT::CreateBillingGroupResponse, "POST", "/billing-groups/{billingGroupName}", path_shape: "CreateBillingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # Creates an X.509 certificate using the specified certificate signing
    # request.
    #
    # Requires permission to access the
    # [CreateCertificateFromCsr](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Note:**
    #
    # The CSR must include a public key that is either an RSA key with a
    # length of at least 2048 bits or an ECC key from NIST P-256, NIST
    # P-384, or NIST P-521 curves. For supported certificates, consult
    # [Certificate signing algorithms supported by
    # IoT](https://docs.aws.amazon.com/iot/latest/developerguide/x509-client-certs.html#x509-cert-algorithms).
    #
    # **Note:**
    #
    # Reusing the same certificate signing request (CSR) results in a
    # distinct certificate.
    #
    # You can create multiple certificates in a batch by creating a
    # directory, copying multiple `.csr` files into that directory, and then
    # specifying that directory on the command line. The following commands
    # show how to create a batch of certificates given a batch of CSRs. In
    # the following commands, we assume that a set of CSRs are located
    # inside of the directory my-csr-directory:
    #
    # On Linux and OS X, the command is:
    #
    # `$ ls my-csr-directory/ | xargs -I {} aws iot
    # create-certificate-from-csr --certificate-signing-request
    # file://my-csr-directory/{}`
    #
    # This command lists all of the CSRs in my-csr-directory and pipes each
    # CSR file name to the `aws iot create-certificate-from-csr` Amazon Web
    # Services CLI command to create a certificate for the corresponding
    # CSR.
    #
    # You can also run the `aws iot create-certificate-from-csr` part of the
    # command in parallel to speed up the certificate creation process:
    #
    # `$ ls my-csr-directory/ | xargs -P 10 -I {} aws iot
    # create-certificate-from-csr --certificate-signing-request
    # file://my-csr-directory/{}`
    #
    # On Windows PowerShell, the command to create certificates for all CSRs
    # in my-csr-directory is:
    #
    # `> ls -Name my-csr-directory | %{aws iot create-certificate-from-csr
    # --certificate-signing-request file://my-csr-directory/$_}`
    #
    # On a Windows command prompt, the command to create certificates for
    # all CSRs in my-csr-directory is:
    #
    # `> forfiles /p my-csr-directory /c "cmd /c aws iot
    # create-certificate-from-csr --certificate-signing-request
    # file://@path"`
    rest_operation create_certificate_from_csr, "CreateCertificateFromCsr", ::AWS::IoT::CreateCertificateFromCsrRequest, ::AWS::IoT::CreateCertificateFromCsrResponse, "POST", "/certificates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates an Amazon Web Services IoT Core certificate provider. You can
    # use Amazon Web Services IoT Core certificate provider to customize how
    # to sign a certificate signing request (CSR) in IoT fleet provisioning.
    # For more information, see [Customizing certificate signing using
    # Amazon Web Services IoT Core certificate
    # provider](https://docs.aws.amazon.com/iot/latest/developerguide/provisioning-cert-provider.html)
    # from *Amazon Web Services IoT Core Developer Guide*.
    #
    # Requires permission to access the
    # [CreateCertificateProvider](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Important:**
    #
    # After you create a certificate provider, the behavior of
    # [`CreateCertificateFromCsr` API for fleet
    # provisioning](https://docs.aws.amazon.com/iot/latest/developerguide/fleet-provision-api.html#create-cert-csr)
    # will change and all API calls to `CreateCertificateFromCsr` will
    # invoke the certificate provider to create the certificates. It can
    # take up to a few minutes for this behavior to change after a
    # certificate provider is created.
    rest_operation create_certificate_provider, "CreateCertificateProvider", ::AWS::IoT::CreateCertificateProviderRequest, ::AWS::IoT::CreateCertificateProviderResponse, "POST", "/certificate-providers/{certificateProviderName}", path_shape: "CreateCertificateProviderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      idempotency_token: true

    # Creates a command. A command contains reusable configurations that can
    # be applied before they are sent to the devices.
    rest_operation create_command, "CreateCommand", ::AWS::IoT::CreateCommandRequest, ::AWS::IoT::CreateCommandResponse, "PUT", "/commands/{commandId}", path_shape: "CreateCommandRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Use this API to define a Custom Metric published by your devices to
    # Device Defender.
    #
    # Requires permission to access the
    # [CreateCustomMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_custom_metric, "CreateCustomMetric", ::AWS::IoT::CreateCustomMetricRequest, ::AWS::IoT::CreateCustomMetricResponse, "POST", "/custom-metric/{metricName}", path_shape: "CreateCustomMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException],
      idempotency_token: true

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Create a dimension that you can use to limit the scope of a metric
    # used in a security profile for IoT Device Defender. For example, using
    # a `TOPIC_FILTER` dimension, you can narrow down the scope of the
    # metric only to MQTT topics whose name match the pattern specified in
    # the dimension.
    #
    # Requires permission to access the
    # [CreateDimension](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_dimension, "CreateDimension", ::AWS::IoT::CreateDimensionRequest, ::AWS::IoT::CreateDimensionResponse, "POST", "/dimensions/{name}", path_shape: "CreateDimensionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException],
      idempotency_token: true

    # Creates a domain configuration.
    #
    # Requires permission to access the
    # [CreateDomainConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_domain_configuration, "CreateDomainConfiguration", ::AWS::IoT::CreateDomainConfigurationRequest, ::AWS::IoT::CreateDomainConfigurationResponse, "POST", "/domainConfigurations/{domainConfigurationName}", path_shape: "CreateDomainConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateValidationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a dynamic thing group.
    #
    # Requires permission to access the
    # [CreateDynamicThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_dynamic_thing_group, "CreateDynamicThingGroup", ::AWS::IoT::CreateDynamicThingGroupRequest, ::AWS::IoT::CreateDynamicThingGroupResponse, "POST", "/dynamic-thing-groups/{thingGroupName}", path_shape: "CreateDynamicThingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidQueryException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a fleet metric.
    #
    # Requires permission to access the
    # [CreateFleetMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_fleet_metric, "CreateFleetMetric", ::AWS::IoT::CreateFleetMetricRequest, ::AWS::IoT::CreateFleetMetricResponse, "PUT", "/fleet-metric/{metricName}", path_shape: "CreateFleetMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidAggregationException, InvalidQueryException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a job.
    #
    # Requires permission to access the
    # [CreateJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_job, "CreateJob", ::AWS::IoT::CreateJobRequest, ::AWS::IoT::CreateJobResponse, "PUT", "/jobs/{jobId}", path_shape: "CreateJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Creates a job template.
    #
    # Requires permission to access the
    # [CreateJobTemplate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_job_template, "CreateJobTemplate", ::AWS::IoT::CreateJobTemplateRequest, ::AWS::IoT::CreateJobTemplateResponse, "PUT", "/job-templates/{jobTemplateId}", path_shape: "CreateJobTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a 2048-bit RSA key pair and issues an X.509 certificate using
    # the issued public key. You can also call `CreateKeysAndCertificate`
    # over MQTT from a device, for more information, see [Provisioning MQTT
    # API](https://docs.aws.amazon.com/iot/latest/developerguide/provision-wo-cert.html#provision-mqtt-api).
    #
    # **Note** This is the only time IoT issues the private key for this
    # certificate, so it is important to keep it in a secure location.
    #
    # Requires permission to access the
    # [CreateKeysAndCertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_keys_and_certificate, "CreateKeysAndCertificate", ::AWS::IoT::CreateKeysAndCertificateRequest, ::AWS::IoT::CreateKeysAndCertificateResponse, "POST", "/keys-and-certificate",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Defines an action that can be applied to audit findings by using
    # StartAuditMitigationActionsTask. Only certain types of mitigation
    # actions can be applied to specific check names. For more information,
    # see [Mitigation
    # actions](https://docs.aws.amazon.com/iot/latest/developerguide/device-defender-mitigation-actions.html).
    # Each mitigation action can apply only one type of change.
    #
    # Requires permission to access the
    # [CreateMitigationAction](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_mitigation_action, "CreateMitigationAction", ::AWS::IoT::CreateMitigationActionRequest, ::AWS::IoT::CreateMitigationActionResponse, "POST", "/mitigationactions/actions/{actionName}", path_shape: "CreateMitigationActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException]

    # Creates an IoT OTA update on a target group of things or groups.
    #
    # Requires permission to access the
    # [CreateOTAUpdate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_ota_update, "CreateOTAUpdate", ::AWS::IoT::CreateOTAUpdateRequest, ::AWS::IoT::CreateOTAUpdateResponse, "POST", "/otaUpdates/{otaUpdateId}", path_shape: "CreateOTAUpdateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates an IoT software package that can be deployed to your fleet.
    #
    # Requires permission to access the
    # [CreatePackage](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # and
    # [GetIndexingConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # actions.
    rest_operation create_package, "CreatePackage", ::AWS::IoT::CreatePackageRequest, ::AWS::IoT::CreatePackageResponse, "PUT", "/packages/{packageName}", path_shape: "CreatePackageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new version for an existing IoT software package.
    #
    # Requires permission to access the
    # [CreatePackageVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # and
    # [GetIndexingConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # actions.
    rest_operation create_package_version, "CreatePackageVersion", ::AWS::IoT::CreatePackageVersionRequest, ::AWS::IoT::CreatePackageVersionResponse, "PUT", "/packages/{packageName}/versions/{versionName}", path_shape: "CreatePackageVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates an IoT policy.
    #
    # The created policy is the default version for the policy. This
    # operation creates a policy version with a version identifier of **1**
    # and sets **1** as the policy's default version.
    #
    # Requires permission to access the
    # [CreatePolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_policy, "CreatePolicy", ::AWS::IoT::CreatePolicyRequest, ::AWS::IoT::CreatePolicyResponse, "POST", "/policies/{policyName}", path_shape: "CreatePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, MalformedPolicyException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a new version of the specified IoT policy. To update a policy,
    # create a new policy version. A managed policy can have up to five
    # versions. If the policy has five versions, you must use
    # DeletePolicyVersion to delete an existing version before you create a
    # new one.
    #
    # Optionally, you can set the new version as the policy's default
    # version. The default version is the operative version (that is, the
    # version that is in effect for the certificates to which the policy is
    # attached).
    #
    # Requires permission to access the
    # [CreatePolicyVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_policy_version, "CreatePolicyVersion", ::AWS::IoT::CreatePolicyVersionRequest, ::AWS::IoT::CreatePolicyVersionResponse, "POST", "/policies/{policyName}/version", path_shape: "CreatePolicyVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, MalformedPolicyException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, VersionsLimitExceededException]

    # Creates a provisioning claim.
    #
    # Requires permission to access the
    # [CreateProvisioningClaim](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_provisioning_claim, "CreateProvisioningClaim", ::AWS::IoT::CreateProvisioningClaimRequest, ::AWS::IoT::CreateProvisioningClaimResponse, "POST", "/provisioning-templates/{templateName}/provisioning-claim", path_shape: "CreateProvisioningClaimRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Creates a provisioning template.
    #
    # Requires permission to access the
    # [CreateProvisioningTemplate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_provisioning_template, "CreateProvisioningTemplate", ::AWS::IoT::CreateProvisioningTemplateRequest, ::AWS::IoT::CreateProvisioningTemplateResponse, "POST", "/provisioning-templates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException, UnauthorizedException]

    # Creates a new version of a provisioning template.
    #
    # Requires permission to access the
    # [CreateProvisioningTemplateVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_provisioning_template_version, "CreateProvisioningTemplateVersion", ::AWS::IoT::CreateProvisioningTemplateVersionRequest, ::AWS::IoT::CreateProvisioningTemplateVersionResponse, "POST", "/provisioning-templates/{templateName}/versions", path_shape: "CreateProvisioningTemplateVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, VersionsLimitExceededException]

    # Creates a role alias.
    #
    # Requires permission to access the
    # [CreateRoleAlias](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Important:**
    #
    # The value of
    # [`credentialDurationSeconds`](https://docs.aws.amazon.com/iot/latest/apireference/API_CreateRoleAlias.html#iot-CreateRoleAlias-request-credentialDurationSeconds)
    # must be less than or equal to the maximum session duration of the IAM
    # role that the role alias references. For more information, see
    # [Modifying a role maximum session duration (Amazon Web Services
    # API)](https://docs.aws.amazon.com/IAM/latest/UserGuide/roles-managingrole-editing-api.html#roles-modify_max-session-duration-api)
    # from the Amazon Web Services Identity and Access Management User
    # Guide.
    rest_operation create_role_alias, "CreateRoleAlias", ::AWS::IoT::CreateRoleAliasRequest, ::AWS::IoT::CreateRoleAliasResponse, "POST", "/role-aliases/{roleAlias}", path_shape: "CreateRoleAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a scheduled audit that is run at a specified time interval.
    #
    # Requires permission to access the
    # [CreateScheduledAudit](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_scheduled_audit, "CreateScheduledAudit", ::AWS::IoT::CreateScheduledAuditRequest, ::AWS::IoT::CreateScheduledAuditResponse, "POST", "/audit/scheduledaudits/{scheduledAuditName}", path_shape: "CreateScheduledAuditRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Creates a Device Defender security profile.
    #
    # Requires permission to access the
    # [CreateSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_security_profile, "CreateSecurityProfile", ::AWS::IoT::CreateSecurityProfileRequest, ::AWS::IoT::CreateSecurityProfileResponse, "POST", "/security-profiles/{securityProfileName}", path_shape: "CreateSecurityProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # Creates a stream for delivering one or more large files in chunks over
    # MQTT. A stream transports data bytes in chunks or blocks packaged as
    # MQTT messages from a source like S3. You can have one or more files
    # associated with a stream.
    #
    # Requires permission to access the
    # [CreateStream](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_stream, "CreateStream", ::AWS::IoT::CreateStreamRequest, ::AWS::IoT::CreateStreamResponse, "POST", "/streams/{streamId}", path_shape: "CreateStreamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a thing record in the registry. If this call is made multiple
    # times using 			the same thing name and configuration, the call will
    # succeed. If this call is made with 			the same thing name but
    # different configuration a 				`ResourceAlreadyExistsException` is
    # thrown.
    #
    # **Note:**
    #
    # This is a control plane operation. See
    # [Authorization](https://docs.aws.amazon.com/iot/latest/developerguide/iot-authorization.html)
    # for 				information about authorizing control plane actions.
    #
    # Requires permission to access the
    # [CreateThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_thing, "CreateThing", ::AWS::IoT::CreateThingRequest, ::AWS::IoT::CreateThingResponse, "POST", "/things/{thingName}", path_shape: "CreateThingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Create a thing group.
    #
    # **Note:**
    #
    # This is a control plane operation. See
    # [Authorization](https://docs.aws.amazon.com/iot/latest/developerguide/iot-authorization.html)
    # for 				information about authorizing control plane actions.
    #
    # If the `ThingGroup` that you create has the exact same attributes as
    # an existing 					`ThingGroup`, you will get a 200 success response.
    #
    # Requires permission to access the
    # [CreateThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_thing_group, "CreateThingGroup", ::AWS::IoT::CreateThingGroupRequest, ::AWS::IoT::CreateThingGroupResponse, "POST", "/thing-groups/{thingGroupName}", path_shape: "CreateThingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # Creates a new thing type. If this call is made multiple times using
    # 			the same thing type name and configuration, the call will succeed.
    # If this call is made with 			the same thing type name but different
    # configuration a `ResourceAlreadyExistsException` is thrown.
    #
    # Requires permission to access the
    # [CreateThingType](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_thing_type, "CreateThingType", ::AWS::IoT::CreateThingTypeRequest, ::AWS::IoT::CreateThingTypeResponse, "POST", "/thing-types/{thingTypeName}", path_shape: "CreateThingTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a rule. Creating rules is an administrator-level action. Any
    # user who has permission to create rules will be able to access data
    # processed by the rule.
    #
    # Requires permission to access the
    # [CreateTopicRule](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_topic_rule, "CreateTopicRule", ::AWS::IoT::CreateTopicRuleRequest, nil, "POST", "/rules/{ruleName}", return_type: Nil, path_shape: "CreateTopicRuleRequest",
      body: (input.topic_rule_payload.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ResourceAlreadyExistsException, ServiceUnavailableException, SqlParseException, UnauthorizedException]

    # Creates a topic rule destination. The destination must be confirmed
    # prior to use.
    #
    # Requires permission to access the
    # [CreateTopicRuleDestination](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation create_topic_rule_destination, "CreateTopicRuleDestination", ::AWS::IoT::CreateTopicRuleDestinationRequest, ::AWS::IoT::CreateTopicRuleDestinationResponse, "POST", "/destinations",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ResourceAlreadyExistsException, ServiceUnavailableException, UnauthorizedException]

    # Restores the default settings for Device Defender audits for this
    # account. Any configuration data you entered is deleted and all audit
    # checks are reset to disabled.
    #
    # Requires permission to access the
    # [DeleteAccountAuditConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_account_audit_configuration, "DeleteAccountAuditConfiguration", ::AWS::IoT::DeleteAccountAuditConfigurationRequest, ::AWS::IoT::DeleteAccountAuditConfigurationResponse, "DELETE", "/audit/configuration",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a Device Defender audit suppression.
    #
    # Requires permission to access the
    # [DeleteAuditSuppression](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_audit_suppression, "DeleteAuditSuppression", ::AWS::IoT::DeleteAuditSuppressionRequest, ::AWS::IoT::DeleteAuditSuppressionResponse, "POST", "/audit/suppressions/delete",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Deletes an authorizer.
    #
    # Requires permission to access the
    # [DeleteAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_authorizer, "DeleteAuthorizer", ::AWS::IoT::DeleteAuthorizerRequest, ::AWS::IoT::DeleteAuthorizerResponse, "DELETE", "/authorizer/{authorizerName}", path_shape: "DeleteAuthorizerRequest",
      errors: [DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes the billing group.
    #
    # Requires permission to access the
    # [DeleteBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_billing_group, "DeleteBillingGroup", ::AWS::IoT::DeleteBillingGroupRequest, ::AWS::IoT::DeleteBillingGroupResponse, "DELETE", "/billing-groups/{billingGroupName}", path_shape: "DeleteBillingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, VersionConflictException]

    # Deletes a registered CA certificate.
    #
    # Requires permission to access the
    # [DeleteCACertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_ca_certificate, "DeleteCACertificate", ::AWS::IoT::DeleteCACertificateRequest, ::AWS::IoT::DeleteCACertificateResponse, "DELETE", "/cacertificate/{certificateId}", path_shape: "DeleteCACertificateRequest",
      errors: [CertificateStateException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes the specified certificate.
    #
    # A certificate cannot be deleted if it has a policy or IoT thing
    # attached to it or if its status is set to ACTIVE. To delete a
    # certificate, first use the DetachPolicy action to detach all policies.
    # Next, use the UpdateCertificate action to set the certificate to the
    # INACTIVE status.
    #
    # Requires permission to access the
    # [DeleteCertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_certificate, "DeleteCertificate", ::AWS::IoT::DeleteCertificateRequest, nil, "DELETE", "/certificates/{certificateId}", return_type: Nil, path_shape: "DeleteCertificateRequest",
      errors: [CertificateStateException, DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes a certificate provider.
    #
    # Requires permission to access the
    # [DeleteCertificateProvider](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # If you delete the certificate provider resource, the behavior of
    # `CreateCertificateFromCsr` will resume, and IoT will create
    # certificates signed by IoT from a certificate signing request (CSR).
    rest_operation delete_certificate_provider, "DeleteCertificateProvider", ::AWS::IoT::DeleteCertificateProviderRequest, ::AWS::IoT::DeleteCertificateProviderResponse, "DELETE", "/certificate-providers/{certificateProviderName}", path_shape: "DeleteCertificateProviderRequest",
      errors: [DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Delete a command resource.
    rest_operation delete_command, "DeleteCommand", ::AWS::IoT::DeleteCommandRequest, ::AWS::IoT::DeleteCommandResponse, "DELETE", "/commands/{commandId}", path_shape: "DeleteCommandRequest", decode: :response,
      errors: [ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Delete a command execution.
    #
    # **Note:**
    #
    # Only command executions that enter a terminal state can be deleted
    # from your account.
    rest_operation delete_command_execution, "DeleteCommandExecution", ::AWS::IoT::DeleteCommandExecutionRequest, ::AWS::IoT::DeleteCommandExecutionResponse, "DELETE", "/command-executions/{executionId}", path_shape: "DeleteCommandExecutionRequest",
      errors: [ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Deletes a Device Defender detect custom metric.
    #
    # Requires permission to access the
    # [DeleteCustomMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Note:**
    #
    # Before you can delete a custom metric, you must first remove the
    # custom metric from all security profiles it's a part of. The security
    # profile associated with the custom metric can be found using the
    # [ListSecurityProfiles](https://docs.aws.amazon.com/iot/latest/apireference/API_ListSecurityProfiles.html)
    # API with `metricName` set to your custom metric name.
    rest_operation delete_custom_metric, "DeleteCustomMetric", ::AWS::IoT::DeleteCustomMetricRequest, ::AWS::IoT::DeleteCustomMetricResponse, "DELETE", "/custom-metric/{metricName}", path_shape: "DeleteCustomMetricRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Removes the specified dimension from your Amazon Web Services
    # accounts.
    #
    # Requires permission to access the
    # [DeleteDimension](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_dimension, "DeleteDimension", ::AWS::IoT::DeleteDimensionRequest, ::AWS::IoT::DeleteDimensionResponse, "DELETE", "/dimensions/{name}", path_shape: "DeleteDimensionRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Deletes the specified domain configuration.
    #
    # Requires permission to access the
    # [DeleteDomainConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_domain_configuration, "DeleteDomainConfiguration", ::AWS::IoT::DeleteDomainConfigurationRequest, ::AWS::IoT::DeleteDomainConfigurationResponse, "DELETE", "/domainConfigurations/{domainConfigurationName}", path_shape: "DeleteDomainConfigurationRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes a dynamic thing group.
    #
    # Requires permission to access the
    # [DeleteDynamicThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_dynamic_thing_group, "DeleteDynamicThingGroup", ::AWS::IoT::DeleteDynamicThingGroupRequest, ::AWS::IoT::DeleteDynamicThingGroupResponse, "DELETE", "/dynamic-thing-groups/{thingGroupName}", path_shape: "DeleteDynamicThingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, VersionConflictException]

    # Deletes the specified fleet metric. Returns successfully with no error
    # if the deletion is successful or you specify a fleet metric that
    # doesn't exist.
    #
    # Requires permission to access the
    # [DeleteFleetMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_fleet_metric, "DeleteFleetMetric", ::AWS::IoT::DeleteFleetMetricRequest, nil, "DELETE", "/fleet-metric/{metricName}", return_type: Nil, path_shape: "DeleteFleetMetricRequest",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, VersionConflictException]

    # Deletes a job and its related job executions.
    #
    # Deleting a job may take time, depending on the number of job
    # executions created for the job and various other factors. While the
    # job is being deleted, the status of the job will be shown as
    # "DELETION_IN_PROGRESS". Attempting to delete or cancel a job whose
    # status is already "DELETION_IN_PROGRESS" will result in an error.
    #
    # Only 10 jobs may have status "DELETION_IN_PROGRESS" at the same time,
    # or a LimitExceededException will occur.
    #
    # Requires permission to access the
    # [DeleteJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_job, "DeleteJob", ::AWS::IoT::DeleteJobRequest, nil, "DELETE", "/jobs/{jobId}", return_type: Nil, path_shape: "DeleteJobRequest",
      errors: [InvalidRequestException, InvalidStateTransitionException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes a job execution.
    #
    # Requires permission to access the
    # [DeleteJobExecution](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_job_execution, "DeleteJobExecution", ::AWS::IoT::DeleteJobExecutionRequest, nil, "DELETE", "/things/{thingName}/jobs/{jobId}/executionNumber/{executionNumber}", return_type: Nil, path_shape: "DeleteJobExecutionRequest",
      errors: [InvalidRequestException, InvalidStateTransitionException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes the specified job template.
    rest_operation delete_job_template, "DeleteJobTemplate", ::AWS::IoT::DeleteJobTemplateRequest, nil, "DELETE", "/job-templates/{jobTemplateId}", return_type: Nil, path_shape: "DeleteJobTemplateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a defined mitigation action from your Amazon Web Services
    # accounts.
    #
    # Requires permission to access the
    # [DeleteMitigationAction](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_mitigation_action, "DeleteMitigationAction", ::AWS::IoT::DeleteMitigationActionRequest, ::AWS::IoT::DeleteMitigationActionResponse, "DELETE", "/mitigationactions/actions/{actionName}", path_shape: "DeleteMitigationActionRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Delete an OTA update.
    #
    # Requires permission to access the
    # [DeleteOTAUpdate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_ota_update, "DeleteOTAUpdate", ::AWS::IoT::DeleteOTAUpdateRequest, ::AWS::IoT::DeleteOTAUpdateResponse, "DELETE", "/otaUpdates/{otaUpdateId}", path_shape: "DeleteOTAUpdateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, VersionConflictException]

    # Deletes a specific version from a software package.
    #
    # **Note:** All package versions must be deleted before deleting the
    # software package.
    #
    # Requires permission to access the
    # [DeletePackageVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_package, "DeletePackage", ::AWS::IoT::DeletePackageRequest, ::AWS::IoT::DeletePackageResponse, "DELETE", "/packages/{packageName}", path_shape: "DeletePackageRequest",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a specific version from a software package.
    #
    # **Note:** If a package version is designated as default, you must
    # remove the designation from the software package using the
    # UpdatePackage action.
    rest_operation delete_package_version, "DeletePackageVersion", ::AWS::IoT::DeletePackageVersionRequest, ::AWS::IoT::DeletePackageVersionResponse, "DELETE", "/packages/{packageName}/versions/{versionName}", path_shape: "DeletePackageVersionRequest",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes the specified policy.
    #
    # A policy cannot be deleted if it has non-default versions or it is
    # attached to any certificate.
    #
    # To delete a policy, use the DeletePolicyVersion action to delete all
    # non-default versions of the policy; use the DetachPolicy action to
    # detach the policy from any certificate; and then use the DeletePolicy
    # action to delete the policy.
    #
    # When a policy is deleted using DeletePolicy, its default version is
    # deleted with it.
    #
    # **Note:**
    #
    # Because of the distributed nature of Amazon Web Services, it can take
    # up to five minutes after a policy is detached before it's ready to be
    # deleted.
    #
    # Requires permission to access the
    # [DeletePolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_policy, "DeletePolicy", ::AWS::IoT::DeletePolicyRequest, nil, "DELETE", "/policies/{policyName}", return_type: Nil, path_shape: "DeletePolicyRequest",
      errors: [DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes the specified version of the specified policy. You cannot
    # delete the default version of a policy using this action. To delete
    # the default version of a policy, use DeletePolicy. To find out which
    # version of a policy is marked as the default version, use
    # ListPolicyVersions.
    #
    # Requires permission to access the
    # [DeletePolicyVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_policy_version, "DeletePolicyVersion", ::AWS::IoT::DeletePolicyVersionRequest, nil, "DELETE", "/policies/{policyName}/version/{policyVersionId}", return_type: Nil, path_shape: "DeletePolicyVersionRequest",
      errors: [DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes a provisioning template.
    #
    # Requires permission to access the
    # [DeleteProvisioningTemplate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_provisioning_template, "DeleteProvisioningTemplate", ::AWS::IoT::DeleteProvisioningTemplateRequest, ::AWS::IoT::DeleteProvisioningTemplateResponse, "DELETE", "/provisioning-templates/{templateName}", path_shape: "DeleteProvisioningTemplateRequest",
      errors: [ConflictingResourceUpdateException, DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Deletes a provisioning template version.
    #
    # Requires permission to access the
    # [DeleteProvisioningTemplateVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_provisioning_template_version, "DeleteProvisioningTemplateVersion", ::AWS::IoT::DeleteProvisioningTemplateVersionRequest, ::AWS::IoT::DeleteProvisioningTemplateVersionResponse, "DELETE", "/provisioning-templates/{templateName}/versions/{versionId}", path_shape: "DeleteProvisioningTemplateVersionRequest",
      errors: [ConflictingResourceUpdateException, DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Deletes a CA certificate registration code.
    #
    # Requires permission to access the
    # [DeleteRegistrationCode](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_registration_code, "DeleteRegistrationCode", ::AWS::IoT::DeleteRegistrationCodeRequest, ::AWS::IoT::DeleteRegistrationCodeResponse, "DELETE", "/registrationcode",
      errors: [InternalFailureException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes a role alias
    #
    # Requires permission to access the
    # [DeleteRoleAlias](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_role_alias, "DeleteRoleAlias", ::AWS::IoT::DeleteRoleAliasRequest, ::AWS::IoT::DeleteRoleAliasResponse, "DELETE", "/role-aliases/{roleAlias}", path_shape: "DeleteRoleAliasRequest",
      errors: [DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes a scheduled audit.
    #
    # Requires permission to access the
    # [DeleteScheduledAudit](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_scheduled_audit, "DeleteScheduledAudit", ::AWS::IoT::DeleteScheduledAuditRequest, ::AWS::IoT::DeleteScheduledAuditResponse, "DELETE", "/audit/scheduledaudits/{scheduledAuditName}", path_shape: "DeleteScheduledAuditRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Deletes a Device Defender security profile.
    #
    # Requires permission to access the
    # [DeleteSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_security_profile, "DeleteSecurityProfile", ::AWS::IoT::DeleteSecurityProfileRequest, ::AWS::IoT::DeleteSecurityProfileResponse, "DELETE", "/security-profiles/{securityProfileName}", path_shape: "DeleteSecurityProfileRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, VersionConflictException]

    # Deletes a stream.
    #
    # Requires permission to access the
    # [DeleteStream](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_stream, "DeleteStream", ::AWS::IoT::DeleteStreamRequest, ::AWS::IoT::DeleteStreamResponse, "DELETE", "/streams/{streamId}", path_shape: "DeleteStreamRequest",
      errors: [DeleteConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes the specified thing. Returns successfully with no error if the
    # deletion is 			successful or you specify a thing that doesn't exist.
    #
    # Requires permission to access the
    # [DeleteThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_thing, "DeleteThing", ::AWS::IoT::DeleteThingRequest, ::AWS::IoT::DeleteThingResponse, "DELETE", "/things/{thingName}", path_shape: "DeleteThingRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, VersionConflictException]

    # Deletes a thing group.
    #
    # Requires permission to access the
    # [DeleteThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_thing_group, "DeleteThingGroup", ::AWS::IoT::DeleteThingGroupRequest, ::AWS::IoT::DeleteThingGroupResponse, "DELETE", "/thing-groups/{thingGroupName}", path_shape: "DeleteThingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, VersionConflictException]

    # Deletes the specified thing type. You cannot delete a thing type if it
    # has things 			associated with it. To delete a thing type, first mark
    # it as deprecated by calling DeprecateThingType, then remove any
    # associated things by calling UpdateThing to change the thing type on
    # any associated thing, and 			finally use DeleteThingType to delete the
    # thing type.
    #
    # Requires permission to access the
    # [DeleteThingType](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_thing_type, "DeleteThingType", ::AWS::IoT::DeleteThingTypeRequest, ::AWS::IoT::DeleteThingTypeResponse, "DELETE", "/thing-types/{thingTypeName}", path_shape: "DeleteThingTypeRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes the rule.
    #
    # Requires permission to access the
    # [DeleteTopicRule](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_topic_rule, "DeleteTopicRule", ::AWS::IoT::DeleteTopicRuleRequest, nil, "DELETE", "/rules/{ruleName}", return_type: Nil, path_shape: "DeleteTopicRuleRequest",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Deletes a topic rule destination.
    #
    # Requires permission to access the
    # [DeleteTopicRuleDestination](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_topic_rule_destination, "DeleteTopicRuleDestination", ::AWS::IoT::DeleteTopicRuleDestinationRequest, ::AWS::IoT::DeleteTopicRuleDestinationResponse, "DELETE", "/destinations/{arn+}", path_shape: "DeleteTopicRuleDestinationRequest",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Deletes a logging level.
    #
    # Requires permission to access the
    # [DeleteV2LoggingLevel](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_v2_logging_level, "DeleteV2LoggingLevel", ::AWS::IoT::DeleteV2LoggingLevelRequest, nil, "DELETE", "/v2LoggingLevel", return_type: Nil,
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException]

    # Deprecates a thing type. You can not associate new things with
    # deprecated thing 			type.
    #
    # Requires permission to access the
    # [DeprecateThingType](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation deprecate_thing_type, "DeprecateThingType", ::AWS::IoT::DeprecateThingTypeRequest, ::AWS::IoT::DeprecateThingTypeResponse, "POST", "/thing-types/{thingTypeName}/deprecate", path_shape: "DeprecateThingTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the Device Defender audit settings for this
    # account. Settings include how audit notifications are sent and which
    # audit checks are enabled or disabled.
    #
    # Requires permission to access the
    # [DescribeAccountAuditConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_account_audit_configuration, "DescribeAccountAuditConfiguration", ::AWS::IoT::DescribeAccountAuditConfigurationRequest, ::AWS::IoT::DescribeAccountAuditConfigurationResponse, "GET", "/audit/configuration",
      errors: [InternalFailureException, ThrottlingException]

    # Gets information about a single audit finding. Properties include the
    # reason for noncompliance, the severity of the issue, and the start
    # time when the audit that returned the finding.
    #
    # Requires permission to access the
    # [DescribeAuditFinding](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_audit_finding, "DescribeAuditFinding", ::AWS::IoT::DescribeAuditFindingRequest, ::AWS::IoT::DescribeAuditFindingResponse, "GET", "/audit/findings/{findingId}", path_shape: "DescribeAuditFindingRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about an audit mitigation task that is used to apply
    # mitigation actions to a set of audit findings. Properties include the
    # actions being applied, the audit checks to which they're being
    # applied, the task status, and aggregated task statistics.
    rest_operation describe_audit_mitigation_actions_task, "DescribeAuditMitigationActionsTask", ::AWS::IoT::DescribeAuditMitigationActionsTaskRequest, ::AWS::IoT::DescribeAuditMitigationActionsTaskResponse, "GET", "/audit/mitigationactions/tasks/{taskId}", path_shape: "DescribeAuditMitigationActionsTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a Device Defender audit suppression.
    rest_operation describe_audit_suppression, "DescribeAuditSuppression", ::AWS::IoT::DescribeAuditSuppressionRequest, ::AWS::IoT::DescribeAuditSuppressionResponse, "POST", "/audit/suppressions/describe",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a Device Defender audit.
    #
    # Requires permission to access the
    # [DescribeAuditTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_audit_task, "DescribeAuditTask", ::AWS::IoT::DescribeAuditTaskRequest, ::AWS::IoT::DescribeAuditTaskResponse, "GET", "/audit/tasks/{taskId}", path_shape: "DescribeAuditTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes an authorizer.
    #
    # Requires permission to access the
    # [DescribeAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_authorizer, "DescribeAuthorizer", ::AWS::IoT::DescribeAuthorizerRequest, ::AWS::IoT::DescribeAuthorizerResponse, "GET", "/authorizer/{authorizerName}", path_shape: "DescribeAuthorizerRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Returns information about a billing group.
    #
    # Requires permission to access the
    # [DescribeBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_billing_group, "DescribeBillingGroup", ::AWS::IoT::DescribeBillingGroupRequest, ::AWS::IoT::DescribeBillingGroupResponse, "GET", "/billing-groups/{billingGroupName}", path_shape: "DescribeBillingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes a registered CA certificate.
    #
    # Requires permission to access the
    # [DescribeCACertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_ca_certificate, "DescribeCACertificate", ::AWS::IoT::DescribeCACertificateRequest, ::AWS::IoT::DescribeCACertificateResponse, "GET", "/cacertificate/{certificateId}", path_shape: "DescribeCACertificateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified certificate.
    #
    # Requires permission to access the
    # [DescribeCertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_certificate, "DescribeCertificate", ::AWS::IoT::DescribeCertificateRequest, ::AWS::IoT::DescribeCertificateResponse, "GET", "/certificates/{certificateId}", path_shape: "DescribeCertificateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Describes a certificate provider.
    #
    # Requires permission to access the
    # [DescribeCertificateProvider](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_certificate_provider, "DescribeCertificateProvider", ::AWS::IoT::DescribeCertificateProviderRequest, ::AWS::IoT::DescribeCertificateProviderResponse, "GET", "/certificate-providers/{certificateProviderName}", path_shape: "DescribeCertificateProviderRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Gets information about a Device Defender detect custom metric.
    #
    # Requires permission to access the
    # [DescribeCustomMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_custom_metric, "DescribeCustomMetric", ::AWS::IoT::DescribeCustomMetricRequest, ::AWS::IoT::DescribeCustomMetricResponse, "GET", "/custom-metric/{metricName}", path_shape: "DescribeCustomMetricRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the default authorizer.
    #
    # Requires permission to access the
    # [DescribeDefaultAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_default_authorizer, "DescribeDefaultAuthorizer", ::AWS::IoT::DescribeDefaultAuthorizerRequest, ::AWS::IoT::DescribeDefaultAuthorizerResponse, "GET", "/default-authorizer",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Gets information about a Device Defender ML Detect mitigation action.
    #
    # Requires permission to access the
    # [DescribeDetectMitigationActionsTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_detect_mitigation_actions_task, "DescribeDetectMitigationActionsTask", ::AWS::IoT::DescribeDetectMitigationActionsTaskRequest, ::AWS::IoT::DescribeDetectMitigationActionsTaskResponse, "GET", "/detect/mitigationactions/tasks/{taskId}", path_shape: "DescribeDetectMitigationActionsTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Provides details about a dimension that is defined in your Amazon Web
    # Services accounts.
    #
    # Requires permission to access the
    # [DescribeDimension](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_dimension, "DescribeDimension", ::AWS::IoT::DescribeDimensionRequest, ::AWS::IoT::DescribeDimensionResponse, "GET", "/dimensions/{name}", path_shape: "DescribeDimensionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets summary information about a domain configuration.
    #
    # Requires permission to access the
    # [DescribeDomainConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_domain_configuration, "DescribeDomainConfiguration", ::AWS::IoT::DescribeDomainConfigurationRequest, ::AWS::IoT::DescribeDomainConfigurationResponse, "GET", "/domainConfigurations/{domainConfigurationName}", path_shape: "DescribeDomainConfigurationRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Retrieves the encryption configuration for resources and data of your
    # Amazon Web Services account in Amazon Web Services IoT Core. For more
    # information, see [Data encryption at
    # rest](https://docs.aws.amazon.com/iot/latest/developerguide/encryption-at-rest.html)
    # in the *Amazon Web Services IoT Core Developer Guide*.
    rest_operation describe_encryption_configuration, "DescribeEncryptionConfiguration", ::AWS::IoT::DescribeEncryptionConfigurationRequest, ::AWS::IoT::DescribeEncryptionConfigurationResponse, "GET", "/encryption-configuration",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Returns or creates a unique endpoint specific to the Amazon Web
    # Services account making the call.
    #
    # **Note:**
    #
    # The first time `DescribeEndpoint` is called, an endpoint is created.
    # All subsequent calls to `DescribeEndpoint` return the same endpoint.
    #
    # Requires permission to access the
    # [DescribeEndpoint](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_endpoint, "DescribeEndpoint", ::AWS::IoT::DescribeEndpointRequest, ::AWS::IoT::DescribeEndpointResponse, "GET", "/endpoint",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, UnauthorizedException]

    # Describes event configurations.
    #
    # Requires permission to access the
    # [DescribeEventConfigurations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_event_configurations, "DescribeEventConfigurations", ::AWS::IoT::DescribeEventConfigurationsRequest, ::AWS::IoT::DescribeEventConfigurationsResponse, "GET", "/event-configurations",
      errors: [InternalFailureException, ThrottlingException]

    # Gets information about the specified fleet metric.
    #
    # Requires permission to access the
    # [DescribeFleetMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_fleet_metric, "DescribeFleetMetric", ::AWS::IoT::DescribeFleetMetricRequest, ::AWS::IoT::DescribeFleetMetricResponse, "GET", "/fleet-metric/{metricName}", path_shape: "DescribeFleetMetricRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Describes a search index.
    #
    # Requires permission to access the
    # [DescribeIndex](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_index, "DescribeIndex", ::AWS::IoT::DescribeIndexRequest, ::AWS::IoT::DescribeIndexResponse, "GET", "/indices/{indexName}", path_shape: "DescribeIndexRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Describes a job.
    #
    # Requires permission to access the
    # [DescribeJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_job, "DescribeJob", ::AWS::IoT::DescribeJobRequest, ::AWS::IoT::DescribeJobResponse, "GET", "/jobs/{jobId}", path_shape: "DescribeJobRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Describes a job execution.
    #
    # Requires permission to access the
    # [DescribeJobExecution](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_job_execution, "DescribeJobExecution", ::AWS::IoT::DescribeJobExecutionRequest, ::AWS::IoT::DescribeJobExecutionResponse, "GET", "/things/{thingName}/jobs/{jobId}", path_shape: "DescribeJobExecutionRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns information about a job template.
    rest_operation describe_job_template, "DescribeJobTemplate", ::AWS::IoT::DescribeJobTemplateRequest, ::AWS::IoT::DescribeJobTemplateResponse, "GET", "/job-templates/{jobTemplateId}", path_shape: "DescribeJobTemplateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # View details of a managed job template.
    rest_operation describe_managed_job_template, "DescribeManagedJobTemplate", ::AWS::IoT::DescribeManagedJobTemplateRequest, ::AWS::IoT::DescribeManagedJobTemplateResponse, "GET", "/managed-job-templates/{templateName}", path_shape: "DescribeManagedJobTemplateRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a mitigation action.
    #
    # Requires permission to access the
    # [DescribeMitigationAction](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_mitigation_action, "DescribeMitigationAction", ::AWS::IoT::DescribeMitigationActionRequest, ::AWS::IoT::DescribeMitigationActionResponse, "GET", "/mitigationactions/actions/{actionName}", path_shape: "DescribeMitigationActionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns information about a provisioning template.
    #
    # Requires permission to access the
    # [DescribeProvisioningTemplate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_provisioning_template, "DescribeProvisioningTemplate", ::AWS::IoT::DescribeProvisioningTemplateRequest, ::AWS::IoT::DescribeProvisioningTemplateResponse, "GET", "/provisioning-templates/{templateName}", path_shape: "DescribeProvisioningTemplateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Returns information about a provisioning template version.
    #
    # Requires permission to access the
    # [DescribeProvisioningTemplateVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_provisioning_template_version, "DescribeProvisioningTemplateVersion", ::AWS::IoT::DescribeProvisioningTemplateVersionRequest, ::AWS::IoT::DescribeProvisioningTemplateVersionResponse, "GET", "/provisioning-templates/{templateName}/versions/{versionId}", path_shape: "DescribeProvisioningTemplateVersionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Describes a role alias.
    #
    # Requires permission to access the
    # [DescribeRoleAlias](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_role_alias, "DescribeRoleAlias", ::AWS::IoT::DescribeRoleAliasRequest, ::AWS::IoT::DescribeRoleAliasResponse, "GET", "/role-aliases/{roleAlias}", path_shape: "DescribeRoleAliasRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about a scheduled audit.
    #
    # Requires permission to access the
    # [DescribeScheduledAudit](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_scheduled_audit, "DescribeScheduledAudit", ::AWS::IoT::DescribeScheduledAuditRequest, ::AWS::IoT::DescribeScheduledAuditResponse, "GET", "/audit/scheduledaudits/{scheduledAuditName}", path_shape: "DescribeScheduledAuditRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Gets information about a Device Defender security profile.
    #
    # Requires permission to access the
    # [DescribeSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_security_profile, "DescribeSecurityProfile", ::AWS::IoT::DescribeSecurityProfileRequest, ::AWS::IoT::DescribeSecurityProfileResponse, "GET", "/security-profiles/{securityProfileName}", path_shape: "DescribeSecurityProfileRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a stream.
    #
    # Requires permission to access the
    # [DescribeStream](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_stream, "DescribeStream", ::AWS::IoT::DescribeStreamRequest, ::AWS::IoT::DescribeStreamResponse, "GET", "/streams/{streamId}", path_shape: "DescribeStreamRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified thing.
    #
    # Requires permission to access the
    # [DescribeThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_thing, "DescribeThing", ::AWS::IoT::DescribeThingRequest, ::AWS::IoT::DescribeThingResponse, "GET", "/things/{thingName}", path_shape: "DescribeThingRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Describe a thing group.
    #
    # Requires permission to access the
    # [DescribeThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_thing_group, "DescribeThingGroup", ::AWS::IoT::DescribeThingGroupRequest, ::AWS::IoT::DescribeThingGroupResponse, "GET", "/thing-groups/{thingGroupName}", path_shape: "DescribeThingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes a bulk thing provisioning task.
    #
    # Requires permission to access the
    # [DescribeThingRegistrationTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_thing_registration_task, "DescribeThingRegistrationTask", ::AWS::IoT::DescribeThingRegistrationTaskRequest, ::AWS::IoT::DescribeThingRegistrationTaskResponse, "GET", "/thing-registration-tasks/{taskId}", path_shape: "DescribeThingRegistrationTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified thing type.
    #
    # Requires permission to access the
    # [DescribeThingType](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_thing_type, "DescribeThingType", ::AWS::IoT::DescribeThingTypeRequest, ::AWS::IoT::DescribeThingTypeResponse, "GET", "/thing-types/{thingTypeName}", path_shape: "DescribeThingTypeRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Detaches a policy from the specified target.
    #
    # **Note:**
    #
    # Because of the distributed nature of Amazon Web Services, it can take
    # up to five minutes after a policy is detached before it's ready to be
    # deleted.
    #
    # Requires permission to access the
    # [DetachPolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation detach_policy, "DetachPolicy", ::AWS::IoT::DetachPolicyRequest, nil, "POST", "/target-policies/{policyName}", return_type: Nil, path_shape: "DetachPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Deprecated.**
    #
    # Removes the specified policy from the specified certificate.
    #
    # **Note:** This action is deprecated and works as expected for backward
    # compatibility, but we won't add enhancements. Use DetachPolicy
    # instead.
    #
    # Requires permission to access the
    # [DetachPrincipalPolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    @[Deprecated("deprecated")]
    rest_operation detach_principal_policy, "DetachPrincipalPolicy", ::AWS::IoT::DetachPrincipalPolicyRequest, nil, "DELETE", "/principal-policies/{policyName}", return_type: Nil, path_shape: "DetachPrincipalPolicyRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Disassociates a Device Defender security profile from a thing group or
    # from this account.
    #
    # Requires permission to access the
    # [DetachSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation detach_security_profile, "DetachSecurityProfile", ::AWS::IoT::DetachSecurityProfileRequest, ::AWS::IoT::DetachSecurityProfileResponse, "DELETE", "/security-profiles/{securityProfileName}/targets", path_shape: "DetachSecurityProfileRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Detaches the specified principal from the specified thing. A principal
    # can be X.509 			certificates, IAM users, groups, and roles, Amazon
    # Cognito identities or federated 			identities.
    #
    # **Note:**
    #
    # This call is asynchronous. It might take several seconds for the
    # detachment to 				propagate.
    #
    # Requires permission to access the
    # [DetachThingPrincipal](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation detach_thing_principal, "DetachThingPrincipal", ::AWS::IoT::DetachThingPrincipalRequest, ::AWS::IoT::DetachThingPrincipalResponse, "DELETE", "/things/{thingName}/principals", path_shape: "DetachThingPrincipalRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Disables the rule.
    #
    # Requires permission to access the
    # [DisableTopicRule](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation disable_topic_rule, "DisableTopicRule", ::AWS::IoT::DisableTopicRuleRequest, nil, "POST", "/rules/{ruleName}/disable", return_type: Nil, path_shape: "DisableTopicRuleRequest",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Disassociates the selected software bill of materials (SBOM) from a
    # specific software package version.
    #
    # Requires permission to access the
    # [DisassociateSbomWithPackageVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation disassociate_sbom_from_package_version, "DisassociateSbomFromPackageVersion", ::AWS::IoT::DisassociateSbomFromPackageVersionRequest, ::AWS::IoT::DisassociateSbomFromPackageVersionResponse, "DELETE", "/packages/{packageName}/versions/{versionName}/sbom", path_shape: "DisassociateSbomFromPackageVersionRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Enables the rule.
    #
    # Requires permission to access the
    # [EnableTopicRule](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation enable_topic_rule, "EnableTopicRule", ::AWS::IoT::EnableTopicRuleRequest, nil, "POST", "/rules/{ruleName}/enable", return_type: Nil, path_shape: "EnableTopicRuleRequest",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Returns a Device Defender's ML Detect Security Profile training
    # model's status.
    #
    # Requires permission to access the
    # [GetBehaviorModelTrainingSummaries](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_behavior_model_training_summaries, "GetBehaviorModelTrainingSummaries", ::AWS::IoT::GetBehaviorModelTrainingSummariesRequest, ::AWS::IoT::GetBehaviorModelTrainingSummariesResponse, "GET", "/behavior-model-training/summaries",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Aggregates on indexed data with search queries pertaining to
    # particular fields.
    #
    # Requires permission to access the
    # [GetBucketsAggregation](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_buckets_aggregation, "GetBucketsAggregation", ::AWS::IoT::GetBucketsAggregationRequest, ::AWS::IoT::GetBucketsAggregationResponse, "POST", "/indices/buckets",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidAggregationException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Returns the approximate count of unique values that match the query.
    #
    # Requires permission to access the
    # [GetCardinality](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_cardinality, "GetCardinality", ::AWS::IoT::GetCardinalityRequest, ::AWS::IoT::GetCardinalityResponse, "POST", "/indices/cardinality",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidAggregationException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified command.
    rest_operation get_command, "GetCommand", ::AWS::IoT::GetCommandRequest, ::AWS::IoT::GetCommandResponse, "GET", "/commands/{commandId}", path_shape: "GetCommandRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about the specific command execution on a single
    # device.
    rest_operation get_command_execution, "GetCommandExecution", ::AWS::IoT::GetCommandExecutionRequest, ::AWS::IoT::GetCommandExecutionResponse, "GET", "/command-executions/{executionId}", path_shape: "GetCommandExecutionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of the policies that have an effect on the authorization
    # behavior of the specified device when it connects to the IoT device
    # gateway.
    #
    # Requires permission to access the
    # [GetEffectivePolicies](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_effective_policies, "GetEffectivePolicies", ::AWS::IoT::GetEffectivePoliciesRequest, ::AWS::IoT::GetEffectivePoliciesResponse, "POST", "/effective-policies",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets the indexing configuration.
    #
    # Requires permission to access the
    # [GetIndexingConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_indexing_configuration, "GetIndexingConfiguration", ::AWS::IoT::GetIndexingConfigurationRequest, ::AWS::IoT::GetIndexingConfigurationResponse, "GET", "/indexing/config",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets a job document.
    #
    # Requires permission to access the
    # [GetJobDocument](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_job_document, "GetJobDocument", ::AWS::IoT::GetJobDocumentRequest, ::AWS::IoT::GetJobDocumentResponse, "GET", "/jobs/{jobId}/job-document", path_shape: "GetJobDocumentRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Gets the logging options.
    #
    # NOTE: use of this command is not recommended. Use
    # `GetV2LoggingOptions` instead.
    #
    # Requires permission to access the
    # [GetLoggingOptions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_logging_options, "GetLoggingOptions", ::AWS::IoT::GetLoggingOptionsRequest, ::AWS::IoT::GetLoggingOptionsResponse, "GET", "/loggingOptions",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException]

    # Gets an OTA update.
    #
    # Requires permission to access the
    # [GetOTAUpdate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_ota_update, "GetOTAUpdate", ::AWS::IoT::GetOTAUpdateRequest, ::AWS::IoT::GetOTAUpdateResponse, "GET", "/otaUpdates/{otaUpdateId}", path_shape: "GetOTAUpdateRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified software package.
    #
    # Requires permission to access the
    # [GetPackage](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_package, "GetPackage", ::AWS::IoT::GetPackageRequest, ::AWS::IoT::GetPackageResponse, "GET", "/packages/{packageName}", path_shape: "GetPackageRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets information about the specified software package's configuration.
    #
    # Requires permission to access the
    # [GetPackageConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_package_configuration, "GetPackageConfiguration", ::AWS::IoT::GetPackageConfigurationRequest, ::AWS::IoT::GetPackageConfigurationResponse, "GET", "/package-configuration",
      errors: [InternalServerException, ThrottlingException]

    # Gets information about the specified package version.
    #
    # Requires permission to access the
    # [GetPackageVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_package_version, "GetPackageVersion", ::AWS::IoT::GetPackageVersionRequest, ::AWS::IoT::GetPackageVersionResponse, "GET", "/packages/{packageName}/versions/{versionName}", path_shape: "GetPackageVersionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Groups the aggregated values that match the query into percentile
    # groupings. The default percentile groupings are: 1,5,25,50,75,95,99,
    # although you can specify your own when you call `GetPercentiles`. This
    # function returns a value for each percentile group specified (or the
    # default percentile groupings). The percentile group "1" contains the
    # aggregated field value that occurs in approximately one percent of the
    # values that match the query. The percentile group "5" contains the
    # aggregated field value that occurs in approximately five percent of
    # the values that match the query, and so on. The result is an
    # approximation, the more values that match the query, the more accurate
    # the percentile values.
    #
    # Requires permission to access the
    # [GetPercentiles](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_percentiles, "GetPercentiles", ::AWS::IoT::GetPercentilesRequest, ::AWS::IoT::GetPercentilesResponse, "POST", "/indices/percentiles",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidAggregationException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified policy with the policy document
    # of the default version.
    #
    # Requires permission to access the
    # [GetPolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_policy, "GetPolicy", ::AWS::IoT::GetPolicyRequest, ::AWS::IoT::GetPolicyResponse, "GET", "/policies/{policyName}", path_shape: "GetPolicyRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets information about the specified policy version.
    #
    # Requires permission to access the
    # [GetPolicyVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_policy_version, "GetPolicyVersion", ::AWS::IoT::GetPolicyVersionRequest, ::AWS::IoT::GetPolicyVersionResponse, "GET", "/policies/{policyName}/version/{policyVersionId}", path_shape: "GetPolicyVersionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets a registration code used to register a CA certificate with IoT.
    #
    # IoT will create a registration code as part of this API call if the
    # registration code doesn't exist or has been deleted. If you already
    # have a registration code, this API call will return the same
    # registration code.
    #
    # Requires permission to access the
    # [GetRegistrationCode](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_registration_code, "GetRegistrationCode", ::AWS::IoT::GetRegistrationCodeRequest, ::AWS::IoT::GetRegistrationCodeResponse, "GET", "/registrationcode",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Returns the count, average, sum, minimum, maximum, sum of squares,
    # variance, and standard deviation for the specified aggregated field.
    # If the aggregation field is of type `String`, only the count statistic
    # is returned.
    #
    # Requires permission to access the
    # [GetStatistics](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_statistics, "GetStatistics", ::AWS::IoT::GetStatisticsRequest, ::AWS::IoT::GetStatisticsResponse, "POST", "/indices/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidAggregationException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Retrieves the live connectivity status per device. If a device has
    # never connected to IoT Core or was disconnected for more than 1 hour
    # before fleet indexing's `thingConnectivityIndexingMode` was enabled,
    # the response will have the `connected` field set to `false` with no
    # additional session details.
    rest_operation get_thing_connectivity_data, "GetThingConnectivityData", ::AWS::IoT::GetThingConnectivityDataRequest, ::AWS::IoT::GetThingConnectivityDataResponse, "POST", "/things/{thingName}/connectivity-data", path_shape: "GetThingConnectivityDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Gets information about the rule.
    #
    # Requires permission to access the
    # [GetTopicRule](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_topic_rule, "GetTopicRule", ::AWS::IoT::GetTopicRuleRequest, ::AWS::IoT::GetTopicRuleResponse, "GET", "/rules/{ruleName}", path_shape: "GetTopicRuleRequest",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Gets information about a topic rule destination.
    #
    # Requires permission to access the
    # [GetTopicRuleDestination](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_topic_rule_destination, "GetTopicRuleDestination", ::AWS::IoT::GetTopicRuleDestinationRequest, ::AWS::IoT::GetTopicRuleDestinationResponse, "GET", "/destinations/{arn+}", path_shape: "GetTopicRuleDestinationRequest",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Gets the fine grained logging options.
    #
    # Requires permission to access the
    # [GetV2LoggingOptions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_v2_logging_options, "GetV2LoggingOptions", ::AWS::IoT::GetV2LoggingOptionsRequest, ::AWS::IoT::GetV2LoggingOptionsResponse, "GET", "/v2LoggingOptions",
      errors: [InternalException, NotConfiguredException, ServiceUnavailableException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists the active violations for a given Device Defender security
    # profile.
    #
    # Requires permission to access the
    # [ListActiveViolations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_active_violations, "ListActiveViolations", ::AWS::IoT::ListActiveViolationsRequest, ::AWS::IoT::ListActiveViolationsResponse, "GET", "/active-violations",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the policies attached to the specified thing group.
    #
    # Requires permission to access the
    # [ListAttachedPolicies](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_attached_policies, "ListAttachedPolicies", ::AWS::IoT::ListAttachedPoliciesRequest, ::AWS::IoT::ListAttachedPoliciesResponse, "POST", "/attached-policies/{target}", path_shape: "ListAttachedPoliciesRequest",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the findings (results) of a Device Defender audit or of the
    # audits performed during a specified time period. (Findings are
    # retained for 90 days.)
    #
    # Requires permission to access the
    # [ListAuditFindings](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_audit_findings, "ListAuditFindings", ::AWS::IoT::ListAuditFindingsRequest, ::AWS::IoT::ListAuditFindingsResponse, "POST", "/audit/findings",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Gets the status of audit mitigation action tasks that were executed.
    #
    # Requires permission to access the
    # [ListAuditMitigationActionsExecutions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_audit_mitigation_actions_executions, "ListAuditMitigationActionsExecutions", ::AWS::IoT::ListAuditMitigationActionsExecutionsRequest, ::AWS::IoT::ListAuditMitigationActionsExecutionsResponse, "GET", "/audit/mitigationactions/executions",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Gets a list of audit mitigation action tasks that match the specified
    # filters.
    #
    # Requires permission to access the
    # [ListAuditMitigationActionsTasks](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_audit_mitigation_actions_tasks, "ListAuditMitigationActionsTasks", ::AWS::IoT::ListAuditMitigationActionsTasksRequest, ::AWS::IoT::ListAuditMitigationActionsTasksResponse, "GET", "/audit/mitigationactions/tasks",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Lists your Device Defender audit listings.
    #
    # Requires permission to access the
    # [ListAuditSuppressions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_audit_suppressions, "ListAuditSuppressions", ::AWS::IoT::ListAuditSuppressionsRequest, ::AWS::IoT::ListAuditSuppressionsResponse, "POST", "/audit/suppressions/list",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Lists the Device Defender audits that have been performed during a
    # given time period.
    #
    # Requires permission to access the
    # [ListAuditTasks](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_audit_tasks, "ListAuditTasks", ::AWS::IoT::ListAuditTasksRequest, ::AWS::IoT::ListAuditTasksResponse, "GET", "/audit/tasks",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Lists the authorizers registered in your account.
    #
    # Requires permission to access the
    # [ListAuthorizers](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_authorizers, "ListAuthorizers", ::AWS::IoT::ListAuthorizersRequest, ::AWS::IoT::ListAuthorizersResponse, "GET", "/authorizers",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the billing groups you have created.
    #
    # Requires permission to access the
    # [ListBillingGroups](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_billing_groups, "ListBillingGroups", ::AWS::IoT::ListBillingGroupsRequest, ::AWS::IoT::ListBillingGroupsResponse, "GET", "/billing-groups",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the CA certificates registered for your Amazon Web Services
    # account.
    #
    # The results are paginated with a default page size of 25. You can use
    # the returned marker to retrieve additional results.
    #
    # Requires permission to access the
    # [ListCACertificates](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_ca_certificates, "ListCACertificates", ::AWS::IoT::ListCACertificatesRequest, ::AWS::IoT::ListCACertificatesResponse, "GET", "/cacertificates",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists all your certificate providers in your Amazon Web Services
    # account.
    #
    # Requires permission to access the
    # [ListCertificateProviders](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_certificate_providers, "ListCertificateProviders", ::AWS::IoT::ListCertificateProvidersRequest, ::AWS::IoT::ListCertificateProvidersResponse, "GET", "/certificate-providers",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the certificates registered in your Amazon Web Services account.
    #
    # The results are paginated with a default page size of 25. You can use
    # the returned marker to retrieve additional results.
    #
    # Requires permission to access the
    # [ListCertificates](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_certificates, "ListCertificates", ::AWS::IoT::ListCertificatesRequest, ::AWS::IoT::ListCertificatesResponse, "GET", "/certificates",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # List the device certificates signed by the specified CA certificate.
    #
    # Requires permission to access the
    # [ListCertificatesByCA](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_certificates_by_ca, "ListCertificatesByCA", ::AWS::IoT::ListCertificatesByCARequest, ::AWS::IoT::ListCertificatesByCAResponse, "GET", "/certificates-by-ca/{caCertificateId}", path_shape: "ListCertificatesByCARequest",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # List all command executions.
    #
    # **Important:**
    #
    # - You must provide only the `startedTimeFilter` or the
    #   `completedTimeFilter` information. If you provide both time filters,
    #   the API will generate an error. You can use this information to
    #   retrieve a list of command executions within a specific timeframe.
    # - You must provide only the `commandArn` or the `thingArn` information
    #   depending on whether you want to list executions for a specific
    #   command or an IoT thing. If you provide both fields, the API will
    #   generate an error.
    #
    # For more information about considerations for using this API, see
    # [List command executions in your account
    # (CLI)](https://docs.aws.amazon.com/iot/latest/developerguide/iot-remote-command-execution-start-monitor.html#iot-remote-command-execution-list-cli).
    rest_operation list_command_executions, "ListCommandExecutions", ::AWS::IoT::ListCommandExecutionsRequest, ::AWS::IoT::ListCommandExecutionsResponse, "POST", "/command-executions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all commands in your account.
    rest_operation list_commands, "ListCommands", ::AWS::IoT::ListCommandsRequest, ::AWS::IoT::ListCommandsResponse, "GET", "/commands",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists your Device Defender detect custom metrics.
    #
    # Requires permission to access the
    # [ListCustomMetrics](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_custom_metrics, "ListCustomMetrics", ::AWS::IoT::ListCustomMetricsRequest, ::AWS::IoT::ListCustomMetricsResponse, "GET", "/custom-metrics",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists mitigation actions executions for a Device Defender ML Detect
    # Security Profile.
    #
    # Requires permission to access the
    # [ListDetectMitigationActionsExecutions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_detect_mitigation_actions_executions, "ListDetectMitigationActionsExecutions", ::AWS::IoT::ListDetectMitigationActionsExecutionsRequest, ::AWS::IoT::ListDetectMitigationActionsExecutionsResponse, "GET", "/detect/mitigationactions/executions",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # List of Device Defender ML Detect mitigation actions tasks.
    #
    # Requires permission to access the
    # [ListDetectMitigationActionsTasks](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_detect_mitigation_actions_tasks, "ListDetectMitigationActionsTasks", ::AWS::IoT::ListDetectMitigationActionsTasksRequest, ::AWS::IoT::ListDetectMitigationActionsTasksResponse, "GET", "/detect/mitigationactions/tasks",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # List the set of dimensions that are defined for your Amazon Web
    # Services accounts.
    #
    # Requires permission to access the
    # [ListDimensions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_dimensions, "ListDimensions", ::AWS::IoT::ListDimensionsRequest, ::AWS::IoT::ListDimensionsResponse, "GET", "/dimensions",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Gets a list of domain configurations for the user. This list is sorted
    # alphabetically by domain configuration name.
    #
    # Requires permission to access the
    # [ListDomainConfigurations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_domain_configurations, "ListDomainConfigurations", ::AWS::IoT::ListDomainConfigurationsRequest, ::AWS::IoT::ListDomainConfigurationsResponse, "GET", "/domainConfigurations",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists all your fleet metrics.
    #
    # Requires permission to access the
    # [ListFleetMetrics](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_fleet_metrics, "ListFleetMetrics", ::AWS::IoT::ListFleetMetricsRequest, ::AWS::IoT::ListFleetMetricsResponse, "GET", "/fleet-metrics",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the search indices.
    #
    # Requires permission to access the
    # [ListIndices](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_indices, "ListIndices", ::AWS::IoT::ListIndicesRequest, ::AWS::IoT::ListIndicesResponse, "GET", "/indices",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the job executions for a job.
    #
    # Requires permission to access the
    # [ListJobExecutionsForJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_job_executions_for_job, "ListJobExecutionsForJob", ::AWS::IoT::ListJobExecutionsForJobRequest, ::AWS::IoT::ListJobExecutionsForJobResponse, "GET", "/jobs/{jobId}/things", path_shape: "ListJobExecutionsForJobRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists the job executions for the specified thing.
    #
    # Requires permission to access the
    # [ListJobExecutionsForThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_job_executions_for_thing, "ListJobExecutionsForThing", ::AWS::IoT::ListJobExecutionsForThingRequest, ::AWS::IoT::ListJobExecutionsForThingResponse, "GET", "/things/{thingName}/jobs", path_shape: "ListJobExecutionsForThingRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists jobs.
    #
    # Requires permission to access the
    # [ListJobs](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_jobs, "ListJobs", ::AWS::IoT::ListJobsRequest, ::AWS::IoT::ListJobsResponse, "GET", "/jobs",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns a list of job templates.
    #
    # Requires permission to access the
    # [ListJobTemplates](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_job_templates, "ListJobTemplates", ::AWS::IoT::ListJobTemplatesRequest, ::AWS::IoT::ListJobTemplatesResponse, "GET", "/job-templates",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Returns a list of managed job templates.
    rest_operation list_managed_job_templates, "ListManagedJobTemplates", ::AWS::IoT::ListManagedJobTemplatesRequest, ::AWS::IoT::ListManagedJobTemplatesResponse, "GET", "/managed-job-templates",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the values reported for an IoT Device Defender metric
    # (device-side metric, cloud-side metric, or custom metric) by the given
    # thing during the specified time period.
    rest_operation list_metric_values, "ListMetricValues", ::AWS::IoT::ListMetricValuesRequest, ::AWS::IoT::ListMetricValuesResponse, "GET", "/metric-values",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets a list of all mitigation actions that match the specified filter
    # criteria.
    #
    # Requires permission to access the
    # [ListMitigationActions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_mitigation_actions, "ListMitigationActions", ::AWS::IoT::ListMitigationActionsRequest, ::AWS::IoT::ListMitigationActionsResponse, "GET", "/mitigationactions/actions",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Lists OTA updates.
    #
    # Requires permission to access the
    # [ListOTAUpdates](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_ota_updates, "ListOTAUpdates", ::AWS::IoT::ListOTAUpdatesRequest, ::AWS::IoT::ListOTAUpdatesResponse, "GET", "/otaUpdates",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists certificates that are being transferred but not yet accepted.
    #
    # Requires permission to access the
    # [ListOutgoingCertificates](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_outgoing_certificates, "ListOutgoingCertificates", ::AWS::IoT::ListOutgoingCertificatesRequest, ::AWS::IoT::ListOutgoingCertificatesResponse, "GET", "/certificates-out-going",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the software packages associated to the account.
    #
    # Requires permission to access the
    # [ListPackages](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_packages, "ListPackages", ::AWS::IoT::ListPackagesRequest, ::AWS::IoT::ListPackagesResponse, "GET", "/packages",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists the software package versions associated to the account.
    #
    # Requires permission to access the
    # [ListPackageVersions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_package_versions, "ListPackageVersions", ::AWS::IoT::ListPackageVersionsRequest, ::AWS::IoT::ListPackageVersionsResponse, "GET", "/packages/{packageName}/versions", path_shape: "ListPackageVersionsRequest",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists your policies.
    #
    # Requires permission to access the
    # [ListPolicies](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_policies, "ListPolicies", ::AWS::IoT::ListPoliciesRequest, ::AWS::IoT::ListPoliciesResponse, "GET", "/policies",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Deprecated.**
    #
    # Lists the principals associated with the specified policy.
    #
    # **Note:** This action is deprecated and works as expected for backward
    # compatibility, but we won't add enhancements. Use ListTargetsForPolicy
    # instead.
    #
    # Requires permission to access the
    # [ListPolicyPrincipals](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    @[Deprecated("deprecated")]
    rest_operation list_policy_principals, "ListPolicyPrincipals", ::AWS::IoT::ListPolicyPrincipalsRequest, ::AWS::IoT::ListPolicyPrincipalsResponse, "GET", "/policy-principals",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the versions of the specified policy and identifies the default
    # version.
    #
    # Requires permission to access the
    # [ListPolicyVersions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_policy_versions, "ListPolicyVersions", ::AWS::IoT::ListPolicyVersionsRequest, ::AWS::IoT::ListPolicyVersionsResponse, "GET", "/policies/{policyName}/version", path_shape: "ListPolicyVersionsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Deprecated.**
    #
    # Lists the policies attached to the specified principal. If you use an
    # Cognito identity, the ID must be in [AmazonCognito Identity
    # format](https://docs.aws.amazon.com/cognitoidentity/latest/APIReference/API_GetCredentialsForIdentity.html#API_GetCredentialsForIdentity_RequestSyntax).
    #
    # **Note:** This action is deprecated and works as expected for backward
    # compatibility, but we won't add enhancements. Use ListAttachedPolicies
    # instead.
    #
    # Requires permission to access the
    # [ListPrincipalPolicies](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    @[Deprecated("deprecated")]
    rest_operation list_principal_policies, "ListPrincipalPolicies", ::AWS::IoT::ListPrincipalPoliciesRequest, ::AWS::IoT::ListPrincipalPoliciesResponse, "GET", "/principal-policies",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the things associated with the specified principal. A principal
    # can be X.509 			certificates, IAM users, groups, and roles, Amazon
    # Cognito identities or federated 			identities.
    #
    # Requires permission to access the
    # [ListPrincipalThings](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_principal_things, "ListPrincipalThings", ::AWS::IoT::ListPrincipalThingsRequest, ::AWS::IoT::ListPrincipalThingsResponse, "GET", "/principals/things",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the things associated with the specified principal. A principal
    # can be an X.509 			certificate or an Amazon Cognito ID.
    #
    # Requires permission to access the
    # [ListPrincipalThings](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_principal_things_v2, "ListPrincipalThingsV2", ::AWS::IoT::ListPrincipalThingsV2Request, ::AWS::IoT::ListPrincipalThingsV2Response, "GET", "/principals/things-v2",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the provisioning templates in your Amazon Web Services account.
    #
    # Requires permission to access the
    # [ListProvisioningTemplates](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_provisioning_templates, "ListProvisioningTemplates", ::AWS::IoT::ListProvisioningTemplatesRequest, ::AWS::IoT::ListProvisioningTemplatesResponse, "GET", "/provisioning-templates",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, UnauthorizedException]

    # A list of provisioning template versions.
    #
    # Requires permission to access the
    # [ListProvisioningTemplateVersions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_provisioning_template_versions, "ListProvisioningTemplateVersions", ::AWS::IoT::ListProvisioningTemplateVersionsRequest, ::AWS::IoT::ListProvisioningTemplateVersionsResponse, "GET", "/provisioning-templates/{templateName}/versions", path_shape: "ListProvisioningTemplateVersionsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # The related resources of an Audit finding. The following resources can
    # be returned from calling this API:
    #
    # - DEVICE_CERTIFICATE
    # - CA_CERTIFICATE
    # - IOT_POLICY
    # - COGNITO_IDENTITY_POOL
    # - CLIENT_ID
    # - ACCOUNT_SETTINGS
    # - ROLE_ALIAS
    # - IAM_ROLE
    # - ISSUER_CERTIFICATE
    #
    # **Note:**
    #
    # This API is similar to DescribeAuditFinding's
    # [RelatedResources](https://docs.aws.amazon.com/iot/latest/apireference/API_DescribeAuditFinding.html)
    # but provides pagination and is not limited to 10 resources. When
    # calling
    # [DescribeAuditFinding](https://docs.aws.amazon.com/iot/latest/apireference/API_DescribeAuditFinding.html)
    # for the intermediate CA revoked for active device certificates check,
    # RelatedResources will not be populated. You must use this API,
    # ListRelatedResourcesForAuditFinding, to list the certificates.
    rest_operation list_related_resources_for_audit_finding, "ListRelatedResourcesForAuditFinding", ::AWS::IoT::ListRelatedResourcesForAuditFindingRequest, ::AWS::IoT::ListRelatedResourcesForAuditFindingResponse, "GET", "/audit/relatedResources",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the role aliases registered in your account.
    #
    # Requires permission to access the
    # [ListRoleAliases](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_role_aliases, "ListRoleAliases", ::AWS::IoT::ListRoleAliasesRequest, ::AWS::IoT::ListRoleAliasesResponse, "GET", "/role-aliases",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # The validation results for all software bill of materials (SBOM)
    # attached to a specific software package version.
    #
    # Requires permission to access the
    # [ListSbomValidationResults](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_sbom_validation_results, "ListSbomValidationResults", ::AWS::IoT::ListSbomValidationResultsRequest, ::AWS::IoT::ListSbomValidationResultsResponse, "GET", "/packages/{packageName}/versions/{versionName}/sbom-validation-results", path_shape: "ListSbomValidationResultsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all of your scheduled audits.
    #
    # Requires permission to access the
    # [ListScheduledAudits](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_scheduled_audits, "ListScheduledAudits", ::AWS::IoT::ListScheduledAuditsRequest, ::AWS::IoT::ListScheduledAuditsResponse, "GET", "/audit/scheduledaudits",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists the Device Defender security profiles you've created. You can
    # filter security profiles by dimension or custom metric.
    #
    # Requires permission to access the
    # [ListSecurityProfiles](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Note:**
    #
    # `dimensionName` and `metricName` cannot be used in the same request.
    rest_operation list_security_profiles, "ListSecurityProfiles", ::AWS::IoT::ListSecurityProfilesRequest, ::AWS::IoT::ListSecurityProfilesResponse, "GET", "/security-profiles",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists the Device Defender security profiles attached to a target
    # (thing group).
    #
    # Requires permission to access the
    # [ListSecurityProfilesForTarget](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_security_profiles_for_target, "ListSecurityProfilesForTarget", ::AWS::IoT::ListSecurityProfilesForTargetRequest, ::AWS::IoT::ListSecurityProfilesForTargetResponse, "GET", "/security-profiles-for-target",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all of the streams in your Amazon Web Services account.
    #
    # Requires permission to access the
    # [ListStreams](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_streams, "ListStreams", ::AWS::IoT::ListStreamsRequest, ::AWS::IoT::ListStreamsResponse, "GET", "/streams",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the tags (metadata) you have assigned to the resource.
    #
    # Requires permission to access the
    # [ListTagsForResource](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoT::ListTagsForResourceRequest, ::AWS::IoT::ListTagsForResourceResponse, "GET", "/tags",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # List targets for the specified policy.
    #
    # Requires permission to access the
    # [ListTargetsForPolicy](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_targets_for_policy, "ListTargetsForPolicy", ::AWS::IoT::ListTargetsForPolicyRequest, ::AWS::IoT::ListTargetsForPolicyResponse, "POST", "/policy-targets/{policyName}", path_shape: "ListTargetsForPolicyRequest",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists the targets (thing groups) associated with a given Device
    # Defender security profile.
    #
    # Requires permission to access the
    # [ListTargetsForSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_targets_for_security_profile, "ListTargetsForSecurityProfile", ::AWS::IoT::ListTargetsForSecurityProfileRequest, ::AWS::IoT::ListTargetsForSecurityProfileResponse, "GET", "/security-profiles/{securityProfileName}/targets", path_shape: "ListTargetsForSecurityProfileRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # List the thing groups in your account.
    #
    # Requires permission to access the
    # [ListThingGroups](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_thing_groups, "ListThingGroups", ::AWS::IoT::ListThingGroupsRequest, ::AWS::IoT::ListThingGroupsResponse, "GET", "/thing-groups",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # List the thing groups to which the specified thing belongs.
    #
    # Requires permission to access the
    # [ListThingGroupsForThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_thing_groups_for_thing, "ListThingGroupsForThing", ::AWS::IoT::ListThingGroupsForThingRequest, ::AWS::IoT::ListThingGroupsForThingResponse, "GET", "/things/{thingName}/thing-groups", path_shape: "ListThingGroupsForThingRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the principals associated with the specified thing. A principal
    # can be X.509 			certificates, IAM users, groups, and roles, Amazon
    # Cognito identities or federated 			identities.
    #
    # Requires permission to access the
    # [ListThingPrincipals](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_thing_principals, "ListThingPrincipals", ::AWS::IoT::ListThingPrincipalsRequest, ::AWS::IoT::ListThingPrincipalsResponse, "GET", "/things/{thingName}/principals", path_shape: "ListThingPrincipalsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the principals associated with the specified thing. A principal
    # can be an X.509 			certificate or an Amazon Cognito ID.
    #
    # Requires permission to access the
    # [ListThingPrincipals](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_thing_principals_v2, "ListThingPrincipalsV2", ::AWS::IoT::ListThingPrincipalsV2Request, ::AWS::IoT::ListThingPrincipalsV2Response, "GET", "/things/{thingName}/principals-v2", path_shape: "ListThingPrincipalsV2Request",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Information about the thing registration tasks.
    rest_operation list_thing_registration_task_reports, "ListThingRegistrationTaskReports", ::AWS::IoT::ListThingRegistrationTaskReportsRequest, ::AWS::IoT::ListThingRegistrationTaskReportsResponse, "GET", "/thing-registration-tasks/{taskId}/reports", path_shape: "ListThingRegistrationTaskReportsRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, UnauthorizedException]

    # List bulk thing provisioning tasks.
    #
    # Requires permission to access the
    # [ListThingRegistrationTasks](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_thing_registration_tasks, "ListThingRegistrationTasks", ::AWS::IoT::ListThingRegistrationTasksRequest, ::AWS::IoT::ListThingRegistrationTasksResponse, "GET", "/thing-registration-tasks",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, UnauthorizedException]

    # Lists your things. Use the **attributeName** and **attributeValue**
    # parameters to filter your things. For example, 			calling `ListThings`
    # with attributeName=Color and attributeValue=Red 			retrieves all
    # things in the registry that contain an attribute **Color** with the
    # value **Red**. For more 			information, see [List
    # Things](https://docs.aws.amazon.com/iot/latest/developerguide/thing-registry.html#list-things)
    # from the *Amazon Web Services IoT Core Developer 				Guide*.
    #
    # Requires permission to access the
    # [ListThings](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Note:**
    #
    # You will not be charged for calling this API if an `Access denied`
    # error is returned. You will also not be charged if no attributes or
    # pagination token was provided in request and no pagination token and
    # no results were returned.
    rest_operation list_things, "ListThings", ::AWS::IoT::ListThingsRequest, ::AWS::IoT::ListThingsResponse, "GET", "/things",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists the things you have added to the given billing group.
    #
    # Requires permission to access the
    # [ListThingsInBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_things_in_billing_group, "ListThingsInBillingGroup", ::AWS::IoT::ListThingsInBillingGroupRequest, ::AWS::IoT::ListThingsInBillingGroupResponse, "GET", "/billing-groups/{billingGroupName}/things", path_shape: "ListThingsInBillingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the things in the specified group.
    #
    # Requires permission to access the
    # [ListThingsInThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_things_in_thing_group, "ListThingsInThingGroup", ::AWS::IoT::ListThingsInThingGroupRequest, ::AWS::IoT::ListThingsInThingGroupResponse, "GET", "/thing-groups/{thingGroupName}/things", path_shape: "ListThingsInThingGroupRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the existing thing types.
    #
    # Requires permission to access the
    # [ListThingTypes](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_thing_types, "ListThingTypes", ::AWS::IoT::ListThingTypesRequest, ::AWS::IoT::ListThingTypesResponse, "GET", "/thing-types",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists all the topic rule destinations in your Amazon Web Services
    # account.
    #
    # Requires permission to access the
    # [ListTopicRuleDestinations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_topic_rule_destinations, "ListTopicRuleDestinations", ::AWS::IoT::ListTopicRuleDestinationsRequest, ::AWS::IoT::ListTopicRuleDestinationsResponse, "GET", "/destinations",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Lists the rules for the specific topic.
    #
    # Requires permission to access the
    # [ListTopicRules](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_topic_rules, "ListTopicRules", ::AWS::IoT::ListTopicRulesRequest, ::AWS::IoT::ListTopicRulesResponse, "GET", "/rules",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # Lists logging levels.
    #
    # Requires permission to access the
    # [ListV2LoggingLevels](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_v2_logging_levels, "ListV2LoggingLevels", ::AWS::IoT::ListV2LoggingLevelsRequest, ::AWS::IoT::ListV2LoggingLevelsResponse, "GET", "/v2LoggingLevel",
      errors: [InternalException, InvalidRequestException, NotConfiguredException, ServiceUnavailableException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Lists the Device Defender security profile violations discovered
    # during the given time period. You can use filters to limit the results
    # to those alerts issued for a particular security profile, behavior, or
    # thing (device).
    #
    # Requires permission to access the
    # [ListViolationEvents](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_violation_events, "ListViolationEvents", ::AWS::IoT::ListViolationEventsRequest, ::AWS::IoT::ListViolationEventsResponse, "GET", "/violation-events",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Set a verification state and provide a description of that
    # verification state on a violation (detect alarm).
    rest_operation put_verification_state_on_violation, "PutVerificationStateOnViolation", ::AWS::IoT::PutVerificationStateOnViolationRequest, ::AWS::IoT::PutVerificationStateOnViolationResponse, "POST", "/violations/verification-state/{violationId}", path_shape: "PutVerificationStateOnViolationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Registers a CA certificate with Amazon Web Services IoT Core. There is
    # no limit to the number of CA certificates you can register in your
    # Amazon Web Services account. You can register up to 10 CA certificates
    # with the same `CA subject field` per Amazon Web Services account.
    #
    # Requires permission to access the
    # [RegisterCACertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation register_ca_certificate, "RegisterCACertificate", ::AWS::IoT::RegisterCACertificateRequest, ::AWS::IoT::RegisterCACertificateResponse, "POST", "/cacertificate",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateValidationException, InternalFailureException, InvalidRequestException, LimitExceededException, RegistrationCodeValidationException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Registers a device certificate with IoT in the same [certificate
    # mode](https://docs.aws.amazon.com/iot/latest/apireference/API_CertificateDescription.html#iot-Type-CertificateDescription-certificateMode)
    # as the signing CA. If you have more than one CA certificate that has
    # the same subject field, you must specify the CA certificate that was
    # used to sign the device certificate being registered.
    #
    # Requires permission to access the
    # [RegisterCertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation register_certificate, "RegisterCertificate", ::AWS::IoT::RegisterCertificateRequest, ::AWS::IoT::RegisterCertificateResponse, "POST", "/certificate/register",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateConflictException, CertificateStateException, CertificateValidationException, InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Register a certificate that does not have a certificate authority
    # (CA). For supported certificates, consult [Certificate signing
    # algorithms supported by
    # IoT](https://docs.aws.amazon.com/iot/latest/developerguide/x509-client-certs.html#x509-cert-algorithms).
    rest_operation register_certificate_without_ca, "RegisterCertificateWithoutCA", ::AWS::IoT::RegisterCertificateWithoutCARequest, ::AWS::IoT::RegisterCertificateWithoutCAResponse, "POST", "/certificate/register-no-ca",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateStateException, CertificateValidationException, InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Provisions a thing in the device registry. RegisterThing calls other
    # IoT control plane APIs. These calls might exceed your account level
    # [IoT Throttling
    # Limits](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html#limits_iot)
    # and cause throttle errors. Please contact [Amazon Web Services
    # Customer Support](https://console.aws.amazon.com/support/home) to
    # raise your throttling limits if necessary.
    #
    # Requires permission to access the
    # [RegisterThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation register_thing, "RegisterThing", ::AWS::IoT::RegisterThingRequest, ::AWS::IoT::RegisterThingResponse, "POST", "/things",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalFailureException, InvalidRequestException, ResourceRegistrationFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Rejects a pending certificate transfer. After IoT rejects a
    # certificate transfer, the certificate status changes from
    # **PENDING_TRANSFER** to **INACTIVE**.
    #
    # To check for pending certificate transfers, call ListCertificates to
    # enumerate your certificates.
    #
    # This operation can only be called by the transfer destination. After
    # it is called, the certificate will be returned to the source's account
    # in the INACTIVE state.
    #
    # Requires permission to access the
    # [RejectCertificateTransfer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation reject_certificate_transfer, "RejectCertificateTransfer", ::AWS::IoT::RejectCertificateTransferRequest, nil, "PATCH", "/reject-certificate-transfer/{certificateId}", return_type: Nil, path_shape: "RejectCertificateTransferRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, TransferAlreadyCompletedException, UnauthorizedException]

    # Removes the given thing from the billing group.
    #
    # Requires permission to access the
    # [RemoveThingFromBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Note:**
    #
    # This call is asynchronous. It might take several seconds for the
    # detachment to propagate.
    rest_operation remove_thing_from_billing_group, "RemoveThingFromBillingGroup", ::AWS::IoT::RemoveThingFromBillingGroupRequest, ::AWS::IoT::RemoveThingFromBillingGroupResponse, "PUT", "/billing-groups/removeThingFromBillingGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Remove the specified thing from the specified group.
    #
    # You must specify either a `thingGroupArn` or a 			`thingGroupName` to
    # identify the thing group and 			either a `thingArn` or a `thingName`
    # to 			identify the thing to remove from the thing group.
    #
    # Requires permission to access the
    # [RemoveThingFromThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation remove_thing_from_thing_group, "RemoveThingFromThingGroup", ::AWS::IoT::RemoveThingFromThingGroupRequest, ::AWS::IoT::RemoveThingFromThingGroupResponse, "PUT", "/thing-groups/removeThingFromThingGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Replaces the rule. You must specify all parameters for the new rule.
    # Creating rules is an administrator-level action. Any user who has
    # permission to create rules will be able to access data processed by
    # the rule.
    #
    # Requires permission to access the
    # [ReplaceTopicRule](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation replace_topic_rule, "ReplaceTopicRule", ::AWS::IoT::ReplaceTopicRuleRequest, nil, "PATCH", "/rules/{ruleName}", return_type: Nil, path_shape: "ReplaceTopicRuleRequest",
      body: (input.topic_rule_payload.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, SqlParseException, UnauthorizedException]

    # Searches the specified index.
    #
    # If a device has never connected to IoT Core or was disconnected for
    # more than 1 hour before fleet indexing's
    # `thingConnectivityIndexingMode` was enabled, the `connectivity` object
    # for this device in the response will have the `connected` field set to
    # `false` with no additional session details.
    #
    # Requires permission to access the
    # [SearchIndex](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation search_index, "SearchIndex", ::AWS::IoT::SearchIndexRequest, ::AWS::IoT::SearchIndexResponse, "POST", "/indices/search",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Sets the default authorizer. This will be used if a websocket
    # connection is made without specifying an authorizer.
    #
    # Requires permission to access the
    # [SetDefaultAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation set_default_authorizer, "SetDefaultAuthorizer", ::AWS::IoT::SetDefaultAuthorizerRequest, ::AWS::IoT::SetDefaultAuthorizerResponse, "POST", "/default-authorizer",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Sets the specified version of the specified policy as the policy's
    # default (operative) version. This action affects all certificates to
    # which the policy is attached. To list the principals the policy is
    # attached to, use the ListPrincipalPolicies action.
    #
    # Requires permission to access the
    # [SetDefaultPolicyVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation set_default_policy_version, "SetDefaultPolicyVersion", ::AWS::IoT::SetDefaultPolicyVersionRequest, nil, "PATCH", "/policies/{policyName}/version/{policyVersionId}", return_type: Nil, path_shape: "SetDefaultPolicyVersionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Sets the logging options.
    #
    # NOTE: use of this command is not recommended. Use
    # `SetV2LoggingOptions` instead.
    #
    # Requires permission to access the
    # [SetLoggingOptions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation set_logging_options, "SetLoggingOptions", ::AWS::IoT::SetLoggingOptionsRequest, nil, "POST", "/loggingOptions", return_type: Nil,
      body: (input.logging_options_payload.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException]

    # Sets the logging level.
    #
    # Requires permission to access the
    # [SetV2LoggingLevel](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation set_v2_logging_level, "SetV2LoggingLevel", ::AWS::IoT::SetV2LoggingLevelRequest, nil, "POST", "/v2LoggingLevel", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidRequestException, LimitExceededException, NotConfiguredException, ServiceUnavailableException]

    # Sets the logging options for the V2 logging service.
    #
    # Requires permission to access the
    # [SetV2LoggingOptions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation set_v2_logging_options, "SetV2LoggingOptions", ::AWS::IoT::SetV2LoggingOptionsRequest, nil, "POST", "/v2LoggingOptions", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidRequestException, ServiceUnavailableException]

    # Starts a task that applies a set of mitigation actions to the
    # specified target.
    #
    # Requires permission to access the
    # [StartAuditMitigationActionsTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation start_audit_mitigation_actions_task, "StartAuditMitigationActionsTask", ::AWS::IoT::StartAuditMitigationActionsTaskRequest, ::AWS::IoT::StartAuditMitigationActionsTaskResponse, "POST", "/audit/mitigationactions/tasks/{taskId}", path_shape: "StartAuditMitigationActionsTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, TaskAlreadyExistsException, ThrottlingException],
      idempotency_token: true

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Starts a Device Defender ML Detect mitigation actions task.
    #
    # Requires permission to access the
    # [StartDetectMitigationActionsTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation start_detect_mitigation_actions_task, "StartDetectMitigationActionsTask", ::AWS::IoT::StartDetectMitigationActionsTaskRequest, ::AWS::IoT::StartDetectMitigationActionsTaskResponse, "PUT", "/detect/mitigationactions/tasks/{taskId}", path_shape: "StartDetectMitigationActionsTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, TaskAlreadyExistsException, ThrottlingException],
      idempotency_token: true

    # Starts an on-demand Device Defender audit.
    #
    # Requires permission to access the
    # [StartOnDemandAuditTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation start_on_demand_audit_task, "StartOnDemandAuditTask", ::AWS::IoT::StartOnDemandAuditTaskRequest, ::AWS::IoT::StartOnDemandAuditTaskResponse, "POST", "/audit/tasks",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates a bulk thing provisioning task.
    #
    # Requires permission to access the
    # [StartThingRegistrationTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation start_thing_registration_task, "StartThingRegistrationTask", ::AWS::IoT::StartThingRegistrationTaskRequest, ::AWS::IoT::StartThingRegistrationTaskResponse, "POST", "/thing-registration-tasks",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException, UnauthorizedException]

    # Cancels a bulk thing provisioning task.
    #
    # Requires permission to access the
    # [StopThingRegistrationTask](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation stop_thing_registration_task, "StopThingRegistrationTask", ::AWS::IoT::StopThingRegistrationTaskRequest, ::AWS::IoT::StopThingRegistrationTaskResponse, "PUT", "/thing-registration-tasks/{taskId}/cancel", path_shape: "StopThingRegistrationTaskRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Adds to or modifies the tags of the given resource. Tags are metadata
    # which can be 			used to manage a resource.
    #
    # Requires permission to access the
    # [TagResource](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation tag_resource, "TagResource", ::AWS::IoT::TagResourceRequest, ::AWS::IoT::TagResourceResponse, "POST", "/tags",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Tests if a specified principal is authorized to perform an IoT action
    # on a specified resource. Use this to test and debug the authorization
    # behavior of devices that connect to the IoT device gateway.
    #
    # Requires permission to access the
    # [TestAuthorization](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation test_authorization, "TestAuthorization", ::AWS::IoT::TestAuthorizationRequest, ::AWS::IoT::TestAuthorizationResponse, "POST", "/test-authorization",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Tests a custom authorization behavior by invoking a specified custom
    # authorizer. Use this to test and debug the custom authorization
    # behavior of devices that connect to the IoT device gateway.
    #
    # Requires permission to access the
    # [TestInvokeAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation test_invoke_authorizer, "TestInvokeAuthorizer", ::AWS::IoT::TestInvokeAuthorizerRequest, ::AWS::IoT::TestInvokeAuthorizerResponse, "POST", "/authorizer/{authorizerName}/test", path_shape: "TestInvokeAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, InvalidResponseException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Transfers the specified certificate to the specified Amazon Web
    # Services account.
    #
    # Requires permission to access the
    # [TransferCertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # You can cancel the transfer until it is accepted by the recipient.
    #
    # No notification is sent to the transfer destination's account. The
    # caller is responsible for notifying the transfer target.
    #
    # The certificate being transferred must not be in the `ACTIVE` state.
    # You can use the UpdateCertificate action to deactivate it.
    #
    # The certificate must not have any policies attached to it. You can use
    # the DetachPolicy action to detach them.
    #
    # **Customer managed key behavior:** When you use a customer managed key
    # to encrypt your data and then transfer the certificate to a customer
    # in a different account using the `TransferCertificate` operation, the
    # certificates will no longer be encrypted by their customer managed key
    # configuration. During the transfer process, certificates are encrypted
    # using Amazon Web Services IoT Core owned keys.
    #
    # While a certificate is in the **PENDING_TRANSFER** state, it's always
    # protected by Amazon Web Services IoT Core owned keys, regardless of
    # the customer managed key configuration of either the source or
    # destination account.
    #
    # Once the transfer is completed through AcceptCertificateTransfer,
    # RejectCertificateTransfer, or CancelCertificateTransfer, the
    # certificate will be protected by the customer managed key
    # configuration of the account that owns the certificate after the
    # transfer operation:
    #
    # - If the transfer is accepted: The certificate is encrypted by the
    #   target account's customer managed key configuration.
    # - If the transfer is rejected or cancelled: The certificate is
    #   protected by the source account's customer managed key
    #   configuration.
    rest_operation transfer_certificate, "TransferCertificate", ::AWS::IoT::TransferCertificateRequest, ::AWS::IoT::TransferCertificateResponse, "PATCH", "/transfer-certificate/{certificateId}", path_shape: "TransferCertificateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateStateException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, TransferConflictException, UnauthorizedException]

    # Removes the given tags (metadata) from the resource.
    #
    # Requires permission to access the
    # [UntagResource](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation untag_resource, "UntagResource", ::AWS::IoT::UntagResourceRequest, ::AWS::IoT::UntagResourceResponse, "POST", "/untag",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Configures or reconfigures the Device Defender audit settings for this
    # account. Settings include how audit notifications are sent and which
    # audit checks are enabled or disabled.
    #
    # Requires permission to access the
    # [UpdateAccountAuditConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_account_audit_configuration, "UpdateAccountAuditConfiguration", ::AWS::IoT::UpdateAccountAuditConfigurationRequest, ::AWS::IoT::UpdateAccountAuditConfigurationResponse, "PATCH", "/audit/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Updates a Device Defender audit suppression.
    rest_operation update_audit_suppression, "UpdateAuditSuppression", ::AWS::IoT::UpdateAuditSuppressionRequest, ::AWS::IoT::UpdateAuditSuppressionResponse, "PATCH", "/audit/suppressions/update",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates an authorizer.
    #
    # Requires permission to access the
    # [UpdateAuthorizer](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_authorizer, "UpdateAuthorizer", ::AWS::IoT::UpdateAuthorizerRequest, ::AWS::IoT::UpdateAuthorizerResponse, "PUT", "/authorizer/{authorizerName}", path_shape: "UpdateAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates information about the billing group.
    #
    # Requires permission to access the
    # [UpdateBillingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_billing_group, "UpdateBillingGroup", ::AWS::IoT::UpdateBillingGroupRequest, ::AWS::IoT::UpdateBillingGroupResponse, "PATCH", "/billing-groups/{billingGroupName}", path_shape: "UpdateBillingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, VersionConflictException]

    # Updates a registered CA certificate.
    #
    # Requires permission to access the
    # [UpdateCACertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_ca_certificate, "UpdateCACertificate", ::AWS::IoT::UpdateCACertificateRequest, nil, "PUT", "/cacertificate/{certificateId}", return_type: Nil, path_shape: "UpdateCACertificateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates the status of the specified certificate. This operation is
    # idempotent.
    #
    # Requires permission to access the
    # [UpdateCertificate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # Certificates must be in the ACTIVE state to authenticate devices that
    # use a certificate to connect to IoT.
    #
    # Within a few minutes of updating a certificate from the ACTIVE state
    # to any other state, IoT disconnects all devices that used that
    # certificate to connect. Devices cannot use a certificate that is not
    # in the ACTIVE state to reconnect.
    rest_operation update_certificate, "UpdateCertificate", ::AWS::IoT::UpdateCertificateRequest, nil, "PUT", "/certificates/{certificateId}", return_type: Nil, path_shape: "UpdateCertificateRequest",
      errors: [CertificateStateException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates a certificate provider.
    #
    # Requires permission to access the
    # [UpdateCertificateProvider](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_certificate_provider, "UpdateCertificateProvider", ::AWS::IoT::UpdateCertificateProviderRequest, ::AWS::IoT::UpdateCertificateProviderResponse, "PUT", "/certificate-providers/{certificateProviderName}", path_shape: "UpdateCertificateProviderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Update information about a command or mark a command for deprecation.
    rest_operation update_command, "UpdateCommand", ::AWS::IoT::UpdateCommandRequest, ::AWS::IoT::UpdateCommandResponse, "PATCH", "/commands/{commandId}", path_shape: "UpdateCommandRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Updates a Device Defender detect custom metric.
    #
    # Requires permission to access the
    # [UpdateCustomMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_custom_metric, "UpdateCustomMetric", ::AWS::IoT::UpdateCustomMetricRequest, ::AWS::IoT::UpdateCustomMetricResponse, "PATCH", "/custom-metric/{metricName}", path_shape: "UpdateCustomMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Updates the definition for a dimension. You cannot change the type of
    # a dimension after it is created (you can delete it and recreate it).
    #
    # Requires permission to access the
    # [UpdateDimension](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_dimension, "UpdateDimension", ::AWS::IoT::UpdateDimensionRequest, ::AWS::IoT::UpdateDimensionResponse, "PATCH", "/dimensions/{name}", path_shape: "UpdateDimensionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates values stored in the domain configuration. Domain
    # configurations for default endpoints can't be updated.
    #
    # Requires permission to access the
    # [UpdateDomainConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_domain_configuration, "UpdateDomainConfiguration", ::AWS::IoT::UpdateDomainConfigurationRequest, ::AWS::IoT::UpdateDomainConfigurationResponse, "PUT", "/domainConfigurations/{domainConfigurationName}", path_shape: "UpdateDomainConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateValidationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates a dynamic thing group.
    #
    # Requires permission to access the
    # [UpdateDynamicThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_dynamic_thing_group, "UpdateDynamicThingGroup", ::AWS::IoT::UpdateDynamicThingGroupRequest, ::AWS::IoT::UpdateDynamicThingGroupResponse, "PATCH", "/dynamic-thing-groups/{thingGroupName}", path_shape: "UpdateDynamicThingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, VersionConflictException]

    # Updates the encryption configuration. By default, Amazon Web Services
    # IoT Core encrypts your data at rest using Amazon Web Services owned
    # keys. Amazon Web Services IoT Core also supports symmetric customer
    # managed keys from Key Management Service (KMS). With customer managed
    # keys, you create, own, and manage the KMS keys in your Amazon Web
    # Services account.
    #
    # Before using this API, you must set up permissions for Amazon Web
    # Services IoT Core to access KMS. For more information, see [Data
    # encryption at
    # rest](https://docs.aws.amazon.com/iot/latest/developerguide/encryption-at-rest.html)
    # in the *Amazon Web Services IoT Core Developer Guide*.
    rest_operation update_encryption_configuration, "UpdateEncryptionConfiguration", ::AWS::IoT::UpdateEncryptionConfigurationRequest, ::AWS::IoT::UpdateEncryptionConfigurationResponse, "PATCH", "/encryption-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates the event configurations.
    #
    # Requires permission to access the
    # [UpdateEventConfigurations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_event_configurations, "UpdateEventConfigurations", ::AWS::IoT::UpdateEventConfigurationsRequest, ::AWS::IoT::UpdateEventConfigurationsResponse, "PATCH", "/event-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # Updates the data for a fleet metric.
    #
    # Requires permission to access the
    # [UpdateFleetMetric](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_fleet_metric, "UpdateFleetMetric", ::AWS::IoT::UpdateFleetMetricRequest, nil, "PATCH", "/fleet-metric/{metricName}", return_type: Nil, path_shape: "UpdateFleetMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [IndexNotReadyException, InternalFailureException, InvalidAggregationException, InvalidQueryException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, VersionConflictException]

    # Updates the search configuration.
    #
    # Requires permission to access the
    # [UpdateIndexingConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_indexing_configuration, "UpdateIndexingConfiguration", ::AWS::IoT::UpdateIndexingConfigurationRequest, ::AWS::IoT::UpdateIndexingConfigurationResponse, "POST", "/indexing/config",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates supported fields of the specified job.
    #
    # Requires permission to access the
    # [UpdateJob](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_job, "UpdateJob", ::AWS::IoT::UpdateJobRequest, nil, "PATCH", "/jobs/{jobId}", return_type: Nil, path_shape: "UpdateJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Updates the definition for the specified mitigation action.
    #
    # Requires permission to access the
    # [UpdateMitigationAction](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_mitigation_action, "UpdateMitigationAction", ::AWS::IoT::UpdateMitigationActionRequest, ::AWS::IoT::UpdateMitigationActionResponse, "PATCH", "/mitigationactions/actions/{actionName}", path_shape: "UpdateMitigationActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the supported fields for a specific software package.
    #
    # Requires permission to access the
    # [UpdatePackage](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # and
    # [GetIndexingConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # actions.
    rest_operation update_package, "UpdatePackage", ::AWS::IoT::UpdatePackageRequest, ::AWS::IoT::UpdatePackageResponse, "PATCH", "/packages/{packageName}", path_shape: "UpdatePackageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the software package configuration.
    #
    # Requires permission to access the
    # [UpdatePackageConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # and
    # [iam:PassRole](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html)
    # actions.
    rest_operation update_package_configuration, "UpdatePackageConfiguration", ::AWS::IoT::UpdatePackageConfigurationRequest, ::AWS::IoT::UpdatePackageConfigurationResponse, "PATCH", "/package-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the supported fields for a specific package version.
    #
    # Requires permission to access the
    # [UpdatePackageVersion](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # and
    # [GetIndexingConfiguration](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # actions.
    rest_operation update_package_version, "UpdatePackageVersion", ::AWS::IoT::UpdatePackageVersionRequest, ::AWS::IoT::UpdatePackageVersionResponse, "PATCH", "/packages/{packageName}/versions/{versionName}", path_shape: "UpdatePackageVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates a provisioning template.
    #
    # Requires permission to access the
    # [UpdateProvisioningTemplate](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_provisioning_template, "UpdateProvisioningTemplate", ::AWS::IoT::UpdateProvisioningTemplateRequest, ::AWS::IoT::UpdateProvisioningTemplateResponse, "PATCH", "/provisioning-templates/{templateName}", path_shape: "UpdateProvisioningTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, UnauthorizedException]

    # Updates a role alias.
    #
    # Requires permission to access the
    # [UpdateRoleAlias](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Important:**
    #
    # The value of
    # [`credentialDurationSeconds`](https://docs.aws.amazon.com/iot/latest/apireference/API_UpdateRoleAlias.html#iot-UpdateRoleAlias-request-credentialDurationSeconds)
    # must be less than or equal to the maximum session duration of the IAM
    # role that the role alias references. For more information, see
    # [Modifying a role maximum session duration (Amazon Web Services
    # API)](https://docs.aws.amazon.com/IAM/latest/UserGuide/roles-managingrole-editing-api.html#roles-modify_max-session-duration-api)
    # from the Amazon Web Services Identity and Access Management User
    # Guide.
    rest_operation update_role_alias, "UpdateRoleAlias", ::AWS::IoT::UpdateRoleAliasRequest, ::AWS::IoT::UpdateRoleAliasResponse, "PUT", "/role-aliases/{roleAlias}", path_shape: "UpdateRoleAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates a scheduled audit, including which checks are performed and
    # how often the audit takes place.
    #
    # Requires permission to access the
    # [UpdateScheduledAudit](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_scheduled_audit, "UpdateScheduledAudit", ::AWS::IoT::UpdateScheduledAuditRequest, ::AWS::IoT::UpdateScheduledAuditResponse, "PATCH", "/audit/scheduledaudits/{scheduledAuditName}", path_shape: "UpdateScheduledAuditRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Updates a Device Defender security profile.
    #
    # Requires permission to access the
    # [UpdateSecurityProfile](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_security_profile, "UpdateSecurityProfile", ::AWS::IoT::UpdateSecurityProfileRequest, ::AWS::IoT::UpdateSecurityProfileResponse, "PATCH", "/security-profiles/{securityProfileName}", path_shape: "UpdateSecurityProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, VersionConflictException]

    # Updates an existing stream. The stream version will be incremented by
    # one.
    #
    # Requires permission to access the
    # [UpdateStream](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_stream, "UpdateStream", ::AWS::IoT::UpdateStreamRequest, ::AWS::IoT::UpdateStreamResponse, "PUT", "/streams/{streamId}", path_shape: "UpdateStreamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates the data for a thing.
    #
    # Requires permission to access the
    # [UpdateThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_thing, "UpdateThing", ::AWS::IoT::UpdateThingRequest, ::AWS::IoT::UpdateThingResponse, "PATCH", "/things/{thingName}", path_shape: "UpdateThingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, VersionConflictException]

    # Update a thing group.
    #
    # Requires permission to access the
    # [UpdateThingGroup](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_thing_group, "UpdateThingGroup", ::AWS::IoT::UpdateThingGroupRequest, ::AWS::IoT::UpdateThingGroupResponse, "PATCH", "/thing-groups/{thingGroupName}", path_shape: "UpdateThingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, VersionConflictException]

    # Updates the groups to which the thing belongs.
    #
    # Requires permission to access the
    # [UpdateThingGroupsForThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_thing_groups_for_thing, "UpdateThingGroupsForThing", ::AWS::IoT::UpdateThingGroupsForThingRequest, ::AWS::IoT::UpdateThingGroupsForThingResponse, "PUT", "/thing-groups/updateThingGroupsForThing",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a thing type.
    rest_operation update_thing_type, "UpdateThingType", ::AWS::IoT::UpdateThingTypeRequest, ::AWS::IoT::UpdateThingTypeResponse, "PATCH", "/thing-types/{thingTypeName}", path_shape: "UpdateThingTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Updates a topic rule destination. You use this to change the status,
    # endpoint URL, or confirmation URL of the destination.
    #
    # Requires permission to access the
    # [UpdateTopicRuleDestination](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation update_topic_rule_destination, "UpdateTopicRuleDestination", ::AWS::IoT::UpdateTopicRuleDestinationRequest, ::AWS::IoT::UpdateTopicRuleDestinationResponse, "PATCH", "/destinations",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingResourceUpdateException, InternalException, InvalidRequestException, ServiceUnavailableException, UnauthorizedException]

    # **Note:**
    #
    # The IoT Device Defender detect feature will no longer be available to
    # new customers starting August 31, 2026. If you would like to use the
    # detect feature, sign up prior to August 31, 2026. To learn about
    # alternatives to IoT Device Defender detect, see IoT Device Defender
    # detect feature availability change in the IoT Device Defender
    # Developer Guide. There is no change to IoT Device Defender audit
    # availability.
    #
    # Validates a Device Defender security profile behaviors specification.
    #
    # Requires permission to access the
    # [ValidateSecurityProfileBehaviors](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation validate_security_profile_behaviors, "ValidateSecurityProfileBehaviors", ::AWS::IoT::ValidateSecurityProfileBehaviorsRequest, ::AWS::IoT::ValidateSecurityProfileBehaviorsResponse, "POST", "/security-profile-behaviors/validate",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    def get_behavior_model_training_summaries_pages(input : GetBehaviorModelTrainingSummariesRequest) : ::Iterator(GetBehaviorModelTrainingSummariesResponse)
      Paginators::GetBehaviorModelTrainingSummaries.new(self, input)
    end

    define_kwargs_overload(:get_behavior_model_training_summaries_pages, GetBehaviorModelTrainingSummariesRequest, ::Iterator(GetBehaviorModelTrainingSummariesResponse))

    def get_behavior_model_training_summaries_each_item(input : GetBehaviorModelTrainingSummariesRequest) : ::Iterator(BehaviorModelTrainingSummary)
      get_behavior_model_training_summaries_pages(input).flat_map do |page|
        page.summaries || ::Array(BehaviorModelTrainingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_behavior_model_training_summaries_each_item, GetBehaviorModelTrainingSummariesRequest, ::Iterator(BehaviorModelTrainingSummary))

    def list_active_violations_pages(input : ListActiveViolationsRequest) : ::Iterator(ListActiveViolationsResponse)
      Paginators::ListActiveViolations.new(self, input)
    end

    define_kwargs_overload(:list_active_violations_pages, ListActiveViolationsRequest, ::Iterator(ListActiveViolationsResponse))

    def list_active_violations_each_item(input : ListActiveViolationsRequest) : ::Iterator(ActiveViolation)
      list_active_violations_pages(input).flat_map do |page|
        page.active_violations || ::Array(ActiveViolation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_active_violations_each_item, ListActiveViolationsRequest, ::Iterator(ActiveViolation))

    def list_attached_policies_pages(input : ListAttachedPoliciesRequest) : ::Iterator(ListAttachedPoliciesResponse)
      Paginators::ListAttachedPolicies.new(self, input)
    end

    define_kwargs_overload(:list_attached_policies_pages, ListAttachedPoliciesRequest, ::Iterator(ListAttachedPoliciesResponse))

    def list_attached_policies_each_item(input : ListAttachedPoliciesRequest) : ::Iterator(Policy)
      list_attached_policies_pages(input).flat_map do |page|
        page.policies || ::Array(Policy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_policies_each_item, ListAttachedPoliciesRequest, ::Iterator(Policy))

    def list_audit_findings_pages(input : ListAuditFindingsRequest) : ::Iterator(ListAuditFindingsResponse)
      Paginators::ListAuditFindings.new(self, input)
    end

    define_kwargs_overload(:list_audit_findings_pages, ListAuditFindingsRequest, ::Iterator(ListAuditFindingsResponse))

    def list_audit_findings_each_item(input : ListAuditFindingsRequest) : ::Iterator(AuditFinding)
      list_audit_findings_pages(input).flat_map do |page|
        page.findings || ::Array(AuditFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audit_findings_each_item, ListAuditFindingsRequest, ::Iterator(AuditFinding))

    def list_audit_mitigation_actions_executions_pages(input : ListAuditMitigationActionsExecutionsRequest) : ::Iterator(ListAuditMitigationActionsExecutionsResponse)
      Paginators::ListAuditMitigationActionsExecutions.new(self, input)
    end

    define_kwargs_overload(:list_audit_mitigation_actions_executions_pages, ListAuditMitigationActionsExecutionsRequest, ::Iterator(ListAuditMitigationActionsExecutionsResponse))

    def list_audit_mitigation_actions_executions_each_item(input : ListAuditMitigationActionsExecutionsRequest) : ::Iterator(AuditMitigationActionExecutionMetadata)
      list_audit_mitigation_actions_executions_pages(input).flat_map do |page|
        page.actions_executions || ::Array(AuditMitigationActionExecutionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audit_mitigation_actions_executions_each_item, ListAuditMitigationActionsExecutionsRequest, ::Iterator(AuditMitigationActionExecutionMetadata))

    def list_audit_mitigation_actions_tasks_pages(input : ListAuditMitigationActionsTasksRequest) : ::Iterator(ListAuditMitigationActionsTasksResponse)
      Paginators::ListAuditMitigationActionsTasks.new(self, input)
    end

    define_kwargs_overload(:list_audit_mitigation_actions_tasks_pages, ListAuditMitigationActionsTasksRequest, ::Iterator(ListAuditMitigationActionsTasksResponse))

    def list_audit_mitigation_actions_tasks_each_item(input : ListAuditMitigationActionsTasksRequest) : ::Iterator(AuditMitigationActionsTaskMetadata)
      list_audit_mitigation_actions_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(AuditMitigationActionsTaskMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audit_mitigation_actions_tasks_each_item, ListAuditMitigationActionsTasksRequest, ::Iterator(AuditMitigationActionsTaskMetadata))

    def list_audit_suppressions_pages(input : ListAuditSuppressionsRequest) : ::Iterator(ListAuditSuppressionsResponse)
      Paginators::ListAuditSuppressions.new(self, input)
    end

    define_kwargs_overload(:list_audit_suppressions_pages, ListAuditSuppressionsRequest, ::Iterator(ListAuditSuppressionsResponse))

    def list_audit_suppressions_each_item(input : ListAuditSuppressionsRequest) : ::Iterator(AuditSuppression)
      list_audit_suppressions_pages(input).flat_map do |page|
        page.suppressions || ::Array(AuditSuppression?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audit_suppressions_each_item, ListAuditSuppressionsRequest, ::Iterator(AuditSuppression))

    def list_audit_tasks_pages(input : ListAuditTasksRequest) : ::Iterator(ListAuditTasksResponse)
      Paginators::ListAuditTasks.new(self, input)
    end

    define_kwargs_overload(:list_audit_tasks_pages, ListAuditTasksRequest, ::Iterator(ListAuditTasksResponse))

    def list_audit_tasks_each_item(input : ListAuditTasksRequest) : ::Iterator(AuditTaskMetadata)
      list_audit_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(AuditTaskMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audit_tasks_each_item, ListAuditTasksRequest, ::Iterator(AuditTaskMetadata))

    def list_authorizers_pages(input : ListAuthorizersRequest) : ::Iterator(ListAuthorizersResponse)
      Paginators::ListAuthorizers.new(self, input)
    end

    define_kwargs_overload(:list_authorizers_pages, ListAuthorizersRequest, ::Iterator(ListAuthorizersResponse))

    def list_authorizers_each_item(input : ListAuthorizersRequest) : ::Iterator(AuthorizerSummary)
      list_authorizers_pages(input).flat_map do |page|
        page.authorizers || ::Array(AuthorizerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_authorizers_each_item, ListAuthorizersRequest, ::Iterator(AuthorizerSummary))

    def list_billing_groups_pages(input : ListBillingGroupsRequest) : ::Iterator(ListBillingGroupsResponse)
      Paginators::ListBillingGroups.new(self, input)
    end

    define_kwargs_overload(:list_billing_groups_pages, ListBillingGroupsRequest, ::Iterator(ListBillingGroupsResponse))

    def list_billing_groups_each_item(input : ListBillingGroupsRequest) : ::Iterator(GroupNameAndArn)
      list_billing_groups_pages(input).flat_map do |page|
        page.billing_groups || ::Array(GroupNameAndArn?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_billing_groups_each_item, ListBillingGroupsRequest, ::Iterator(GroupNameAndArn))

    def list_ca_certificates_pages(input : ListCACertificatesRequest) : ::Iterator(ListCACertificatesResponse)
      Paginators::ListCACertificates.new(self, input)
    end

    define_kwargs_overload(:list_ca_certificates_pages, ListCACertificatesRequest, ::Iterator(ListCACertificatesResponse))

    def list_ca_certificates_each_item(input : ListCACertificatesRequest) : ::Iterator(CACertificate)
      list_ca_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(CACertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ca_certificates_each_item, ListCACertificatesRequest, ::Iterator(CACertificate))

    def list_certificates_pages(input : ListCertificatesRequest) : ::Iterator(ListCertificatesResponse)
      Paginators::ListCertificates.new(self, input)
    end

    define_kwargs_overload(:list_certificates_pages, ListCertificatesRequest, ::Iterator(ListCertificatesResponse))

    def list_certificates_each_item(input : ListCertificatesRequest) : ::Iterator(Certificate)
      list_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(Certificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificates_each_item, ListCertificatesRequest, ::Iterator(Certificate))

    def list_certificates_by_ca_pages(input : ListCertificatesByCARequest) : ::Iterator(ListCertificatesByCAResponse)
      Paginators::ListCertificatesByCA.new(self, input)
    end

    define_kwargs_overload(:list_certificates_by_ca_pages, ListCertificatesByCARequest, ::Iterator(ListCertificatesByCAResponse))

    def list_certificates_by_ca_each_item(input : ListCertificatesByCARequest) : ::Iterator(Certificate)
      list_certificates_by_ca_pages(input).flat_map do |page|
        page.certificates || ::Array(Certificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificates_by_ca_each_item, ListCertificatesByCARequest, ::Iterator(Certificate))

    def list_command_executions_pages(input : ListCommandExecutionsRequest) : ::Iterator(ListCommandExecutionsResponse)
      Paginators::ListCommandExecutions.new(self, input)
    end

    define_kwargs_overload(:list_command_executions_pages, ListCommandExecutionsRequest, ::Iterator(ListCommandExecutionsResponse))

    def list_command_executions_each_item(input : ListCommandExecutionsRequest) : ::Iterator(CommandExecutionSummary)
      list_command_executions_pages(input).flat_map do |page|
        page.command_executions || ::Array(CommandExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_command_executions_each_item, ListCommandExecutionsRequest, ::Iterator(CommandExecutionSummary))

    def list_commands_pages(input : ListCommandsRequest) : ::Iterator(ListCommandsResponse)
      Paginators::ListCommands.new(self, input)
    end

    define_kwargs_overload(:list_commands_pages, ListCommandsRequest, ::Iterator(ListCommandsResponse))

    def list_commands_each_item(input : ListCommandsRequest) : ::Iterator(CommandSummary)
      list_commands_pages(input).flat_map do |page|
        page.commands || ::Array(CommandSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_commands_each_item, ListCommandsRequest, ::Iterator(CommandSummary))

    def list_custom_metrics_pages(input : ListCustomMetricsRequest) : ::Iterator(ListCustomMetricsResponse)
      Paginators::ListCustomMetrics.new(self, input)
    end

    define_kwargs_overload(:list_custom_metrics_pages, ListCustomMetricsRequest, ::Iterator(ListCustomMetricsResponse))

    def list_custom_metrics_each_item(input : ListCustomMetricsRequest) : ::Iterator(::String)
      list_custom_metrics_pages(input).flat_map do |page|
        page.metric_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_metrics_each_item, ListCustomMetricsRequest, ::Iterator(::String))

    def list_detect_mitigation_actions_executions_pages(input : ListDetectMitigationActionsExecutionsRequest) : ::Iterator(ListDetectMitigationActionsExecutionsResponse)
      Paginators::ListDetectMitigationActionsExecutions.new(self, input)
    end

    define_kwargs_overload(:list_detect_mitigation_actions_executions_pages, ListDetectMitigationActionsExecutionsRequest, ::Iterator(ListDetectMitigationActionsExecutionsResponse))

    def list_detect_mitigation_actions_executions_each_item(input : ListDetectMitigationActionsExecutionsRequest) : ::Iterator(DetectMitigationActionExecution)
      list_detect_mitigation_actions_executions_pages(input).flat_map do |page|
        page.actions_executions || ::Array(DetectMitigationActionExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_detect_mitigation_actions_executions_each_item, ListDetectMitigationActionsExecutionsRequest, ::Iterator(DetectMitigationActionExecution))

    def list_detect_mitigation_actions_tasks_pages(input : ListDetectMitigationActionsTasksRequest) : ::Iterator(ListDetectMitigationActionsTasksResponse)
      Paginators::ListDetectMitigationActionsTasks.new(self, input)
    end

    define_kwargs_overload(:list_detect_mitigation_actions_tasks_pages, ListDetectMitigationActionsTasksRequest, ::Iterator(ListDetectMitigationActionsTasksResponse))

    def list_detect_mitigation_actions_tasks_each_item(input : ListDetectMitigationActionsTasksRequest) : ::Iterator(DetectMitigationActionsTaskSummary)
      list_detect_mitigation_actions_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(DetectMitigationActionsTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_detect_mitigation_actions_tasks_each_item, ListDetectMitigationActionsTasksRequest, ::Iterator(DetectMitigationActionsTaskSummary))

    def list_dimensions_pages(input : ListDimensionsRequest) : ::Iterator(ListDimensionsResponse)
      Paginators::ListDimensions.new(self, input)
    end

    define_kwargs_overload(:list_dimensions_pages, ListDimensionsRequest, ::Iterator(ListDimensionsResponse))

    def list_dimensions_each_item(input : ListDimensionsRequest) : ::Iterator(::String)
      list_dimensions_pages(input).flat_map do |page|
        page.dimension_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dimensions_each_item, ListDimensionsRequest, ::Iterator(::String))

    def list_domain_configurations_pages(input : ListDomainConfigurationsRequest) : ::Iterator(ListDomainConfigurationsResponse)
      Paginators::ListDomainConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_domain_configurations_pages, ListDomainConfigurationsRequest, ::Iterator(ListDomainConfigurationsResponse))

    def list_domain_configurations_each_item(input : ListDomainConfigurationsRequest) : ::Iterator(DomainConfigurationSummary)
      list_domain_configurations_pages(input).flat_map do |page|
        page.domain_configurations || ::Array(DomainConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_configurations_each_item, ListDomainConfigurationsRequest, ::Iterator(DomainConfigurationSummary))

    def list_fleet_metrics_pages(input : ListFleetMetricsRequest) : ::Iterator(ListFleetMetricsResponse)
      Paginators::ListFleetMetrics.new(self, input)
    end

    define_kwargs_overload(:list_fleet_metrics_pages, ListFleetMetricsRequest, ::Iterator(ListFleetMetricsResponse))

    def list_fleet_metrics_each_item(input : ListFleetMetricsRequest) : ::Iterator(FleetMetricNameAndArn)
      list_fleet_metrics_pages(input).flat_map do |page|
        page.fleet_metrics || ::Array(FleetMetricNameAndArn?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fleet_metrics_each_item, ListFleetMetricsRequest, ::Iterator(FleetMetricNameAndArn))

    def list_indices_pages(input : ListIndicesRequest) : ::Iterator(ListIndicesResponse)
      Paginators::ListIndices.new(self, input)
    end

    define_kwargs_overload(:list_indices_pages, ListIndicesRequest, ::Iterator(ListIndicesResponse))

    def list_indices_each_item(input : ListIndicesRequest) : ::Iterator(::String)
      list_indices_pages(input).flat_map do |page|
        page.index_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indices_each_item, ListIndicesRequest, ::Iterator(::String))

    def list_job_executions_for_job_pages(input : ListJobExecutionsForJobRequest) : ::Iterator(ListJobExecutionsForJobResponse)
      Paginators::ListJobExecutionsForJob.new(self, input)
    end

    define_kwargs_overload(:list_job_executions_for_job_pages, ListJobExecutionsForJobRequest, ::Iterator(ListJobExecutionsForJobResponse))

    def list_job_executions_for_job_each_item(input : ListJobExecutionsForJobRequest) : ::Iterator(JobExecutionSummaryForJob)
      list_job_executions_for_job_pages(input).flat_map do |page|
        page.execution_summaries || ::Array(JobExecutionSummaryForJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_executions_for_job_each_item, ListJobExecutionsForJobRequest, ::Iterator(JobExecutionSummaryForJob))

    def list_job_executions_for_thing_pages(input : ListJobExecutionsForThingRequest) : ::Iterator(ListJobExecutionsForThingResponse)
      Paginators::ListJobExecutionsForThing.new(self, input)
    end

    define_kwargs_overload(:list_job_executions_for_thing_pages, ListJobExecutionsForThingRequest, ::Iterator(ListJobExecutionsForThingResponse))

    def list_job_executions_for_thing_each_item(input : ListJobExecutionsForThingRequest) : ::Iterator(JobExecutionSummaryForThing)
      list_job_executions_for_thing_pages(input).flat_map do |page|
        page.execution_summaries || ::Array(JobExecutionSummaryForThing?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_executions_for_thing_each_item, ListJobExecutionsForThingRequest, ::Iterator(JobExecutionSummaryForThing))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobSummary)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobSummary))

    def list_job_templates_pages(input : ListJobTemplatesRequest) : ::Iterator(ListJobTemplatesResponse)
      Paginators::ListJobTemplates.new(self, input)
    end

    define_kwargs_overload(:list_job_templates_pages, ListJobTemplatesRequest, ::Iterator(ListJobTemplatesResponse))

    def list_job_templates_each_item(input : ListJobTemplatesRequest) : ::Iterator(JobTemplateSummary)
      list_job_templates_pages(input).flat_map do |page|
        page.job_templates || ::Array(JobTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_templates_each_item, ListJobTemplatesRequest, ::Iterator(JobTemplateSummary))

    def list_managed_job_templates_pages(input : ListManagedJobTemplatesRequest) : ::Iterator(ListManagedJobTemplatesResponse)
      Paginators::ListManagedJobTemplates.new(self, input)
    end

    define_kwargs_overload(:list_managed_job_templates_pages, ListManagedJobTemplatesRequest, ::Iterator(ListManagedJobTemplatesResponse))

    def list_managed_job_templates_each_item(input : ListManagedJobTemplatesRequest) : ::Iterator(ManagedJobTemplateSummary)
      list_managed_job_templates_pages(input).flat_map do |page|
        page.managed_job_templates || ::Array(ManagedJobTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_job_templates_each_item, ListManagedJobTemplatesRequest, ::Iterator(ManagedJobTemplateSummary))

    def list_metric_values_pages(input : ListMetricValuesRequest) : ::Iterator(ListMetricValuesResponse)
      Paginators::ListMetricValues.new(self, input)
    end

    define_kwargs_overload(:list_metric_values_pages, ListMetricValuesRequest, ::Iterator(ListMetricValuesResponse))

    def list_metric_values_each_item(input : ListMetricValuesRequest) : ::Iterator(MetricDatum)
      list_metric_values_pages(input).flat_map do |page|
        page.metric_datum_list || ::Array(MetricDatum?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metric_values_each_item, ListMetricValuesRequest, ::Iterator(MetricDatum))

    def list_mitigation_actions_pages(input : ListMitigationActionsRequest) : ::Iterator(ListMitigationActionsResponse)
      Paginators::ListMitigationActions.new(self, input)
    end

    define_kwargs_overload(:list_mitigation_actions_pages, ListMitigationActionsRequest, ::Iterator(ListMitigationActionsResponse))

    def list_mitigation_actions_each_item(input : ListMitigationActionsRequest) : ::Iterator(MitigationActionIdentifier)
      list_mitigation_actions_pages(input).flat_map do |page|
        page.action_identifiers || ::Array(MitigationActionIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mitigation_actions_each_item, ListMitigationActionsRequest, ::Iterator(MitigationActionIdentifier))

    def list_ota_updates_pages(input : ListOTAUpdatesRequest) : ::Iterator(ListOTAUpdatesResponse)
      Paginators::ListOTAUpdates.new(self, input)
    end

    define_kwargs_overload(:list_ota_updates_pages, ListOTAUpdatesRequest, ::Iterator(ListOTAUpdatesResponse))

    def list_ota_updates_each_item(input : ListOTAUpdatesRequest) : ::Iterator(OTAUpdateSummary)
      list_ota_updates_pages(input).flat_map do |page|
        page.ota_updates || ::Array(OTAUpdateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ota_updates_each_item, ListOTAUpdatesRequest, ::Iterator(OTAUpdateSummary))

    def list_outgoing_certificates_pages(input : ListOutgoingCertificatesRequest) : ::Iterator(ListOutgoingCertificatesResponse)
      Paginators::ListOutgoingCertificates.new(self, input)
    end

    define_kwargs_overload(:list_outgoing_certificates_pages, ListOutgoingCertificatesRequest, ::Iterator(ListOutgoingCertificatesResponse))

    def list_outgoing_certificates_each_item(input : ListOutgoingCertificatesRequest) : ::Iterator(OutgoingCertificate)
      list_outgoing_certificates_pages(input).flat_map do |page|
        page.outgoing_certificates || ::Array(OutgoingCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_outgoing_certificates_each_item, ListOutgoingCertificatesRequest, ::Iterator(OutgoingCertificate))

    def list_packages_pages(input : ListPackagesRequest) : ::Iterator(ListPackagesResponse)
      Paginators::ListPackages.new(self, input)
    end

    define_kwargs_overload(:list_packages_pages, ListPackagesRequest, ::Iterator(ListPackagesResponse))

    def list_packages_each_item(input : ListPackagesRequest) : ::Iterator(PackageSummary)
      list_packages_pages(input).flat_map do |page|
        page.package_summaries || ::Array(PackageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_packages_each_item, ListPackagesRequest, ::Iterator(PackageSummary))

    def list_package_versions_pages(input : ListPackageVersionsRequest) : ::Iterator(ListPackageVersionsResponse)
      Paginators::ListPackageVersions.new(self, input)
    end

    define_kwargs_overload(:list_package_versions_pages, ListPackageVersionsRequest, ::Iterator(ListPackageVersionsResponse))

    def list_package_versions_each_item(input : ListPackageVersionsRequest) : ::Iterator(PackageVersionSummary)
      list_package_versions_pages(input).flat_map do |page|
        page.package_version_summaries || ::Array(PackageVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_package_versions_each_item, ListPackageVersionsRequest, ::Iterator(PackageVersionSummary))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(Policy)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(Policy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(Policy))

    def list_policy_principals_pages(input : ListPolicyPrincipalsRequest) : ::Iterator(ListPolicyPrincipalsResponse)
      Paginators::ListPolicyPrincipals.new(self, input)
    end

    define_kwargs_overload(:list_policy_principals_pages, ListPolicyPrincipalsRequest, ::Iterator(ListPolicyPrincipalsResponse))

    def list_policy_principals_each_item(input : ListPolicyPrincipalsRequest) : ::Iterator(::String)
      list_policy_principals_pages(input).flat_map do |page|
        page.principals || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_principals_each_item, ListPolicyPrincipalsRequest, ::Iterator(::String))

    def list_principal_policies_pages(input : ListPrincipalPoliciesRequest) : ::Iterator(ListPrincipalPoliciesResponse)
      Paginators::ListPrincipalPolicies.new(self, input)
    end

    define_kwargs_overload(:list_principal_policies_pages, ListPrincipalPoliciesRequest, ::Iterator(ListPrincipalPoliciesResponse))

    def list_principal_policies_each_item(input : ListPrincipalPoliciesRequest) : ::Iterator(Policy)
      list_principal_policies_pages(input).flat_map do |page|
        page.policies || ::Array(Policy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_principal_policies_each_item, ListPrincipalPoliciesRequest, ::Iterator(Policy))

    def list_principal_things_pages(input : ListPrincipalThingsRequest) : ::Iterator(ListPrincipalThingsResponse)
      Paginators::ListPrincipalThings.new(self, input)
    end

    define_kwargs_overload(:list_principal_things_pages, ListPrincipalThingsRequest, ::Iterator(ListPrincipalThingsResponse))

    def list_principal_things_each_item(input : ListPrincipalThingsRequest) : ::Iterator(::String)
      list_principal_things_pages(input).flat_map do |page|
        page.things || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_principal_things_each_item, ListPrincipalThingsRequest, ::Iterator(::String))

    def list_principal_things_v2_pages(input : ListPrincipalThingsV2Request) : ::Iterator(ListPrincipalThingsV2Response)
      Paginators::ListPrincipalThingsV2.new(self, input)
    end

    define_kwargs_overload(:list_principal_things_v2_pages, ListPrincipalThingsV2Request, ::Iterator(ListPrincipalThingsV2Response))

    def list_principal_things_v2_each_item(input : ListPrincipalThingsV2Request) : ::Iterator(PrincipalThingObject)
      list_principal_things_v2_pages(input).flat_map do |page|
        page.principal_thing_objects || ::Array(PrincipalThingObject?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_principal_things_v2_each_item, ListPrincipalThingsV2Request, ::Iterator(PrincipalThingObject))

    def list_provisioning_templates_pages(input : ListProvisioningTemplatesRequest) : ::Iterator(ListProvisioningTemplatesResponse)
      Paginators::ListProvisioningTemplates.new(self, input)
    end

    define_kwargs_overload(:list_provisioning_templates_pages, ListProvisioningTemplatesRequest, ::Iterator(ListProvisioningTemplatesResponse))

    def list_provisioning_templates_each_item(input : ListProvisioningTemplatesRequest) : ::Iterator(ProvisioningTemplateSummary)
      list_provisioning_templates_pages(input).flat_map do |page|
        page.templates || ::Array(ProvisioningTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioning_templates_each_item, ListProvisioningTemplatesRequest, ::Iterator(ProvisioningTemplateSummary))

    def list_provisioning_template_versions_pages(input : ListProvisioningTemplateVersionsRequest) : ::Iterator(ListProvisioningTemplateVersionsResponse)
      Paginators::ListProvisioningTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:list_provisioning_template_versions_pages, ListProvisioningTemplateVersionsRequest, ::Iterator(ListProvisioningTemplateVersionsResponse))

    def list_provisioning_template_versions_each_item(input : ListProvisioningTemplateVersionsRequest) : ::Iterator(ProvisioningTemplateVersionSummary)
      list_provisioning_template_versions_pages(input).flat_map do |page|
        page.versions || ::Array(ProvisioningTemplateVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioning_template_versions_each_item, ListProvisioningTemplateVersionsRequest, ::Iterator(ProvisioningTemplateVersionSummary))

    def list_related_resources_for_audit_finding_pages(input : ListRelatedResourcesForAuditFindingRequest) : ::Iterator(ListRelatedResourcesForAuditFindingResponse)
      Paginators::ListRelatedResourcesForAuditFinding.new(self, input)
    end

    define_kwargs_overload(:list_related_resources_for_audit_finding_pages, ListRelatedResourcesForAuditFindingRequest, ::Iterator(ListRelatedResourcesForAuditFindingResponse))

    def list_related_resources_for_audit_finding_each_item(input : ListRelatedResourcesForAuditFindingRequest) : ::Iterator(RelatedResource)
      list_related_resources_for_audit_finding_pages(input).flat_map do |page|
        page.related_resources || ::Array(RelatedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_related_resources_for_audit_finding_each_item, ListRelatedResourcesForAuditFindingRequest, ::Iterator(RelatedResource))

    def list_role_aliases_pages(input : ListRoleAliasesRequest) : ::Iterator(ListRoleAliasesResponse)
      Paginators::ListRoleAliases.new(self, input)
    end

    define_kwargs_overload(:list_role_aliases_pages, ListRoleAliasesRequest, ::Iterator(ListRoleAliasesResponse))

    def list_role_aliases_each_item(input : ListRoleAliasesRequest) : ::Iterator(::String)
      list_role_aliases_pages(input).flat_map do |page|
        page.role_aliases || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_role_aliases_each_item, ListRoleAliasesRequest, ::Iterator(::String))

    def list_sbom_validation_results_pages(input : ListSbomValidationResultsRequest) : ::Iterator(ListSbomValidationResultsResponse)
      Paginators::ListSbomValidationResults.new(self, input)
    end

    define_kwargs_overload(:list_sbom_validation_results_pages, ListSbomValidationResultsRequest, ::Iterator(ListSbomValidationResultsResponse))

    def list_sbom_validation_results_each_item(input : ListSbomValidationResultsRequest) : ::Iterator(SbomValidationResultSummary)
      list_sbom_validation_results_pages(input).flat_map do |page|
        page.validation_result_summaries || ::Array(SbomValidationResultSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sbom_validation_results_each_item, ListSbomValidationResultsRequest, ::Iterator(SbomValidationResultSummary))

    def list_scheduled_audits_pages(input : ListScheduledAuditsRequest) : ::Iterator(ListScheduledAuditsResponse)
      Paginators::ListScheduledAudits.new(self, input)
    end

    define_kwargs_overload(:list_scheduled_audits_pages, ListScheduledAuditsRequest, ::Iterator(ListScheduledAuditsResponse))

    def list_scheduled_audits_each_item(input : ListScheduledAuditsRequest) : ::Iterator(ScheduledAuditMetadata)
      list_scheduled_audits_pages(input).flat_map do |page|
        page.scheduled_audits || ::Array(ScheduledAuditMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scheduled_audits_each_item, ListScheduledAuditsRequest, ::Iterator(ScheduledAuditMetadata))

    def list_security_profiles_pages(input : ListSecurityProfilesRequest) : ::Iterator(ListSecurityProfilesResponse)
      Paginators::ListSecurityProfiles.new(self, input)
    end

    define_kwargs_overload(:list_security_profiles_pages, ListSecurityProfilesRequest, ::Iterator(ListSecurityProfilesResponse))

    def list_security_profiles_each_item(input : ListSecurityProfilesRequest) : ::Iterator(SecurityProfileIdentifier)
      list_security_profiles_pages(input).flat_map do |page|
        page.security_profile_identifiers || ::Array(SecurityProfileIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profiles_each_item, ListSecurityProfilesRequest, ::Iterator(SecurityProfileIdentifier))

    def list_security_profiles_for_target_pages(input : ListSecurityProfilesForTargetRequest) : ::Iterator(ListSecurityProfilesForTargetResponse)
      Paginators::ListSecurityProfilesForTarget.new(self, input)
    end

    define_kwargs_overload(:list_security_profiles_for_target_pages, ListSecurityProfilesForTargetRequest, ::Iterator(ListSecurityProfilesForTargetResponse))

    def list_security_profiles_for_target_each_item(input : ListSecurityProfilesForTargetRequest) : ::Iterator(SecurityProfileTargetMapping)
      list_security_profiles_for_target_pages(input).flat_map do |page|
        page.security_profile_target_mappings || ::Array(SecurityProfileTargetMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profiles_for_target_each_item, ListSecurityProfilesForTargetRequest, ::Iterator(SecurityProfileTargetMapping))

    def list_streams_pages(input : ListStreamsRequest) : ::Iterator(ListStreamsResponse)
      Paginators::ListStreams.new(self, input)
    end

    define_kwargs_overload(:list_streams_pages, ListStreamsRequest, ::Iterator(ListStreamsResponse))

    def list_streams_each_item(input : ListStreamsRequest) : ::Iterator(StreamSummary)
      list_streams_pages(input).flat_map do |page|
        page.streams || ::Array(StreamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streams_each_item, ListStreamsRequest, ::Iterator(StreamSummary))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_targets_for_policy_pages(input : ListTargetsForPolicyRequest) : ::Iterator(ListTargetsForPolicyResponse)
      Paginators::ListTargetsForPolicy.new(self, input)
    end

    define_kwargs_overload(:list_targets_for_policy_pages, ListTargetsForPolicyRequest, ::Iterator(ListTargetsForPolicyResponse))

    def list_targets_for_policy_each_item(input : ListTargetsForPolicyRequest) : ::Iterator(::String)
      list_targets_for_policy_pages(input).flat_map do |page|
        page.targets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_targets_for_policy_each_item, ListTargetsForPolicyRequest, ::Iterator(::String))

    def list_targets_for_security_profile_pages(input : ListTargetsForSecurityProfileRequest) : ::Iterator(ListTargetsForSecurityProfileResponse)
      Paginators::ListTargetsForSecurityProfile.new(self, input)
    end

    define_kwargs_overload(:list_targets_for_security_profile_pages, ListTargetsForSecurityProfileRequest, ::Iterator(ListTargetsForSecurityProfileResponse))

    def list_targets_for_security_profile_each_item(input : ListTargetsForSecurityProfileRequest) : ::Iterator(SecurityProfileTarget)
      list_targets_for_security_profile_pages(input).flat_map do |page|
        page.security_profile_targets || ::Array(SecurityProfileTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_targets_for_security_profile_each_item, ListTargetsForSecurityProfileRequest, ::Iterator(SecurityProfileTarget))

    def list_thing_groups_pages(input : ListThingGroupsRequest) : ::Iterator(ListThingGroupsResponse)
      Paginators::ListThingGroups.new(self, input)
    end

    define_kwargs_overload(:list_thing_groups_pages, ListThingGroupsRequest, ::Iterator(ListThingGroupsResponse))

    def list_thing_groups_each_item(input : ListThingGroupsRequest) : ::Iterator(GroupNameAndArn)
      list_thing_groups_pages(input).flat_map do |page|
        page.thing_groups || ::Array(GroupNameAndArn?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_groups_each_item, ListThingGroupsRequest, ::Iterator(GroupNameAndArn))

    def list_thing_groups_for_thing_pages(input : ListThingGroupsForThingRequest) : ::Iterator(ListThingGroupsForThingResponse)
      Paginators::ListThingGroupsForThing.new(self, input)
    end

    define_kwargs_overload(:list_thing_groups_for_thing_pages, ListThingGroupsForThingRequest, ::Iterator(ListThingGroupsForThingResponse))

    def list_thing_groups_for_thing_each_item(input : ListThingGroupsForThingRequest) : ::Iterator(GroupNameAndArn)
      list_thing_groups_for_thing_pages(input).flat_map do |page|
        page.thing_groups || ::Array(GroupNameAndArn?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_groups_for_thing_each_item, ListThingGroupsForThingRequest, ::Iterator(GroupNameAndArn))

    def list_thing_principals_pages(input : ListThingPrincipalsRequest) : ::Iterator(ListThingPrincipalsResponse)
      Paginators::ListThingPrincipals.new(self, input)
    end

    define_kwargs_overload(:list_thing_principals_pages, ListThingPrincipalsRequest, ::Iterator(ListThingPrincipalsResponse))

    def list_thing_principals_each_item(input : ListThingPrincipalsRequest) : ::Iterator(::String)
      list_thing_principals_pages(input).flat_map do |page|
        page.principals || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_principals_each_item, ListThingPrincipalsRequest, ::Iterator(::String))

    def list_thing_principals_v2_pages(input : ListThingPrincipalsV2Request) : ::Iterator(ListThingPrincipalsV2Response)
      Paginators::ListThingPrincipalsV2.new(self, input)
    end

    define_kwargs_overload(:list_thing_principals_v2_pages, ListThingPrincipalsV2Request, ::Iterator(ListThingPrincipalsV2Response))

    def list_thing_principals_v2_each_item(input : ListThingPrincipalsV2Request) : ::Iterator(ThingPrincipalObject)
      list_thing_principals_v2_pages(input).flat_map do |page|
        page.thing_principal_objects || ::Array(ThingPrincipalObject?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_principals_v2_each_item, ListThingPrincipalsV2Request, ::Iterator(ThingPrincipalObject))

    def list_thing_registration_task_reports_pages(input : ListThingRegistrationTaskReportsRequest) : ::Iterator(ListThingRegistrationTaskReportsResponse)
      Paginators::ListThingRegistrationTaskReports.new(self, input)
    end

    define_kwargs_overload(:list_thing_registration_task_reports_pages, ListThingRegistrationTaskReportsRequest, ::Iterator(ListThingRegistrationTaskReportsResponse))

    def list_thing_registration_task_reports_each_item(input : ListThingRegistrationTaskReportsRequest) : ::Iterator(::String)
      list_thing_registration_task_reports_pages(input).flat_map do |page|
        page.resource_links || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_registration_task_reports_each_item, ListThingRegistrationTaskReportsRequest, ::Iterator(::String))

    def list_thing_registration_tasks_pages(input : ListThingRegistrationTasksRequest) : ::Iterator(ListThingRegistrationTasksResponse)
      Paginators::ListThingRegistrationTasks.new(self, input)
    end

    define_kwargs_overload(:list_thing_registration_tasks_pages, ListThingRegistrationTasksRequest, ::Iterator(ListThingRegistrationTasksResponse))

    def list_thing_registration_tasks_each_item(input : ListThingRegistrationTasksRequest) : ::Iterator(::String)
      list_thing_registration_tasks_pages(input).flat_map do |page|
        page.task_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_registration_tasks_each_item, ListThingRegistrationTasksRequest, ::Iterator(::String))

    def list_things_pages(input : ListThingsRequest) : ::Iterator(ListThingsResponse)
      Paginators::ListThings.new(self, input)
    end

    define_kwargs_overload(:list_things_pages, ListThingsRequest, ::Iterator(ListThingsResponse))

    def list_things_each_item(input : ListThingsRequest) : ::Iterator(ThingAttribute)
      list_things_pages(input).flat_map do |page|
        page.things || ::Array(ThingAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_things_each_item, ListThingsRequest, ::Iterator(ThingAttribute))

    def list_things_in_billing_group_pages(input : ListThingsInBillingGroupRequest) : ::Iterator(ListThingsInBillingGroupResponse)
      Paginators::ListThingsInBillingGroup.new(self, input)
    end

    define_kwargs_overload(:list_things_in_billing_group_pages, ListThingsInBillingGroupRequest, ::Iterator(ListThingsInBillingGroupResponse))

    def list_things_in_billing_group_each_item(input : ListThingsInBillingGroupRequest) : ::Iterator(::String)
      list_things_in_billing_group_pages(input).flat_map do |page|
        page.things || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_things_in_billing_group_each_item, ListThingsInBillingGroupRequest, ::Iterator(::String))

    def list_things_in_thing_group_pages(input : ListThingsInThingGroupRequest) : ::Iterator(ListThingsInThingGroupResponse)
      Paginators::ListThingsInThingGroup.new(self, input)
    end

    define_kwargs_overload(:list_things_in_thing_group_pages, ListThingsInThingGroupRequest, ::Iterator(ListThingsInThingGroupResponse))

    def list_things_in_thing_group_each_item(input : ListThingsInThingGroupRequest) : ::Iterator(::String)
      list_things_in_thing_group_pages(input).flat_map do |page|
        page.things || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_things_in_thing_group_each_item, ListThingsInThingGroupRequest, ::Iterator(::String))

    def list_thing_types_pages(input : ListThingTypesRequest) : ::Iterator(ListThingTypesResponse)
      Paginators::ListThingTypes.new(self, input)
    end

    define_kwargs_overload(:list_thing_types_pages, ListThingTypesRequest, ::Iterator(ListThingTypesResponse))

    def list_thing_types_each_item(input : ListThingTypesRequest) : ::Iterator(ThingTypeDefinition)
      list_thing_types_pages(input).flat_map do |page|
        page.thing_types || ::Array(ThingTypeDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thing_types_each_item, ListThingTypesRequest, ::Iterator(ThingTypeDefinition))

    def list_topic_rule_destinations_pages(input : ListTopicRuleDestinationsRequest) : ::Iterator(ListTopicRuleDestinationsResponse)
      Paginators::ListTopicRuleDestinations.new(self, input)
    end

    define_kwargs_overload(:list_topic_rule_destinations_pages, ListTopicRuleDestinationsRequest, ::Iterator(ListTopicRuleDestinationsResponse))

    def list_topic_rule_destinations_each_item(input : ListTopicRuleDestinationsRequest) : ::Iterator(TopicRuleDestinationSummary)
      list_topic_rule_destinations_pages(input).flat_map do |page|
        page.destination_summaries || ::Array(TopicRuleDestinationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topic_rule_destinations_each_item, ListTopicRuleDestinationsRequest, ::Iterator(TopicRuleDestinationSummary))

    def list_topic_rules_pages(input : ListTopicRulesRequest) : ::Iterator(ListTopicRulesResponse)
      Paginators::ListTopicRules.new(self, input)
    end

    define_kwargs_overload(:list_topic_rules_pages, ListTopicRulesRequest, ::Iterator(ListTopicRulesResponse))

    def list_topic_rules_each_item(input : ListTopicRulesRequest) : ::Iterator(TopicRuleListItem)
      list_topic_rules_pages(input).flat_map do |page|
        page.rules || ::Array(TopicRuleListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topic_rules_each_item, ListTopicRulesRequest, ::Iterator(TopicRuleListItem))

    def list_v2_logging_levels_pages(input : ListV2LoggingLevelsRequest) : ::Iterator(ListV2LoggingLevelsResponse)
      Paginators::ListV2LoggingLevels.new(self, input)
    end

    define_kwargs_overload(:list_v2_logging_levels_pages, ListV2LoggingLevelsRequest, ::Iterator(ListV2LoggingLevelsResponse))

    def list_v2_logging_levels_each_item(input : ListV2LoggingLevelsRequest) : ::Iterator(LogTargetConfiguration)
      list_v2_logging_levels_pages(input).flat_map do |page|
        page.log_target_configurations || ::Array(LogTargetConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_v2_logging_levels_each_item, ListV2LoggingLevelsRequest, ::Iterator(LogTargetConfiguration))

    def list_violation_events_pages(input : ListViolationEventsRequest) : ::Iterator(ListViolationEventsResponse)
      Paginators::ListViolationEvents.new(self, input)
    end

    define_kwargs_overload(:list_violation_events_pages, ListViolationEventsRequest, ::Iterator(ListViolationEventsResponse))

    def list_violation_events_each_item(input : ListViolationEventsRequest) : ::Iterator(ViolationEvent)
      list_violation_events_pages(input).flat_map do |page|
        page.violation_events || ::Array(ViolationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_violation_events_each_item, ListViolationEventsRequest, ::Iterator(ViolationEvent))
    OPERATIONS = {
      {name: :accept_certificate_transfer, input: AcceptCertificateTransferRequest, output: Nil, kind: :request},
      {name: :add_thing_to_billing_group, input: AddThingToBillingGroupRequest, output: AddThingToBillingGroupResponse, kind: :request},
      {name: :add_thing_to_thing_group, input: AddThingToThingGroupRequest, output: AddThingToThingGroupResponse, kind: :request},
      {name: :associate_sbom_with_package_version, input: AssociateSbomWithPackageVersionRequest, output: AssociateSbomWithPackageVersionResponse, kind: :request},
      {name: :associate_targets_with_job, input: AssociateTargetsWithJobRequest, output: AssociateTargetsWithJobResponse, kind: :request},
      {name: :attach_policy, input: AttachPolicyRequest, output: Nil, kind: :request},
      {name: :attach_principal_policy, input: AttachPrincipalPolicyRequest, output: Nil, kind: :request},
      {name: :attach_security_profile, input: AttachSecurityProfileRequest, output: AttachSecurityProfileResponse, kind: :request},
      {name: :attach_thing_principal, input: AttachThingPrincipalRequest, output: AttachThingPrincipalResponse, kind: :request},
      {name: :cancel_audit_mitigation_actions_task, input: CancelAuditMitigationActionsTaskRequest, output: CancelAuditMitigationActionsTaskResponse, kind: :request},
      {name: :cancel_audit_task, input: CancelAuditTaskRequest, output: CancelAuditTaskResponse, kind: :request},
      {name: :cancel_certificate_transfer, input: CancelCertificateTransferRequest, output: Nil, kind: :request},
      {name: :cancel_detect_mitigation_actions_task, input: CancelDetectMitigationActionsTaskRequest, output: CancelDetectMitigationActionsTaskResponse, kind: :request},
      {name: :cancel_job, input: CancelJobRequest, output: CancelJobResponse, kind: :request},
      {name: :cancel_job_execution, input: CancelJobExecutionRequest, output: Nil, kind: :request},
      {name: :clear_default_authorizer, input: ClearDefaultAuthorizerRequest, output: ClearDefaultAuthorizerResponse, kind: :request},
      {name: :confirm_topic_rule_destination, input: ConfirmTopicRuleDestinationRequest, output: ConfirmTopicRuleDestinationResponse, kind: :request},
      {name: :create_audit_suppression, input: CreateAuditSuppressionRequest, output: CreateAuditSuppressionResponse, kind: :request},
      {name: :create_authorizer, input: CreateAuthorizerRequest, output: CreateAuthorizerResponse, kind: :request},
      {name: :create_billing_group, input: CreateBillingGroupRequest, output: CreateBillingGroupResponse, kind: :request},
      {name: :create_certificate_from_csr, input: CreateCertificateFromCsrRequest, output: CreateCertificateFromCsrResponse, kind: :request},
      {name: :create_certificate_provider, input: CreateCertificateProviderRequest, output: CreateCertificateProviderResponse, kind: :request},
      {name: :create_command, input: CreateCommandRequest, output: CreateCommandResponse, kind: :request},
      {name: :create_custom_metric, input: CreateCustomMetricRequest, output: CreateCustomMetricResponse, kind: :request},
      {name: :create_dimension, input: CreateDimensionRequest, output: CreateDimensionResponse, kind: :request},
      {name: :create_domain_configuration, input: CreateDomainConfigurationRequest, output: CreateDomainConfigurationResponse, kind: :request},
      {name: :create_dynamic_thing_group, input: CreateDynamicThingGroupRequest, output: CreateDynamicThingGroupResponse, kind: :request},
      {name: :create_fleet_metric, input: CreateFleetMetricRequest, output: CreateFleetMetricResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_job_template, input: CreateJobTemplateRequest, output: CreateJobTemplateResponse, kind: :request},
      {name: :create_keys_and_certificate, input: CreateKeysAndCertificateRequest, output: CreateKeysAndCertificateResponse, kind: :request},
      {name: :create_mitigation_action, input: CreateMitigationActionRequest, output: CreateMitigationActionResponse, kind: :request},
      {name: :create_ota_update, input: CreateOTAUpdateRequest, output: CreateOTAUpdateResponse, kind: :request},
      {name: :create_package, input: CreatePackageRequest, output: CreatePackageResponse, kind: :request},
      {name: :create_package_version, input: CreatePackageVersionRequest, output: CreatePackageVersionResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :create_policy_version, input: CreatePolicyVersionRequest, output: CreatePolicyVersionResponse, kind: :request},
      {name: :create_provisioning_claim, input: CreateProvisioningClaimRequest, output: CreateProvisioningClaimResponse, kind: :request},
      {name: :create_provisioning_template, input: CreateProvisioningTemplateRequest, output: CreateProvisioningTemplateResponse, kind: :request},
      {name: :create_provisioning_template_version, input: CreateProvisioningTemplateVersionRequest, output: CreateProvisioningTemplateVersionResponse, kind: :request},
      {name: :create_role_alias, input: CreateRoleAliasRequest, output: CreateRoleAliasResponse, kind: :request},
      {name: :create_scheduled_audit, input: CreateScheduledAuditRequest, output: CreateScheduledAuditResponse, kind: :request},
      {name: :create_security_profile, input: CreateSecurityProfileRequest, output: CreateSecurityProfileResponse, kind: :request},
      {name: :create_stream, input: CreateStreamRequest, output: CreateStreamResponse, kind: :request},
      {name: :create_thing, input: CreateThingRequest, output: CreateThingResponse, kind: :request},
      {name: :create_thing_group, input: CreateThingGroupRequest, output: CreateThingGroupResponse, kind: :request},
      {name: :create_thing_type, input: CreateThingTypeRequest, output: CreateThingTypeResponse, kind: :request},
      {name: :create_topic_rule, input: CreateTopicRuleRequest, output: Nil, kind: :request},
      {name: :create_topic_rule_destination, input: CreateTopicRuleDestinationRequest, output: CreateTopicRuleDestinationResponse, kind: :request},
      {name: :delete_account_audit_configuration, input: DeleteAccountAuditConfigurationRequest, output: DeleteAccountAuditConfigurationResponse, kind: :request},
      {name: :delete_audit_suppression, input: DeleteAuditSuppressionRequest, output: DeleteAuditSuppressionResponse, kind: :request},
      {name: :delete_authorizer, input: DeleteAuthorizerRequest, output: DeleteAuthorizerResponse, kind: :request},
      {name: :delete_billing_group, input: DeleteBillingGroupRequest, output: DeleteBillingGroupResponse, kind: :request},
      {name: :delete_ca_certificate, input: DeleteCACertificateRequest, output: DeleteCACertificateResponse, kind: :request},
      {name: :delete_certificate, input: DeleteCertificateRequest, output: Nil, kind: :request},
      {name: :delete_certificate_provider, input: DeleteCertificateProviderRequest, output: DeleteCertificateProviderResponse, kind: :request},
      {name: :delete_command, input: DeleteCommandRequest, output: DeleteCommandResponse, kind: :request},
      {name: :delete_command_execution, input: DeleteCommandExecutionRequest, output: DeleteCommandExecutionResponse, kind: :request},
      {name: :delete_custom_metric, input: DeleteCustomMetricRequest, output: DeleteCustomMetricResponse, kind: :request},
      {name: :delete_dimension, input: DeleteDimensionRequest, output: DeleteDimensionResponse, kind: :request},
      {name: :delete_domain_configuration, input: DeleteDomainConfigurationRequest, output: DeleteDomainConfigurationResponse, kind: :request},
      {name: :delete_dynamic_thing_group, input: DeleteDynamicThingGroupRequest, output: DeleteDynamicThingGroupResponse, kind: :request},
      {name: :delete_fleet_metric, input: DeleteFleetMetricRequest, output: Nil, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: Nil, kind: :request},
      {name: :delete_job_execution, input: DeleteJobExecutionRequest, output: Nil, kind: :request},
      {name: :delete_job_template, input: DeleteJobTemplateRequest, output: Nil, kind: :request},
      {name: :delete_mitigation_action, input: DeleteMitigationActionRequest, output: DeleteMitigationActionResponse, kind: :request},
      {name: :delete_ota_update, input: DeleteOTAUpdateRequest, output: DeleteOTAUpdateResponse, kind: :request},
      {name: :delete_package, input: DeletePackageRequest, output: DeletePackageResponse, kind: :request},
      {name: :delete_package_version, input: DeletePackageVersionRequest, output: DeletePackageVersionResponse, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: Nil, kind: :request},
      {name: :delete_policy_version, input: DeletePolicyVersionRequest, output: Nil, kind: :request},
      {name: :delete_provisioning_template, input: DeleteProvisioningTemplateRequest, output: DeleteProvisioningTemplateResponse, kind: :request},
      {name: :delete_provisioning_template_version, input: DeleteProvisioningTemplateVersionRequest, output: DeleteProvisioningTemplateVersionResponse, kind: :request},
      {name: :delete_registration_code, input: DeleteRegistrationCodeRequest, output: DeleteRegistrationCodeResponse, kind: :request},
      {name: :delete_role_alias, input: DeleteRoleAliasRequest, output: DeleteRoleAliasResponse, kind: :request},
      {name: :delete_scheduled_audit, input: DeleteScheduledAuditRequest, output: DeleteScheduledAuditResponse, kind: :request},
      {name: :delete_security_profile, input: DeleteSecurityProfileRequest, output: DeleteSecurityProfileResponse, kind: :request},
      {name: :delete_stream, input: DeleteStreamRequest, output: DeleteStreamResponse, kind: :request},
      {name: :delete_thing, input: DeleteThingRequest, output: DeleteThingResponse, kind: :request},
      {name: :delete_thing_group, input: DeleteThingGroupRequest, output: DeleteThingGroupResponse, kind: :request},
      {name: :delete_thing_type, input: DeleteThingTypeRequest, output: DeleteThingTypeResponse, kind: :request},
      {name: :delete_topic_rule, input: DeleteTopicRuleRequest, output: Nil, kind: :request},
      {name: :delete_topic_rule_destination, input: DeleteTopicRuleDestinationRequest, output: DeleteTopicRuleDestinationResponse, kind: :request},
      {name: :delete_v2_logging_level, input: DeleteV2LoggingLevelRequest, output: Nil, kind: :request},
      {name: :deprecate_thing_type, input: DeprecateThingTypeRequest, output: DeprecateThingTypeResponse, kind: :request},
      {name: :describe_account_audit_configuration, input: DescribeAccountAuditConfigurationRequest, output: DescribeAccountAuditConfigurationResponse, kind: :request},
      {name: :describe_audit_finding, input: DescribeAuditFindingRequest, output: DescribeAuditFindingResponse, kind: :request},
      {name: :describe_audit_mitigation_actions_task, input: DescribeAuditMitigationActionsTaskRequest, output: DescribeAuditMitigationActionsTaskResponse, kind: :request},
      {name: :describe_audit_suppression, input: DescribeAuditSuppressionRequest, output: DescribeAuditSuppressionResponse, kind: :request},
      {name: :describe_audit_task, input: DescribeAuditTaskRequest, output: DescribeAuditTaskResponse, kind: :request},
      {name: :describe_authorizer, input: DescribeAuthorizerRequest, output: DescribeAuthorizerResponse, kind: :request},
      {name: :describe_billing_group, input: DescribeBillingGroupRequest, output: DescribeBillingGroupResponse, kind: :request},
      {name: :describe_ca_certificate, input: DescribeCACertificateRequest, output: DescribeCACertificateResponse, kind: :request},
      {name: :describe_certificate, input: DescribeCertificateRequest, output: DescribeCertificateResponse, kind: :request},
      {name: :describe_certificate_provider, input: DescribeCertificateProviderRequest, output: DescribeCertificateProviderResponse, kind: :request},
      {name: :describe_custom_metric, input: DescribeCustomMetricRequest, output: DescribeCustomMetricResponse, kind: :request},
      {name: :describe_default_authorizer, input: DescribeDefaultAuthorizerRequest, output: DescribeDefaultAuthorizerResponse, kind: :request},
      {name: :describe_detect_mitigation_actions_task, input: DescribeDetectMitigationActionsTaskRequest, output: DescribeDetectMitigationActionsTaskResponse, kind: :request},
      {name: :describe_dimension, input: DescribeDimensionRequest, output: DescribeDimensionResponse, kind: :request},
      {name: :describe_domain_configuration, input: DescribeDomainConfigurationRequest, output: DescribeDomainConfigurationResponse, kind: :request},
      {name: :describe_encryption_configuration, input: DescribeEncryptionConfigurationRequest, output: DescribeEncryptionConfigurationResponse, kind: :request},
      {name: :describe_endpoint, input: DescribeEndpointRequest, output: DescribeEndpointResponse, kind: :request},
      {name: :describe_event_configurations, input: DescribeEventConfigurationsRequest, output: DescribeEventConfigurationsResponse, kind: :request},
      {name: :describe_fleet_metric, input: DescribeFleetMetricRequest, output: DescribeFleetMetricResponse, kind: :request},
      {name: :describe_index, input: DescribeIndexRequest, output: DescribeIndexResponse, kind: :request},
      {name: :describe_job, input: DescribeJobRequest, output: DescribeJobResponse, kind: :request},
      {name: :describe_job_execution, input: DescribeJobExecutionRequest, output: DescribeJobExecutionResponse, kind: :request},
      {name: :describe_job_template, input: DescribeJobTemplateRequest, output: DescribeJobTemplateResponse, kind: :request},
      {name: :describe_managed_job_template, input: DescribeManagedJobTemplateRequest, output: DescribeManagedJobTemplateResponse, kind: :request},
      {name: :describe_mitigation_action, input: DescribeMitigationActionRequest, output: DescribeMitigationActionResponse, kind: :request},
      {name: :describe_provisioning_template, input: DescribeProvisioningTemplateRequest, output: DescribeProvisioningTemplateResponse, kind: :request},
      {name: :describe_provisioning_template_version, input: DescribeProvisioningTemplateVersionRequest, output: DescribeProvisioningTemplateVersionResponse, kind: :request},
      {name: :describe_role_alias, input: DescribeRoleAliasRequest, output: DescribeRoleAliasResponse, kind: :request},
      {name: :describe_scheduled_audit, input: DescribeScheduledAuditRequest, output: DescribeScheduledAuditResponse, kind: :request},
      {name: :describe_security_profile, input: DescribeSecurityProfileRequest, output: DescribeSecurityProfileResponse, kind: :request},
      {name: :describe_stream, input: DescribeStreamRequest, output: DescribeStreamResponse, kind: :request},
      {name: :describe_thing, input: DescribeThingRequest, output: DescribeThingResponse, kind: :request},
      {name: :describe_thing_group, input: DescribeThingGroupRequest, output: DescribeThingGroupResponse, kind: :request},
      {name: :describe_thing_registration_task, input: DescribeThingRegistrationTaskRequest, output: DescribeThingRegistrationTaskResponse, kind: :request},
      {name: :describe_thing_type, input: DescribeThingTypeRequest, output: DescribeThingTypeResponse, kind: :request},
      {name: :detach_policy, input: DetachPolicyRequest, output: Nil, kind: :request},
      {name: :detach_principal_policy, input: DetachPrincipalPolicyRequest, output: Nil, kind: :request},
      {name: :detach_security_profile, input: DetachSecurityProfileRequest, output: DetachSecurityProfileResponse, kind: :request},
      {name: :detach_thing_principal, input: DetachThingPrincipalRequest, output: DetachThingPrincipalResponse, kind: :request},
      {name: :disable_topic_rule, input: DisableTopicRuleRequest, output: Nil, kind: :request},
      {name: :disassociate_sbom_from_package_version, input: DisassociateSbomFromPackageVersionRequest, output: DisassociateSbomFromPackageVersionResponse, kind: :request},
      {name: :enable_topic_rule, input: EnableTopicRuleRequest, output: Nil, kind: :request},
      {name: :get_behavior_model_training_summaries, input: GetBehaviorModelTrainingSummariesRequest, output: GetBehaviorModelTrainingSummariesResponse, kind: :request},
      {name: :get_buckets_aggregation, input: GetBucketsAggregationRequest, output: GetBucketsAggregationResponse, kind: :request},
      {name: :get_cardinality, input: GetCardinalityRequest, output: GetCardinalityResponse, kind: :request},
      {name: :get_command, input: GetCommandRequest, output: GetCommandResponse, kind: :request},
      {name: :get_command_execution, input: GetCommandExecutionRequest, output: GetCommandExecutionResponse, kind: :request},
      {name: :get_effective_policies, input: GetEffectivePoliciesRequest, output: GetEffectivePoliciesResponse, kind: :request},
      {name: :get_indexing_configuration, input: GetIndexingConfigurationRequest, output: GetIndexingConfigurationResponse, kind: :request},
      {name: :get_job_document, input: GetJobDocumentRequest, output: GetJobDocumentResponse, kind: :request},
      {name: :get_logging_options, input: GetLoggingOptionsRequest, output: GetLoggingOptionsResponse, kind: :request},
      {name: :get_ota_update, input: GetOTAUpdateRequest, output: GetOTAUpdateResponse, kind: :request},
      {name: :get_package, input: GetPackageRequest, output: GetPackageResponse, kind: :request},
      {name: :get_package_configuration, input: GetPackageConfigurationRequest, output: GetPackageConfigurationResponse, kind: :request},
      {name: :get_package_version, input: GetPackageVersionRequest, output: GetPackageVersionResponse, kind: :request},
      {name: :get_percentiles, input: GetPercentilesRequest, output: GetPercentilesResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_policy_version, input: GetPolicyVersionRequest, output: GetPolicyVersionResponse, kind: :request},
      {name: :get_registration_code, input: GetRegistrationCodeRequest, output: GetRegistrationCodeResponse, kind: :request},
      {name: :get_statistics, input: GetStatisticsRequest, output: GetStatisticsResponse, kind: :request},
      {name: :get_thing_connectivity_data, input: GetThingConnectivityDataRequest, output: GetThingConnectivityDataResponse, kind: :request},
      {name: :get_topic_rule, input: GetTopicRuleRequest, output: GetTopicRuleResponse, kind: :request},
      {name: :get_topic_rule_destination, input: GetTopicRuleDestinationRequest, output: GetTopicRuleDestinationResponse, kind: :request},
      {name: :get_v2_logging_options, input: GetV2LoggingOptionsRequest, output: GetV2LoggingOptionsResponse, kind: :request},
      {name: :list_active_violations, input: ListActiveViolationsRequest, output: ListActiveViolationsResponse, kind: :request},
      {name: :list_attached_policies, input: ListAttachedPoliciesRequest, output: ListAttachedPoliciesResponse, kind: :request},
      {name: :list_audit_findings, input: ListAuditFindingsRequest, output: ListAuditFindingsResponse, kind: :request},
      {name: :list_audit_mitigation_actions_executions, input: ListAuditMitigationActionsExecutionsRequest, output: ListAuditMitigationActionsExecutionsResponse, kind: :request},
      {name: :list_audit_mitigation_actions_tasks, input: ListAuditMitigationActionsTasksRequest, output: ListAuditMitigationActionsTasksResponse, kind: :request},
      {name: :list_audit_suppressions, input: ListAuditSuppressionsRequest, output: ListAuditSuppressionsResponse, kind: :request},
      {name: :list_audit_tasks, input: ListAuditTasksRequest, output: ListAuditTasksResponse, kind: :request},
      {name: :list_authorizers, input: ListAuthorizersRequest, output: ListAuthorizersResponse, kind: :request},
      {name: :list_billing_groups, input: ListBillingGroupsRequest, output: ListBillingGroupsResponse, kind: :request},
      {name: :list_ca_certificates, input: ListCACertificatesRequest, output: ListCACertificatesResponse, kind: :request},
      {name: :list_certificate_providers, input: ListCertificateProvidersRequest, output: ListCertificateProvidersResponse, kind: :request},
      {name: :list_certificates, input: ListCertificatesRequest, output: ListCertificatesResponse, kind: :request},
      {name: :list_certificates_by_ca, input: ListCertificatesByCARequest, output: ListCertificatesByCAResponse, kind: :request},
      {name: :list_command_executions, input: ListCommandExecutionsRequest, output: ListCommandExecutionsResponse, kind: :request},
      {name: :list_commands, input: ListCommandsRequest, output: ListCommandsResponse, kind: :request},
      {name: :list_custom_metrics, input: ListCustomMetricsRequest, output: ListCustomMetricsResponse, kind: :request},
      {name: :list_detect_mitigation_actions_executions, input: ListDetectMitigationActionsExecutionsRequest, output: ListDetectMitigationActionsExecutionsResponse, kind: :request},
      {name: :list_detect_mitigation_actions_tasks, input: ListDetectMitigationActionsTasksRequest, output: ListDetectMitigationActionsTasksResponse, kind: :request},
      {name: :list_dimensions, input: ListDimensionsRequest, output: ListDimensionsResponse, kind: :request},
      {name: :list_domain_configurations, input: ListDomainConfigurationsRequest, output: ListDomainConfigurationsResponse, kind: :request},
      {name: :list_fleet_metrics, input: ListFleetMetricsRequest, output: ListFleetMetricsResponse, kind: :request},
      {name: :list_indices, input: ListIndicesRequest, output: ListIndicesResponse, kind: :request},
      {name: :list_job_executions_for_job, input: ListJobExecutionsForJobRequest, output: ListJobExecutionsForJobResponse, kind: :request},
      {name: :list_job_executions_for_thing, input: ListJobExecutionsForThingRequest, output: ListJobExecutionsForThingResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_job_templates, input: ListJobTemplatesRequest, output: ListJobTemplatesResponse, kind: :request},
      {name: :list_managed_job_templates, input: ListManagedJobTemplatesRequest, output: ListManagedJobTemplatesResponse, kind: :request},
      {name: :list_metric_values, input: ListMetricValuesRequest, output: ListMetricValuesResponse, kind: :request},
      {name: :list_mitigation_actions, input: ListMitigationActionsRequest, output: ListMitigationActionsResponse, kind: :request},
      {name: :list_ota_updates, input: ListOTAUpdatesRequest, output: ListOTAUpdatesResponse, kind: :request},
      {name: :list_outgoing_certificates, input: ListOutgoingCertificatesRequest, output: ListOutgoingCertificatesResponse, kind: :request},
      {name: :list_packages, input: ListPackagesRequest, output: ListPackagesResponse, kind: :request},
      {name: :list_package_versions, input: ListPackageVersionsRequest, output: ListPackageVersionsResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :list_policy_principals, input: ListPolicyPrincipalsRequest, output: ListPolicyPrincipalsResponse, kind: :request},
      {name: :list_policy_versions, input: ListPolicyVersionsRequest, output: ListPolicyVersionsResponse, kind: :request},
      {name: :list_principal_policies, input: ListPrincipalPoliciesRequest, output: ListPrincipalPoliciesResponse, kind: :request},
      {name: :list_principal_things, input: ListPrincipalThingsRequest, output: ListPrincipalThingsResponse, kind: :request},
      {name: :list_principal_things_v2, input: ListPrincipalThingsV2Request, output: ListPrincipalThingsV2Response, kind: :request},
      {name: :list_provisioning_templates, input: ListProvisioningTemplatesRequest, output: ListProvisioningTemplatesResponse, kind: :request},
      {name: :list_provisioning_template_versions, input: ListProvisioningTemplateVersionsRequest, output: ListProvisioningTemplateVersionsResponse, kind: :request},
      {name: :list_related_resources_for_audit_finding, input: ListRelatedResourcesForAuditFindingRequest, output: ListRelatedResourcesForAuditFindingResponse, kind: :request},
      {name: :list_role_aliases, input: ListRoleAliasesRequest, output: ListRoleAliasesResponse, kind: :request},
      {name: :list_sbom_validation_results, input: ListSbomValidationResultsRequest, output: ListSbomValidationResultsResponse, kind: :request},
      {name: :list_scheduled_audits, input: ListScheduledAuditsRequest, output: ListScheduledAuditsResponse, kind: :request},
      {name: :list_security_profiles, input: ListSecurityProfilesRequest, output: ListSecurityProfilesResponse, kind: :request},
      {name: :list_security_profiles_for_target, input: ListSecurityProfilesForTargetRequest, output: ListSecurityProfilesForTargetResponse, kind: :request},
      {name: :list_streams, input: ListStreamsRequest, output: ListStreamsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_targets_for_policy, input: ListTargetsForPolicyRequest, output: ListTargetsForPolicyResponse, kind: :request},
      {name: :list_targets_for_security_profile, input: ListTargetsForSecurityProfileRequest, output: ListTargetsForSecurityProfileResponse, kind: :request},
      {name: :list_thing_groups, input: ListThingGroupsRequest, output: ListThingGroupsResponse, kind: :request},
      {name: :list_thing_groups_for_thing, input: ListThingGroupsForThingRequest, output: ListThingGroupsForThingResponse, kind: :request},
      {name: :list_thing_principals, input: ListThingPrincipalsRequest, output: ListThingPrincipalsResponse, kind: :request},
      {name: :list_thing_principals_v2, input: ListThingPrincipalsV2Request, output: ListThingPrincipalsV2Response, kind: :request},
      {name: :list_thing_registration_task_reports, input: ListThingRegistrationTaskReportsRequest, output: ListThingRegistrationTaskReportsResponse, kind: :request},
      {name: :list_thing_registration_tasks, input: ListThingRegistrationTasksRequest, output: ListThingRegistrationTasksResponse, kind: :request},
      {name: :list_things, input: ListThingsRequest, output: ListThingsResponse, kind: :request},
      {name: :list_things_in_billing_group, input: ListThingsInBillingGroupRequest, output: ListThingsInBillingGroupResponse, kind: :request},
      {name: :list_things_in_thing_group, input: ListThingsInThingGroupRequest, output: ListThingsInThingGroupResponse, kind: :request},
      {name: :list_thing_types, input: ListThingTypesRequest, output: ListThingTypesResponse, kind: :request},
      {name: :list_topic_rule_destinations, input: ListTopicRuleDestinationsRequest, output: ListTopicRuleDestinationsResponse, kind: :request},
      {name: :list_topic_rules, input: ListTopicRulesRequest, output: ListTopicRulesResponse, kind: :request},
      {name: :list_v2_logging_levels, input: ListV2LoggingLevelsRequest, output: ListV2LoggingLevelsResponse, kind: :request},
      {name: :list_violation_events, input: ListViolationEventsRequest, output: ListViolationEventsResponse, kind: :request},
      {name: :put_verification_state_on_violation, input: PutVerificationStateOnViolationRequest, output: PutVerificationStateOnViolationResponse, kind: :request},
      {name: :register_ca_certificate, input: RegisterCACertificateRequest, output: RegisterCACertificateResponse, kind: :request},
      {name: :register_certificate, input: RegisterCertificateRequest, output: RegisterCertificateResponse, kind: :request},
      {name: :register_certificate_without_ca, input: RegisterCertificateWithoutCARequest, output: RegisterCertificateWithoutCAResponse, kind: :request},
      {name: :register_thing, input: RegisterThingRequest, output: RegisterThingResponse, kind: :request},
      {name: :reject_certificate_transfer, input: RejectCertificateTransferRequest, output: Nil, kind: :request},
      {name: :remove_thing_from_billing_group, input: RemoveThingFromBillingGroupRequest, output: RemoveThingFromBillingGroupResponse, kind: :request},
      {name: :remove_thing_from_thing_group, input: RemoveThingFromThingGroupRequest, output: RemoveThingFromThingGroupResponse, kind: :request},
      {name: :replace_topic_rule, input: ReplaceTopicRuleRequest, output: Nil, kind: :request},
      {name: :search_index, input: SearchIndexRequest, output: SearchIndexResponse, kind: :request},
      {name: :set_default_authorizer, input: SetDefaultAuthorizerRequest, output: SetDefaultAuthorizerResponse, kind: :request},
      {name: :set_default_policy_version, input: SetDefaultPolicyVersionRequest, output: Nil, kind: :request},
      {name: :set_logging_options, input: SetLoggingOptionsRequest, output: Nil, kind: :request},
      {name: :set_v2_logging_level, input: SetV2LoggingLevelRequest, output: Nil, kind: :request},
      {name: :set_v2_logging_options, input: SetV2LoggingOptionsRequest, output: Nil, kind: :request},
      {name: :start_audit_mitigation_actions_task, input: StartAuditMitigationActionsTaskRequest, output: StartAuditMitigationActionsTaskResponse, kind: :request},
      {name: :start_detect_mitigation_actions_task, input: StartDetectMitigationActionsTaskRequest, output: StartDetectMitigationActionsTaskResponse, kind: :request},
      {name: :start_on_demand_audit_task, input: StartOnDemandAuditTaskRequest, output: StartOnDemandAuditTaskResponse, kind: :request},
      {name: :start_thing_registration_task, input: StartThingRegistrationTaskRequest, output: StartThingRegistrationTaskResponse, kind: :request},
      {name: :stop_thing_registration_task, input: StopThingRegistrationTaskRequest, output: StopThingRegistrationTaskResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_authorization, input: TestAuthorizationRequest, output: TestAuthorizationResponse, kind: :request},
      {name: :test_invoke_authorizer, input: TestInvokeAuthorizerRequest, output: TestInvokeAuthorizerResponse, kind: :request},
      {name: :transfer_certificate, input: TransferCertificateRequest, output: TransferCertificateResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_account_audit_configuration, input: UpdateAccountAuditConfigurationRequest, output: UpdateAccountAuditConfigurationResponse, kind: :request},
      {name: :update_audit_suppression, input: UpdateAuditSuppressionRequest, output: UpdateAuditSuppressionResponse, kind: :request},
      {name: :update_authorizer, input: UpdateAuthorizerRequest, output: UpdateAuthorizerResponse, kind: :request},
      {name: :update_billing_group, input: UpdateBillingGroupRequest, output: UpdateBillingGroupResponse, kind: :request},
      {name: :update_ca_certificate, input: UpdateCACertificateRequest, output: Nil, kind: :request},
      {name: :update_certificate, input: UpdateCertificateRequest, output: Nil, kind: :request},
      {name: :update_certificate_provider, input: UpdateCertificateProviderRequest, output: UpdateCertificateProviderResponse, kind: :request},
      {name: :update_command, input: UpdateCommandRequest, output: UpdateCommandResponse, kind: :request},
      {name: :update_custom_metric, input: UpdateCustomMetricRequest, output: UpdateCustomMetricResponse, kind: :request},
      {name: :update_dimension, input: UpdateDimensionRequest, output: UpdateDimensionResponse, kind: :request},
      {name: :update_domain_configuration, input: UpdateDomainConfigurationRequest, output: UpdateDomainConfigurationResponse, kind: :request},
      {name: :update_dynamic_thing_group, input: UpdateDynamicThingGroupRequest, output: UpdateDynamicThingGroupResponse, kind: :request},
      {name: :update_encryption_configuration, input: UpdateEncryptionConfigurationRequest, output: UpdateEncryptionConfigurationResponse, kind: :request},
      {name: :update_event_configurations, input: UpdateEventConfigurationsRequest, output: UpdateEventConfigurationsResponse, kind: :request},
      {name: :update_fleet_metric, input: UpdateFleetMetricRequest, output: Nil, kind: :request},
      {name: :update_indexing_configuration, input: UpdateIndexingConfigurationRequest, output: UpdateIndexingConfigurationResponse, kind: :request},
      {name: :update_job, input: UpdateJobRequest, output: Nil, kind: :request},
      {name: :update_mitigation_action, input: UpdateMitigationActionRequest, output: UpdateMitigationActionResponse, kind: :request},
      {name: :update_package, input: UpdatePackageRequest, output: UpdatePackageResponse, kind: :request},
      {name: :update_package_configuration, input: UpdatePackageConfigurationRequest, output: UpdatePackageConfigurationResponse, kind: :request},
      {name: :update_package_version, input: UpdatePackageVersionRequest, output: UpdatePackageVersionResponse, kind: :request},
      {name: :update_provisioning_template, input: UpdateProvisioningTemplateRequest, output: UpdateProvisioningTemplateResponse, kind: :request},
      {name: :update_role_alias, input: UpdateRoleAliasRequest, output: UpdateRoleAliasResponse, kind: :request},
      {name: :update_scheduled_audit, input: UpdateScheduledAuditRequest, output: UpdateScheduledAuditResponse, kind: :request},
      {name: :update_security_profile, input: UpdateSecurityProfileRequest, output: UpdateSecurityProfileResponse, kind: :request},
      {name: :update_stream, input: UpdateStreamRequest, output: UpdateStreamResponse, kind: :request},
      {name: :update_thing, input: UpdateThingRequest, output: UpdateThingResponse, kind: :request},
      {name: :update_thing_group, input: UpdateThingGroupRequest, output: UpdateThingGroupResponse, kind: :request},
      {name: :update_thing_groups_for_thing, input: UpdateThingGroupsForThingRequest, output: UpdateThingGroupsForThingResponse, kind: :request},
      {name: :update_thing_type, input: UpdateThingTypeRequest, output: UpdateThingTypeResponse, kind: :request},
      {name: :update_topic_rule_destination, input: UpdateTopicRuleDestinationRequest, output: UpdateTopicRuleDestinationResponse, kind: :request},
      {name: :validate_security_profile_behaviors, input: ValidateSecurityProfileBehaviorsRequest, output: ValidateSecurityProfileBehaviorsResponse, kind: :request},
    }
  end
end
