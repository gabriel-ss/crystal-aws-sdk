require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SecurityAgent
  # The AWS resources associated with an agent space, including VPCs, log
  # groups, S3 buckets, secrets, Lambda functions, and IAM roles.
  class AWSResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The VPC configurations associated with the agent space.
    member vpcs : ::Array(AWS::SecurityAgent::VpcConfig), "vpcs"

    # The Amazon Resource Names (ARNs) of the CloudWatch log groups
    # associated with the agent space.
    member log_groups : ::Array(::String), "logGroups"

    # The Amazon Resource Names (ARNs) of the S3 buckets associated with the
    # agent space.
    member s3_buckets : ::Array(::String), "s3Buckets"

    # The Amazon Resource Names (ARNs) of the Secrets Manager secrets
    # associated with the agent space.
    member secret_arns : ::Array(::String), "secretArns"

    # The Amazon Resource Names (ARNs) of the Lambda functions associated
    # with the agent space.
    member lambda_function_arns : ::Array(::String), "lambdaFunctionArns"

    # The IAM roles associated with the agent space.
    member iam_roles : ::Array(::String), "iamRoles"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Defines the visibility level of provider resources. PRIVATE indicates
  # restricted access, while PUBLIC indicates open access.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::AccessType, AccessType,
    {Private, "PRIVATE", "Resource is private and has restricted access."},
    {Public, "PUBLIC", "Resource is public and openly accessible."},
  )

  # Represents an actor used during penetration testing. An actor defines a
  # user or entity that interacts with the target application, including
  # authentication credentials and target URIs.
  class Actor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the actor.
    member identifier : ::String, "identifier"

    # The list of URIs that the actor targets during testing.
    member uris : ::Array(::String), "uris"

    # The authentication configuration for the actor.
    member authentication : AWS::SecurityAgent::Authentication, "authentication"

    # A description of the actor.
    member description : ::String, "description"

    # Whether email-based MFA is enabled for this actor.
    member enable_email_mfa : ::Bool, "enableEmailMfa"

    # Server-generated email forwarding address for receiving MFA codes.
    member mfa_forwarding_address : ::String, "mfaForwardingAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", uris="
      @uris.inspect(io)
      io << ", authentication="
      @authentication.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", enable_email_mfa="
      @enable_email_mfa.inspect(io)
      io << ", mfa_forwarding_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A message received at an actor's server-generated email MFA address.
  class ActorMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The address the message was sent from.
    member sender : ::String, "sender"

    # The subject line of the message.
    member subject : ::String, "subject"

    # The plain-text body of the message, containing the MFA code or
    # verification link.
    member body : ::String, "body"

    # The time the message was received.
    member received_at : ::Time, "receivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sender="
      io << "[REDACTED]"
      io << ", subject="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", received_at="
      @received_at.inspect(io)
      io << ">"
    end
  end

  class AddArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space to add the artifact to.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The binary content of the artifact to upload.
    member artifact_content : ::Bytes, "artifactContent", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The file type of the artifact. Valid values include TXT, PNG, JPEG,
    # MD, PDF, DOCX, DOC, JSON, and YAML.
    member artifact_type : (AWS::SecurityAgent::ArtifactType | ::String), "artifactType", converter: AWS::SecurityAgent::Converters::ArtifactType, required: true

    # **Required.**
    # The file name of the artifact.
    member file_name : ::String, "fileName", required: true

    define_shape_methods
  end

  class AddArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the uploaded artifact.
    member artifact_id : ::String, "artifactId", required: true

    define_shape_methods
  end

  # Represents an agent space, which is a dedicated workspace for securing a
  # specific application. An agent space contains the configuration,
  # resources, and settings needed for security testing.
  class AgentSpace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The name of the agent space.
    member name : ::String, "name", required: true

    # A description of the agent space.
    member description : ::String, "description"

    # The AWS resources associated with the agent space.
    member aws_resources : AWS::SecurityAgent::AWSResources, "awsResources"

    # The list of target domain identifiers associated with the agent space.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    # The code review settings for the agent space.
    member code_review_settings : AWS::SecurityAgent::CodeReviewSettings, "codeReviewSettings"

    # The identifier of the AWS KMS key used to encrypt data in the agent
    # space.
    member kms_key_id : ::String, "kmsKeyId"

    # The date and time the agent space was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the agent space was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains summary information about an agent space.
  class AgentSpaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The name of the agent space.
    member name : ::String, "name", required: true

    # The date and time the agent space was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the agent space was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains summary information about an application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The name of the application.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The domain associated with the application.
    member domain : ::String, "domain", required: true

    # The identifier of the default AWS KMS key used to encrypt data for the
    # application.
    member default_kms_key_id : ::String, "defaultKmsKeyId"

    define_shape_methods
  end

  # Represents an artifact that provides context for security testing, such
  # as documentation, diagrams, or configuration files.
  class Artifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content of the artifact.
    member contents : ::String, "contents", required: true

    # **Required.**
    # The file type of the artifact.
    member type_ : (AWS::SecurityAgent::ArtifactType | ::String), "type", converter: AWS::SecurityAgent::Converters::ArtifactType, required: true

    define_shape_methods
  end

  # Contains metadata about an artifact.
  class ArtifactMetadataItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent space that contains the artifact.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the artifact.
    member artifact_id : ::String, "artifactId", required: true

    # **Required.**
    # The file name of the artifact.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # The date and time the artifact was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains summary information about an artifact.
  class ArtifactSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the artifact.
    member artifact_id : ::String, "artifactId", required: true

    # **Required.**
    # The file name of the artifact.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # The file type of the artifact.
    member artifact_type : (AWS::SecurityAgent::ArtifactType | ::String), "artifactType", converter: AWS::SecurityAgent::Converters::ArtifactType, required: true

    define_shape_methods
  end

  # Supported file extension types for artifacts.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ArtifactType, ArtifactType,
    {Txt, "TXT", ""},
    {Png, "PNG", ""},
    {Jpeg, "JPEG", ""},
    {Md, "MD", ""},
    {Pdf, "PDF", ""},
    {Docx, "DOCX", ""},
    {Doc, "DOC", ""},
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
  )

  # The collection of assets used in a pentest configuration, including
  # endpoints, actors, documents, source code repositories, and integrated
  # repositories.
  class Assets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of endpoints to test during the pentest.
    member endpoints : ::Array(AWS::SecurityAgent::Endpoint), "endpoints"

    # The list of actors used during penetration testing.
    member actors : ::Array(AWS::SecurityAgent::Actor), "actors"

    # The list of documents that provide context for the pentest.
    member documents : ::Array(AWS::SecurityAgent::DocumentInfo), "documents"

    # The list of source code repositories to analyze during the pentest.
    member source_code : ::Array(AWS::SecurityAgent::SourceCodeRepository), "sourceCode"

    # The list of integrated repositories associated with the pentest.
    member integrated_repositories : ::Array(AWS::SecurityAgent::IntegratedRepository), "integratedRepositories"

    # The trust anchors used to validate target endpoint TLS certificates.
    # Provide these for endpoints served by a private or internal
    # certificate authority (CA), an intermediate CA, or a self-signed
    # certificate.
    member trusted_ca_certificates : ::Array(AWS::SecurityAgent::TrustedCaCertificate), "trustedCaCertificates"

    # The client certificates for mutual TLS (mTLS) authentication to target
    # hosts. Each certificate is stored in Secrets Manager and scoped to
    # specific target origins.
    member client_certificates : ::Array(AWS::SecurityAgent::ClientCertificate), "clientCertificates"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoints="
      @endpoints.inspect(io)
      io << ", actors="
      io << "[REDACTED]"
      io << ", documents="
      @documents.inspect(io)
      io << ", source_code="
      @source_code.inspect(io)
      io << ", integrated_repositories="
      @integrated_repositories.inspect(io)
      io << ", trusted_ca_certificates="
      io << "[REDACTED]"
      io << ", client_certificates="
      @client_certificates.inspect(io)
      io << ">"
    end
  end

  # The authentication configuration for an actor, specifying the provider
  # type and credentials.
  class Authentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of authentication provider. Valid values include
    # SECRETS_MANAGER, AWS_LAMBDA, AWS_IAM_ROLE, and AWS_INTERNAL.
    member provider_type : (AWS::SecurityAgent::AuthenticationProviderType | ::String), "providerType", converter: AWS::SecurityAgent::Converters::AuthenticationProviderType

    # The authentication value, such as a secret ARN, Lambda function ARN,
    # or IAM role ARN, depending on the provider type.
    member value : ::String, "value"

    define_shape_methods
  end

  # Type of authentication provider.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::AuthenticationProviderType, AuthenticationProviderType,
    {SecretsManager, "SECRETS_MANAGER", "Credentials stored in AWS Secrets Manager."},
    {AwsLambda, "AWS_LAMBDA", "Credentials retrieved via AWS Lambda function."},
    {AwsIamRole, "AWS_IAM_ROLE", "Authentication using an AWS IAM role."},
    {AwsInternal, "AWS_INTERNAL", "Internal AWS authentication."},
  )

  # Connection details for an Azure DevOps integration.
  class AzureDevOpsIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OAuth 2.0 authorization code returned to your redirect URL after
    # the connection is authorized.
    member code : ::String, "code", required: true

    # **Required.**
    # The CSRF state value returned by `InitiateProviderRegistration` and
    # echoed back on the authorization redirect.
    member state : ::String, "state", required: true

    # **Required.**
    # The name of the Azure DevOps organization to connect, for example
    # `my-org`.
    member organization_name : ::String, "organizationName", required: true

    define_shape_methods
  end

  # Metadata for an integrated Azure DevOps repository.
  class AzureDevOpsRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The name of the Azure DevOps organization that owns the repository.
    member organization : ::String, "organization", required: true

    # The name of the Azure DevOps project that contains the repository.
    member project : ::String, "project"

    # The GUID of the Azure DevOps project that contains the repository.
    member project_id : ::String, "projectId"

    member access_type : (AWS::SecurityAgent::AccessType | ::String), "accessType", converter: AWS::SecurityAgent::Converters::AccessType

    define_shape_methods
  end

  # An Azure DevOps repository integrated as a resource.
  class AzureDevOpsRepositoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the Azure DevOps organization that owns the repository.
    member organization : ::String, "organization", required: true

    # The name of the Azure DevOps project that contains the repository.
    member project : ::String, "project"

    define_shape_methods
  end

  # Capabilities for an integrated Azure DevOps repository.
  class AzureDevOpsResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter groups that control which pull request events start an
    # automatic code review when `leaveComments` is enabled. A review starts
    # when any group matches. If you omit this, a review starts on
    # `PULL_REQUEST_READY_FOR_REVIEW` events.
    member trigger_filter_groups : ::Array(AWS::SecurityAgent::TriggerFilterGroup), "triggerFilterGroups"

    # Whether to post code review comments on pull requests.
    member leave_comments : ::Bool, "leaveComments"

    # Whether to create pull requests with automated fixes.
    member remediate_code : ::Bool, "remediateCode"

    define_shape_methods
  end

  # Contains information about a successfully created security requirement.
  class BatchCreateSecurityRequirementResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pack containing the security requirement.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The name of the security requirement.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the security requirement.
    member description : ::String, "description", required: true

    # **Required.**
    # The security domain the requirement belongs to.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The evaluation criteria used to assess compliance with this
    # requirement.
    member evaluation : ::String, "evaluation", required: true

    # **Required.**
    # The date and time the security requirement was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the security requirement was last updated, in UTC
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The recommended remediation steps when the requirement is not met.
    member remediation : ::String, "remediation"

    define_shape_methods
  end

  class BatchCreateSecurityRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to add
    # requirements to.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The list of security requirements to create.
    member security_requirements : ::Array(AWS::SecurityAgent::CreateSecurityRequirementEntry), "securityRequirements", required: true

    define_shape_methods
  end

  class BatchCreateSecurityRequirementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of security requirements that were successfully created.
    member security_requirements : ::Array(AWS::SecurityAgent::BatchCreateSecurityRequirementResult), "securityRequirements", required: true

    # **Required.**
    # The list of errors for security requirements that failed to be
    # created.
    member errors : ::Array(AWS::SecurityAgent::BatchSecurityRequirementError), "errors", required: true

    define_shape_methods
  end

  # Input for deleting multiple code reviews.
  class BatchDeleteCodeReviewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of code review identifiers to delete.
    member code_review_ids : ::Array(::String), "codeReviewIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the code
    # reviews to delete.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchDeleteCodeReviews operation.
  class BatchDeleteCodeReviewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of identifiers of the code reviews that were successfully
    # deleted.
    member deleted : ::Array(::String), "deleted"

    # The list of code reviews that failed to delete, including the reason
    # for each failure.
    member failed : ::Array(AWS::SecurityAgent::DeleteCodeReviewFailure), "failed"

    define_shape_methods
  end

  # Input for deleting multiple pentests.
  class BatchDeletePentestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of pentest identifiers to delete.
    member pentest_ids : ::Array(::String), "pentestIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the pentests to
    # delete.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchDeletePentests operation.
  class BatchDeletePentestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of pentests that were successfully deleted.
    member deleted : ::Array(AWS::SecurityAgent::Pentest), "deleted"

    # The list of pentests that failed to delete, including the reason for
    # each failure.
    member failed : ::Array(AWS::SecurityAgent::DeletePentestFailure), "failed"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deleted="
      io << "[REDACTED]"
      io << ", failed="
      @failed.inspect(io)
      io << ">"
    end
  end

  class BatchDeleteSecurityRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to remove
    # requirements from.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The list of security requirement names to delete.
    member security_requirement_names : ::Array(::String), "securityRequirementNames", required: true

    define_shape_methods
  end

  class BatchDeleteSecurityRequirementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of security requirement names that were successfully deleted.
    member deleted_security_requirement_names : ::Array(::String), "deletedSecurityRequirementNames", required: true

    # **Required.**
    # The list of errors for security requirements that failed to be
    # deleted.
    member errors : ::Array(AWS::SecurityAgent::BatchSecurityRequirementError), "errors", required: true

    define_shape_methods
  end

  # Input for deleting multiple threat models.
  class BatchDeleteThreatModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of threat model identifiers to delete.
    member threat_model_ids : ::Array(::String), "threatModelIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the threat
    # models to delete.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchDeleteThreatModels operation.
  class BatchDeleteThreatModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat model identifiers that were successfully deleted.
    member deleted : ::Array(::String), "deleted"

    # The list of threat models that failed to delete, including the reason
    # for each failure.
    member failed : ::Array(AWS::SecurityAgent::DeleteThreatModelFailure), "failed"

    define_shape_methods
  end

  # A finding that failed to disassociate, with the cause of the failure.
  class BatchDisassociateFindingIssueError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the finding that failed to disassociate.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The machine-readable failure category.
    member code : (AWS::SecurityAgent::ErrorCode | ::String), "code", converter: AWS::SecurityAgent::Converters::ErrorCode, required: true

    # **Required.**
    # A customer-facing explanation of the failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The input for the BatchDisassociateFindingIssue operation.
  class BatchDisassociateFindingIssueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the agent space where the job exists.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The identifier of the penetration test job. This parameter is mutually
    # exclusive with `codeReviewJobId`.
    member pentest_job_id : ::String, "pentestJobId"

    # The identifier of the code review job. This parameter is mutually
    # exclusive with `pentestJobId`.
    member code_review_job_id : ::String, "codeReviewJobId"

    # **Required.**
    # The identifiers of the findings to disassociate from their issues.
    # Each must belong to the specified job.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  # The output for the BatchDisassociateFindingIssue operation.
  class BatchDisassociateFindingIssueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The findings whose issue could not be disassociated.
    member errors : ::Array(AWS::SecurityAgent::BatchDisassociateFindingIssueError), "errors", required: true

    define_shape_methods
  end

  # A finding whose issue could not be created, with the cause of the
  # failure.
  class BatchExportFindingError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the finding this error corresponds to.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The machine-readable failure category.
    member code : (AWS::SecurityAgent::ErrorCode | ::String), "code", converter: AWS::SecurityAgent::Converters::ErrorCode, required: true

    # **Required.**
    # A customer-facing explanation of why the issue could not be created.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # A finding whose issue was created.
  class BatchExportFindingResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the finding this result corresponds to.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The issue that was created for the finding.
    member linked_issue : AWS::SecurityAgent::LinkedIssue, "linkedIssue", required: true

    define_shape_methods
  end

  # The input for the BatchExportFindings operation.
  class BatchExportFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the agent space where the job exists.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The identifier of the penetration test job. This parameter is mutually
    # exclusive with `codeReviewJobId`.
    member pentest_job_id : ::String, "pentestJobId"

    # The identifier of the code review job. This parameter is mutually
    # exclusive with `pentestJobId`.
    member code_review_job_id : ::String, "codeReviewJobId"

    # **Required.**
    # The destination issue-tracker project the findings are exported to.
    # Must be a connected capability of the agent space.
    member issue_destination : AWS::SecurityAgent::IssueDestination, "issueDestination", required: true

    # **Required.**
    # The identifiers of the findings to export. Each must belong to the
    # specified job.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  # The output for the BatchExportFindings operation.
  class BatchExportFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The findings whose issue was created, each with its linked issue.
    member results : ::Array(AWS::SecurityAgent::BatchExportFindingResult), "results", required: true

    # **Required.**
    # The findings whose issue could not be created, each with a
    # customer-facing reason.
    member errors : ::Array(AWS::SecurityAgent::BatchExportFindingError), "errors", required: true

    define_shape_methods
  end

  # Input for batch retrieving agent spaces.
  class BatchGetAgentSpacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of agent space identifiers to retrieve.
    member agent_space_ids : ::Array(::String), "agentSpaceIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetAgentSpaces operation.
  class BatchGetAgentSpacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of agent spaces that were found.
    member agent_spaces : ::Array(AWS::SecurityAgent::AgentSpace), "agentSpaces"

    # The list of agent space identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  class BatchGetArtifactMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the artifacts.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The list of artifact identifiers to retrieve metadata for.
    member artifact_ids : ::Array(::String), "artifactIds", required: true

    define_shape_methods
  end

  class BatchGetArtifactMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of artifact metadata items that were found.
    member artifact_metadata_list : ::Array(AWS::SecurityAgent::ArtifactMetadataItem), "artifactMetadataList", required: true

    define_shape_methods
  end

  # Input for retrieving multiple tasks associated with a code review job.
  class BatchGetCodeReviewJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the tasks.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The list of task identifiers to retrieve.
    member code_review_job_task_ids : ::Array(::String), "codeReviewJobTaskIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetCodeReviewJobTasks operation.
  class BatchGetCodeReviewJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of code review job tasks that were found.
    member code_review_job_tasks : ::Array(AWS::SecurityAgent::CodeReviewJobTask), "codeReviewJobTasks"

    # The list of task identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for BatchGetCodeReviewJobs operation.
  class BatchGetCodeReviewJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of code review job identifiers to retrieve.
    member code_review_job_ids : ::Array(::String), "codeReviewJobIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the code review
    # jobs.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetCodeReviewJobs operation.
  class BatchGetCodeReviewJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of code review jobs that were found.
    member code_review_jobs : ::Array(AWS::SecurityAgent::CodeReviewJob), "codeReviewJobs"

    # The list of code review job identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for retrieving multiple code reviews by their IDs.
  class BatchGetCodeReviewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of code review identifiers to retrieve.
    member code_review_ids : ::Array(::String), "codeReviewIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the code
    # reviews.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetCodeReviews operation.
  class BatchGetCodeReviewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of code reviews that were found.
    member code_reviews : ::Array(AWS::SecurityAgent::CodeReview), "codeReviews"

    # The list of code review identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_reviews="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for BatchGetFindings operation.
  class BatchGetFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of finding identifiers to retrieve.
    member finding_ids : ::Array(::String), "findingIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the findings.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetFindings operation.
  class BatchGetFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of findings that were found.
    member findings : ::Array(AWS::SecurityAgent::Finding), "findings"

    # The list of finding identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for retrieving multiple tasks associated with a pentest job.
  class BatchGetPentestJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the tasks.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The list of task identifiers to retrieve.
    member task_ids : ::Array(::String), "taskIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentestJobTasks operation.
  class BatchGetPentestJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tasks that were found.
    member tasks : ::Array(AWS::SecurityAgent::Task), "tasks"

    # The list of task identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for BatchGetPentestJobs operation.
  class BatchGetPentestJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of pentest job identifiers to retrieve.
    member pentest_job_ids : ::Array(::String), "pentestJobIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the pentest
    # jobs.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentestJobs operation.
  class BatchGetPentestJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of pentest jobs that were found.
    member pentest_jobs : ::Array(AWS::SecurityAgent::PentestJob), "pentestJobs"

    # The list of pentest job identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_jobs="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for retrieving multiple pentests by their IDs.
  class BatchGetPentestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of pentest identifiers to retrieve.
    member pentest_ids : ::Array(::String), "pentestIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the pentests.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentests operation.
  class BatchGetPentestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of pentests that were found.
    member pentests : ::Array(AWS::SecurityAgent::Pentest), "pentests"

    # The list of pentest identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentests="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Contains information about a successfully retrieved security
  # requirement.
  class BatchGetSecurityRequirementResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pack containing the security requirement.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The name of the security requirement.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the security requirement.
    member description : ::String, "description", required: true

    # **Required.**
    # The security domain the requirement belongs to.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The evaluation criteria used to assess compliance with this
    # requirement.
    member evaluation : ::String, "evaluation", required: true

    # **Required.**
    # The date and time the security requirement was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the security requirement was last updated, in UTC
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The recommended remediation steps when the requirement is not met.
    member remediation : ::String, "remediation"

    define_shape_methods
  end

  class BatchGetSecurityRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to retrieve
    # requirements from.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The list of security requirement names to retrieve.
    member security_requirement_names : ::Array(::String), "securityRequirementNames", required: true

    define_shape_methods
  end

  class BatchGetSecurityRequirementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of security requirements that were successfully retrieved.
    member security_requirements : ::Array(AWS::SecurityAgent::BatchGetSecurityRequirementResult), "securityRequirements", required: true

    # **Required.**
    # The list of errors for security requirements that failed to be
    # retrieved.
    member errors : ::Array(AWS::SecurityAgent::BatchSecurityRequirementError), "errors", required: true

    define_shape_methods
  end

  # Input for batch retrieving target domains.
  class BatchGetTargetDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of target domain identifiers to retrieve.
    member target_domain_ids : ::Array(::String), "targetDomainIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetTargetDomains operation.
  class BatchGetTargetDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of target domains that were found.
    member target_domains : ::Array(AWS::SecurityAgent::TargetDomain), "targetDomains"

    # The list of target domain identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for retrieving multiple tasks associated with a threat model job.
  class BatchGetThreatModelJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the tasks.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The list of task identifiers to retrieve.
    member threat_model_job_task_ids : ::Array(::String), "threatModelJobTaskIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetThreatModelJobTasks operation.
  class BatchGetThreatModelJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat model job tasks that were found.
    member threat_model_job_tasks : ::Array(AWS::SecurityAgent::ThreatModelJobTask), "threatModelJobTasks"

    # The list of task identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for BatchGetThreatModelJobs operation.
  class BatchGetThreatModelJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of threat model job identifiers to retrieve.
    member threat_model_job_ids : ::Array(::String), "threatModelJobIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the threat
    # model jobs.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetThreatModelJobs operation.
  class BatchGetThreatModelJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat model jobs that were found.
    member threat_model_jobs : ::Array(AWS::SecurityAgent::ThreatModelJob), "threatModelJobs"

    # The list of threat model job identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Input for retrieving multiple threat models by their IDs.
  class BatchGetThreatModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of threat model identifiers to retrieve.
    member threat_model_ids : ::Array(::String), "threatModelIds", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the threat
    # models.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetThreatModels operation.
  class BatchGetThreatModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat models that were found.
    member threat_models : ::Array(AWS::SecurityAgent::ThreatModel), "threatModels"

    # The list of threat model identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_models="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for retrieving multiple threats.
  class BatchGetThreatsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of threat identifiers to retrieve.
    member threat_ids : ::Array(::String), "threatIds", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the BatchGetThreats operation.
  class BatchGetThreatsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threats that were found.
    member threats : ::Array(AWS::SecurityAgent::Threat), "threats"

    # The list of threat identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # Contains information about an error that occurred for a specific
  # security requirement during a batch operation.
  class BatchSecurityRequirementError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the security requirement that caused the error.
    member security_requirement_name : ::String, "securityRequirementName", required: true

    # **Required.**
    # The error code.
    member code : ::String, "code", required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchUpdateSecurityRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack containing the
    # requirements to update.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The list of security requirement updates to apply.
    member security_requirements : ::Array(AWS::SecurityAgent::UpdateSecurityRequirementEntry), "securityRequirements", required: true

    define_shape_methods
  end

  class BatchUpdateSecurityRequirementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of security requirement names that were successfully updated.
    member updated_security_requirement_names : ::Array(::String), "updatedSecurityRequirementNames", required: true

    # **Required.**
    # The list of errors for security requirements that failed to be
    # updated.
    member errors : ::Array(AWS::SecurityAgent::BatchSecurityRequirementError), "errors", required: true

    define_shape_methods
  end

  # Connection details for a self-managed Bitbucket Data Center integration.
  class BitbucketDataCenterIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTPS URL of your Bitbucket Data Center instance, for example
    # `https://bitbucket.example.com`.
    member target_url : ::String, "targetUrl", required: true

    # **Required.**
    # The OAuth 2.0 authorization code returned to your redirect URL after
    # the connection is authorized.
    member code : ::String, "code", required: true

    # **Required.**
    # The CSRF state value returned by `InitiateProviderRegistration` and
    # echoed back on the authorization redirect.
    member state : ::String, "state", required: true

    define_shape_methods
  end

  # The configuration for creating a Bitbucket integration.
  class BitbucketIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Atlassian installation identifier, available from the Atlassian
    # administration console.
    member installation_id : ::String, "installationId", required: true

    # **Required.**
    # The Bitbucket workspace slug that identifies the workspace to
    # integrate, for example acme-corp.
    member workspace : ::String, "workspace", required: true

    # **Required.**
    # The OAuth 2.0 authorization code returned from the consent redirect.
    member code : ::String, "code", required: true

    # **Required.**
    # The CSRF state token echoed back from the OAuth redirect.
    member state : ::String, "state", required: true

    define_shape_methods
  end

  # Metadata for an integrated Bitbucket repository.
  class BitbucketRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The workspace slug that owns the repository.
    member workspace : ::String, "workspace", required: true

    member access_type : (AWS::SecurityAgent::AccessType | ::String), "accessType", converter: AWS::SecurityAgent::Converters::AccessType

    define_shape_methods
  end

  # A Bitbucket repository integrated as a resource.
  class BitbucketRepositoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The workspace slug that owns the repository.
    member workspace : ::String, "workspace", required: true

    define_shape_methods
  end

  # Capabilities for an integrated Bitbucket repository.
  class BitbucketResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter groups that control which pull request events start an
    # automatic code review when `leaveComments` is enabled. A review starts
    # when any group matches. If you omit this, a review starts on
    # `PULL_REQUEST_READY_FOR_REVIEW` events.
    member trigger_filter_groups : ::Array(AWS::SecurityAgent::TriggerFilterGroup), "triggerFilterGroups"

    # Whether to post code review comments on pull requests.
    member leave_comments : ::Bool, "leaveComments"

    # Whether to create pull requests with automated fixes.
    member remediate_code : ::Bool, "remediateCode"

    define_shape_methods
  end

  # The source of a trusted CA certificate. Exactly one member must be set.
  module CaCertificateSource
    module Readers
      define_variant_readers(
        {as_inline_pem, Variants::InlinePem, ::String},
        {as_artifact_id, Variants::ArtifactId, ::String},
        {as_s3_location, Variants::S3Location, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A PEM-encoded X.509 certificate supplied inline.
      class InlinePem
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_inline_pem, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The artifact ID of an uploaded certificate file.
      class ArtifactId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_artifact_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon S3 location URI of a customer-staged certificate.
      class S3Location
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_location, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InlinePem | Variants::ArtifactId | Variants::S3Location | Unknown

    define_variant_factories(
      {inline_pem, InlinePem, ::String},
      {artifact_id, ArtifactId, ::String},
      {s3_location, S3Location, ::String},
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
                 when "inlinePem"  then Variants::InlinePem.new(pull)
                 when "artifactId" then Variants::ArtifactId.new(pull)
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CaCertificateSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CaCertificateSource",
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
              in Variants::InlinePem  then "inlinePem"
              in Variants::ArtifactId then "artifactId"
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::CaCertificateSource::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::CaCertificateSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::CaCertificateSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::CaCertificateSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::CaCertificateSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a category assigned to a security testing task.
  class Category
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the category.
    member name : ::String, "name"

    # Indicates whether this is the primary category for the task.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods
  end

  # The configuration that enables a pentest to run as part of a CI/CD
  # pipeline, scoped to the code changes in each pipeline run.
  class CiCdConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether CI/CD pentesting is enabled for this pentest.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Strategy for handling resources created during a pentest.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::CleanUpStrategy, CleanUpStrategy,
    {BestEffortDelete, "BEST_EFFORT_DELETE", "Attempt to delete resources created during the pentest on a best-effort\nbasis."},
    {RetainAll, "RETAIN_ALL", "Retain all resources created during the pentest."},
  )

  # A client certificate for mutual TLS (mTLS) authentication to target
  # hosts.
  class ClientCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A customer-chosen name for this client certificate, used in error
    # messages and console display.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the Secrets Manager secret containing the certificate and
    # private key.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The origins (scheme://host[:port]) this certificate applies to. Paths
    # are not supported. Each hostname can have at most one client
    # certificate.
    member origins : ::Array(::String), "origins", required: true

    define_shape_methods
  end

  # The Amazon CloudWatch Logs configuration for pentest job logging.
  class CloudWatchLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the CloudWatch log group.
    member log_group : ::String, "logGroup"

    # The name of the CloudWatch log stream.
    member log_stream : ::String, "logStream"

    define_shape_methods
  end

  # Represents a location in source code associated with a security finding.
  class CodeLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The absolute path to the file containing the code location.
    member file_path : ::String, "filePath", required: true

    # The starting line number of the code location.
    member line_start : ::Int32, "lineStart"

    # The ending line number of the code location.
    member line_end : ::Int32, "lineEnd"

    # The role of this location in the vulnerability, such as source or
    # sink.
    member label : ::String, "label"

    define_shape_methods
  end

  # Code remediation status for a particular repository.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::CodeRemediationJobStatus, CodeRemediationJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {NoChangeRequired, "NO_CHANGE_REQUIRED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Strategy for automated code remediation.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::CodeRemediationStrategy, CodeRemediationStrategy,
    {Automatic, "AUTOMATIC", "Automatically generate code remediation for findings."},
    {Disabled, "DISABLED", "Code remediation is disabled."},
  )

  # Represents a code remediation task that was initiated to fix a security
  # finding.
  class CodeRemediationTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the overall code remediation task.
    member status : (AWS::SecurityAgent::CodeRemediationTaskStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::CodeRemediationTaskStatus, required: true

    # The reason for the current status of the overall code remediation
    # task.
    member status_reason : ::String, "statusReason"

    # The list of details for a code remediation task, including repository
    # names, status of code remediation for each associated repository, and
    # generated code diff or pull request links.
    member task_details : ::Array(AWS::SecurityAgent::CodeRemediationTaskDetails), "taskDetails"

    define_shape_methods
  end

  # Contains details about a code remediation task, including links to the
  # code diff and pull request.
  class CodeRemediationTaskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an associated repository where the remediation was
    # applied.
    member repo_name : ::String, "repoName"

    # The link to the code diff for the remediation.
    member code_diff_link : ::String, "codeDiffLink"

    # The link to the pull request created for the remediation.
    member pull_request_link : ::String, "pullRequestLink"

    # The current status of the code remediation task for the particular
    # repository.
    member status : (AWS::SecurityAgent::CodeRemediationJobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::CodeRemediationJobStatus

    # A category classifier if a repository's code remediation fails.
    member status_code : ::String, "statusCode"

    # A descriptive reason when a repository's code remediation fails.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Code remediation task status.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::CodeRemediationTaskStatus, CodeRemediationTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a code review configuration that defines the parameters for
  # automated security-focused code analysis, including target assets and
  # logging configuration.
  class CodeReview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the code review.
    member code_review_id : ::String, "codeReviewId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the code
    # review.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The title of the code review.
    member title : ::String, "title", required: true

    # **Required.**
    # The assets included in the code review.
    member assets : AWS::SecurityAgent::Assets, "assets", required: true

    # The IAM service role used for the code review.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the code review.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The code remediation strategy for the code review.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The validation mode for the code review. Valid values are SIMULATED
    # and DISABLED.
    member validation_mode : (AWS::SecurityAgent::ValidationMode | ::String), "validationMode", converter: AWS::SecurityAgent::Converters::ValidationMode

    # The maximum number of billable task hours allowed for jobs started
    # from this code review. If a job reaches the configured limit, it is
    # gracefully stopped. If not set, jobs run to completion with no budget
    # cap.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    # The date and time the code review was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_review_id="
      @code_review_id.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", validation_mode="
      @validation_mode.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Represents a code review job, which is an execution instance of a code
  # review. A code review job progresses through preflight, static analysis,
  # and finalizing steps.
  class CodeReviewJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the code review job.
    member code_review_job_id : ::String, "codeReviewJobId"

    # The unique identifier of the code review associated with the job.
    member code_review_id : ::String, "codeReviewId"

    # The title of the code review job.
    member title : ::String, "title"

    # An overview of the code review job results.
    member overview : ::String, "overview"

    # The current status of the code review job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The list of documents providing context for the code review job.
    member documents : ::Array(AWS::SecurityAgent::DocumentInfo), "documents"

    # The list of source code repositories analyzed during the code review
    # job.
    member source_code : ::Array(AWS::SecurityAgent::SourceCodeRepository), "sourceCode"

    # The list of steps in the code review job execution.
    member steps : ::Array(AWS::SecurityAgent::Step), "steps"

    # The execution context messages for the code review job.
    member execution_context : ::Array(AWS::SecurityAgent::ExecutionContext), "executionContext"

    # The IAM service role used for the code review job.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the code review job.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # Error information if the code review job encountered an error.
    member error_information : AWS::SecurityAgent::ErrorInformation, "errorInformation"

    # The list of integrated repositories associated with the code review
    # job.
    member integrated_repositories : ::Array(AWS::SecurityAgent::IntegratedRepository), "integratedRepositories"

    # The code remediation strategy for the code review job.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The maximum number of billable task hours allowed for this code review
    # job. If the cumulative task hours reach this limit, the job is
    # gracefully stopped.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The date and time the code review job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains summary information about a code review job.
  class CodeReviewJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the code review job.
    member code_review_job_id : ::String, "codeReviewJobId", required: true

    # **Required.**
    # The unique identifier of the code review associated with the job.
    member code_review_id : ::String, "codeReviewId", required: true

    # The title of the code review job.
    member title : ::String, "title"

    # The current status of the code review job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the code review job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Represents an individual security test task within a code review job.
  # Each task targets a specific risk type and executes independently.
  class CodeReviewJobTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The unique identifier of the code review associated with the task.
    member code_review_id : ::String, "codeReviewId"

    # The unique identifier of the code review job that contains the task.
    member code_review_job_id : ::String, "codeReviewJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the task.
    member title : ::String, "title"

    # A description of the task.
    member description : ::String, "description"

    # The list of categories assigned to the task.
    member categories : ::Array(AWS::SecurityAgent::Category), "categories"

    # The type of security risk the task is testing for.
    member risk_type : (AWS::SecurityAgent::RiskType | ::String), "riskType", converter: AWS::SecurityAgent::Converters::RiskType

    # The current execution status of the task.
    member execution_status : (AWS::SecurityAgent::TaskExecutionStatus | ::String), "executionStatus", converter: AWS::SecurityAgent::Converters::TaskExecutionStatus

    # The location of the task execution logs.
    member logs_location : AWS::SecurityAgent::LogLocation, "logsLocation"

    # The date and time the task was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the task was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains summary information about a code review job task.
  class CodeReviewJobTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The unique identifier of the code review associated with the task.
    member code_review_id : ::String, "codeReviewId"

    # The unique identifier of the code review job that contains the task.
    member code_review_job_id : ::String, "codeReviewJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the task.
    member title : ::String, "title"

    # The type of security risk the task is testing for.
    member risk_type : (AWS::SecurityAgent::RiskType | ::String), "riskType", converter: AWS::SecurityAgent::Converters::RiskType

    # The current execution status of the task.
    member execution_status : (AWS::SecurityAgent::TaskExecutionStatus | ::String), "executionStatus", converter: AWS::SecurityAgent::Converters::TaskExecutionStatus

    # The date and time the task was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the task was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The code review settings for an agent space, controlling which types of
  # scanning are enabled.
  class CodeReviewSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether controls scanning is enabled for code reviews.
    member controls_scanning : ::Bool, "controlsScanning", required: true

    # **Required.**
    # Indicates whether general-purpose scanning is enabled for code
    # reviews.
    member general_purpose_scanning : ::Bool, "generalPurposeScanning", required: true

    define_shape_methods
  end

  # Contains summary information about a code review.
  class CodeReviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the code review.
    member code_review_id : ::String, "codeReviewId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the code
    # review.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The title of the code review.
    member title : ::String, "title", required: true

    # The date and time the code review was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Finding confidence level.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ConfidenceLevel, ConfidenceLevel,
    {FalsePositive, "FALSE_POSITIVE", ""},
    {Unconfirmed, "UNCONFIRMED", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Metadata for an integrated Confluence document.
  class ConfluenceDocumentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The Confluence space key containing the document.
    member space_key : ::String, "spaceKey", required: true

    # **Required.**
    # The Confluence page identifier.
    member page_id : ::String, "pageId", required: true

    # The display title of the Confluence page.
    member title : ::String, "title"

    # The display title of the Confluence space.
    member space_title : ::String, "spaceTitle"

    define_shape_methods
  end

  # A Confluence document (page) integrated as a resource.
  class ConfluenceDocumentResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The Confluence space key containing the document.
    member space_key : ::String, "spaceKey", required: true

    # **Required.**
    # The Confluence page identifier.
    member page_id : ::String, "pageId", required: true

    # The display title of the Confluence page.
    member title : ::String, "title"

    # The display title of the Confluence space.
    member space_title : ::String, "spaceTitle"

    define_shape_methods
  end

  # The configuration for creating a Confluence integration.
  class ConfluenceIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Atlassian installation identifier, available from the Atlassian
    # administration console.
    member installation_id : ::String, "installationId", required: true

    # **Required.**
    # The OAuth 2.0 authorization code returned from the consent redirect.
    member code : ::String, "code", required: true

    # **Required.**
    # The CSRF state token echoed back from the OAuth redirect.
    member state : ::String, "state", required: true

    # **Required.**
    # The Confluence Cloud site URL, for example
    # https://mysite.atlassian.net.
    member site_url : ::String, "siteUrl", required: true

    define_shape_methods
  end

  # Capabilities for an integrated Confluence space.
  class ConfluenceResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to fetch documents from this space.
    member fetch_document : ::Bool, "fetchDocument"

    # Whether to create documents in this space.
    member create_document : ::Bool, "createDocument"

    # Whether to update documents in this space.
    member update_document : ::Bool, "updateDocument"

    define_shape_methods
  end

  # Category of execution context.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ContextType, ContextType,
    {Error, "ERROR", "Error encountered during execution."},
    {ClientError, "CLIENT_ERROR", "Client-side error encountered during execution."},
    {Warning, "WARNING", "Warning encountered during execution."},
    {Info, "INFO", "Informational message during execution."},
  )

  # Input for creating a new agent space.
  class CreateAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the agent space.
    member name : ::String, "name", required: true

    # A description of the agent space.
    member description : ::String, "description"

    # The AWS resources to associate with the agent space.
    member aws_resources : AWS::SecurityAgent::AWSResources, "awsResources"

    # The list of target domain identifiers to associate with the agent
    # space.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    # The code review settings for the agent space.
    member code_review_settings : AWS::SecurityAgent::CodeReviewSettings, "codeReviewSettings"

    # The identifier of the AWS KMS key to use for encrypting data in the
    # agent space.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags to associate with the agent space.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Output for the CreateAgentSpace operation.
  class CreateAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The name of the agent space.
    member name : ::String, "name", required: true

    # The description of the agent space.
    member description : ::String, "description"

    # The AWS resources associated with the agent space.
    member aws_resources : AWS::SecurityAgent::AWSResources, "awsResources"

    # The list of target domain identifiers associated with the agent space.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    # The code review settings for the agent space.
    member code_review_settings : AWS::SecurityAgent::CodeReviewSettings, "codeReviewSettings"

    # The identifier of the AWS KMS key used to encrypt data in the agent
    # space.
    member kms_key_id : ::String, "kmsKeyId"

    # The date and time the agent space was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the agent space was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance to
    # associate with the application.
    member idc_instance_arn : ::String, "idcInstanceArn"

    # The Amazon Resource Name (ARN) of the IAM role to associate with the
    # application.
    member role_arn : ::String, "roleArn"

    # The identifier of the default AWS KMS key to use for encrypting data
    # in the application.
    member default_kms_key_id : ::String, "defaultKmsKeyId"

    # The tags to associate with the application.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created application.
    member application_id : ::String, "applicationId", required: true

    define_shape_methods
  end

  # Input for creating a new code review.
  class CreateCodeReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title of the code review.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the agent space to create the code review in.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The assets to include in the code review, such as documents and source
    # code.
    member assets : AWS::SecurityAgent::Assets, "assets", required: true

    # The IAM service role to use for the code review.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the code review.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The code remediation strategy for the code review. Valid values are
    # AUTOMATIC and DISABLED.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The validation mode for the code review. Valid values are SIMULATED
    # and DISABLED.
    member validation_mode : (AWS::SecurityAgent::ValidationMode | ::String), "validationMode", converter: AWS::SecurityAgent::Converters::ValidationMode

    # The maximum number of billable task hours allowed for jobs started
    # from this code review. Must be a positive number. If not set, jobs run
    # to completion with no budget cap.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      @title.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", validation_mode="
      @validation_mode.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ">"
    end
  end

  # Output for the CreateCodeReview operation.
  class CreateCodeReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created code review.
    member code_review_id : ::String, "codeReviewId", required: true

    # The title of the code review.
    member title : ::String, "title"

    # The date and time the code review was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The assets included in the code review.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The IAM service role used for the code review.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the code review.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The unique identifier of the agent space that contains the code
    # review.
    member agent_space_id : ::String, "agentSpaceId"

    # The code remediation strategy for the code review.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The validation mode for the code review.
    member validation_mode : (AWS::SecurityAgent::ValidationMode | ::String), "validationMode", converter: AWS::SecurityAgent::Converters::ValidationMode

    # The maximum number of billable task hours configured for jobs started
    # from this code review. Null if no budget cap is set.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_review_id="
      @code_review_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", validation_mode="
      @validation_mode.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ">"
    end
  end

  class CreateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The integration provider.
    member provider : (AWS::SecurityAgent::Provider | ::String), "provider", converter: AWS::SecurityAgent::Converters::Provider, required: true

    # **Required.**
    # The provider-specific input required to create the integration.
    member input : AWS::SecurityAgent::ProviderInput::Type, "input", converter: AWS::SecurityAgent::ProviderInput, required: true

    # **Required.**
    # The display name for the integration.
    member integration_display_name : ::String, "integrationDisplayName", required: true

    # The identifier of the AWS KMS key to use for encrypting data
    # associated with the integration.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags to associate with the integration.
    member tags : ::Hash(::String, ::String), "tags"

    # The name of an active private connection used to reach a self-hosted
    # provider instance over private networking. Specify this when the
    # instance is not publicly reachable.
    member private_connection_name : ::String, "privateConnectionName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider="
      @provider.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", integration_display_name="
      @integration_display_name.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", private_connection_name="
      @private_connection_name.inspect(io)
      io << ">"
    end
  end

  class CreateIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created integration.
    member integration_id : ::String, "integrationId", required: true

    define_shape_methods
  end

  # Request structure for adding a single member to an agent space.
  class CreateMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application that contains the agent
    # space.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The unique identifier of the agent space to grant access to.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier for the membership.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The type of member. Use USER for an individual user or GROUP for an
    # IAM Identity Center group. All members of a group have access to the
    # agent space.
    member member_type : (AWS::SecurityAgent::MembershipType | ::String), "memberType", converter: AWS::SecurityAgent::Converters::MembershipType, required: true

    # The configuration for the membership, such as the user role.
    member config : AWS::SecurityAgent::MembershipConfig::Type, "config", converter: AWS::SecurityAgent::MembershipConfig

    define_shape_methods
  end

  # Response structure for adding a single member to an agent space.
  class CreateMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for creating a new pentest.
  class CreatePentestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title of the pentest.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the agent space to create the pentest in.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The assets to include in the pentest, such as endpoints, actors,
    # documents, and source code.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The list of risk types to exclude from the pentest.
    member exclude_risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The IAM service role to use for the pentest.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the pentest.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The VPC configuration for the pentest.
    member vpc_config : AWS::SecurityAgent::VpcConfig, "vpcConfig"

    # The network traffic configuration for the pentest, including custom
    # headers and traffic rules.
    member network_traffic_config : AWS::SecurityAgent::NetworkTrafficConfig, "networkTrafficConfig"

    # The code remediation strategy for the pentest. Valid values are
    # AUTOMATIC and DISABLED.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The strategy for cleaning up resources after pentest job completion.
    # Valid values are BEST_EFFORT_DELETE and RETAIN_ALL.
    member clean_up_strategy : (AWS::SecurityAgent::CleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::SecurityAgent::Converters::CleanUpStrategy

    # A list of managed skills to disable for this pentest. Valid values
    # include FINDING_PERSONALIZATION and LOGIN_OPTIMIZATION.
    member disable_managed_skills : ::Array((AWS::SecurityAgent::SkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::SkillType)

    # The maximum number of billable task hours allowed for jobs started
    # from this pentest. Must be a positive number. If not set, jobs run to
    # completion with no budget cap.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    # The CI/CD pentesting configuration to apply to the pentest.
    member cicd_configuration : AWS::SecurityAgent::CiCdConfiguration, "cicdConfiguration"

    member test_scope : AWS::SecurityAgent::TestScope, "testScope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      @title.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", network_traffic_config="
      @network_traffic_config.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ", cicd_configuration="
      @cicd_configuration.inspect(io)
      io << ", test_scope="
      @test_scope.inspect(io)
      io << ">"
    end
  end

  # Output for the CreatePentest operation.
  class CreatePentestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the created pentest.
    member pentest_id : ::String, "pentestId"

    # The title of the pentest.
    member title : ::String, "title"

    # The date and time the pentest was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The assets included in the pentest.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The list of risk types excluded from the pentest.
    member exclude_risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The IAM service role used for the pentest.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the pentest.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The unique identifier of the agent space that contains the pentest.
    member agent_space_id : ::String, "agentSpaceId"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    # The CI/CD pentesting configuration applied to the pentest.
    member cicd_configuration : AWS::SecurityAgent::CiCdConfiguration, "cicdConfiguration"

    member test_scope : AWS::SecurityAgent::TestScope, "testScope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ", cicd_configuration="
      @cicd_configuration.inspect(io)
      io << ", test_scope="
      @test_scope.inspect(io)
      io << ">"
    end
  end

  class CreatePrivateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the private connection within your account.
    member private_connection_name : ::String, "privateConnectionName", required: true

    # **Required.**
    # The configuration for the private connection. Specify either a
    # service-managed or a self-managed mode.
    member mode : AWS::SecurityAgent::PrivateConnectionMode::Type, "mode", converter: AWS::SecurityAgent::PrivateConnectionMode, required: true

    # The tags to attach to the private connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_connection_name="
      @private_connection_name.inspect(io)
      io << ", mode="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePrivateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the private connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the private connection, indicating whether it is
    # service-managed or self-managed.
    member type_ : (AWS::SecurityAgent::PrivateConnectionType | ::String), "type", converter: AWS::SecurityAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The current status of the private connection.
    member status : (AWS::SecurityAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::PrivateConnectionStatus, required: true

    # The identifier or ARN of the VPC Lattice resource gateway.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress"

    # The identifier of the VPC the resource gateway is created in.
    member vpc_id : ::String, "vpcId"

    # The identifier or ARN of the VPC Lattice resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The date and time the connection's certificate expires, in UTC format.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The DNS resolution mode for the resource gateway.
    member dns_resolution : (AWS::SecurityAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::SecurityAgent::Converters::ResourceConfigDnsResolution

    # A message describing why the private connection entered a failed
    # state, if applicable.
    member failure_message : ::String, "failureMessage"

    # The tags attached to the private connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains the details for a security requirement to create within a pack.
  class CreateSecurityRequirementEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the security requirement.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the security requirement.
    member description : ::String, "description", required: true

    # **Required.**
    # The security domain the requirement belongs to.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The evaluation criteria used to assess compliance with this
    # requirement.
    member evaluation : ::String, "evaluation", required: true

    # The recommended remediation steps when the requirement is not met.
    member remediation : ::String, "remediation"

    define_shape_methods
  end

  class CreateSecurityRequirementPackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the security requirement pack.
    member name : ::String, "name", required: true

    # A description of the security requirement pack.
    member description : ::String, "description"

    # The status of the pack. Defaults to ENABLED if not provided.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus

    # The identifier of the AWS KMS key used to encrypt pack contents.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags to associate with the security requirement pack.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSecurityRequirementPackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created security requirement pack.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The status of the created security requirement pack.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus, required: true

    # The identifier of the AWS KMS key used to encrypt pack contents.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Input for creating a new target domain.
  class CreateTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name to register as a target domain.
    member target_domain_name : ::String, "targetDomainName", required: true

    # **Required.**
    # The method to use for verifying domain ownership. Valid values are
    # DNS_TXT, HTTP_ROUTE, and PRIVATE_VPC.
    member verification_method : (AWS::SecurityAgent::DomainVerificationMethod | ::String), "verificationMethod", converter: AWS::SecurityAgent::Converters::DomainVerificationMethod, required: true

    # The tags to associate with the target domain.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Output for the CreateTargetDomain operation.
  class CreateTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # The domain name of the target domain.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The current verification status of the target domain.
    member verification_status : (AWS::SecurityAgent::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::SecurityAgent::Converters::TargetDomainStatus, required: true

    # The reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    # The verification details for the target domain, including the
    # verification token and instructions.
    member verification_details : AWS::SecurityAgent::VerificationDetails, "verificationDetails"

    # The date and time the target domain was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the target domain was verified, in UTC format.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Input for creating a new threat.
  class CreateThreatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the threat model job the threat belongs to.
    member threat_job_id : ::String, "threatJobId", required: true

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity level of the threat.
    member severity : (AWS::SecurityAgent::ThreatSeverity | ::String), "severity", converter: AWS::SecurityAgent::Converters::ThreatSeverity

    # Optional customer comment on the threat.
    member comments : ::String, "comments"

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::SecurityAgent::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::StrideCategory)

    # The actor or origin of the threat.
    member threat_source : ::String, "threatSource"

    # The conditions required for the threat to be exploitable.
    member prerequisites : ::String, "prerequisites"

    # What the threat source can do.
    member threat_action : ::String, "threatAction"

    # The direct consequence of the threat action.
    member threat_impact : ::String, "threatImpact"

    # The security goals affected by the threat.
    member impacted_goal : ::Array(::String), "impactedGoal"

    # The specific assets affected by the threat.
    member impacted_assets : ::Array(::String), "impactedAssets"

    # The DFD element this threat is anchored to.
    member anchor : AWS::SecurityAgent::ThreatAnchorShape, "anchor"

    # The source code files supporting the threat.
    member evidence : ::Array(AWS::SecurityAgent::ThreatEvidenceShape), "evidence"

    # The recommended mitigation guidance for this threat.
    member recommendation : ::String, "recommendation"

    define_shape_methods
  end

  # Input for creating a new threat model.
  class CreateThreatModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title of the threat model.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the agent space to create the threat model
    # in.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A description of the application or system being threat modeled.
    member description : ::String, "description"

    # The assets to include in the threat model.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The scoped documents for the agent to focus on during threat modeling.
    member scope_docs : ::Array(AWS::SecurityAgent::DocumentInfo), "scopeDocs"

    # **Required.**
    # The IAM service role to use for the threat model.
    member service_role : ::String, "serviceRole", required: true

    # The CloudWatch Logs configuration for the threat model.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      @title.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", scope_docs="
      @scope_docs.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ">"
    end
  end

  # Output for the CreateThreatModel operation.
  class CreateThreatModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created threat model.
    member threat_model_id : ::String, "threatModelId", required: true

    # The title of the threat model.
    member title : ::String, "title"

    # The unique identifier of the agent space that contains the threat
    # model.
    member agent_space_id : ::String, "agentSpaceId"

    # A description of the application or system being threat modeled.
    member description : ::String, "description"

    # The assets included in the threat model.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The scoped documents for the agent to focus on during threat modeling.
    member scope_docs : ::Array(AWS::SecurityAgent::DocumentInfo), "scopeDocs"

    # The IAM service role used for the threat model.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the threat model.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The date and time the threat model was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_model_id="
      @threat_model_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", scope_docs="
      @scope_docs.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ">"
    end
  end

  # Output for the CreateThreat operation.
  class CreateThreatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created threat.
    member threat_id : ::String, "threatId", required: true

    # **Required.**
    # The unique identifier of the threat model job the threat belongs to.
    member threat_job_id : ::String, "threatJobId", required: true

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity level of the threat.
    member severity : (AWS::SecurityAgent::ThreatSeverity | ::String), "severity", converter: AWS::SecurityAgent::Converters::ThreatSeverity

    # The current status of the threat.
    member status : (AWS::SecurityAgent::ThreatStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::ThreatStatus

    # Optional customer comment on the threat.
    member comments : ::String, "comments"

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::SecurityAgent::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::StrideCategory)

    # The actor or origin of the threat.
    member threat_source : ::String, "threatSource"

    # The conditions required for the threat to be exploitable.
    member prerequisites : ::String, "prerequisites"

    # What the threat source can do.
    member threat_action : ::String, "threatAction"

    # The direct consequence of the threat action.
    member threat_impact : ::String, "threatImpact"

    # The security goals affected by the threat.
    member impacted_goal : ::Array(::String), "impactedGoal"

    # The specific assets affected by the threat.
    member impacted_assets : ::Array(::String), "impactedAssets"

    # The DFD element this threat is anchored to.
    member anchor : AWS::SecurityAgent::ThreatAnchorShape, "anchor"

    # The source code files supporting the threat.
    member evidence : ::Array(AWS::SecurityAgent::ThreatEvidenceShape), "evidence"

    # The recommended mitigation guidance for this threat.
    member recommendation : ::String, "recommendation"

    # Who created this threat.
    member created_by : (AWS::SecurityAgent::ThreatActor | ::String), "createdBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # Who last updated this threat.
    member updated_by : (AWS::SecurityAgent::ThreatActor | ::String), "updatedBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # The date and time the threat was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A custom HTTP header to include in network traffic during penetration
  # testing.
  class CustomHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the custom header.
    member name : ::String, "name"

    # The value of the custom header.
    member value : ::String, "value"

    define_shape_methods
  end

  # Type of DNS record.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::DNSRecordType, DNSRecordType,
    {Txt, "TXT", "DNS TXT record."},
  )

  # Input for deleting an agent space.
  class DeleteAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space to delete.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the DeleteAgentSpace operation.
  class DeleteAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted agent space.
    member agent_space_id : ::String, "agentSpaceId"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application to delete.
    member application_id : ::String, "applicationId", required: true

    define_shape_methods
  end

  class DeleteArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the artifact.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the artifact to delete.
    member artifact_id : ::String, "artifactId", required: true

    define_shape_methods
  end

  class DeleteArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about a code review that failed to delete.
  class DeleteCodeReviewFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the code review that failed to delete.
    member code_review_id : ::String, "codeReviewId"

    # The reason the code review failed to delete.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class DeleteIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the integration to delete.
    member integration_id : ::String, "integrationId", required: true

    define_shape_methods
  end

  class DeleteIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Request structure for removing a single member from an agent space.
  class DeleteMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application that contains the agent
    # space.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The unique identifier of the agent space to revoke access from.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the membership to delete.
    member membership_id : ::String, "membershipId", required: true

    # The type of member to remove.
    member member_type : (AWS::SecurityAgent::MembershipType | ::String), "memberType", converter: AWS::SecurityAgent::Converters::MembershipType

    define_shape_methods
  end

  # Response structure for removing a single member from an agent space.
  class DeleteMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about a pentest that failed to delete.
  class DeletePentestFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the pentest that failed to delete.
    member pentest_id : ::String, "pentestId"

    # The reason the pentest failed to delete.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class DeletePrivateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the private connection to delete.
    member private_connection_name : ::String, "privateConnectionName", required: true

    define_shape_methods
  end

  class DeletePrivateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the private connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the private connection, indicating whether it is
    # service-managed or self-managed.
    member type_ : (AWS::SecurityAgent::PrivateConnectionType | ::String), "type", converter: AWS::SecurityAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The current status of the private connection.
    member status : (AWS::SecurityAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::PrivateConnectionStatus, required: true

    # The identifier or ARN of the VPC Lattice resource gateway.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress"

    # The identifier of the VPC the resource gateway is created in.
    member vpc_id : ::String, "vpcId"

    # The identifier or ARN of the VPC Lattice resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The date and time the connection's certificate expires, in UTC format.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The DNS resolution mode for the resource gateway.
    member dns_resolution : (AWS::SecurityAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::SecurityAgent::Converters::ResourceConfigDnsResolution

    # A message describing why the private connection entered a failed
    # state, if applicable.
    member failure_message : ::String, "failureMessage"

    # The tags attached to the private connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DeleteSecurityRequirementPackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to delete.
    member pack_id : ::String, "packId", required: true

    define_shape_methods
  end

  class DeleteSecurityRequirementPackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for deleting a target domain.
  class DeleteTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the target domain to delete.
    member target_domain_id : ::String, "targetDomainId", required: true

    define_shape_methods
  end

  # Output for the DeleteTargetDomain operation.
  class DeleteTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted target domain.
    member target_domain_id : ::String, "targetDomainId"

    define_shape_methods
  end

  # Contains information about a threat model that failed to delete.
  class DeleteThreatModelFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the threat model that failed to delete.
    member threat_model_id : ::String, "threatModelId"

    # The reason the threat model failed to delete.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class DescribePrivateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the private connection to describe.
    member private_connection_name : ::String, "privateConnectionName", required: true

    define_shape_methods
  end

  class DescribePrivateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the private connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the private connection, indicating whether it is
    # service-managed or self-managed.
    member type_ : (AWS::SecurityAgent::PrivateConnectionType | ::String), "type", converter: AWS::SecurityAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The current status of the private connection.
    member status : (AWS::SecurityAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::PrivateConnectionStatus, required: true

    # The identifier or ARN of the VPC Lattice resource gateway.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress"

    # The identifier of the VPC the resource gateway is created in.
    member vpc_id : ::String, "vpcId"

    # The identifier or ARN of the VPC Lattice resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The date and time the connection's certificate expires, in UTC format.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The DNS resolution mode for the resource gateway.
    member dns_resolution : (AWS::SecurityAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::SecurityAgent::Converters::ResourceConfigDnsResolution

    # A message describing why the private connection entered a failed
    # state, if applicable.
    member failure_message : ::String, "failureMessage"

    # The tags attached to the private connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Source of the diff for a differential code scan.
  module DiffSource
    module Readers
      define_variant_readers(
        {as_s3_uri, Variants::S3Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # S3 URI pointing to a unified diff file. The file must be in standard
      # unified diff format and stored in an S3 bucket connected to your Agent
      # Space.
      class S3Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Uri | Unknown

    define_variant_factories(
      {s3_uri, S3Uri, ::String},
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
                 when "s3Uri" then Variants::S3Uri.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DiffSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DiffSource",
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
              in Variants::S3Uri then "s3Uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::DiffSource::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::DiffSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::DiffSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::DiffSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::DiffSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents an endpoint discovered during a pentest job.
  class DiscoveredEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI of the discovered endpoint.
    member uri : ::String, "uri", required: true

    # **Required.**
    # The unique identifier of the pentest job that discovered the endpoint.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # **Required.**
    # The unique identifier of the task that discovered the endpoint.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The unique identifier of the agent space associated with the
    # discovered endpoint.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The evidence that led to the discovery of the endpoint.
    member evidence : ::String, "evidence"

    # The HTTP operation associated with the discovered endpoint.
    member operation : ::String, "operation"

    # A description of the discovered endpoint.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains DNS verification details for a target domain, including the DNS
  # record to create for domain ownership verification.
  class DnsVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verification token to include in the DNS record value.
    member token : ::String, "token"

    # The name of the DNS record to create for verification.
    member dns_record_name : ::String, "dnsRecordName"

    # The type of DNS record to create. Currently, only TXT is supported.
    member dns_record_type : (AWS::SecurityAgent::DNSRecordType | ::String), "dnsRecordType", converter: AWS::SecurityAgent::Converters::DNSRecordType

    define_shape_methods
  end

  # Represents a document that provides context for security testing.
  class DocumentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 location of the document.
    member s3_location : ::String, "s3Location"

    # The unique identifier of the artifact associated with the document.
    member artifact_id : ::String, "artifactId"

    # A reference to a document in an integrated third-party provider.
    member integrated_document : AWS::SecurityAgent::IntegratedDocument, "integratedDocument"

    define_shape_methods
  end

  # Method used to verify domain ownership.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::DomainVerificationMethod, DomainVerificationMethod,
    {DnsTxt, "DNS_TXT", "Verify ownership via DNS TXT record."},
    {HttpRoute, "HTTP_ROUTE", "Verify ownership via HTTP route."},
    {PrivateVpc, "PRIVATE_VPC", "Verify ownership via IP for private VPC pentests."},
  )

  # Represents a target endpoint for penetration testing.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URI of the endpoint.
    member uri : ::String, "uri"

    define_shape_methods
  end

  # Error code for pentest job failure.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ErrorCode, ErrorCode,
    {ClientError, "CLIENT_ERROR", "Failure caused by a client-side error."},
    {InternalError, "INTERNAL_ERROR", "Failure caused by an internal error."},
    {StoppedByUser, "STOPPED_BY_USER", "Pentest job was stopped by the user."},
    {PausedByUser, "PAUSED_BY_USER", "Pentest job was paused by the user."},
  )

  # Contains error information for a pentest job that encountered an error.
  class ErrorInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code. Valid values include CLIENT_ERROR, INTERNAL_ERROR, and
    # STOPPED_BY_USER.
    member code : (AWS::SecurityAgent::ErrorCode | ::String), "code", converter: AWS::SecurityAgent::Converters::ErrorCode

    # A message describing the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Contains contextual information about the execution of a pentest job,
  # such as errors, warnings, or informational messages.
  class ExecutionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of context. Valid values include ERROR, CLIENT_ERROR,
    # WARNING, and INFO.
    member context_type : (AWS::SecurityAgent::ContextType | ::String), "contextType", converter: AWS::SecurityAgent::Converters::ContextType

    # The context message.
    member context : ::String, "context"

    # The date and time the context was recorded, in UTC format.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Represents a security finding discovered during a pentest job. A finding
  # contains details about a vulnerability, including its risk level,
  # confidence, and remediation status.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The unique identifier of the agent space associated with the finding.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The unique identifier of the pentest associated with the finding.
    member pentest_id : ::String, "pentestId"

    # The unique identifier of the pentest job that produced the finding.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the code review associated with the finding.
    member code_review_id : ::String, "codeReviewId"

    # The unique identifier of the code review job that produced the
    # finding.
    member code_review_job_id : ::String, "codeReviewJobId"

    # The unique identifier of the task that produced the finding.
    member task_id : ::String, "taskId"

    # The name of the finding.
    member name : ::String, "name"

    # A description of the finding.
    member description : ::String, "description"

    # The current status of the finding. Valid values include ACTIVE,
    # RESOLVED, ACCEPTED, and FALSE_POSITIVE.
    member status : (AWS::SecurityAgent::FindingStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::FindingStatus

    # The type of security risk identified by the finding.
    member risk_type : ::String, "riskType"

    # The risk level of the finding. Valid values include UNKNOWN,
    # INFORMATIONAL, LOW, MEDIUM, HIGH, and CRITICAL.
    member risk_level : (AWS::SecurityAgent::RiskLevel | ::String), "riskLevel", converter: AWS::SecurityAgent::Converters::RiskLevel

    # The numerical risk score of the finding.
    member risk_score : ::String, "riskScore"

    # The reasoning behind the finding, explaining why it was identified as
    # a vulnerability.
    member reasoning : ::String, "reasoning"

    # The confidence level of the finding. Valid values include
    # FALSE_POSITIVE, UNCONFIRMED, LOW, MEDIUM, and HIGH.
    member confidence : (AWS::SecurityAgent::ConfidenceLevel | ::String), "confidence", converter: AWS::SecurityAgent::Converters::ConfidenceLevel

    # The simulated validation status of the finding. Valid values are
    # NOT_VALIDATED, VALIDATING, CONFIRMED, NOT_REPRODUCED, and
    # VALIDATION_FAILED.
    member validation_status : (AWS::SecurityAgent::ValidationStatus | ::String), "validationStatus", converter: AWS::SecurityAgent::Converters::ValidationStatus

    # The attack script used to reproduce the finding.
    member attack_script : ::String, "attackScript"

    # The suggested fix for the finding, describing the changes recommended
    # to remediate the vulnerability, with example code or configuration.
    member remediation_code : ::String, "remediationCode"

    # The code remediation task associated with the finding, if code
    # remediation was initiated.
    member code_remediation_task : AWS::SecurityAgent::CodeRemediationTask, "codeRemediationTask"

    # The identifier of the entity that last updated the finding.
    member last_updated_by : ::String, "lastUpdatedBy"

    # A customer-provided note on the finding.
    member customer_note : ::String, "customerNote"

    # The file locations involved in the vulnerability, as reported by the
    # code scanner.
    member code_locations : ::Array(AWS::SecurityAgent::CodeLocation), "codeLocations"

    # The verification script metadata for reproducing the finding,
    # including download URL, instructions, and required environment
    # variables.
    member verification_script : AWS::SecurityAgent::VerificationScript, "verificationScript"

    # The rationale provided by the alignment agent explaining how the
    # finding was adjusted based on customer preferences.
    member alignment_rationale : ::String, "alignmentRationale"

    # The list of pentest job identifiers for revalidation jobs that
    # retested this finding.
    member revalidation_job_ids : ::Array(::String), "revalidationJobIds"

    # The identifier of the original finding that this revalidation finding
    # was produced from.
    member original_finding_id : ::String, "originalFindingId"

    # The issue in a third-party issue tracker that this finding has been
    # exported to.
    member linked_issue : AWS::SecurityAgent::LinkedIssue, "linkedIssue"

    # The date and time the finding was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the finding was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Finding status.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::FindingStatus, FindingStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
    {Accepted, "ACCEPTED", ""},
    {FalsePositive, "FALSE_POSITIVE", ""},
  )

  # Contains summary information about a security finding.
  class FindingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The unique identifier of the agent space associated with the finding.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The unique identifier of the pentest associated with the finding.
    member pentest_id : ::String, "pentestId"

    # The unique identifier of the pentest job that produced the finding.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the code review associated with the finding.
    member code_review_id : ::String, "codeReviewId"

    # The unique identifier of the code review job that produced the
    # finding.
    member code_review_job_id : ::String, "codeReviewJobId"

    # The name of the finding.
    member name : ::String, "name"

    # The current status of the finding.
    member status : (AWS::SecurityAgent::FindingStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::FindingStatus

    # The type of security risk identified by the finding.
    member risk_type : ::String, "riskType"

    # The risk level of the finding.
    member risk_level : (AWS::SecurityAgent::RiskLevel | ::String), "riskLevel", converter: AWS::SecurityAgent::Converters::RiskLevel

    # The confidence level of the finding.
    member confidence : (AWS::SecurityAgent::ConfidenceLevel | ::String), "confidence", converter: AWS::SecurityAgent::Converters::ConfidenceLevel

    # The simulated validation status of the finding.
    member validation_status : (AWS::SecurityAgent::ValidationStatus | ::String), "validationStatus", converter: AWS::SecurityAgent::Converters::ValidationStatus

    # The date and time the finding was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the finding was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application to retrieve.
    member application_id : ::String, "applicationId", required: true

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The domain associated with the application.
    member domain : ::String, "domain", required: true

    # The name of the application.
    member application_name : ::String, "applicationName"

    # The IAM Identity Center configuration for the application.
    member idc_configuration : AWS::SecurityAgent::IdCConfiguration, "idcConfiguration"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # application.
    member role_arn : ::String, "roleArn"

    # The identifier of the default AWS KMS key used to encrypt data for the
    # application.
    member default_kms_key_id : ::String, "defaultKmsKeyId"

    define_shape_methods
  end

  class GetArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the artifact.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the artifact to retrieve.
    member artifact_id : ::String, "artifactId", required: true

    define_shape_methods
  end

  class GetArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent space that contains the artifact.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the artifact.
    member artifact_id : ::String, "artifactId", required: true

    # **Required.**
    # The artifact content and type.
    member artifact : AWS::SecurityAgent::Artifact, "artifact", required: true

    # **Required.**
    # The file name of the artifact.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # The date and time the artifact was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class GetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the integration to retrieve.
    member integration_id : ::String, "integrationId", required: true

    define_shape_methods
  end

  class GetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The installation identifier from the integration provider.
    member installation_id : ::String, "installationId", required: true

    # **Required.**
    # The integration provider.
    member provider : (AWS::SecurityAgent::Provider | ::String), "provider", converter: AWS::SecurityAgent::Converters::Provider, required: true

    # **Required.**
    # The type of the integration provider.
    member provider_type : (AWS::SecurityAgent::ProviderType | ::String), "providerType", converter: AWS::SecurityAgent::Converters::ProviderType, required: true

    # The display name of the integration.
    member display_name : ::String, "displayName"

    # The identifier of the AWS KMS key used to encrypt data associated with
    # the integration.
    member kms_key_id : ::String, "kmsKeyId"

    # The HTTPS URL of the customer self-hosted instance, such as a GitHub
    # Enterprise Server or self-managed GitLab instance. This value is
    # absent for SaaS integrations.
    member target_url : ::String, "targetUrl"

    # The Atlassian Cloud site URL for Atlassian integrations.
    member site_url : ::String, "siteUrl"

    # The payload URL of the integration's webhook, once it has been
    # created. The signing secret is never returned on a read.
    member webhook_url : ::String, "webhookUrl"

    # The name of the private connection used to reach the integration's
    # self-hosted instance over private networking, if one is configured.
    member private_connection_name : ::String, "privateConnectionName"

    define_shape_methods
  end

  class GetSecurityRequirementPackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to retrieve.
    member pack_id : ::String, "packId", required: true

    define_shape_methods
  end

  class GetSecurityRequirementPackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the security requirement pack.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The name of the security requirement pack.
    member name : ::String, "name", required: true

    # **Required.**
    # The management type of the pack. Valid values are AWS_MANAGED and
    # CUSTOMER_MANAGED.
    member management_type : (AWS::SecurityAgent::ManagementType | ::String), "managementType", converter: AWS::SecurityAgent::Converters::ManagementType, required: true

    # **Required.**
    # The status of the security requirement pack.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus, required: true

    # **Required.**
    # The date and time the security requirement pack was created, in UTC
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the security requirement pack was last updated, in
    # UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the security requirement pack.
    member description : ::String, "description"

    # The vendor name for AWS managed packs, such as ISO or NIST.
    member vendor_name : ::String, "vendorName"

    # The status of the security requirements import workflow for this pack.
    member import_status : (AWS::SecurityAgent::SecurityRequirementPackImportStatus | ::String), "importStatus", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackImportStatus

    # The identifier of the AWS KMS key used to encrypt pack contents.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # The input required to create a GitHub integration, including the OAuth
  # authorization code and CSRF state.
  class GitHubIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OAuth authorization code received from GitHub.
    member code : ::String, "code", required: true

    # **Required.**
    # The CSRF state token for validating the OAuth flow.
    member state : ::String, "state", required: true

    # The name of the GitHub organization to integrate with.
    member organization_name : ::String, "organizationName"

    # The HTTPS URL of a self-hosted GitHub Enterprise Server instance. Omit
    # this value for GitHub.com.
    member target_url : ::String, "targetUrl"

    # The installation identifier provided by GitHub Enterprise Server on
    # the install callback. Required for GitHub Enterprise Server
    # integrations and ignored for GitHub.com.
    member installation_id : ::String, "installationId"

    define_shape_methods
  end

  # Contains metadata about a GitHub repository that is integrated with the
  # service.
  class GitHubRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the GitHub repository.
    member name : ::String, "name", required: true

    # **Required.**
    # The provider-specific resource identifier for the GitHub repository.
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The owner of the GitHub repository.
    member owner : ::String, "owner", required: true

    # The access type of the GitHub repository. Valid values are PRIVATE and
    # PUBLIC.
    member access_type : (AWS::SecurityAgent::AccessType | ::String), "accessType", converter: AWS::SecurityAgent::Converters::AccessType

    define_shape_methods
  end

  # Represents a GitHub repository resource used in an integration.
  class GitHubRepositoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the GitHub repository.
    member name : ::String, "name", required: true

    # **Required.**
    # The owner of the GitHub repository.
    member owner : ::String, "owner", required: true

    define_shape_methods
  end

  # The capabilities enabled for a GitHub resource integration.
  class GitHubResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter groups that control which pull request events start an
    # automatic code review when `leaveComments` is enabled. A review starts
    # when any group matches. If you omit this, a review starts on
    # `PULL_REQUEST_READY_FOR_REVIEW` events.
    member trigger_filter_groups : ::Array(AWS::SecurityAgent::TriggerFilterGroup), "triggerFilterGroups"

    # Indicates whether the integration can leave comments on pull requests.
    member leave_comments : ::Bool, "leaveComments"

    # Indicates whether the integration can create code remediation pull
    # requests.
    member remediate_code : ::Bool, "remediateCode"

    define_shape_methods
  end

  # The configuration for creating a GitLab integration.
  class GitLabIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GitLab access token used to authenticate. This can be a personal
    # access token or a group access token.
    member access_token : ::String, "accessToken", required: true

    # **Required.**
    # The type of GitLab access token provided in accessToken.
    member token_type : (AWS::SecurityAgent::GitLabTokenType | ::String), "tokenType", converter: AWS::SecurityAgent::Converters::GitLabTokenType, required: true

    # The HTTPS URL of a self-managed GitLab instance. Omit this value for
    # GitLab SaaS (gitlab.com).
    member target_url : ::String, "targetUrl"

    # The identifier of the GitLab group. Required when tokenType is group
    # and ignored for personal tokens.
    member group_id : ::String, "groupId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", target_url="
      @target_url.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ">"
    end
  end

  # Metadata for an integrated GitLab repository.
  class GitLabRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The namespace (group or user path) that owns the project.
    member namespace : ::String, "namespace", required: true

    member access_type : (AWS::SecurityAgent::AccessType | ::String), "accessType", converter: AWS::SecurityAgent::Converters::AccessType

    define_shape_methods
  end

  # A GitLab repository integrated as a resource.
  class GitLabRepositoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The namespace (group or user path) that owns the project.
    member namespace : ::String, "namespace", required: true

    define_shape_methods
  end

  # Capabilities for an integrated GitLab repository.
  class GitLabResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter groups that control which merge request events start an
    # automatic code review when `leaveComments` is enabled. A review starts
    # when any group matches. If you omit this, a review starts on
    # `PULL_REQUEST_READY_FOR_REVIEW` events.
    member trigger_filter_groups : ::Array(AWS::SecurityAgent::TriggerFilterGroup), "triggerFilterGroups"

    # Whether to post code review comments on merge request discussions.
    member leave_comments : ::Bool, "leaveComments"

    # Whether to create merge requests with automated fixes.
    member remediate_code : ::Bool, "remediateCode"

    define_shape_methods
  end

  # The type of GitLab access token.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::GitLabTokenType, GitLabTokenType,
    {Personal, "PERSONAL", ""},
    {Group, "GROUP", ""},
  )

  # Contains metadata about an IAM Identity Center group member, including
  # the group display name and description.
  class GroupMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name of the group.
    member display_name : ::String, "displayName"

    # The description of the group.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains HTTP route verification details for a target domain, including
  # the route path and token to serve for domain ownership verification.
  class HttpVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verification token to serve at the specified route path.
    member token : ::String, "token"

    # The HTTP route path where the verification token must be served.
    member route_path : ::String, "routePath"

    define_shape_methods
  end

  # The IAM Identity Center configuration for an application.
  class IdCConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM Identity Center application.
    member idc_application_arn : ::String, "idcApplicationArn"

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member idc_instance_arn : ::String, "idcInstanceArn"

    define_shape_methods
  end

  class ImportSecurityRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to import
    # requirements into.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The import source containing the documents to extract security
    # requirements from.
    member input : AWS::SecurityAgent::ImportSource::Type, "input", converter: AWS::SecurityAgent::ImportSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pack_id="
      @pack_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ImportSecurityRequirementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the security requirement pack.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The status of the import workflow.
    member import_status : (AWS::SecurityAgent::SecurityRequirementPackImportStatus | ::String), "importStatus", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackImportStatus, required: true

    define_shape_methods
  end

  # The source from which to import security requirements. Currently supports
  # document uploads.
  module ImportSource
    module Readers
      define_variant_readers(
        {as_documents, Variants::Documents, ::Array(AWS::SecurityAgent::SecurityRequirementArtifact)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of documents to extract security requirements from.
      class Documents
        getter value : ::Array(AWS::SecurityAgent::SecurityRequirementArtifact)

        def initialize(@value : ::Array(AWS::SecurityAgent::SecurityRequirementArtifact))
        end

        include Readers
        override_variant_reader(as_documents, ::Array(AWS::SecurityAgent::SecurityRequirementArtifact))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::SecurityAgent::SecurityRequirementArtifact
          pull.read_array { arr << AWS::SecurityAgent::SecurityRequirementArtifact.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Documents | Unknown

    define_variant_factories(
      {documents, Documents, ::Array(AWS::SecurityAgent::SecurityRequirementArtifact)},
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
                 when "documents" then Variants::Documents.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ImportSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ImportSource",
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
              in Variants::Documents then "documents"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::ImportSource::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::ImportSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::ImportSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::ImportSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::ImportSource.to_json(__v, json) } }
        end
      end
    end
  end

  class InitiateProviderRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The provider to initiate registration with.
    member provider : (AWS::SecurityAgent::Provider | ::String), "provider", converter: AWS::SecurityAgent::Converters::Provider, required: true

    # The HTTPS URL of a self-managed provider instance. Omit for SaaS
    # providers.
    member target_url : ::String, "targetUrl"

    # The name of the organization to connect.
    member organization_name : ::String, "organizationName"

    # The client ID of the OAuth application registered on your self-managed
    # provider instance.
    member client_id : ::String, "clientId"

    # The client secret of the OAuth application registered on your
    # self-managed provider instance.
    member client_secret : ::String, "clientSecret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider="
      @provider.inspect(io)
      io << ", target_url="
      @target_url.inspect(io)
      io << ", organization_name="
      @organization_name.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InitiateProviderRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL to redirect the user to for completing the OAuth
    # authorization.
    member redirect_to : ::String, "redirectTo", required: true

    # **Required.**
    # The CSRF state token to use when completing the OAuth flow.
    member csrf_state : ::String, "csrfState", required: true

    define_shape_methods
  end

  # A reference to a document in a third-party provider, such as a
  # Confluence page linked via an integration.
  class IntegratedDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the integration that provides access to the
    # document.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The provider-specific resource identifier for the document.
    member resource_id : ::String, "resourceId", required: true

    define_shape_methods
  end

  # Represents a code repository that is integrated with the service through
  # a third-party provider.
  class IntegratedRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the integration that provides access to the
    # repository.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The provider-specific resource identifier for the repository.
    member provider_resource_id : ::String, "providerResourceId", required: true

    # An optional override for the repository branch.
    member branch : ::String, "branch"

    define_shape_methods
  end

  # Represents an integrated resource from a third-party provider. This is a
  # union type that contains provider-specific resource information.
  module IntegratedResource
    module Readers
      define_variant_readers(
        {as_github_repository, Variants::GithubRepository, AWS::SecurityAgent::GitHubRepositoryResource},
        {as_gitlab_repository, Variants::GitlabRepository, AWS::SecurityAgent::GitLabRepositoryResource},
        {as_bitbucket_repository, Variants::BitbucketRepository, AWS::SecurityAgent::BitbucketRepositoryResource},
        {as_confluence_document, Variants::ConfluenceDocument, AWS::SecurityAgent::ConfluenceDocumentResource},
        {as_azure_dev_ops_repository, Variants::AzureDevOpsRepository, AWS::SecurityAgent::AzureDevOpsRepositoryResource},
        {as_jira_project, Variants::JiraProject, AWS::SecurityAgent::JiraProjectResource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub repository resource information.
      class GithubRepository
        getter value : AWS::SecurityAgent::GitHubRepositoryResource

        def initialize(@value : AWS::SecurityAgent::GitHubRepositoryResource)
        end

        include Readers
        override_variant_reader(as_github_repository, AWS::SecurityAgent::GitHubRepositoryResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitHubRepositoryResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class GitlabRepository
        getter value : AWS::SecurityAgent::GitLabRepositoryResource

        def initialize(@value : AWS::SecurityAgent::GitLabRepositoryResource)
        end

        include Readers
        override_variant_reader(as_gitlab_repository, AWS::SecurityAgent::GitLabRepositoryResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitLabRepositoryResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class BitbucketRepository
        getter value : AWS::SecurityAgent::BitbucketRepositoryResource

        def initialize(@value : AWS::SecurityAgent::BitbucketRepositoryResource)
        end

        include Readers
        override_variant_reader(as_bitbucket_repository, AWS::SecurityAgent::BitbucketRepositoryResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::BitbucketRepositoryResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConfluenceDocument
        getter value : AWS::SecurityAgent::ConfluenceDocumentResource

        def initialize(@value : AWS::SecurityAgent::ConfluenceDocumentResource)
        end

        include Readers
        override_variant_reader(as_confluence_document, AWS::SecurityAgent::ConfluenceDocumentResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::ConfluenceDocumentResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure DevOps repository resource information.
      class AzureDevOpsRepository
        getter value : AWS::SecurityAgent::AzureDevOpsRepositoryResource

        def initialize(@value : AWS::SecurityAgent::AzureDevOpsRepositoryResource)
        end

        include Readers
        override_variant_reader(as_azure_dev_ops_repository, AWS::SecurityAgent::AzureDevOpsRepositoryResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::AzureDevOpsRepositoryResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Jira project resource information.
      class JiraProject
        getter value : AWS::SecurityAgent::JiraProjectResource

        def initialize(@value : AWS::SecurityAgent::JiraProjectResource)
        end

        include Readers
        override_variant_reader(as_jira_project, AWS::SecurityAgent::JiraProjectResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::JiraProjectResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GithubRepository | Variants::GitlabRepository | Variants::BitbucketRepository | Variants::ConfluenceDocument | Variants::AzureDevOpsRepository | Variants::JiraProject | Unknown

    define_variant_factories(
      {github_repository, GithubRepository, AWS::SecurityAgent::GitHubRepositoryResource},
      {gitlab_repository, GitlabRepository, AWS::SecurityAgent::GitLabRepositoryResource},
      {bitbucket_repository, BitbucketRepository, AWS::SecurityAgent::BitbucketRepositoryResource},
      {confluence_document, ConfluenceDocument, AWS::SecurityAgent::ConfluenceDocumentResource},
      {azure_dev_ops_repository, AzureDevOpsRepository, AWS::SecurityAgent::AzureDevOpsRepositoryResource},
      {jira_project, JiraProject, AWS::SecurityAgent::JiraProjectResource},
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
                 when "githubRepository"      then Variants::GithubRepository.new(pull)
                 when "gitlabRepository"      then Variants::GitlabRepository.new(pull)
                 when "bitbucketRepository"   then Variants::BitbucketRepository.new(pull)
                 when "confluenceDocument"    then Variants::ConfluenceDocument.new(pull)
                 when "azureDevOpsRepository" then Variants::AzureDevOpsRepository.new(pull)
                 when "jiraProject"           then Variants::JiraProject.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegratedResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegratedResource",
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
              in Variants::GithubRepository      then "githubRepository"
              in Variants::GitlabRepository      then "gitlabRepository"
              in Variants::BitbucketRepository   then "bitbucketRepository"
              in Variants::ConfluenceDocument    then "confluenceDocument"
              in Variants::AzureDevOpsRepository then "azureDevOpsRepository"
              in Variants::JiraProject           then "jiraProject"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::IntegratedResource::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::IntegratedResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::IntegratedResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::IntegratedResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::IntegratedResource.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents an input item for updating integrated resources, including
  # the resource and its capabilities.
  class IntegratedResourceInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The integrated resource to update.
    member resource : AWS::SecurityAgent::IntegratedResource::Type, "resource", converter: AWS::SecurityAgent::IntegratedResource, required: true

    # The capabilities to enable for the integrated resource.
    member capabilities : AWS::SecurityAgent::ProviderResourceCapabilities::Type, "capabilities", converter: AWS::SecurityAgent::ProviderResourceCapabilities

    define_shape_methods
  end

  # Contains metadata about an integrated resource. This is a union type that
  # contains provider-specific metadata.
  module IntegratedResourceMetadata
    module Readers
      define_variant_readers(
        {as_github_repository, Variants::GithubRepository, AWS::SecurityAgent::GitHubRepositoryMetadata},
        {as_gitlab_repository, Variants::GitlabRepository, AWS::SecurityAgent::GitLabRepositoryMetadata},
        {as_bitbucket_repository, Variants::BitbucketRepository, AWS::SecurityAgent::BitbucketRepositoryMetadata},
        {as_confluence_document, Variants::ConfluenceDocument, AWS::SecurityAgent::ConfluenceDocumentMetadata},
        {as_azure_dev_ops_repository, Variants::AzureDevOpsRepository, AWS::SecurityAgent::AzureDevOpsRepositoryMetadata},
        {as_jira_project, Variants::JiraProject, AWS::SecurityAgent::JiraProjectMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub repository metadata.
      class GithubRepository
        getter value : AWS::SecurityAgent::GitHubRepositoryMetadata

        def initialize(@value : AWS::SecurityAgent::GitHubRepositoryMetadata)
        end

        include Readers
        override_variant_reader(as_github_repository, AWS::SecurityAgent::GitHubRepositoryMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitHubRepositoryMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class GitlabRepository
        getter value : AWS::SecurityAgent::GitLabRepositoryMetadata

        def initialize(@value : AWS::SecurityAgent::GitLabRepositoryMetadata)
        end

        include Readers
        override_variant_reader(as_gitlab_repository, AWS::SecurityAgent::GitLabRepositoryMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitLabRepositoryMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class BitbucketRepository
        getter value : AWS::SecurityAgent::BitbucketRepositoryMetadata

        def initialize(@value : AWS::SecurityAgent::BitbucketRepositoryMetadata)
        end

        include Readers
        override_variant_reader(as_bitbucket_repository, AWS::SecurityAgent::BitbucketRepositoryMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::BitbucketRepositoryMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConfluenceDocument
        getter value : AWS::SecurityAgent::ConfluenceDocumentMetadata

        def initialize(@value : AWS::SecurityAgent::ConfluenceDocumentMetadata)
        end

        include Readers
        override_variant_reader(as_confluence_document, AWS::SecurityAgent::ConfluenceDocumentMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::ConfluenceDocumentMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure DevOps repository metadata.
      class AzureDevOpsRepository
        getter value : AWS::SecurityAgent::AzureDevOpsRepositoryMetadata

        def initialize(@value : AWS::SecurityAgent::AzureDevOpsRepositoryMetadata)
        end

        include Readers
        override_variant_reader(as_azure_dev_ops_repository, AWS::SecurityAgent::AzureDevOpsRepositoryMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::AzureDevOpsRepositoryMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Jira project metadata.
      class JiraProject
        getter value : AWS::SecurityAgent::JiraProjectMetadata

        def initialize(@value : AWS::SecurityAgent::JiraProjectMetadata)
        end

        include Readers
        override_variant_reader(as_jira_project, AWS::SecurityAgent::JiraProjectMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::JiraProjectMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GithubRepository | Variants::GitlabRepository | Variants::BitbucketRepository | Variants::ConfluenceDocument | Variants::AzureDevOpsRepository | Variants::JiraProject | Unknown

    define_variant_factories(
      {github_repository, GithubRepository, AWS::SecurityAgent::GitHubRepositoryMetadata},
      {gitlab_repository, GitlabRepository, AWS::SecurityAgent::GitLabRepositoryMetadata},
      {bitbucket_repository, BitbucketRepository, AWS::SecurityAgent::BitbucketRepositoryMetadata},
      {confluence_document, ConfluenceDocument, AWS::SecurityAgent::ConfluenceDocumentMetadata},
      {azure_dev_ops_repository, AzureDevOpsRepository, AWS::SecurityAgent::AzureDevOpsRepositoryMetadata},
      {jira_project, JiraProject, AWS::SecurityAgent::JiraProjectMetadata},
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
                 when "githubRepository"      then Variants::GithubRepository.new(pull)
                 when "gitlabRepository"      then Variants::GitlabRepository.new(pull)
                 when "bitbucketRepository"   then Variants::BitbucketRepository.new(pull)
                 when "confluenceDocument"    then Variants::ConfluenceDocument.new(pull)
                 when "azureDevOpsRepository" then Variants::AzureDevOpsRepository.new(pull)
                 when "jiraProject"           then Variants::JiraProject.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegratedResourceMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegratedResourceMetadata",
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
              in Variants::GithubRepository      then "githubRepository"
              in Variants::GitlabRepository      then "gitlabRepository"
              in Variants::BitbucketRepository   then "bitbucketRepository"
              in Variants::ConfluenceDocument    then "confluenceDocument"
              in Variants::AzureDevOpsRepository then "azureDevOpsRepository"
              in Variants::JiraProject           then "jiraProject"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::IntegratedResourceMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::IntegratedResourceMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::IntegratedResourceMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::IntegratedResourceMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::IntegratedResourceMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains summary information about an integrated resource.
  class IntegratedResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the integration that provides access to the
    # resource.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The metadata for the integrated resource.
    member resource : AWS::SecurityAgent::IntegratedResourceMetadata::Type, "resource", converter: AWS::SecurityAgent::IntegratedResourceMetadata, required: true

    # The capabilities enabled for the integrated resource.
    member capabilities : AWS::SecurityAgent::ProviderResourceCapabilities::Type, "capabilities", converter: AWS::SecurityAgent::ProviderResourceCapabilities

    define_shape_methods
  end

  # A filter for listing integrations. This is a union type where you can
  # filter by provider or provider type.
  module IntegrationFilter
    module Readers
      define_variant_readers(
        {as_provider, Variants::Provider, (AWS::SecurityAgent::Provider | ::String)},
        {as_provider_type, Variants::ProviderType, (AWS::SecurityAgent::ProviderType | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter integrations by provider.
      class Provider
        getter value : (AWS::SecurityAgent::Provider | ::String)

        def initialize(@value : (AWS::SecurityAgent::Provider | ::String))
        end

        include Readers
        override_variant_reader(as_provider, (AWS::SecurityAgent::Provider | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::Converters::Provider.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::SecurityAgent::Converters::Provider.to_json(value, json)
        end
      end

      # Filter integrations by provider type.
      class ProviderType
        getter value : (AWS::SecurityAgent::ProviderType | ::String)

        def initialize(@value : (AWS::SecurityAgent::ProviderType | ::String))
        end

        include Readers
        override_variant_reader(as_provider_type, (AWS::SecurityAgent::ProviderType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::Converters::ProviderType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::SecurityAgent::Converters::ProviderType.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Provider | Variants::ProviderType | Unknown

    define_variant_factories(
      {provider, Provider, (AWS::SecurityAgent::Provider | ::String)},
      {provider_type, ProviderType, (AWS::SecurityAgent::ProviderType | ::String)},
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
                 when "provider"     then Variants::Provider.new(pull)
                 when "providerType" then Variants::ProviderType.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegrationFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegrationFilter",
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
              in Variants::Provider     then "provider"
              in Variants::ProviderType then "providerType"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::IntegrationFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::IntegrationFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::IntegrationFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::IntegrationFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::IntegrationFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains summary information about an integration.
  class IntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The installation identifier from the integration provider.
    member installation_id : ::String, "installationId", required: true

    # **Required.**
    # The integration provider.
    member provider : (AWS::SecurityAgent::Provider | ::String), "provider", converter: AWS::SecurityAgent::Converters::Provider, required: true

    # **Required.**
    # The type of the integration provider.
    member provider_type : (AWS::SecurityAgent::ProviderType | ::String), "providerType", converter: AWS::SecurityAgent::Converters::ProviderType, required: true

    # **Required.**
    # The display name of the integration.
    member display_name : ::String, "displayName", required: true

    # The HTTPS URL of the customer self-hosted instance, such as a GitHub
    # Enterprise Server or self-managed GitLab instance. This value is
    # absent for SaaS integrations.
    member target_url : ::String, "targetUrl"

    # The payload URL of the integration's webhook, once it has been
    # created. The signing secret is never returned on a read.
    member webhook_url : ::String, "webhookUrl"

    # The name of the private connection used to reach the integration's
    # self-hosted instance over private networking, if one is configured.
    member private_connection_name : ::String, "privateConnectionName"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred during the processing of your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The IP address type of a resource gateway.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  # The destination for filing findings as issues in an integrated issue
  # tracker.
  class IssueDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The integration identifier for the issue-tracker provider.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The identifier of the project the issues are filed under.
    member project_key : ::String, "projectKey", required: true

    define_shape_methods
  end

  # The configuration for creating a Jira integration.
  class JiraIntegrationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Atlassian installation identifier, available from the Atlassian
    # administration console.
    member installation_id : ::String, "installationId", required: true

    # **Required.**
    # The OAuth 2.0 authorization code returned from the consent redirect.
    member code : ::String, "code", required: true

    # **Required.**
    # The CSRF state token echoed back from the OAuth redirect.
    member state : ::String, "state", required: true

    # **Required.**
    # The Jira Cloud site URL, for example https://mysite.atlassian.net.
    member site_url : ::String, "siteUrl", required: true

    define_shape_methods
  end

  # Contains metadata about a Jira project that is integrated with the
  # service.
  class JiraProjectMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The Jira project key, for example PROJ.
    member project_key : ::String, "projectKey", required: true

    # **Required.**
    # The Jira project identifier.
    member project_id : ::String, "projectId", required: true

    # The display name of the Jira project.
    member project_name : ::String, "projectName"

    define_shape_methods
  end

  # Represents a Jira project resource used in an integration.
  class JiraProjectResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The Jira project key, for example PROJ.
    member project_key : ::String, "projectKey", required: true

    # **Required.**
    # The Jira project identifier.
    member project_id : ::String, "projectId", required: true

    # The display name of the Jira project.
    member project_name : ::String, "projectName"

    define_shape_methods
  end

  # Capabilities for an integrated Jira project.
  class JiraResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to create issues in the integrated jira project.
    member create_issue : ::Bool, "createIssue"

    # Whether to post comments on issues in the integrated jira project.
    member comment_issue : ::Bool, "commentIssue"

    define_shape_methods
  end

  # Status of a pentest job.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::JobStatus, JobStatus,
    {InProgress, "IN_PROGRESS", "Pentest job is currently running."},
    {Stopping, "STOPPING", "Pentest job is being stopped."},
    {Stopped, "STOPPED", "Pentest job was stopped by the user."},
    {Pausing, "PAUSING", "Pentest job is being paused."},
    {Paused, "PAUSED", "Pentest job is paused. A paused job can be resumed from its last saved\ncheckpoint within 7 days of the job's creation."},
    {Failed, "FAILED", "Pentest job failed during execution."},
    {Completed, "COMPLETED", "Pentest job completed successfully."},
  )

  # The type of pentest job execution.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::JobType, JobType,
    {Full, "FULL", "A full pentest job that executes all phases including scanning, managed\nexecution, and guided exploration."},
    {Revalidation, "REVALIDATION", "A targeted revalidation job that retests specific findings to determine\nwhether they are still exploitable."},
    {Cicd, "CICD", "A CI/CD pentest job that tests only the code changes in a single pipeline\nrun, as determined by the scope changes supplied when the job is started."},
  )

  # A reference to an issue created for a finding in a third-party issue
  # tracker.
  class LinkedIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The issue-tracker provider.
    member provider : (AWS::SecurityAgent::Provider | ::String), "provider", converter: AWS::SecurityAgent::Converters::Provider

    # The integration identifier for the issue-tracker provider.
    member integration_id : ::String, "integrationId"

    # The key of the project the issue belongs to.
    member project_key : ::String, "projectKey"

    # The issue key.
    member issue_key : ::String, "issueKey"

    # The stable numeric issue identifier.
    member issue_id : ::String, "issueId"

    # The issue URL.
    member issue_url : ::String, "issueUrl"

    # The Atlassian Cloud site URL.
    member site_url : ::String, "siteUrl"

    define_shape_methods
  end

  class ListActorMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The unique identifier of the agent space that owns the pentest.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the pentest that the actor belongs to.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # The identifier of the actor whose messages to list. The identifier is
    # case-insensitive.
    member actor_identifier : ::String, "actorIdentifier", required: true

    define_shape_methods
  end

  class ListActorMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of messages received for the actor, most recent first.
    member messages : ::Array(AWS::SecurityAgent::ActorMessage), "messages"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Input for listing agent spaces.
  class ListAgentSpacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Output for the ListAgentSpaces operation.
  class ListAgentSpacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of agent space summaries.
    member agent_space_summaries : ::Array(AWS::SecurityAgent::AgentSpaceSummary), "agentSpaceSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of application summaries.
    member application_summaries : ::Array(AWS::SecurityAgent::ApplicationSummary), "applicationSummaries", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListArtifactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space to list artifacts for.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListArtifactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of artifact summaries.
    member artifact_summaries : ::Array(AWS::SecurityAgent::ArtifactSummary), "artifactSummaries", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing tasks associated with a code review job.
  class ListCodeReviewJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The unique identifier of the code review job to list tasks for.
    member code_review_job_id : ::String, "codeReviewJobId"

    # Filter tasks by step name.
    member step_name : (AWS::SecurityAgent::StepName | ::String), "stepName", converter: AWS::SecurityAgent::Converters::StepName

    # Filter tasks by category name.
    member category_name : ::String, "categoryName"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for the ListCodeReviewJobTasks operation.
  class ListCodeReviewJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of code review job task summaries.
    member code_review_job_task_summaries : ::Array(AWS::SecurityAgent::CodeReviewJobTaskSummary), "codeReviewJobTaskSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListCodeReviewJobsForCodeReview operation.
  class ListCodeReviewJobsForCodeReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The unique identifier of the code review to list jobs for.
    member code_review_id : ::String, "codeReviewId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for the ListCodeReviewJobsForCodeReview operation.
  class ListCodeReviewJobsForCodeReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of code review job summaries.
    member code_review_job_summaries : ::Array(AWS::SecurityAgent::CodeReviewJobSummary), "codeReviewJobSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing code reviews with optional filtering.
  class ListCodeReviewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The unique identifier of the agent space to list code reviews for.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the ListCodeReviews operation.
  class ListCodeReviewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of code review summaries.
    member code_review_summaries : ::Array(AWS::SecurityAgent::CodeReviewSummary), "codeReviewSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListDiscoveredEndpoints operation.
  class ListDiscoveredEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The unique identifier of the pentest job to list discovered endpoints
    # for.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A prefix to filter discovered endpoints by URI.
    member prefix : ::String, "prefix"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for the ListDiscoveredEndpoints operation.
  class ListDiscoveredEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of discovered endpoints.
    member discovered_endpoints : ::Array(AWS::SecurityAgent::DiscoveredEndpoint), "discoveredEndpoints"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListFindings operation with filtering support.
  class ListFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The unique identifier of the pentest job to list findings for.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the code review job to list findings for.
    # Mutually exclusive with pentestJobId.
    member code_review_job_id : ::String, "codeReviewJobId"

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # Filter findings by risk type.
    member risk_type : ::String, "riskType"

    # Filter findings by risk level.
    member risk_level : (AWS::SecurityAgent::RiskLevel | ::String), "riskLevel", converter: AWS::SecurityAgent::Converters::RiskLevel

    # Filter findings by status.
    member status : (AWS::SecurityAgent::FindingStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::FindingStatus

    # Filter findings by confidence level.
    member confidence : (AWS::SecurityAgent::ConfidenceLevel | ::String), "confidence", converter: AWS::SecurityAgent::Converters::ConfidenceLevel

    # Filter findings by name.
    member name : ::String, "name"

    define_shape_methods
  end

  # Output for the ListFindings operation.
  class ListFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of finding summaries.
    member findings_summaries : ::Array(AWS::SecurityAgent::FindingSummary), "findingsSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntegratedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space to list integrated resources
    # for.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The unique identifier of the integration to filter by.
    member integration_id : ::String, "integrationId"

    # The type of resource to filter by.
    member resource_type : (AWS::SecurityAgent::ResourceType | ::String), "resourceType", converter: AWS::SecurityAgent::Converters::ResourceType

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListIntegratedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of integrated resource summaries.
    member integrated_resource_summaries : ::Array(AWS::SecurityAgent::IntegratedResourceSummary), "integratedResourceSummaries", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter to apply to the list of integrations.
    member filter : AWS::SecurityAgent::IntegrationFilter::Type, "filter", converter: AWS::SecurityAgent::IntegrationFilter

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of integration summaries.
    member integration_summaries : ::Array(AWS::SecurityAgent::IntegrationSummary), "integrationSummaries", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing agent space members.
  class ListMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application that contains the agent
    # space.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The unique identifier of the agent space to list memberships for.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # Filter memberships by member type.
    member member_type : (AWS::SecurityAgent::MembershipTypeFilter | ::String), "memberType", converter: AWS::SecurityAgent::Converters::MembershipTypeFilter

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Response structure for listing members associated to an agent space.
  class ListMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of membership summaries.
    member membership_summaries : ::Array(AWS::SecurityAgent::MembershipSummary), "membershipSummaries", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing tasks associated with a pentest job.
  class ListPentestJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # The unique identifier of the pentest job to list tasks for.
    member pentest_job_id : ::String, "pentestJobId"

    # Filter tasks by step name. Valid values include PREFLIGHT,
    # STATIC_ANALYSIS, PENTEST, VALIDATION, and FINALIZING.
    member step_name : (AWS::SecurityAgent::StepName | ::String), "stepName", converter: AWS::SecurityAgent::Converters::StepName

    # Filter tasks by category name.
    member category_name : ::String, "categoryName"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for the ListPentestJobTasks operation.
  class ListPentestJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of task summaries.
    member task_summaries : ::Array(AWS::SecurityAgent::TaskSummary), "taskSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListPentestJobsForPentest operation.
  class ListPentestJobsForPentestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The unique identifier of the pentest to list jobs for.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # Filters the returned pentest jobs to only those of the specified job
    # type.
    member job_type : (AWS::SecurityAgent::JobType | ::String), "jobType", converter: AWS::SecurityAgent::Converters::JobType

    define_shape_methods
  end

  # Output for the ListPentestJobsForPentest operation.
  class ListPentestJobsForPentestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of pentest job summaries.
    member pentest_job_summaries : ::Array(AWS::SecurityAgent::PentestJobSummary), "pentestJobSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing pentests with optional filtering.
  class ListPentestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The unique identifier of the agent space to list pentests for.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the ListPentests operation.
  class ListPentestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of pentest summaries.
    member pentest_summaries : ::Array(AWS::SecurityAgent::PentestSummary), "pentestSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrivateConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of private connections to return in a single
    # response.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrivateConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of private connections.
    member private_connections : ::Array(AWS::SecurityAgent::PrivateConnectionSummary), "privateConnections", required: true

    # The token to use to retrieve the next page of results, if more results
    # are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filter criteria for listing security requirement packs.
  class ListSecurityRequirementPackFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter packs by management type. Valid values are AWS_MANAGED and
    # CUSTOMER_MANAGED.
    member management_type : (AWS::SecurityAgent::ManagementType | ::String), "managementType", converter: AWS::SecurityAgent::Converters::ManagementType

    # Filter packs by status. Valid values are ENABLED and DISABLED.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus

    define_shape_methods
  end

  class ListSecurityRequirementPacksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter criteria for listing security requirement packs.
    member filter : AWS::SecurityAgent::ListSecurityRequirementPackFilter, "filter"

    # The pagination token from a previous request to retrieve the next page
    # of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSecurityRequirementPacksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of security requirement pack summaries.
    member security_requirement_pack_summaries : ::Array(AWS::SecurityAgent::SecurityRequirementPackSummary), "securityRequirementPackSummaries", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSecurityRequirementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to list
    # requirements for.
    member pack_id : ::String, "packId", required: true

    # The pagination token from a previous request to retrieve the next page
    # of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSecurityRequirementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of security requirement summaries.
    member security_requirement_summaries : ::Array(AWS::SecurityAgent::SecurityRequirementSummary), "securityRequirementSummaries", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListTagsForResource operation.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # Output for ListTagsForResource operation.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for listing target domains.
  class ListTargetDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Output for the ListTargetDomains operation.
  class ListTargetDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of target domain summaries.
    member target_domain_summaries : ::Array(AWS::SecurityAgent::TargetDomainSummary), "targetDomainSummaries"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing tasks associated with a threat model job.
  class ListThreatModelJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The unique identifier of the threat model job to list tasks for.
    member threat_model_job_id : ::String, "threatModelJobId", required: true

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for the ListThreatModelJobTasks operation.
  class ListThreatModelJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat model job task summaries.
    member threat_model_job_task_summaries : ::Array(AWS::SecurityAgent::ThreatModelJobTaskSummary), "threatModelJobTaskSummaries"

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListThreatModelJobs operation.
  class ListThreatModelJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The unique identifier of the threat model to list jobs for.
    member threat_model_id : ::String, "threatModelId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for the ListThreatModelJobs operation.
  class ListThreatModelJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat model job summaries.
    member threat_model_job_summaries : ::Array(AWS::SecurityAgent::ThreatModelJobSummary), "threatModelJobSummaries"

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing threat models.
  class ListThreatModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The unique identifier of the agent space to list threat models for.
    member agent_space_id : ::String, "agentSpaceId", required: true

    define_shape_methods
  end

  # Output for the ListThreatModels operation.
  class ListThreatModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat model summaries.
    member threat_model_summaries : ::Array(AWS::SecurityAgent::ThreatModelSummary), "threatModelSummaries"

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing threats.
  class ListThreatsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the threat model job to list threats for.
    member threat_job_id : ::String, "threatJobId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Output for the ListThreats operation.
  class ListThreatsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of threat summaries.
    member threats : ::Array(AWS::SecurityAgent::ThreatSummary), "threats"

    # A token to use for paginating results that are returned in the
    # response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The log location for a task, specifying where task execution logs are
  # stored.
  class LogLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of log storage. Currently, only CLOUDWATCH is supported.
    member log_type : (AWS::SecurityAgent::LogType | ::String), "logType", converter: AWS::SecurityAgent::Converters::LogType

    # The CloudWatch Logs location for the task logs.
    member cloud_watch_log : AWS::SecurityAgent::CloudWatchLog, "cloudWatchLog"

    define_shape_methods
  end

  # Type of log storage.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::LogType, LogType,
    {Cloudwatch, "CLOUDWATCH", "Logs stored in CloudWatch."},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ManagementType, ManagementType,
    {AwsManaged, "AWS_MANAGED", ""},
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
  )

  # Contains metadata about a member. This is a union type that contains
  # member-type-specific metadata.
  module MemberMetadata
    module Readers
      define_variant_readers(
        {as_user, Variants::User, AWS::SecurityAgent::UserMetadata},
        {as_group, Variants::Group, AWS::SecurityAgent::GroupMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The user metadata for the member.
      class User
        getter value : AWS::SecurityAgent::UserMetadata

        def initialize(@value : AWS::SecurityAgent::UserMetadata)
        end

        include Readers
        override_variant_reader(as_user, AWS::SecurityAgent::UserMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::UserMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The group metadata for the member.
      class Group
        getter value : AWS::SecurityAgent::GroupMetadata

        def initialize(@value : AWS::SecurityAgent::GroupMetadata)
        end

        include Readers
        override_variant_reader(as_group, AWS::SecurityAgent::GroupMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GroupMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::User | Variants::Group | Unknown

    define_variant_factories(
      {user, User, AWS::SecurityAgent::UserMetadata},
      {group, Group, AWS::SecurityAgent::GroupMetadata},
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
                 when "user"  then Variants::User.new(pull)
                 when "group" then Variants::Group.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MemberMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MemberMetadata",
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
              in Variants::User  then "user"
              in Variants::Group then "group"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::MemberMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::MemberMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::MemberMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::MemberMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::MemberMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration for a membership. This is a union type that contains
  # member-type-specific configuration.
  module MembershipConfig
    module Readers
      define_variant_readers(
        {as_user, Variants::User, AWS::SecurityAgent::UserConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The user configuration for the membership.
      class User
        getter value : AWS::SecurityAgent::UserConfig

        def initialize(@value : AWS::SecurityAgent::UserConfig)
        end

        include Readers
        override_variant_reader(as_user, AWS::SecurityAgent::UserConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::UserConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::User | Unknown

    define_variant_factories(
      {user, User, AWS::SecurityAgent::UserConfig},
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
                 when "user" then Variants::User.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MembershipConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MembershipConfig",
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
              in Variants::User then "user"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::MembershipConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::MembershipConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::MembershipConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::MembershipConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::MembershipConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains summary information about a membership.
  class MembershipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the membership.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The type of member.
    member member_type : (AWS::SecurityAgent::MembershipType | ::String), "memberType", converter: AWS::SecurityAgent::Converters::MembershipType, required: true

    # **Required.**
    # The date and time the membership was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the membership was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the entity that created the membership.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The identifier of the entity that last updated the membership.
    member updated_by : ::String, "updatedBy", required: true

    # The configuration for the membership.
    member config : AWS::SecurityAgent::MembershipConfig::Type, "config", converter: AWS::SecurityAgent::MembershipConfig

    # The metadata for the member.
    member metadata : AWS::SecurityAgent::MemberMetadata::Type, "metadata", converter: AWS::SecurityAgent::MemberMetadata

    define_shape_methods
  end

  # Type of membership.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::MembershipType, MembershipType,
    {User, "USER", "Human user member."},
    {Group, "GROUP", "IAM Identity Center group member. All members of the group have access to\nthe agent space."},
  )

  # Filter for member type in list operations.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::MembershipTypeFilter, MembershipTypeFilter,
    {User, "USER", "Show only user members."},
    {Group, "GROUP", "Show only group members."},
    {All, "ALL", "Show all member types."},
  )

  # The network traffic configuration for a pentest, including custom
  # headers and traffic rules.
  class NetworkTrafficConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of network traffic rules that control which URLs are allowed
    # or denied during testing.
    member rules : ::Array(AWS::SecurityAgent::NetworkTrafficRule), "rules"

    # The list of custom HTTP headers to include in network traffic during
    # testing.
    member custom_headers : ::Array(AWS::SecurityAgent::CustomHeader), "customHeaders"

    define_shape_methods
  end

  # A rule that controls network traffic during penetration testing by
  # allowing or denying traffic to specific URL patterns.
  class NetworkTrafficRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The effect of the rule. Valid values are ALLOW and DENY.
    member effect : (AWS::SecurityAgent::NetworkTrafficRuleEffect | ::String), "effect", converter: AWS::SecurityAgent::Converters::NetworkTrafficRuleEffect

    # The URL pattern to match for the rule.
    member pattern : ::String, "pattern"

    # The type of the network traffic rule. Currently, only URL is
    # supported.
    member network_traffic_rule_type : (AWS::SecurityAgent::NetworkTrafficRuleType | ::String), "networkTrafficRuleType", converter: AWS::SecurityAgent::Converters::NetworkTrafficRuleType

    define_shape_methods
  end

  # Effect of a network traffic rule.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::NetworkTrafficRuleEffect, NetworkTrafficRuleEffect,
    {Allow, "ALLOW", "Allow matching traffic."},
    {Deny, "DENY", "Deny matching traffic."},
  )

  # Type of network traffic rule.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::NetworkTrafficRuleType, NetworkTrafficRuleType,
    {Url, "URL", "URL-based traffic rule."},
  )

  # Represents a pentest configuration that defines the parameters for
  # security testing, including target assets, risk type exclusions, and
  # infrastructure settings.
  class Pentest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pentest.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the pentest.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The title of the pentest.
    member title : ::String, "title", required: true

    # **Required.**
    # The assets included in the pentest.
    member assets : AWS::SecurityAgent::Assets, "assets", required: true

    # The list of risk types excluded from the pentest.
    member exclude_risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The IAM service role used for the pentest.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the pentest.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The VPC configuration for the pentest.
    member vpc_config : AWS::SecurityAgent::VpcConfig, "vpcConfig"

    # The network traffic configuration for the pentest.
    member network_traffic_config : AWS::SecurityAgent::NetworkTrafficConfig, "networkTrafficConfig"

    # The code remediation strategy for the pentest.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::SecurityAgent::CleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::SecurityAgent::Converters::CleanUpStrategy

    # A list of managed skills to disable for this pentest. Valid values
    # include FINDING_PERSONALIZATION and LOGIN_OPTIMIZATION.
    member disable_managed_skills : ::Array((AWS::SecurityAgent::SkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::SkillType)

    # The maximum number of billable task hours allowed for jobs started
    # from this pentest. If a job reaches the configured limit, it is
    # gracefully stopped. If not set, jobs run to completion with no budget
    # cap.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    # The CI/CD pentesting configuration for this pentest. Present when the
    # pentest is set up to run from a CI/CD pipeline.
    member cicd_configuration : AWS::SecurityAgent::CiCdConfiguration, "cicdConfiguration"

    member test_scope : AWS::SecurityAgent::TestScope, "testScope"

    # The date and time the pentest was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", network_traffic_config="
      @network_traffic_config.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ", cicd_configuration="
      @cicd_configuration.inspect(io)
      io << ", test_scope="
      @test_scope.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Represents a pentest job, which is an execution instance of a pentest. A
  # pentest job progresses through preflight, static analysis, pentest, and
  # finalizing steps.
  class PentestJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the pentest job.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the pentest associated with the job.
    member pentest_id : ::String, "pentestId"

    # The title of the pentest job.
    member title : ::String, "title"

    # An overview of the pentest job results.
    member overview : ::String, "overview"

    # The current status of the pentest job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The list of endpoints being tested in the pentest job.
    member endpoints : ::Array(AWS::SecurityAgent::Endpoint), "endpoints"

    # The list of actors used during the pentest job.
    member actors : ::Array(AWS::SecurityAgent::Actor), "actors"

    # The list of documents providing context for the pentest job.
    member documents : ::Array(AWS::SecurityAgent::DocumentInfo), "documents"

    # The list of source code repositories analyzed during the pentest job.
    member source_code : ::Array(AWS::SecurityAgent::SourceCodeRepository), "sourceCode"

    # The list of paths excluded from the pentest job.
    member exclude_paths : ::Array(AWS::SecurityAgent::Endpoint), "excludePaths"

    # The list of domains allowed during the pentest job.
    member allowed_domains : ::Array(AWS::SecurityAgent::Endpoint), "allowedDomains"

    # The list of risk types excluded from the pentest job.
    member exclude_risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The list of steps in the pentest job execution.
    member steps : ::Array(AWS::SecurityAgent::Step), "steps"

    # The execution context messages for the pentest job.
    member execution_context : ::Array(AWS::SecurityAgent::ExecutionContext), "executionContext"

    # The IAM service role used for the pentest job.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the pentest job.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The VPC configuration for the pentest job.
    member vpc_config : AWS::SecurityAgent::VpcConfig, "vpcConfig"

    # The network traffic configuration for the pentest job.
    member network_traffic_config : AWS::SecurityAgent::NetworkTrafficConfig, "networkTrafficConfig"

    # Error information if the pentest job encountered an error.
    member error_information : AWS::SecurityAgent::ErrorInformation, "errorInformation"

    # The list of integrated repositories associated with the pentest job.
    member integrated_repositories : ::Array(AWS::SecurityAgent::IntegratedRepository), "integratedRepositories"

    # The trust anchors used to validate target endpoint TLS certificates
    # during the pentest job.
    member trusted_ca_certificates : ::Array(AWS::SecurityAgent::TrustedCaCertificate), "trustedCaCertificates"

    # The client certificates for mutual TLS (mTLS) authentication to target
    # hosts during the pentest job.
    member client_certificates : ::Array(AWS::SecurityAgent::ClientCertificate), "clientCertificates"

    # The code remediation strategy for the pentest job.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::SecurityAgent::CleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::SecurityAgent::Converters::CleanUpStrategy

    # A list of managed skills disabled for this pentest job. Valid values
    # include FINDING_PERSONALIZATION and LOGIN_OPTIMIZATION.
    member disable_managed_skills : ::Array((AWS::SecurityAgent::SkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::SkillType)

    # The maximum number of billable task hours allowed for this pentest
    # job. If the cumulative task hours reach this limit, the job is
    # gracefully stopped.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The type of the pentest job. Valid values are FULL, REVALIDATION, and
    # CICD.
    member job_type : (AWS::SecurityAgent::JobType | ::String), "jobType", converter: AWS::SecurityAgent::Converters::JobType

    # The list of finding identifiers selected for revalidation. Present
    # only when jobType is REVALIDATION.
    member selected_finding_ids : ::Array(::String), "selectedFindingIds"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The URL to view this pentest job's findings report in the console.
    member report_url : ::String, "reportUrl"

    # The scoping outcome for this CI/CD pentest job. Present only for jobs
    # of type CICD.
    member scope_result : AWS::SecurityAgent::ScopeResult, "scopeResult"

    # The code changes that defined the scope of this CI/CD pentest job.
    # Present only for jobs of type CICD.
    member scope_changes : ::Array(AWS::SecurityAgent::ScopeChange), "scopeChanges"

    member cicd_configuration : AWS::SecurityAgent::CiCdConfiguration, "cicdConfiguration"

    member test_scope : AWS::SecurityAgent::TestScope, "testScope"

    # The version of the pentest job. The version increases each time the
    # job is resumed. This value is absent for jobs created before versions
    # were recorded.
    member version : ::String, "version"

    # The date and time the pentest job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_job_id="
      @pentest_job_id.inspect(io)
      io << ", pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", overview="
      @overview.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", endpoints="
      @endpoints.inspect(io)
      io << ", actors="
      io << "[REDACTED]"
      io << ", documents="
      @documents.inspect(io)
      io << ", source_code="
      @source_code.inspect(io)
      io << ", exclude_paths="
      @exclude_paths.inspect(io)
      io << ", allowed_domains="
      @allowed_domains.inspect(io)
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", steps="
      @steps.inspect(io)
      io << ", execution_context="
      @execution_context.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", network_traffic_config="
      @network_traffic_config.inspect(io)
      io << ", error_information="
      @error_information.inspect(io)
      io << ", integrated_repositories="
      @integrated_repositories.inspect(io)
      io << ", trusted_ca_certificates="
      io << "[REDACTED]"
      io << ", client_certificates="
      @client_certificates.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", job_type="
      @job_type.inspect(io)
      io << ", selected_finding_ids="
      @selected_finding_ids.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_url="
      @report_url.inspect(io)
      io << ", scope_result="
      @scope_result.inspect(io)
      io << ", scope_changes="
      @scope_changes.inspect(io)
      io << ", cicd_configuration="
      @cicd_configuration.inspect(io)
      io << ", test_scope="
      @test_scope.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Contains summary information about a pentest job.
  class PentestJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pentest job.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # **Required.**
    # The unique identifier of the pentest associated with the job.
    member pentest_id : ::String, "pentestId", required: true

    # The title of the pentest job.
    member title : ::String, "title"

    # The current status of the pentest job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the pentest job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The type of the pentest job. Valid values are FULL, REVALIDATION, and
    # CICD.
    member job_type : (AWS::SecurityAgent::JobType | ::String), "jobType", converter: AWS::SecurityAgent::Converters::JobType

    # The URL to view this pentest job's findings report in the console.
    member report_url : ::String, "reportUrl"

    # The version of the pentest job. The version increases each time the
    # job is resumed. This value is absent for jobs created before versions
    # were recorded.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains summary information about a pentest.
  class PentestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pentest.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the pentest.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The title of the pentest.
    member title : ::String, "title", required: true

    # The date and time the pentest was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The configuration for a private connection. Specify either a
  # service-managed or a self-managed mode.
  module PrivateConnectionMode
    module Readers
      define_variant_readers(
        {as_service_managed, Variants::ServiceManaged, AWS::SecurityAgent::ServiceManagedInput},
        {as_self_managed, Variants::SelfManaged, AWS::SecurityAgent::SelfManagedInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a service-managed private connection, where the
      # service manages the resource gateway lifecycle.
      class ServiceManaged
        getter value : AWS::SecurityAgent::ServiceManagedInput

        def initialize(@value : AWS::SecurityAgent::ServiceManagedInput)
        end

        include Readers
        override_variant_reader(as_service_managed, AWS::SecurityAgent::ServiceManagedInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::ServiceManagedInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a self-managed private connection, where you
      # manage your own resource configuration.
      class SelfManaged
        getter value : AWS::SecurityAgent::SelfManagedInput

        def initialize(@value : AWS::SecurityAgent::SelfManagedInput)
        end

        include Readers
        override_variant_reader(as_self_managed, AWS::SecurityAgent::SelfManagedInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::SelfManagedInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServiceManaged | Variants::SelfManaged | Unknown

    define_variant_factories(
      {service_managed, ServiceManaged, AWS::SecurityAgent::ServiceManagedInput},
      {self_managed, SelfManaged, AWS::SecurityAgent::SelfManagedInput},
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
                 when "serviceManaged" then Variants::ServiceManaged.new(pull)
                 when "selfManaged"    then Variants::SelfManaged.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivateConnectionMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivateConnectionMode",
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
              in Variants::ServiceManaged then "serviceManaged"
              in Variants::SelfManaged    then "selfManaged"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::PrivateConnectionMode::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::PrivateConnectionMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::PrivateConnectionMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::PrivateConnectionMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::PrivateConnectionMode.to_json(__v, json) } }
        end
      end
    end
  end

  # The status of a private connection.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::PrivateConnectionStatus, PrivateConnectionStatus,
    {Active, "ACTIVE", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summarizes a private connection.
  class PrivateConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the private connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the private connection, indicating whether it is
    # service-managed or self-managed.
    member type_ : (AWS::SecurityAgent::PrivateConnectionType | ::String), "type", converter: AWS::SecurityAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The current status of the private connection.
    member status : (AWS::SecurityAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::PrivateConnectionStatus, required: true

    # The identifier or ARN of the VPC Lattice resource gateway.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress"

    # The identifier of the VPC the resource gateway is created in.
    member vpc_id : ::String, "vpcId"

    # The identifier or ARN of the VPC Lattice resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The date and time the connection's certificate expires, in UTC format.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The DNS resolution mode for the resource gateway.
    member dns_resolution : (AWS::SecurityAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::SecurityAgent::Converters::ResourceConfigDnsResolution

    # A message describing why the private connection entered a failed
    # state, if applicable.
    member failure_message : ::String, "failureMessage"

    # The tags attached to the private connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The type of a private connection, indicating whether it is
  # service-managed or self-managed.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::PrivateConnectionType, PrivateConnectionType,
    {ServiceManaged, "SERVICE_MANAGED", ""},
    {SelfManaged, "SELF_MANAGED", ""},
  )

  # Third-party provider type.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::Provider, Provider,
    {Github, "GITHUB", ""},
    {Gitlab, "GITLAB", ""},
    {Bitbucket, "BITBUCKET", ""},
    {Confluence, "CONFLUENCE", ""},
    {AzureDevops, "AZURE_DEVOPS", ""},
    {Jira, "JIRA", ""},
  )

  # The provider-specific input for creating an integration. This is a union
  # type that contains provider-specific configuration.
  module ProviderInput
    module Readers
      define_variant_readers(
        {as_github, Variants::Github, AWS::SecurityAgent::GitHubIntegrationInput},
        {as_gitlab, Variants::Gitlab, AWS::SecurityAgent::GitLabIntegrationInput},
        {as_bitbucket, Variants::Bitbucket, AWS::SecurityAgent::BitbucketIntegrationInput},
        {as_confluence, Variants::Confluence, AWS::SecurityAgent::ConfluenceIntegrationInput},
        {as_azure_dev_ops, Variants::AzureDevOps, AWS::SecurityAgent::AzureDevOpsIntegrationInput},
        {as_bitbucket_data_center, Variants::BitbucketDataCenter, AWS::SecurityAgent::BitbucketDataCenterIntegrationInput},
        {as_jira, Variants::Jira, AWS::SecurityAgent::JiraIntegrationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub-specific input for creating an integration.
      class Github
        getter value : AWS::SecurityAgent::GitHubIntegrationInput

        def initialize(@value : AWS::SecurityAgent::GitHubIntegrationInput)
        end

        include Readers
        override_variant_reader(as_github, AWS::SecurityAgent::GitHubIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitHubIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a GitLab integration.
      class Gitlab
        getter value : AWS::SecurityAgent::GitLabIntegrationInput

        def initialize(@value : AWS::SecurityAgent::GitLabIntegrationInput)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::SecurityAgent::GitLabIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitLabIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a Bitbucket integration.
      class Bitbucket
        getter value : AWS::SecurityAgent::BitbucketIntegrationInput

        def initialize(@value : AWS::SecurityAgent::BitbucketIntegrationInput)
        end

        include Readers
        override_variant_reader(as_bitbucket, AWS::SecurityAgent::BitbucketIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::BitbucketIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a Confluence integration.
      class Confluence
        getter value : AWS::SecurityAgent::ConfluenceIntegrationInput

        def initialize(@value : AWS::SecurityAgent::ConfluenceIntegrationInput)
        end

        include Readers
        override_variant_reader(as_confluence, AWS::SecurityAgent::ConfluenceIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::ConfluenceIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure DevOps-specific input for creating an integration.
      class AzureDevOps
        getter value : AWS::SecurityAgent::AzureDevOpsIntegrationInput

        def initialize(@value : AWS::SecurityAgent::AzureDevOpsIntegrationInput)
        end

        include Readers
        override_variant_reader(as_azure_dev_ops, AWS::SecurityAgent::AzureDevOpsIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::AzureDevOpsIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Bitbucket Data Center-specific input for creating an integration.
      class BitbucketDataCenter
        getter value : AWS::SecurityAgent::BitbucketDataCenterIntegrationInput

        def initialize(@value : AWS::SecurityAgent::BitbucketDataCenterIntegrationInput)
        end

        include Readers
        override_variant_reader(as_bitbucket_data_center, AWS::SecurityAgent::BitbucketDataCenterIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::BitbucketDataCenterIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a Jira integration.
      class Jira
        getter value : AWS::SecurityAgent::JiraIntegrationInput

        def initialize(@value : AWS::SecurityAgent::JiraIntegrationInput)
        end

        include Readers
        override_variant_reader(as_jira, AWS::SecurityAgent::JiraIntegrationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::JiraIntegrationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Github | Variants::Gitlab | Variants::Bitbucket | Variants::Confluence | Variants::AzureDevOps | Variants::BitbucketDataCenter | Variants::Jira | Unknown

    define_variant_factories(
      {github, Github, AWS::SecurityAgent::GitHubIntegrationInput},
      {gitlab, Gitlab, AWS::SecurityAgent::GitLabIntegrationInput},
      {bitbucket, Bitbucket, AWS::SecurityAgent::BitbucketIntegrationInput},
      {confluence, Confluence, AWS::SecurityAgent::ConfluenceIntegrationInput},
      {azure_dev_ops, AzureDevOps, AWS::SecurityAgent::AzureDevOpsIntegrationInput},
      {bitbucket_data_center, BitbucketDataCenter, AWS::SecurityAgent::BitbucketDataCenterIntegrationInput},
      {jira, Jira, AWS::SecurityAgent::JiraIntegrationInput},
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
                 when "github"              then Variants::Github.new(pull)
                 when "gitlab"              then Variants::Gitlab.new(pull)
                 when "bitbucket"           then Variants::Bitbucket.new(pull)
                 when "confluence"          then Variants::Confluence.new(pull)
                 when "azureDevOps"         then Variants::AzureDevOps.new(pull)
                 when "bitbucketDataCenter" then Variants::BitbucketDataCenter.new(pull)
                 when "jira"                then Variants::Jira.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderInput",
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
              in Variants::Github              then "github"
              in Variants::Gitlab              then "gitlab"
              in Variants::Bitbucket           then "bitbucket"
              in Variants::Confluence          then "confluence"
              in Variants::AzureDevOps         then "azureDevOps"
              in Variants::BitbucketDataCenter then "bitbucketDataCenter"
              in Variants::Jira                then "jira"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::ProviderInput::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::ProviderInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::ProviderInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::ProviderInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::ProviderInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The capabilities for an integrated resource from a third-party provider.
  # This is a union type that contains provider-specific capabilities.
  module ProviderResourceCapabilities
    module Readers
      define_variant_readers(
        {as_github, Variants::Github, AWS::SecurityAgent::GitHubResourceCapabilities},
        {as_gitlab, Variants::Gitlab, AWS::SecurityAgent::GitLabResourceCapabilities},
        {as_bitbucket, Variants::Bitbucket, AWS::SecurityAgent::BitbucketResourceCapabilities},
        {as_confluence, Variants::Confluence, AWS::SecurityAgent::ConfluenceResourceCapabilities},
        {as_azure_dev_ops, Variants::AzureDevOps, AWS::SecurityAgent::AzureDevOpsResourceCapabilities},
        {as_jira, Variants::Jira, AWS::SecurityAgent::JiraResourceCapabilities},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub-specific resource capabilities.
      class Github
        getter value : AWS::SecurityAgent::GitHubResourceCapabilities

        def initialize(@value : AWS::SecurityAgent::GitHubResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_github, AWS::SecurityAgent::GitHubResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitHubResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Gitlab
        getter value : AWS::SecurityAgent::GitLabResourceCapabilities

        def initialize(@value : AWS::SecurityAgent::GitLabResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::SecurityAgent::GitLabResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::GitLabResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Bitbucket
        getter value : AWS::SecurityAgent::BitbucketResourceCapabilities

        def initialize(@value : AWS::SecurityAgent::BitbucketResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_bitbucket, AWS::SecurityAgent::BitbucketResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::BitbucketResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Confluence
        getter value : AWS::SecurityAgent::ConfluenceResourceCapabilities

        def initialize(@value : AWS::SecurityAgent::ConfluenceResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_confluence, AWS::SecurityAgent::ConfluenceResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::ConfluenceResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Azure DevOps-specific resource capabilities.
      class AzureDevOps
        getter value : AWS::SecurityAgent::AzureDevOpsResourceCapabilities

        def initialize(@value : AWS::SecurityAgent::AzureDevOpsResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_azure_dev_ops, AWS::SecurityAgent::AzureDevOpsResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::AzureDevOpsResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Jira-specific resource capabilities.
      class Jira
        getter value : AWS::SecurityAgent::JiraResourceCapabilities

        def initialize(@value : AWS::SecurityAgent::JiraResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_jira, AWS::SecurityAgent::JiraResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityAgent::JiraResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Github | Variants::Gitlab | Variants::Bitbucket | Variants::Confluence | Variants::AzureDevOps | Variants::Jira | Unknown

    define_variant_factories(
      {github, Github, AWS::SecurityAgent::GitHubResourceCapabilities},
      {gitlab, Gitlab, AWS::SecurityAgent::GitLabResourceCapabilities},
      {bitbucket, Bitbucket, AWS::SecurityAgent::BitbucketResourceCapabilities},
      {confluence, Confluence, AWS::SecurityAgent::ConfluenceResourceCapabilities},
      {azure_dev_ops, AzureDevOps, AWS::SecurityAgent::AzureDevOpsResourceCapabilities},
      {jira, Jira, AWS::SecurityAgent::JiraResourceCapabilities},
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
                 when "github"      then Variants::Github.new(pull)
                 when "gitlab"      then Variants::Gitlab.new(pull)
                 when "bitbucket"   then Variants::Bitbucket.new(pull)
                 when "confluence"  then Variants::Confluence.new(pull)
                 when "azureDevOps" then Variants::AzureDevOps.new(pull)
                 when "jira"        then Variants::Jira.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderResourceCapabilities",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderResourceCapabilities",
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
              in Variants::Github      then "github"
              in Variants::Gitlab      then "gitlab"
              in Variants::Bitbucket   then "bitbucket"
              in Variants::Confluence  then "confluence"
              in Variants::AzureDevOps then "azureDevOps"
              in Variants::Jira        then "jira"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityAgent::ProviderResourceCapabilities::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityAgent::ProviderResourceCapabilities.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityAgent::ProviderResourceCapabilities.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityAgent::ProviderResourceCapabilities.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityAgent::ProviderResourceCapabilities.to_json(__v, json) } }
        end
      end
    end
  end

  # Type of provider integration.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ProviderType, ProviderType,
    {SourceCode, "SOURCE_CODE", ""},
    {Documentation, "DOCUMENTATION", ""},
    {IssueTracking, "ISSUE_TRACKING", ""},
  )

  # Destination for publishing scan reports to an integrated document
  # provider.
  class ReportDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The integration identifier for the document provider.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The container identifier where the report will be published.
    member container_id : ::String, "containerId", required: true

    # The parent document identifier under which the report will be created.
    member parent_id : ::String, "parentId"

    # The existing document identifier to update instead of creating a new
    # document.
    member document_id : ::String, "documentId"

    define_shape_methods
  end

  # The report-generation filters applied when a pentest or code review
  # report is exported.
  class ReportFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The severity levels to include in the report.
    member risk_levels : ::Array((AWS::SecurityAgent::RiskLevel | ::String)), "riskLevels", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskLevel)

    # The confidence levels to include in the report.
    member confidence_levels : ::Array((AWS::SecurityAgent::ConfidenceLevel | ::String)), "confidenceLevels", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::ConfidenceLevel)

    # The finding statuses to include in the report.
    member statuses : ::Array((AWS::SecurityAgent::FindingStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::FindingStatus)

    # The risk types to include in the report.
    member risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "riskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The finding types to include in the report.
    member finding_types : ::Array(::String), "findingTypes"

    # The task execution statuses to include in the report's task table.
    member task_statuses : ::Array((AWS::SecurityAgent::TaskExecutionStatus | ::String)), "taskStatuses", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::TaskExecutionStatus)

    # Whether to include reviewer annotation notes under each finding.
    member annotation_notes : ::Bool, "annotationNotes"

    # Whether to include the compliance-ready report additions.
    member compliance_report : ::Bool, "complianceReport"

    define_shape_methods
  end

  # The DNS resolution mode for a resource gateway.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ResourceConfigDnsResolution, ResourceConfigDnsResolution,
    {Public, "PUBLIC", ""},
    {InVpc, "IN_VPC", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found. Verify that the resource
  # identifier is correct and that the resource exists in the specified
  # agent space or account.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Type of resource.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ResourceType, ResourceType,
    {CodeRepository, "CODE_REPOSITORY", ""},
    {Document, "DOCUMENT", ""},
    {Project, "PROJECT", ""},
  )

  # Input for resuming a stopped or paused pentest job.
  class ResumePentestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The unique identifier of the pentest job to resume.
    member pentest_job_id : ::String, "pentestJobId"

    # The actors to use for the resumed job. When specified, replaces the
    # actors the job used before it stopped.
    member actors : ::Array(AWS::SecurityAgent::Actor), "actors"

    # The network traffic configuration to use for the resumed job. When
    # specified, replaces the configuration the job used before it stopped.
    member network_traffic_config : AWS::SecurityAgent::NetworkTrafficConfig, "networkTrafficConfig"

    # The VPC configuration to use for the resumed job. When specified,
    # replaces the configuration the job used before it stopped.
    member vpc_config : AWS::SecurityAgent::VpcConfig, "vpcConfig"

    # The maximum number of task hours for the resumed job. To resume a job
    # that stopped because it reached its task hours limit, specify a higher
    # value.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # Specifies whether to copy the current actors, network traffic
    # configuration, VPC configuration, and maximum task hours from the
    # pentest to the resumed job. The job's scope, such as its target
    # endpoints, is never changed. Values you specify in this request take
    # precedence over copied values.
    member copy_config_from_pentest : ::Bool, "copyConfigFromPentest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", pentest_job_id="
      @pentest_job_id.inspect(io)
      io << ", actors="
      io << "[REDACTED]"
      io << ", network_traffic_config="
      @network_traffic_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", copy_config_from_pentest="
      @copy_config_from_pentest.inspect(io)
      io << ">"
    end
  end

  # Output for the ResumePentestJob operation.
  class ResumePentestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the pentest job.
    member title : ::String, "title"

    # The current status of the pentest job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the pentest job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier of the pentest.
    member pentest_id : ::String, "pentestId"

    # The unique identifier of the resumed pentest job.
    member pentest_job_id : ::String, "pentestJobId"

    # The version of the pentest job that the resume started. The version
    # increases each time the job is resumed.
    member version : ::String, "version"

    define_shape_methods
  end

  # Risk severity level.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::RiskLevel, RiskLevel,
    {Unknown, "UNKNOWN", ""},
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
  )

  # Type of security risk.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::RiskType, RiskType,
    {CrossSiteScripting, "CROSS_SITE_SCRIPTING", "Cross-site scripting vulnerability."},
    {DefaultCredentials, "DEFAULT_CREDENTIALS", "Default or weak credentials detected."},
    {InsecureDirectObjectReference, "INSECURE_DIRECT_OBJECT_REFERENCE", "Insecure direct object reference vulnerability."},
    {PrivilegeEscalation, "PRIVILEGE_ESCALATION", "Privilege escalation vulnerability."},
    {ServerSideTemplateInjection, "SERVER_SIDE_TEMPLATE_INJECTION", "Server-side template injection vulnerability."},
    {CommandInjection, "COMMAND_INJECTION", "Command injection vulnerability."},
    {CodeInjection, "CODE_INJECTION", "Code injection vulnerability."},
    {SqlInjection, "SQL_INJECTION", "SQL injection vulnerability."},
    {ArbitraryFileUpload, "ARBITRARY_FILE_UPLOAD", "Arbitrary file upload vulnerability."},
    {InsecureDeserialization, "INSECURE_DESERIALIZATION", "Insecure deserialization vulnerability."},
    {LocalFileInclusion, "LOCAL_FILE_INCLUSION", "Local file inclusion vulnerability."},
    {InformationDisclosure, "INFORMATION_DISCLOSURE", "Information disclosure vulnerability."},
    {PathTraversal, "PATH_TRAVERSAL", "Path traversal vulnerability."},
    {ServerSideRequestForgery, "SERVER_SIDE_REQUEST_FORGERY", "Server-side request forgery vulnerability."},
    {JsonWebTokenVulnerabilities, "JSON_WEB_TOKEN_VULNERABILITIES", "JSON Web Token vulnerability."},
    {XmlExternalEntity, "XML_EXTERNAL_ENTITY", "XML external entity vulnerability."},
    {FileDeletion, "FILE_DELETION", "File deletion vulnerability."},
    {Other, "OTHER", "Other risk type not covered by specific categories."},
    {GraphqlVulnerabilities, "GRAPHQL_VULNERABILITIES", "GraphQL-specific vulnerability."},
    {BusinessLogicVulnerabilities, "BUSINESS_LOGIC_VULNERABILITIES", "Business logic vulnerability."},
    {CryptographicVulnerabilities, "CRYPTOGRAPHIC_VULNERABILITIES", "Cryptographic vulnerability."},
    {DenialOfService, "DENIAL_OF_SERVICE", "Denial of service vulnerability."},
    {FileAccess, "FILE_ACCESS", "Unauthorized file access vulnerability."},
    {FileCreation, "FILE_CREATION", "Unauthorized file creation vulnerability."},
    {DatabaseModification, "DATABASE_MODIFICATION", "Unauthorized database modification."},
    {DatabaseAccess, "DATABASE_ACCESS", "Unauthorized database access."},
    {OutboundServiceRequest, "OUTBOUND_SERVICE_REQUEST", "Outbound service request vulnerability."},
    {Unknown, "UNKNOWN", "Unknown risk type."},
  )

  # A code change in a CI/CD pipeline run that defines what a CI/CD pentest
  # job tests. Each scope change identifies an integrated repository and the
  # commit range for the change.
  class ScopeChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the integration for the source-code provider that
    # hosts the repository.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The provider-specific identifier of the repository the change belongs
    # to.
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # The commit SHA at the tip of the change to be tested.
    member head_commit_sha : ::String, "headCommitSha", required: true

    # The commit SHA that the change is compared against. When omitted, the
    # change is evaluated against the head commit alone.
    member base_commit_sha : ::String, "baseCommitSha"

    # The identifier of the CI/CD pipeline run that triggered this pentest
    # job.
    member trigger_run_id : ::String, "triggerRunId"

    define_shape_methods
  end

  # The scoping decision for a CI/CD pentest job, indicating whether the
  # supplied code changes are tested.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ScopeDecision, ScopeDecision,
    {InScope, "IN_SCOPE", "The code changes are in scope and are tested by the pentest job."},
    {ScopedOut, "SCOPED_OUT", "The code changes are out of scope and are not tested. No pentest is run\nfor the changes."},
    {ScopeConflict, "SCOPE_CONFLICT", "The code changes could not be conclusively scoped because of a conflict in\nthe scoping inputs."},
  )

  # The outcome of scoping a CI/CD pentest job's code changes, including the
  # decision and the reason for it.
  class ScopeResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scoping decision for the job's code changes.
    member decision : (AWS::SecurityAgent::ScopeDecision | ::String), "decision", converter: AWS::SecurityAgent::Converters::ScopeDecision, required: true

    # **Required.**
    # A human-readable explanation of the scoping decision.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  # A document used as source material for importing security requirements.
  class SecurityRequirementArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file name of the document.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the document. Valid values are MD, PDF, TXT, DOCX, and
    # DOC.
    member format : (AWS::SecurityAgent::SecurityRequirementArtifactFormat | ::String), "format", converter: AWS::SecurityAgent::Converters::SecurityRequirementArtifactFormat, required: true

    # **Required.**
    # The binary content of the document.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::SecurityRequirementArtifactFormat, SecurityRequirementArtifactFormat,
    {Md, "MD", ""},
    {Pdf, "PDF", ""},
    {Txt, "TXT", ""},
    {Docx, "DOCX", ""},
    {Doc, "DOC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::SecurityRequirementPackImportStatus, SecurityRequirementPackImportStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::SecurityRequirementPackStatus, SecurityRequirementPackStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains summary information about a security requirement pack.
  class SecurityRequirementPackSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the security requirement pack.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The name of the security requirement pack.
    member name : ::String, "name", required: true

    # **Required.**
    # The management type of the pack.
    member management_type : (AWS::SecurityAgent::ManagementType | ::String), "managementType", converter: AWS::SecurityAgent::Converters::ManagementType, required: true

    # **Required.**
    # The status of the security requirement pack.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus, required: true

    # **Required.**
    # The date and time the security requirement pack was created, in UTC
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the security requirement pack was last updated, in
    # UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the security requirement pack.
    member description : ::String, "description"

    # The vendor name for AWS managed packs.
    member vendor_name : ::String, "vendorName"

    define_shape_methods
  end

  # Contains summary information about a security requirement.
  class SecurityRequirementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pack containing the security requirement.
    member pack_id : ::String, "packId", required: true

    # **Required.**
    # The name of the security requirement.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the security requirement.
    member description : ::String, "description", required: true

    # **Required.**
    # The date and time the security requirement was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the security requirement was last updated, in UTC
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The configuration for a self-managed private connection.
  class SelfManagedInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier or ARN of the resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId", required: true

    # The certificate for the private connection.
    member certificate : ::String, "certificate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_configuration_id="
      @resource_configuration_id.inspect(io)
      io << ", certificate="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for a service-managed private connection.
  class ServiceManagedInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress", required: true

    # **Required.**
    # The VPC to create the service-managed resource gateway in.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnets that the service-managed resource gateway spans.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # The security groups to attach to the service-managed resource gateway.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The IP address type of the service-managed resource gateway.
    member ip_address_type : (AWS::SecurityAgent::IpAddressType | ::String), "ipAddressType", converter: AWS::SecurityAgent::Converters::IpAddressType

    # The number of IPv4 addresses in each elastic network interface for the
    # service-managed resource gateway.
    member ipv4_addresses_per_eni : ::Int32, "ipv4AddressesPerEni"

    # The TCP port ranges that a consumer can use to access the resource.
    member port_ranges : ::Array(::String), "portRanges"

    # The certificate for the private connection.
    member certificate : ::String, "certificate"

    # The DNS resolution mode for the resource gateway. Defaults to PUBLIC
    # when not set.
    member dns_resolution : (AWS::SecurityAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::SecurityAgent::Converters::ResourceConfigDnsResolution

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " host_address="
      @host_address.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", ipv4_addresses_per_eni="
      @ipv4_addresses_per_eni.inspect(io)
      io << ", port_ranges="
      @port_ranges.inspect(io)
      io << ", certificate="
      io << "[REDACTED]"
      io << ", dns_resolution="
      @dns_resolution.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds a service quota. Review your current usage and
  # request a quota increase if needed.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Type of managed skill that can be enabled or disabled for a pentest.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::SkillType, SkillType,
    {FindingPersonalization, "FINDING_PERSONALIZATION", "The finding personalization skill learns customer preferences from finding\nedits and aligns future findings accordingly."},
    {LoginOptimization, "LOGIN_OPTIMIZATION", "The login optimization skill learns application login flows to improve\nauthentication success across runs."},
  )

  # Represents a source code repository used for security analysis during a
  # pentest.
  class SourceCodeRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 location of the source code repository archive.
    member s3_location : ::String, "s3Location"

    define_shape_methods
  end

  # Input for the StartCodeRemediation operation.
  class StartCodeRemediationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The unique identifier of the pentest job that produced the findings.
    # Mutually exclusive with `codeReviewJobId`.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the code review job that produced the
    # findings. Mutually exclusive with `pentestJobId`.
    member code_review_job_id : ::String, "codeReviewJobId"

    # **Required.**
    # The list of finding identifiers to initiate code remediation for.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  # Output for the StartCodeRemediation operation.
  class StartCodeRemediationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for starting the execution of a code review.
  class StartCodeReviewJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the code review to start a job for.
    member code_review_id : ::String, "codeReviewId", required: true

    # Source of the diff for a differential scan. When present, the job
    # analyzes only the changed lines instead of performing a full scan.
    member diff_source : AWS::SecurityAgent::DiffSource::Type, "diffSource", converter: AWS::SecurityAgent::DiffSource

    define_shape_methods
  end

  # Output for the StartCodeReviewJob operation.
  class StartCodeReviewJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the code review.
    member code_review_id : ::String, "codeReviewId", required: true

    # **Required.**
    # The unique identifier of the started code review job.
    member code_review_job_id : ::String, "codeReviewJobId", required: true

    # The title of the code review job.
    member title : ::String, "title"

    # The current status of the code review job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the code review job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    define_shape_methods
  end

  # Input for starting the execution of a pentest.
  class StartPentestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the pentest to start a job for.
    member pentest_id : ::String, "pentestId", required: true

    # The type of pentest job to start. Valid values are FULL, REVALIDATION,
    # and CICD. When set to REVALIDATION, the selectedFindingIds parameter
    # is required. When set to CICD, the scopeChanges parameter defines the
    # code changes to test.
    member job_type : (AWS::SecurityAgent::JobType | ::String), "jobType", converter: AWS::SecurityAgent::Converters::JobType

    # The list of finding identifiers to revalidate. Required when jobType
    # is REVALIDATION. Each finding must belong to the same agent space and
    # pentest.
    member selected_finding_ids : ::Array(::String), "selectedFindingIds"

    # The code changes that define the scope of a CI/CD pentest job. Provide
    # this when starting a job with jobType CICD to test only the changes in
    # the current pipeline run.
    member scope_changes : ::Array(AWS::SecurityAgent::ScopeChange), "scopeChanges"

    define_shape_methods
  end

  # Output for the StartPentestJob operation.
  class StartPentestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the pentest job.
    member title : ::String, "title"

    # The current status of the pentest job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the pentest job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest job was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier of the pentest.
    member pentest_id : ::String, "pentestId"

    # The unique identifier of the started pentest job.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    define_shape_methods
  end

  # Input for starting a threat model job.
  class StartThreatModelJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the threat model to start a job for.
    member threat_model_id : ::String, "threatModelId", required: true

    define_shape_methods
  end

  # Output for the StartThreatModelJob operation.
  class StartThreatModelJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the started threat model job.
    member threat_model_job_id : ::String, "threatModelJobId", required: true

    # The title of the threat model job.
    member title : ::String, "title"

    # The current status of the threat model job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the threat model job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model job was last updated, in UTC
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier of the threat model.
    member threat_model_id : ::String, "threatModelId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    define_shape_methods
  end

  # Represents a step in the pentest job execution pipeline. Steps include
  # preflight, static analysis, pentest, and finalizing.
  class Step
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step. Valid values include PREFLIGHT, STATIC_ANALYSIS,
    # PENTEST, VALIDATION, and FINALIZING.
    member name : (AWS::SecurityAgent::StepName | ::String), "name", converter: AWS::SecurityAgent::Converters::StepName

    # The current status of the step.
    member status : (AWS::SecurityAgent::StepStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::StepStatus

    # The date and time the step was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the step was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Pentest job step names.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::StepName, StepName,
    {Preflight, "PREFLIGHT", "Pre-flight validation and setup step."},
    {StaticAnalysis, "STATIC_ANALYSIS", "Static code and network scan analysis step."},
    {Pentest, "PENTEST", "Active pentest step."},
    {Finalizing, "FINALIZING", "Cleanup of infrastructure and resources created by the agent."},
    {Validation, "VALIDATION", "Simulated validation step that dynamically confirms vulnerability\nexploitability."},
  )

  # Pentest job step status.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::StepStatus, StepStatus,
    {NotStarted, "NOT_STARTED", "Step has not started yet."},
    {InProgress, "IN_PROGRESS", "Step is currently running."},
    {Completed, "COMPLETED", "Step completed successfully."},
    {Failed, "FAILED", "Step failed during execution."},
    {Stopped, "STOPPED", "Step was stopped by the user."},
  )

  # Input for stopping the execution of a code review job.
  class StopCodeReviewJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the code review job to stop.
    member code_review_job_id : ::String, "codeReviewJobId", required: true

    define_shape_methods
  end

  # Output for the StopCodeReviewJob operation.
  class StopCodeReviewJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for stopping the execution of a pentest.
  class StopPentestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the pentest job to stop.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # Specifies whether to pause the job instead of stopping it. A paused
    # job moves to `PAUSING` and then to `PAUSED`, and you can resume it
    # later with `ResumePentestJob`. You can pause only a job that is
    # `IN_PROGRESS`. The default is false.
    member pause : ::Bool, "pause"

    define_shape_methods
  end

  # Output for the StopPentestJob operation.
  class StopPentestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for stopping a threat model job.
  class StopThreatModelJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the threat model job to stop.
    member threat_model_job_id : ::String, "threatModelJobId", required: true

    define_shape_methods
  end

  # Output for the StopThreatModelJob operation.
  class StopThreatModelJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # STRIDE threat classification category.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::StrideCategory, StrideCategory,
    {Spoofing, "SPOOFING", ""},
    {Tampering, "TAMPERING", ""},
    {Repudiation, "REPUDIATION", ""},
    {InformationDisclosure, "INFORMATION_DISCLOSURE", ""},
    {DenialOfService, "DENIAL_OF_SERVICE", ""},
    {ElevationOfPrivilege, "ELEVATION_OF_PRIVILEGE", ""},
  )

  # Input for TagResource operation.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Output for TagResource operation.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a target domain registered for penetration testing. A target
  # domain must be verified through DNS TXT or HTTP route verification
  # before it can be used in pentests.
  class TargetDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # The domain name of the target domain.
    member domain_name : ::String, "domainName", required: true

    # The current verification status of the target domain.
    member verification_status : (AWS::SecurityAgent::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::SecurityAgent::Converters::TargetDomainStatus

    # The reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    # The verification details for the target domain.
    member verification_details : AWS::SecurityAgent::VerificationDetails, "verificationDetails"

    # The date and time the target domain was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the target domain was verified, in UTC format.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Verification status of a target domain.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::TargetDomainStatus, TargetDomainStatus,
    {Pending, "PENDING", "Domain verification is pending."},
    {Verified, "VERIFIED", "Domain ownership has been verified."},
    {Failed, "FAILED", "Domain verification failed."},
    {Unreachable, "UNREACHABLE", "Domain is unreachable for verification."},
  )

  # Contains summary information about a target domain.
  class TargetDomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # The domain name of the target domain.
    member domain_name : ::String, "domainName", required: true

    # The current verification status of the target domain.
    member verification_status : (AWS::SecurityAgent::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::SecurityAgent::Converters::TargetDomainStatus

    define_shape_methods
  end

  # Represents an individual security test task within a pentest job. Each
  # task targets a specific risk type or endpoint and executes
  # independently.
  class Task
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The unique identifier of the pentest associated with the task.
    member pentest_id : ::String, "pentestId"

    # The unique identifier of the pentest job that contains the task.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the task.
    member title : ::String, "title"

    # A description of the task.
    member description : ::String, "description"

    # The list of categories assigned to the task.
    member categories : ::Array(AWS::SecurityAgent::Category), "categories"

    # The type of security risk the task is testing for.
    member risk_type : (AWS::SecurityAgent::RiskType | ::String), "riskType", converter: AWS::SecurityAgent::Converters::RiskType

    # The target endpoint being tested by the task.
    member target_endpoint : AWS::SecurityAgent::Endpoint, "targetEndpoint"

    # The current execution status of the task.
    member execution_status : (AWS::SecurityAgent::TaskExecutionStatus | ::String), "executionStatus", converter: AWS::SecurityAgent::Converters::TaskExecutionStatus

    # The location of the task execution logs.
    member logs_location : AWS::SecurityAgent::LogLocation, "logsLocation"

    # The number of active work hours consumed by the task during execution.
    member task_hours : ::Float64, "taskHours", converter: AWS::JSON::Float64Converter

    # The date and time the task was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the task was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Execution status of a task.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::TaskExecutionStatus, TaskExecutionStatus,
    {InProgress, "IN_PROGRESS", "Task is currently running."},
    {Aborted, "ABORTED", "Task was aborted."},
    {Completed, "COMPLETED", "Task completed successfully."},
    {InternalError, "INTERNAL_ERROR", "Task failed due to an internal error."},
    {Failed, "FAILED", "Task failed during execution."},
  )

  # Contains summary information about a task.
  class TaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The unique identifier of the pentest associated with the task.
    member pentest_id : ::String, "pentestId"

    # The unique identifier of the pentest job that contains the task.
    member pentest_job_id : ::String, "pentestJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the task.
    member title : ::String, "title"

    # The type of security risk the task is testing for.
    member risk_type : (AWS::SecurityAgent::RiskType | ::String), "riskType", converter: AWS::SecurityAgent::Converters::RiskType

    # The current execution status of the task.
    member execution_status : (AWS::SecurityAgent::TaskExecutionStatus | ::String), "executionStatus", converter: AWS::SecurityAgent::Converters::TaskExecutionStatus

    # The number of active work hours consumed by the task during execution.
    member task_hours : ::Float64, "taskHours", converter: AWS::JSON::Float64Converter

    # The date and time the task was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the task was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The category of application a pentest targets.
  class TestScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The category of application under test.
    member type_ : (AWS::SecurityAgent::TestScopeType | ::String), "type", converter: AWS::SecurityAgent::Converters::TestScopeType, required: true

    define_shape_methods
  end

  # The category of application a pentest targets.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::TestScopeType, TestScopeType,
    {WebApp, "WEB_APP", "A traditional web application."},
    {GenerativeAiApp, "GENERATIVE_AI_APP", "A generative AI application."},
  )

  # Represents a threat identified during threat modeling.
  class Threat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the threat.
    member threat_id : ::String, "threatId"

    # The unique identifier of the threat model job that produced the
    # threat.
    member threat_job_id : ::String, "threatJobId"

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity level of the threat.
    member severity : (AWS::SecurityAgent::ThreatSeverity | ::String), "severity", converter: AWS::SecurityAgent::Converters::ThreatSeverity

    # The current status of the threat.
    member status : (AWS::SecurityAgent::ThreatStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::ThreatStatus

    # Optional customer comment on the threat.
    member comments : ::String, "comments"

    # The actor or origin of the threat.
    member threat_source : ::String, "threatSource"

    # The conditions required for the threat to be exploitable.
    member prerequisites : ::String, "prerequisites"

    # What the threat source can do.
    member threat_action : ::String, "threatAction"

    # The direct consequence of the threat action.
    member threat_impact : ::String, "threatImpact"

    # The security goals affected by the threat.
    member impacted_goal : ::Array(::String), "impactedGoal"

    # The specific assets affected by the threat.
    member impacted_assets : ::Array(::String), "impactedAssets"

    # The DFD element this threat is anchored to.
    member anchor : AWS::SecurityAgent::ThreatAnchorShape, "anchor"

    # The source code files supporting the threat.
    member evidence : ::Array(AWS::SecurityAgent::ThreatEvidenceShape), "evidence"

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::SecurityAgent::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::StrideCategory)

    # The recommended mitigation guidance for this threat.
    member recommendation : ::String, "recommendation"

    # Who created this threat.
    member created_by : (AWS::SecurityAgent::ThreatActor | ::String), "createdBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # Who last updated this threat.
    member updated_by : (AWS::SecurityAgent::ThreatActor | ::String), "updatedBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # The date and time the threat was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Indicates whether a threat was created or updated by a customer or an
  # agent.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ThreatActor, ThreatActor,
    {Customer, "CUSTOMER", "Threat was created or updated by a customer."},
    {Agent, "AGENT", "Threat was created or updated by an agent."},
  )

  # DFD element that a threat is anchored to.
  class ThreatAnchorShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The kind of DFD element.
    member kind : ::String, "kind"

    # The identifier of the DFD element.
    member id : ::String, "id"

    # The package identifier containing the DFD element.
    member package_id : ::String, "packageId"

    define_shape_methods
  end

  # Source code file supporting a threat.
  class ThreatEvidenceShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The package identifier containing the evidence file.
    member package_id : ::String, "packageId"

    # The file path of the evidence.
    member path : ::String, "path"

    define_shape_methods
  end

  # Represents a threat model configuration that defines the parameters for
  # automated threat analysis, including target assets and logging
  # configuration.
  class ThreatModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the threat model.
    member threat_model_id : ::String, "threatModelId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the threat
    # model.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The title of the threat model.
    member title : ::String, "title", required: true

    # **Required.**
    # The assets included in the threat model.
    member assets : AWS::SecurityAgent::Assets, "assets", required: true

    # A description of the application or system being threat modeled.
    member description : ::String, "description"

    # The scoped documents for the agent to focus on during threat modeling.
    member scope_docs : ::Array(AWS::SecurityAgent::DocumentInfo), "scopeDocs"

    # The IAM service role used for the threat model.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the threat model.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The date and time the threat model was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_model_id="
      @threat_model_id.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", scope_docs="
      @scope_docs.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Represents a threat model job, which is an execution instance of a
  # threat model.
  class ThreatModelJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the threat model job.
    member threat_model_job_id : ::String, "threatModelJobId"

    # The unique identifier of the threat model associated with the job.
    member threat_model_id : ::String, "threatModelId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the threat model job.
    member title : ::String, "title"

    # The current status of the threat model job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the threat model job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model job was last updated, in UTC
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model job execution started, in UTC
    # format.
    member execution_start_time : ::Time, "executionStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model job execution ended, in UTC format.
    member execution_end_time : ::Time, "executionEndTime", converter: AWS::JSON::DateTimeStringConverter

    # The list of source code repositories used for threat modeling.
    member source_code : ::Array(AWS::SecurityAgent::SourceCodeRepository), "sourceCode"

    # The list of integrated repositories used for threat modeling.
    member integrated_repositories : ::Array(AWS::SecurityAgent::IntegratedRepository), "integratedRepositories"

    # The list of documents used for threat modeling.
    member documents : ::Array(AWS::SecurityAgent::DocumentInfo), "documents"

    # The scoped documents for the agent to focus on during threat modeling.
    member scope_docs : ::Array(AWS::SecurityAgent::DocumentInfo), "scopeDocs"

    # Error information if the threat model job encountered an error.
    member error_information : AWS::SecurityAgent::ErrorInformation, "errorInformation"

    # The system overview generated during threat modeling.
    member system_overview : ::String, "systemOverview"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    define_shape_methods
  end

  # Contains summary information about a threat model job.
  class ThreatModelJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the threat model job.
    member threat_model_job_id : ::String, "threatModelJobId", required: true

    # **Required.**
    # The unique identifier of the threat model associated with the job.
    member threat_model_id : ::String, "threatModelId", required: true

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the threat model job.
    member title : ::String, "title"

    # The current status of the threat model job.
    member status : (AWS::SecurityAgent::JobStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::JobStatus

    # The date and time the threat model job was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model job was last updated, in UTC
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Represents an individual task within a threat model job.
  class ThreatModelJobTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The unique identifier of the threat model associated with the task.
    member threat_model_id : ::String, "threatModelId"

    # The unique identifier of the threat model job that contains the task.
    member threat_model_job_id : ::String, "threatModelJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the task.
    member title : ::String, "title"

    # A description of the task.
    member description : ::String, "description"

    # The current execution status of the task.
    member execution_status : (AWS::SecurityAgent::TaskExecutionStatus | ::String), "executionStatus", converter: AWS::SecurityAgent::Converters::TaskExecutionStatus

    # The location of the task execution logs.
    member logs_location : AWS::SecurityAgent::LogLocation, "logsLocation"

    # The date and time the task was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the task was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains summary information about a threat model job task.
  class ThreatModelJobTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The unique identifier of the threat model associated with the task.
    member threat_model_id : ::String, "threatModelId"

    # The unique identifier of the threat model job that contains the task.
    member threat_model_job_id : ::String, "threatModelJobId"

    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId"

    # The title of the task.
    member title : ::String, "title"

    # The current execution status of the task.
    member execution_status : (AWS::SecurityAgent::TaskExecutionStatus | ::String), "executionStatus", converter: AWS::SecurityAgent::Converters::TaskExecutionStatus

    # The date and time the task was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the task was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains summary information about a threat model.
  class ThreatModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the threat model.
    member threat_model_id : ::String, "threatModelId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the threat
    # model.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The title of the threat model.
    member title : ::String, "title", required: true

    # The date and time the threat model was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Severity level for a threat.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ThreatSeverity, ThreatSeverity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Info, "INFO", ""},
  )

  # Status of a threat.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ThreatStatus, ThreatStatus,
    {Open, "OPEN", ""},
    {Resolved, "RESOLVED", ""},
    {Dismissed, "DISMISSED", ""},
  )

  # Contains summary information about a threat.
  class ThreatSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the threat.
    member threat_id : ::String, "threatId"

    # The unique identifier of the threat model job that produced the
    # threat.
    member threat_job_id : ::String, "threatJobId"

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity level of the threat.
    member severity : (AWS::SecurityAgent::ThreatSeverity | ::String), "severity", converter: AWS::SecurityAgent::Converters::ThreatSeverity

    # The current status of the threat.
    member status : (AWS::SecurityAgent::ThreatStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::ThreatStatus

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::SecurityAgent::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::StrideCategory)

    # Who created this threat.
    member created_by : (AWS::SecurityAgent::ThreatActor | ::String), "createdBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # Who last updated this threat.
    member updated_by : (AWS::SecurityAgent::ThreatActor | ::String), "updatedBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # The date and time the threat was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    # Service code for throttling limit.
    member service_code : ::String, "serviceCode"

    # Quota code for throttling limit.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A pull request event that can start an automatic code review. For GitLab
  # repositories, pull request refers to a merge request.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::TriggerEvent, TriggerEvent,
    {PullRequestReadyForReview, "PULL_REQUEST_READY_FOR_REVIEW", "A pull request that isn't a draft is opened, updated, or marked ready for\nreview."},
    {PullRequestDraft, "PULL_REQUEST_DRAFT", "A draft pull request is opened or updated."},
    {PullRequestLabelAdded, "PULL_REQUEST_LABEL_ADDED", "A label is added to a pull request. A filter group that selects this event\nmust include a `LABEL` filter with the `INCLUDE` match mode, and a review\nstarts only when the added label matches it."},
  )

  # A condition on a pull request value.
  class TriggerFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pull request value to match.
    member type_ : (AWS::SecurityAgent::TriggerFilterType | ::String), "type", converter: AWS::SecurityAgent::Converters::TriggerFilterType, required: true

    # **Required.**
    # The regular expressions to match against the value.
    member patterns : ::Array(::String), "patterns", required: true

    # Whether the value must match the patterns. The default is `INCLUDE`.
    member match_mode : (AWS::SecurityAgent::TriggerFilterMatchMode | ::String), "matchMode", converter: AWS::SecurityAgent::Converters::TriggerFilterMatchMode

    define_shape_methods
  end

  # A set of conditions that start an automatic code review when they all
  # pass. A filter group must include `events`, `filters`, or both.
  class TriggerFilterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Passes when the pull request event is one of the listed events. If you
    # omit this, the group matches `PULL_REQUEST_READY_FOR_REVIEW` and
    # `PULL_REQUEST_DRAFT` events only.
    member events : ::Array((AWS::SecurityAgent::TriggerEvent | ::String)), "events", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::TriggerEvent)

    # Passes when every filter passes. If you omit this, the group matches
    # its events on any target branch and with any labels.
    member filters : ::Array(AWS::SecurityAgent::TriggerFilter), "filters"

    define_shape_methods
  end

  # Whether a filter's value must match its patterns.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::TriggerFilterMatchMode, TriggerFilterMatchMode,
    {Include, "INCLUDE", "The filter passes when a value fully matches at least one pattern."},
    {Exclude, "EXCLUDE", "The filter passes when no value fully matches any pattern."},
  )

  # A pull request value that a filter matches.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::TriggerFilterType, TriggerFilterType,
    {TargetBranch, "TARGET_BRANCH", "The name of the pull request's target branch, for example `main`."},
    {Label, "LABEL", "The labels on the pull request."},
  )

  # A trust anchor used when validating a target endpoint's TLS certificate.
  class TrustedCaCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source that Security Agent reads the certificate from.
    member source : AWS::SecurityAgent::CaCertificateSource::Type, "source", converter: AWS::SecurityAgent::CaCertificateSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for UntagResource operation.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Output for UntagResource operation.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for updating an agent space.
  class UpdateAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space to update.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The updated name of the agent space.
    member name : ::String, "name"

    # The updated description of the agent space.
    member description : ::String, "description"

    # The updated AWS resources to associate with the agent space.
    member aws_resources : AWS::SecurityAgent::AWSResources, "awsResources"

    # The updated list of target domain identifiers to associate with the
    # agent space.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    # The updated code review settings for the agent space.
    member code_review_settings : AWS::SecurityAgent::CodeReviewSettings, "codeReviewSettings"

    define_shape_methods
  end

  # Output for the UpdateAgentSpace operation.
  class UpdateAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The name of the agent space.
    member name : ::String, "name", required: true

    # The description of the agent space.
    member description : ::String, "description"

    # The AWS resources associated with the agent space.
    member aws_resources : AWS::SecurityAgent::AWSResources, "awsResources"

    # The list of target domain identifiers associated with the agent space.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    # The code review settings for the agent space.
    member code_review_settings : AWS::SecurityAgent::CodeReviewSettings, "codeReviewSettings"

    # The date and time the agent space was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the agent space was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application to update.
    member application_id : ::String, "applicationId", required: true

    # The updated Amazon Resource Name (ARN) of the IAM role for the
    # application.
    member role_arn : ::String, "roleArn"

    # The updated identifier of the default AWS KMS key for the application.
    member default_kms_key_id : ::String, "defaultKmsKeyId"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated application.
    member application_id : ::String, "applicationId", required: true

    define_shape_methods
  end

  # Input for updating an existing code review.
  class UpdateCodeReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the code review to update.
    member code_review_id : ::String, "codeReviewId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the code
    # review.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The updated title of the code review.
    member title : ::String, "title"

    # The updated assets for the code review.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The updated IAM service role for the code review.
    member service_role : ::String, "serviceRole"

    # The updated CloudWatch Logs configuration for the code review.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The updated code remediation strategy for the code review.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The updated validation mode for the code review. Valid values are
    # SIMULATED and DISABLED.
    member validation_mode : (AWS::SecurityAgent::ValidationMode | ::String), "validationMode", converter: AWS::SecurityAgent::Converters::ValidationMode

    # The updated maximum number of billable task hours allowed for jobs
    # started from this code review.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_review_id="
      @code_review_id.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", validation_mode="
      @validation_mode.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ">"
    end
  end

  # Output for the UpdateCodeReview operation.
  class UpdateCodeReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the code review.
    member code_review_id : ::String, "codeReviewId", required: true

    # The title of the code review.
    member title : ::String, "title"

    # The date and time the code review was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the code review was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The assets included in the code review.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The IAM service role used for the code review.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the code review.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The unique identifier of the agent space that contains the code
    # review.
    member agent_space_id : ::String, "agentSpaceId"

    # The code remediation strategy for the code review.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The validation mode for the code review.
    member validation_mode : (AWS::SecurityAgent::ValidationMode | ::String), "validationMode", converter: AWS::SecurityAgent::Converters::ValidationMode

    # The maximum number of billable task hours configured for jobs started
    # from this code review. Null if no budget cap is set.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_review_id="
      @code_review_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", validation_mode="
      @validation_mode.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ">"
    end
  end

  # Input for updating an existing security finding.
  class UpdateFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the finding to update.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the finding.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The updated name for the finding.
    member name : ::String, "name"

    # The updated description for the finding.
    member description : ::String, "description"

    # The updated risk type for the finding.
    member risk_type : ::String, "riskType"

    # The updated risk level for the finding.
    member risk_level : (AWS::SecurityAgent::RiskLevel | ::String), "riskLevel", converter: AWS::SecurityAgent::Converters::RiskLevel

    # The updated numerical risk score for the finding.
    member risk_score : ::String, "riskScore"

    # The updated attack script for the finding.
    member attack_script : ::String, "attackScript"

    # The updated reasoning for the finding.
    member reasoning : ::String, "reasoning"

    # The updated status for the finding.
    member status : (AWS::SecurityAgent::FindingStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::FindingStatus

    # A customer-provided note on the finding.
    member customer_note : ::String, "customerNote"

    define_shape_methods
  end

  # Output for the UpdateFinding operation.
  class UpdateFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIntegratedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The list of integrated resource items to update.
    member items : ::Array(AWS::SecurityAgent::IntegratedResourceInputItem), "items", required: true

    define_shape_methods
  end

  class UpdateIntegratedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for creating or rotating an integration's webhook.
  class UpdateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the integration whose webhook you want to create or rotate.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The action to perform on the integration's webhook.
    member webhook_action : (AWS::SecurityAgent::WebhookAction | ::String), "webhookAction", converter: AWS::SecurityAgent::Converters::WebhookAction, required: true

    define_shape_methods
  end

  # Output for the UpdateIntegration operation.
  class UpdateIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the integration.
    member integration_id : ::String, "integrationId", required: true

    # The payload URL to configure on your provider instance. Returned when
    # a webhook is created; unchanged by a rotate.
    member webhook_url : ::String, "webhookUrl"

    # The HMAC signing secret for the webhook. Returned only once, in this
    # response; it is never returned again.
    member secret : ::String, "secret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_id="
      @integration_id.inspect(io)
      io << ", webhook_url="
      @webhook_url.inspect(io)
      io << ", secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for updating an existing pentest.
  class UpdatePentestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the pentest to update.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the pentest.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The updated title of the pentest.
    member title : ::String, "title"

    # The updated assets for the pentest.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The updated list of risk types to exclude from the pentest.
    member exclude_risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The updated IAM service role for the pentest.
    member service_role : ::String, "serviceRole"

    # The updated CloudWatch Logs configuration for the pentest.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The updated VPC configuration for the pentest.
    member vpc_config : AWS::SecurityAgent::VpcConfig, "vpcConfig"

    # The updated network traffic configuration for the pentest.
    member network_traffic_config : AWS::SecurityAgent::NetworkTrafficConfig, "networkTrafficConfig"

    # The updated code remediation strategy for the pentest.
    member code_remediation_strategy : (AWS::SecurityAgent::CodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::SecurityAgent::Converters::CodeRemediationStrategy

    # The updated strategy for cleaning up resources after pentest job
    # completion.
    member clean_up_strategy : (AWS::SecurityAgent::CleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::SecurityAgent::Converters::CleanUpStrategy

    # The updated list of managed skills to disable for this pentest. Valid
    # values include FINDING_PERSONALIZATION and LOGIN_OPTIMIZATION.
    member disable_managed_skills : ::Array((AWS::SecurityAgent::SkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::SkillType)

    # The updated maximum number of billable task hours allowed for jobs
    # started from this pentest.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    # The updated CI/CD pentesting configuration to apply to the pentest.
    member cicd_configuration : AWS::SecurityAgent::CiCdConfiguration, "cicdConfiguration"

    member test_scope : AWS::SecurityAgent::TestScope, "testScope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", network_traffic_config="
      @network_traffic_config.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ", cicd_configuration="
      @cicd_configuration.inspect(io)
      io << ", test_scope="
      @test_scope.inspect(io)
      io << ">"
    end
  end

  # Output for the UpdatePentest operation.
  class UpdatePentestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the pentest.
    member pentest_id : ::String, "pentestId"

    # The title of the pentest.
    member title : ::String, "title"

    # The date and time the pentest was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The assets included in the pentest.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The list of risk types excluded from the pentest.
    member exclude_risk_types : ::Array((AWS::SecurityAgent::RiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::RiskType)

    # The IAM service role used for the pentest.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the pentest.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The unique identifier of the agent space that contains the pentest.
    member agent_space_id : ::String, "agentSpaceId"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    # The report-generation filters applied when the report is exported.
    member report_filters : AWS::SecurityAgent::ReportFilters, "reportFilters"

    # The CI/CD pentesting configuration applied to the pentest.
    member cicd_configuration : AWS::SecurityAgent::CiCdConfiguration, "cicdConfiguration"

    member test_scope : AWS::SecurityAgent::TestScope, "testScope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ", report_filters="
      @report_filters.inspect(io)
      io << ", cicd_configuration="
      @cicd_configuration.inspect(io)
      io << ", test_scope="
      @test_scope.inspect(io)
      io << ">"
    end
  end

  class UpdatePrivateConnectionCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the private connection to update.
    member private_connection_name : ::String, "privateConnectionName", required: true

    # **Required.**
    # The PEM-encoded certificate chain for the private connection.
    member certificate : ::String, "certificate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_connection_name="
      @private_connection_name.inspect(io)
      io << ", certificate="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePrivateConnectionCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the private connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the private connection, indicating whether it is
    # service-managed or self-managed.
    member type_ : (AWS::SecurityAgent::PrivateConnectionType | ::String), "type", converter: AWS::SecurityAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The current status of the private connection.
    member status : (AWS::SecurityAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::PrivateConnectionStatus, required: true

    # The identifier or ARN of the VPC Lattice resource gateway.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress"

    # The identifier of the VPC the resource gateway is created in.
    member vpc_id : ::String, "vpcId"

    # The identifier or ARN of the VPC Lattice resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The date and time the connection's certificate expires, in UTC format.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The DNS resolution mode for the resource gateway.
    member dns_resolution : (AWS::SecurityAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::SecurityAgent::Converters::ResourceConfigDnsResolution

    # A message describing why the private connection entered a failed
    # state, if applicable.
    member failure_message : ::String, "failureMessage"

    # The tags attached to the private connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains the details for updating an existing security requirement
  # within a pack. The name is an immutable identifier used to locate the
  # requirement and cannot be modified.
  class UpdateSecurityRequirementEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the security requirement to update. This is an immutable
    # identifier and cannot be changed once the requirement is created.
    member name : ::String, "name", required: true

    # The updated description of the security requirement.
    member description : ::String, "description"

    # The updated security domain the requirement belongs to.
    member domain : ::String, "domain"

    # The updated evaluation criteria used to assess compliance with this
    # requirement.
    member evaluation : ::String, "evaluation"

    # The updated remediation steps when the requirement is not met.
    member remediation : ::String, "remediation"

    define_shape_methods
  end

  class UpdateSecurityRequirementPackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the security requirement pack to update.
    member pack_id : ::String, "packId", required: true

    # The updated name of the security requirement pack.
    member name : ::String, "name"

    # The updated description of the security requirement pack.
    member description : ::String, "description"

    # The updated status of the security requirement pack.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus

    define_shape_methods
  end

  class UpdateSecurityRequirementPackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the security requirement pack.
    member pack_id : ::String, "packId", required: true

    # The name of the security requirement pack.
    member name : ::String, "name"

    # The description of the security requirement pack.
    member description : ::String, "description"

    # The status of the security requirement pack.
    member status : (AWS::SecurityAgent::SecurityRequirementPackStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::SecurityRequirementPackStatus

    define_shape_methods
  end

  # Input for updating a target domain.
  class UpdateTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the target domain to update.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # The updated verification method for the target domain.
    member verification_method : (AWS::SecurityAgent::DomainVerificationMethod | ::String), "verificationMethod", converter: AWS::SecurityAgent::Converters::DomainVerificationMethod, required: true

    define_shape_methods
  end

  # Output for the UpdateTargetDomain operation.
  class UpdateTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # The domain name of the target domain.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The current verification status of the target domain.
    member verification_status : (AWS::SecurityAgent::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::SecurityAgent::Converters::TargetDomainStatus, required: true

    # The reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    # The updated verification details for the target domain.
    member verification_details : AWS::SecurityAgent::VerificationDetails, "verificationDetails"

    # The date and time the target domain was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the target domain was verified, in UTC format.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Input for updating an existing threat.
  class UpdateThreatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the threat to update.
    member threat_id : ::String, "threatId", required: true

    # **Required.**
    # The unique identifier of the agent space.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The updated status of the threat.
    member status : (AWS::SecurityAgent::ThreatStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::ThreatStatus

    # Optional customer comment.
    member comments : ::String, "comments"

    # The updated natural-language threat statement.
    member statement : ::String, "statement"

    # The updated severity level of the threat.
    member severity : (AWS::SecurityAgent::ThreatSeverity | ::String), "severity", converter: AWS::SecurityAgent::Converters::ThreatSeverity

    # The updated actor or origin of the threat.
    member threat_source : ::String, "threatSource"

    # The updated conditions required for the threat to be exploitable.
    member prerequisites : ::String, "prerequisites"

    # The updated description of what the threat source can do.
    member threat_action : ::String, "threatAction"

    # The updated direct consequence of the threat action.
    member threat_impact : ::String, "threatImpact"

    # The updated security goals affected by the threat.
    member impacted_goal : ::Array(::String), "impactedGoal"

    # The updated list of specific assets affected by the threat.
    member impacted_assets : ::Array(::String), "impactedAssets"

    # The updated DFD element this threat is anchored to.
    member anchor : AWS::SecurityAgent::ThreatAnchorShape, "anchor"

    # The updated source code files supporting the threat.
    member evidence : ::Array(AWS::SecurityAgent::ThreatEvidenceShape), "evidence"

    # The updated recommended mitigation guidance for this threat.
    member recommendation : ::String, "recommendation"

    define_shape_methods
  end

  # Input for updating an existing threat model.
  class UpdateThreatModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the threat model to update.
    member threat_model_id : ::String, "threatModelId", required: true

    # **Required.**
    # The unique identifier of the agent space that contains the threat
    # model.
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The updated title of the threat model.
    member title : ::String, "title"

    # The updated description of the application or system being threat
    # modeled.
    member description : ::String, "description"

    # The updated assets for the threat model.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The updated scoped documents for the agent to focus on during threat
    # modeling.
    member scope_docs : ::Array(AWS::SecurityAgent::DocumentInfo), "scopeDocs"

    # The updated IAM service role for the threat model.
    member service_role : ::String, "serviceRole"

    # The updated CloudWatch Logs configuration for the threat model.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_model_id="
      @threat_model_id.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", scope_docs="
      @scope_docs.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ">"
    end
  end

  # Output for the UpdateThreatModel operation.
  class UpdateThreatModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the threat model.
    member threat_model_id : ::String, "threatModelId", required: true

    # The title of the threat model.
    member title : ::String, "title"

    # The unique identifier of the agent space that contains the threat
    # model.
    member agent_space_id : ::String, "agentSpaceId"

    # A description of the application or system being threat modeled.
    member description : ::String, "description"

    # The assets included in the threat model.
    member assets : AWS::SecurityAgent::Assets, "assets"

    # The scoped documents for the agent to focus on during threat modeling.
    member scope_docs : ::Array(AWS::SecurityAgent::DocumentInfo), "scopeDocs"

    # The IAM service role used for the threat model.
    member service_role : ::String, "serviceRole"

    # The CloudWatch Logs configuration for the threat model.
    member log_config : AWS::SecurityAgent::CloudWatchLog, "logConfig"

    # The date and time the threat model was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat model was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The destination for publishing scan reports to an integrated document
    # provider.
    member report_destination : AWS::SecurityAgent::ReportDestination, "reportDestination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_model_id="
      @threat_model_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", scope_docs="
      @scope_docs.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", report_destination="
      @report_destination.inspect(io)
      io << ">"
    end
  end

  # Output for the UpdateThreat operation.
  class UpdateThreatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the threat.
    member threat_id : ::String, "threatId", required: true

    # **Required.**
    # The unique identifier of the threat model job the threat belongs to.
    member threat_job_id : ::String, "threatJobId", required: true

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity level of the threat.
    member severity : (AWS::SecurityAgent::ThreatSeverity | ::String), "severity", converter: AWS::SecurityAgent::Converters::ThreatSeverity

    # The current status of the threat.
    member status : (AWS::SecurityAgent::ThreatStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::ThreatStatus

    # Optional customer comment on the threat.
    member comments : ::String, "comments"

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::SecurityAgent::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::SecurityAgent::Converters::StrideCategory)

    # The actor or origin of the threat.
    member threat_source : ::String, "threatSource"

    # The conditions required for the threat to be exploitable.
    member prerequisites : ::String, "prerequisites"

    # What the threat source can do.
    member threat_action : ::String, "threatAction"

    # The direct consequence of the threat action.
    member threat_impact : ::String, "threatImpact"

    # The security goals affected by the threat.
    member impacted_goal : ::Array(::String), "impactedGoal"

    # The specific assets affected by the threat.
    member impacted_assets : ::Array(::String), "impactedAssets"

    # The DFD element this threat is anchored to.
    member anchor : AWS::SecurityAgent::ThreatAnchorShape, "anchor"

    # The source code files supporting the threat.
    member evidence : ::Array(AWS::SecurityAgent::ThreatEvidenceShape), "evidence"

    # The recommended mitigation guidance for this threat.
    member recommendation : ::String, "recommendation"

    # Who created this threat.
    member created_by : (AWS::SecurityAgent::ThreatActor | ::String), "createdBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # Who last updated this threat.
    member updated_by : (AWS::SecurityAgent::ThreatActor | ::String), "updatedBy", converter: AWS::SecurityAgent::Converters::ThreatActor

    # The date and time the threat was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The configuration for a user membership, including the role assigned to
  # the user within the agent space.
  class UserConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The role assigned to the user. Currently, only MEMBER is supported.
    member role : (AWS::SecurityAgent::UserRole | ::String), "role", converter: AWS::SecurityAgent::Converters::UserRole

    define_shape_methods
  end

  # Contains metadata about a user member, including the username and email
  # address.
  class UserMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The username of the user.
    member username : ::String, "username", required: true

    # **Required.**
    # The email address of the user.
    member email : ::String, "email", required: true

    define_shape_methods
  end

  # Role of a user member associated to an agent space.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::UserRole, UserRole,
    {Member, "MEMBER", "Default member role with standard permissions."},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the validation failure.
    member message : ::String, "message"

    # A list of specific failures encountered during validation.
    member field_list : ::Array(AWS::SecurityAgent::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSONPointer expression to the structure member whose value failed to
    # satisfy the modeled constraint.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed description of the validation failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Mode of validation to perform on findings
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ValidationMode, ValidationMode,
    {Disabled, "DISABLED", ""},
    {Simulated, "SIMULATED", ""},
  )

  # Per-finding sandbox validation status
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::ValidationStatus, ValidationStatus,
    {Confirmed, "CONFIRMED", ""},
    {NotReproduced, "NOT_REPRODUCED", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {Validating, "VALIDATING", ""},
    {NotValidated, "NOT_VALIDATED", ""},
  )

  # Contains the verification details for a target domain, including the
  # verification method and provider-specific details.
  class VerificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verification method used for the target domain.
    member method : (AWS::SecurityAgent::DomainVerificationMethod | ::String), "method", converter: AWS::SecurityAgent::Converters::DomainVerificationMethod

    # The DNS TXT verification details.
    member dns_txt : AWS::SecurityAgent::DnsVerification, "dnsTxt"

    # The HTTP route verification details.
    member http_route : AWS::SecurityAgent::HttpVerification, "httpRoute"

    define_shape_methods
  end

  # Contains metadata for a verification script that can be used to
  # reproduce a security finding.
  class VerificationScript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of script. Valid values are python and bash.
    member script_type : ::String, "scriptType"

    # URL to download the verification script.
    member script_url : ::String, "scriptUrl"

    # Instructions for running the verification script, including
    # prerequisites and how to interpret results.
    member instructions : ::String, "instructions"

    # The list of environment variables required to run the verification
    # script.
    member env_vars : ::Array(AWS::SecurityAgent::VerificationScriptEnvVar), "envVars"

    define_shape_methods
  end

  # Represents an environment variable required to run a verification
  # script.
  class VerificationScriptEnvVar
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the environment variable.
    member name : ::String, "name"

    # The value of the environment variable.
    member value : ::String, "value"

    define_shape_methods
  end

  # Input for verifying ownership for a registered target domain in an agent
  # space.
  class VerifyTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the target domain to verify.
    member target_domain_id : ::String, "targetDomainId", required: true

    define_shape_methods
  end

  # Output for verifying ownership for a registered target domain in an
  # agent space.
  class VerifyTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId"

    # The domain name of the target domain.
    member domain_name : ::String, "domainName"

    # The date and time the target domain was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the target domain was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the target domain was verified, in UTC format.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The verification status of the target domain.
    member status : (AWS::SecurityAgent::TargetDomainStatus | ::String), "status", converter: AWS::SecurityAgent::Converters::TargetDomainStatus

    # The reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    define_shape_methods
  end

  # The VPC configuration for a pentest, specifying the VPC, security
  # groups, and subnets to use during testing.
  class VpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) or ID of the VPC.
    member vpc_arn : ::String, "vpcArn"

    # The Amazon Resource Names (ARNs) or IDs of the security groups for the
    # VPC configuration.
    member security_group_arns : ::Array(::String), "securityGroupArns"

    # The Amazon Resource Names (ARNs) or IDs of the subnets for the VPC
    # configuration.
    member subnet_arns : ::Array(::String), "subnetArns"

    define_shape_methods
  end

  # The action to perform on an integration's webhook.
  ::AWS::Core.define_aws_enum(::AWS::SecurityAgent::WebhookAction, WebhookAction,
    {CreateIfAbsent, "CREATE_IF_ABSENT", "Create the webhook if one does not already exist. Returns the payload URL\nand the signing secret."},
    {Rotate, "ROTATE", "Generate a new signing secret for the existing webhook, keeping the same\npayload URL. Returns the new secret."},
  )
end
