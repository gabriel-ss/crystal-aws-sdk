require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeArtifact
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation did not succeed because of an unauthorized access attempt.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::AllowPublish, AllowPublish,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::AllowUpstream, AllowUpstream,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
  )

  # Contains details about a package version asset.
  class AssetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the asset.
    member name : ::String, "name", required: true

    # The size of the asset.
    member size : ::Int64, "size"

    # The hashes of the asset.
    member hashes : ::Hash((AWS::CodeArtifact::HashAlgorithm | ::String), ::String), "hashes", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeArtifact::HashAlgorithm, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  class AssociateExternalConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository to which the external connection is added.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The name of the external connection to add to the repository. The
    # following values are supported:
    #
    # - `public:npmjs` - for the npm public repository.
    # - `public:nuget-org` - for the NuGet Gallery.
    # - `public:pypi` - for the Python Package Index.
    # - `public:maven-central` - for Maven Central.
    # - `public:maven-googleandroid` - for the Google Android repository.
    # - `public:maven-gradleplugins` - for the Gradle plugins repository.
    # - `public:maven-commonsware` - for the CommonsWare Android repository.
    # - `public:maven-clojars` - for the Clojars repository.
    # - `public:ruby-gems-org` - for RubyGems.org.
    # - `public:crates-io` - for Crates.io.
    member external_connection : ::String, "externalConnection", ignore_serialize: true, required: true, http: {location: :query, wire: "external-connection"}

    define_shape_methods
  end

  class AssociateExternalConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the connected repository after processing the
    # request.
    member repository : AWS::CodeArtifact::RepositoryDescription, "repository"

    define_shape_methods
  end

  # A package associated with a package group.
  class AssociatedPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A format that specifies the type of the associated package.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the associated package. The package component that
    # specifies its namespace depends on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the associated package.
    member package : ::String, "package"

    # Describes the strength of the association between the package and
    # package group. A strong match can be thought of as an exact match, and
    # a weak match can be thought of as a variation match, for example, the
    # package name matches a variation of the package group pattern. For
    # more information about package group pattern matching, including
    # strong and weak matches, see [Package group definition syntax and
    # matching
    # behavior](https://docs.aws.amazon.com/codeartifact/latest/ug/package-group-definition-syntax-matching-behavior.html)
    # in the *CodeArtifact User Guide*.
    member association_type : (AWS::CodeArtifact::PackageGroupAssociationType | ::String), "associationType", converter: AWS::CodeArtifact::Converters::PackageGroupAssociationType

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # The type of Amazon Web Services resource.
    member resource_type : (AWS::CodeArtifact::ResourceType | ::String), "resourceType", converter: AWS::CodeArtifact::Converters::ResourceType

    define_shape_methods
  end

  # The operation did not succeed because prerequisites are not met.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CopyPackageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the source and destination
    # repositories.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package versions to be
    # copied.
    member source_repository : ::String, "sourceRepository", ignore_serialize: true, required: true, http: {location: :query, wire: "source-repository"}

    # **Required.**
    # The name of the repository into which package versions are copied.
    member destination_repository : ::String, "destinationRepository", ignore_serialize: true, required: true, http: {location: :query, wire: "destination-repository"}

    # **Required.**
    # The format of the package versions to be copied.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package versions to be copied. The package
    # component that specifies its namespace depends on its type. For
    # example:
    #
    # **Note:**
    #
    # The namespace is required when copying package versions of the
    # following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package that contains the versions to be copied.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # The versions of the package to be copied.
    #
    # **Note:**
    #
    # You must specify `versions` or `versionRevisions`. You cannot specify
    # both.
    member versions : ::Array(::String), "versions"

    # A list of key-value pairs. The keys are package versions and the
    # values are package version revisions. A `CopyPackageVersion` operation
    # succeeds if the specified versions in the source repository match the
    # specified package version revision.
    #
    # **Note:**
    #
    # You must specify `versions` or `versionRevisions`. You cannot specify
    # both.
    member version_revisions : ::Hash(::String, ::String), "versionRevisions"

    # Set to true to overwrite a package version that already exists in the
    # destination repository. If set to false and the package version
    # already exists in the destination repository, the package version is
    # returned in the `failedVersions` field of the response with an
    # `ALREADY_EXISTS` error code.
    member allow_overwrite : ::Bool, "allowOverwrite"

    # Set to true to copy packages from repositories that are upstream from
    # the source repository to the destination repository. The default
    # setting is false. For more information, see [Working with upstream
    # repositories](https://docs.aws.amazon.com/codeartifact/latest/ug/repos-upstream.html).
    member include_from_upstream : ::Bool, "includeFromUpstream"

    define_shape_methods
  end

  class CopyPackageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the package versions that were successfully copied to your
    # repository.
    member successful_versions : ::Hash(::String, AWS::CodeArtifact::SuccessfulPackageVersionInfo), "successfulVersions"

    # A map of package versions that failed to copy and their error codes.
    # The possible error codes are in the `PackageVersionError` data type.
    # They are:
    #
    # - `ALREADY_EXISTS`
    # - `MISMATCHED_REVISION`
    # - `MISMATCHED_STATUS`
    # - `NOT_ALLOWED`
    # - `NOT_FOUND`
    # - `SKIPPED`
    member failed_versions : ::Hash(::String, AWS::CodeArtifact::PackageVersionError), "failedVersions"

    define_shape_methods
  end

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to create. All domain names in an Amazon Web
    # Services Region that are in the same Amazon Web Services account must
    # be unique. The domain name is used as the prefix in DNS hostnames. Do
    # not use sensitive information in a domain name because it is publicly
    # discoverable.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The encryption key for the domain. This is used to encrypt content
    # stored in a domain. An encryption key can be a key ID, a key Amazon
    # Resource Name (ARN), a key alias, or a key alias ARN. To specify an
    # `encryptionKey`, your IAM role must have `kms:DescribeKey` and
    # `kms:CreateGrant` permissions on the encryption key that is used. For
    # more information, see
    # [DescribeKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestSyntax)
    # in the *Key Management Service API Reference* and [Key Management
    # Service API Permissions
    # Reference](https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html)
    # in the *Key Management Service Developer Guide*.
    #
    # **Important:**
    #
    # CodeArtifact supports only symmetric CMKs. Do not associate an
    # asymmetric CMK with your domain. For more information, see [Using
    # symmetric and asymmetric
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html)
    # in the *Key Management Service Developer Guide*.
    member encryption_key : ::String, "encryptionKey"

    # One or more tag key-value pairs for the domain.
    member tags : ::Array(AWS::CodeArtifact::Tag), "tags"

    define_shape_methods
  end

  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the created domain after processing the
    # request.
    member domain : AWS::CodeArtifact::DomainDescription, "domain"

    define_shape_methods
  end

  class CreatePackageGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain in which you want to create a package group.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group to create. The pattern is also the
    # identifier of the package group.
    member package_group : ::String, "packageGroup", required: true

    # The contact information for the created package group.
    member contact_info : ::String, "contactInfo"

    # A description of the package group.
    member description : ::String, "description"

    # One or more tag key-value pairs for the package group.
    member tags : ::Array(AWS::CodeArtifact::Tag), "tags"

    define_shape_methods
  end

  class CreatePackageGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the created package group after processing the
    # request.
    member package_group : AWS::CodeArtifact::PackageGroupDescription, "packageGroup"

    define_shape_methods
  end

  class CreateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the created repository.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository to create.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # A description of the created repository.
    member description : ::String, "description"

    # A list of upstream repositories to associate with the repository. The
    # order of the upstream repositories in the list determines their
    # priority order when CodeArtifact looks for a requested package
    # version. For more information, see [Working with upstream
    # repositories](https://docs.aws.amazon.com/codeartifact/latest/ug/repos-upstream.html).
    member upstreams : ::Array(AWS::CodeArtifact::UpstreamRepository), "upstreams"

    # One or more tag key-value pairs for the repository.
    member tags : ::Array(AWS::CodeArtifact::Tag), "tags"

    define_shape_methods
  end

  class CreateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the created repository after processing the request.
    member repository : AWS::CodeArtifact::RepositoryDescription, "repository"

    define_shape_methods
  end

  class DeleteDomainPermissionsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain associated with the resource policy to be
    # deleted.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # The current revision of the resource policy to be deleted. This
    # revision is used for optimistic locking, which prevents others from
    # overwriting your changes to the domain's resource policy.
    member policy_revision : ::String, "policyRevision", ignore_serialize: true, http: {location: :query, wire: "policy-revision"}

    define_shape_methods
  end

  class DeleteDomainPermissionsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted resource policy after processing the
    # request.
    member policy : AWS::CodeArtifact::ResourcePolicy, "policy"

    define_shape_methods
  end

  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to delete.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the deleted domain after processing the
    # request.
    member domain : AWS::CodeArtifact::DomainDescription, "domain"

    define_shape_methods
  end

  class DeletePackageGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain that contains the package group to be deleted.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group to be deleted.
    member package_group : ::String, "packageGroup", ignore_serialize: true, required: true, http: {location: :query, wire: "package-group"}

    define_shape_methods
  end

  class DeletePackageGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted package group after processing the
    # request.
    member package_group : AWS::CodeArtifact::PackageGroupDescription, "packageGroup"

    define_shape_methods
  end

  class DeletePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the package to delete.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package to delete.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The format of the requested package to delete.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package to delete. The package component that
    # specifies its namespace depends on its type. For example:
    #
    # **Note:**
    #
    # The namespace is required when deleting packages of the following
    # formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package to delete.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    define_shape_methods
  end

  class DeletePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member deleted_package : AWS::CodeArtifact::PackageSummary, "deletedPackage"

    define_shape_methods
  end

  class DeletePackageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the package to delete.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package versions to
    # delete.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The format of the package versions to delete.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package versions to be deleted. The package
    # component that specifies its namespace depends on its type. For
    # example:
    #
    # **Note:**
    #
    # The namespace is required when deleting package versions of the
    # following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package with the versions to delete.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # An array of strings that specify the versions of the package to
    # delete.
    member versions : ::Array(::String), "versions", required: true

    # The expected status of the package version to delete.
    member expected_status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "expectedStatus", converter: AWS::CodeArtifact::Converters::PackageVersionStatus

    define_shape_methods
  end

  class DeletePackageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the package versions that were successfully deleted. The
    # status of every successful version will be `Deleted`.
    member successful_versions : ::Hash(::String, AWS::CodeArtifact::SuccessfulPackageVersionInfo), "successfulVersions"

    # A `PackageVersionError` object that contains a map of errors codes for
    # the deleted package that failed. The possible error codes are:
    #
    # - `ALREADY_EXISTS`
    # - `MISMATCHED_REVISION`
    # - `MISMATCHED_STATUS`
    # - `NOT_ALLOWED`
    # - `NOT_FOUND`
    # - `SKIPPED`
    member failed_versions : ::Hash(::String, AWS::CodeArtifact::PackageVersionError), "failedVersions"

    define_shape_methods
  end

  class DeleteRepositoryPermissionsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository associated with
    # the resource policy to be deleted.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that is associated with the resource policy
    # to be deleted
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # The revision of the repository's resource policy to be deleted. This
    # revision is used for optimistic locking, which prevents others from
    # accidentally overwriting your changes to the repository's resource
    # policy.
    member policy_revision : ::String, "policyRevision", ignore_serialize: true, http: {location: :query, wire: "policy-revision"}

    define_shape_methods
  end

  class DeleteRepositoryPermissionsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted policy after processing the request.
    member policy : AWS::CodeArtifact::ResourcePolicy, "policy"

    define_shape_methods
  end

  class DeleteRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository to delete.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository to delete.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    define_shape_methods
  end

  class DeleteRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted repository after processing the request.
    member repository : AWS::CodeArtifact::RepositoryDescription, "repository"

    define_shape_methods
  end

  class DescribeDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string that specifies the name of the requested domain.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    define_shape_methods
  end

  class DescribeDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member domain : AWS::CodeArtifact::DomainDescription, "domain"

    define_shape_methods
  end

  class DescribePackageGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the package group.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the requested package group.
    member package_group : ::String, "packageGroup", ignore_serialize: true, required: true, http: {location: :query, wire: "package-group"}

    define_shape_methods
  end

  class DescribePackageGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A
    # [PackageGroupDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageGroupDescription.html)
    # object that contains information about the requested package group.
    member package_group : AWS::CodeArtifact::PackageGroupDescription, "packageGroup"

    define_shape_methods
  end

  class DescribePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the requested package.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of the requested package.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the requested package. The package component that
    # specifies its namespace depends on its type. For example:
    #
    # **Note:**
    #
    # The namespace is required when requesting packages of the following
    # formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the requested package.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    define_shape_methods
  end

  class DescribePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A
    # [PackageDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageDescription.html)
    # object that contains information about the requested package.
    member package : AWS::CodeArtifact::PackageDescription, "package", required: true

    define_shape_methods
  end

  class DescribePackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package version.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package version.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of the requested package version.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the requested package version. The package component
    # that specifies its namespace depends on its type. For example:
    #
    # **Note:**
    #
    # The namespace is required when requesting package versions of the
    # following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the requested package version.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # A string that contains the package version (for example, `3.5.2`).
    member package_version : ::String, "packageVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DescribePackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A
    # [PackageVersionDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionDescription.html)
    # object that contains information about the requested package version.
    member package_version : AWS::CodeArtifact::PackageVersionDescription, "packageVersion", required: true

    define_shape_methods
  end

  class DescribeRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository to describe.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # A string that specifies the name of the requested repository.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    define_shape_methods
  end

  class DescribeRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `RepositoryDescription` object that contains the requested
    # repository information.
    member repository : AWS::CodeArtifact::RepositoryDescription, "repository"

    define_shape_methods
  end

  class DisassociateExternalConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository from which to
    # remove the external repository.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository from which the external connection will be
    # removed.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The name of the external connection to be removed from the repository.
    member external_connection : ::String, "externalConnection", ignore_serialize: true, required: true, http: {location: :query, wire: "external-connection"}

    define_shape_methods
  end

  class DisassociateExternalConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository associated with the removed external connection.
    member repository : AWS::CodeArtifact::RepositoryDescription, "repository"

    define_shape_methods
  end

  class DisposePackageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository you want to
    # dispose.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package versions you want
    # to dispose.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of package versions you want to
    # dispose.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package versions to be disposed. The package
    # component that specifies its namespace depends on its type. For
    # example:
    #
    # **Note:**
    #
    # The namespace is required when disposing package versions of the
    # following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package with the versions you want to dispose.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # The versions of the package you want to dispose.
    member versions : ::Array(::String), "versions", required: true

    # The revisions of the package versions you want to dispose.
    member version_revisions : ::Hash(::String, ::String), "versionRevisions"

    # The expected status of the package version to dispose.
    member expected_status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "expectedStatus", converter: AWS::CodeArtifact::Converters::PackageVersionStatus

    define_shape_methods
  end

  class DisposePackageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the package versions that were successfully disposed.
    member successful_versions : ::Hash(::String, AWS::CodeArtifact::SuccessfulPackageVersionInfo), "successfulVersions"

    # A `PackageVersionError` object that contains a map of errors codes for
    # the disposed package versions that failed. The possible error codes
    # are:
    #
    # - `ALREADY_EXISTS`
    # - `MISMATCHED_REVISION`
    # - `MISMATCHED_STATUS`
    # - `NOT_ALLOWED`
    # - `NOT_FOUND`
    # - `SKIPPED`
    member failed_versions : ::Hash(::String, AWS::CodeArtifact::PackageVersionError), "failedVersions"

    define_shape_methods
  end

  # Information about a domain. A domain is a container for repositories.
  # When you create a domain, it is empty until you add one or more
  # repositories.
  class DomainDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain.
    member name : ::String, "name"

    # The Amazon Web Services account ID that owns the domain.
    member owner : ::String, "owner"

    # The Amazon Resource Name (ARN) of the domain.
    member arn : ::String, "arn"

    # The current status of a domain.
    member status : (AWS::CodeArtifact::DomainStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::DomainStatus

    # A timestamp that represents the date and time the domain was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of an Key Management Service (KMS) key associated with a
    # domain.
    member encryption_key : ::String, "encryptionKey"

    # The number of repositories in the domain.
    member repository_count : ::Int32, "repositoryCount", default: 0

    # The total size of all assets in the domain.
    member asset_size_bytes : ::Int64, "assetSizeBytes", default: 0_i64

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket that is used to
    # store package assets in the domain.
    member s3_bucket_arn : ::String, "s3BucketArn"

    define_shape_methods
  end

  # Information about how a package originally entered the CodeArtifact
  # domain. For packages published directly to CodeArtifact, the entry point
  # is the repository it was published to. For packages ingested from an
  # external repository, the entry point is the external connection that it
  # was ingested from. An external connection is a CodeArtifact repository
  # that is connected to an external repository such as the npm registry or
  # NuGet gallery.
  #
  # **Note:**
  #
  # If a package version exists in a repository and is updated, for example
  # if a package of the same version is added with additional assets, the
  # package version's `DomainEntryPoint` will not change from the original
  # package version's value.
  class DomainEntryPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository that a package was originally published to.
    member repository_name : ::String, "repositoryName"

    # The name of the external connection that a package was ingested from.
    member external_connection_name : ::String, "externalConnectionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::DomainStatus, DomainStatus,
    {Active, "Active", ""},
    {Deleted, "Deleted", ""},
  )

  # Information about a domain, including its name, Amazon Resource Name
  # (ARN), and status. The
  # [ListDomains](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_ListDomains.html)
  # operation returns a list of `DomainSummary` objects.
  class DomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain.
    member name : ::String, "name"

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member owner : ::String, "owner"

    # The ARN of the domain.
    member arn : ::String, "arn"

    # A string that contains the status of the domain.
    member status : (AWS::CodeArtifact::DomainStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::DomainStatus

    # A timestamp that contains the date and time the domain was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    # The key used to encrypt the domain.
    member encryption_key : ::String, "encryptionKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::EndpointType, EndpointType,
    {Dualstack, "dualstack", ""},
    {Ipv4, "ipv4", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::ExternalConnectionStatus, ExternalConnectionStatus,
    {Available, "Available", ""},
  )

  class GetAssociatedPackageGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the package from which to get the
    # associated package group.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The format of the package from which to get the associated package
    # group.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package from which to get the associated package
    # group. The package component that specifies its namespace depends on
    # its type. For example:
    #
    # **Note:**
    #
    # The namespace is required when getting associated package groups from
    # packages of the following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The package from which to get the associated package group.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    define_shape_methods
  end

  class GetAssociatedPackageGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The package group that is associated with the requested package.
    member package_group : AWS::CodeArtifact::PackageGroupDescription, "packageGroup"

    # Describes the strength of the association between the package and
    # package group. A strong match is also known as an exact match, and a
    # weak match is known as a relative match.
    member association_type : (AWS::CodeArtifact::PackageGroupAssociationType | ::String), "associationType", converter: AWS::CodeArtifact::Converters::PackageGroupAssociationType

    define_shape_methods
  end

  class GetAuthorizationTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that is in scope for the generated
    # authorization token.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # The time, in seconds, that the generated authorization token is valid.
    # Valid values are `0` and any number between `900` (15 minutes) and
    # `43200` (12 hours). A value of `0` will set the expiration of the
    # authorization token to the same expiration of the user's role's
    # temporary credentials.
    member duration_seconds : ::Int64, "durationSeconds", ignore_serialize: true, http: {location: :query, wire: "duration"}

    define_shape_methods
  end

  class GetAuthorizationTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned authentication token.
    member authorization_token : ::String, "authorizationToken"

    # A timestamp that specifies the date and time the authorization token
    # expires.
    member expiration : ::Time, "expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_token="
      io << "[REDACTED]"
      io << ", expiration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDomainPermissionsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to which the resource policy is attached.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    define_shape_methods
  end

  class GetDomainPermissionsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned resource policy.
    member policy : AWS::CodeArtifact::ResourcePolicy, "policy"

    define_shape_methods
  end

  class GetPackageVersionAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package version with the requested asset.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The repository that contains the package version with the requested
    # asset.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of the package version with the
    # requested asset file.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package version with the requested asset file.
    # The package component that specifies its namespace depends on its
    # type. For example:
    #
    # **Note:**
    #
    # The namespace is required when requesting assets from package versions
    # of the following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package that contains the requested asset.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # A string that contains the package version (for example, `3.5.2`).
    member package_version : ::String, "packageVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "version"}

    # **Required.**
    # The name of the requested asset.
    member asset : ::String, "asset", ignore_serialize: true, required: true, http: {location: :query, wire: "asset"}

    # The name of the package version revision that contains the requested
    # asset.
    member package_version_revision : ::String, "packageVersionRevision", ignore_serialize: true, http: {location: :query, wire: "revision"}

    define_shape_methods
  end

  class GetPackageVersionAssetResponse
    include ::JSON::Serializable

    # The binary file, or asset, that is downloaded.
    @[::JSON::Field(key: "asset", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @asset : ::IO? = nil
    define_field_accessors(asset, ::IO)

    # The name of the asset that is downloaded.
    @[::JSON::Field(key: "assetName", ignore_serialize: true)]
    @asset_name : ::String? = nil
    define_field_accessors(asset_name, ::String)

    # A string that contains the package version (for example, `3.5.2`).
    @[::JSON::Field(key: "packageVersion", ignore_serialize: true)]
    @package_version : ::String? = nil
    define_field_accessors(package_version, ::String)

    # The name of the package version revision that contains the downloaded
    # asset.
    @[::JSON::Field(key: "packageVersionRevision", ignore_serialize: true)]
    @package_version_revision : ::String? = nil
    define_field_accessors(package_version_revision, ::String)

    def initialize(
      @asset : ::IO? = nil,
      @asset_name : ::String? = nil,
      @package_version : ::String? = nil,
      @package_version_revision : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.asset = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.asset_name = AWS::Core::HttpField.from_header(response.headers["X-AssetName"]?, ::String)
      result.package_version = AWS::Core::HttpField.from_header(response.headers["X-PackageVersion"]?, ::String)
      result.package_version_revision = AWS::Core::HttpField.from_header(response.headers["X-PackageVersionRevision"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.asset = __body_io
      result.asset_name = AWS::Core::HttpField.from_header(response.headers["X-AssetName"]?, ::String)
      result.package_version = AWS::Core::HttpField.from_header(response.headers["X-PackageVersion"]?, ::String)
      result.package_version_revision = AWS::Core::HttpField.from_header(response.headers["X-PackageVersionRevision"]?, ::String)
      result
    end
  end

  class GetPackageVersionReadmeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package version with the requested readme file.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The repository that contains the package with the requested readme
    # file.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of the package version with the
    # requested readme file.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package version with the requested readme file.
    # The package component that specifies its namespace depends on its
    # type. For example:
    #
    # **Note:**
    #
    # The namespace is required when requesting the readme from package
    # versions of the following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package version that contains the requested readme
    # file.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # A string that contains the package version (for example, `3.5.2`).
    member package_version : ::String, "packageVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetPackageVersionReadmeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the package with the requested readme file.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package version with the requested readme file.
    # The package component that specifies its namespace depends on its
    # type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the package that contains the returned readme file.
    member package : ::String, "package"

    # The version of the package with the requested readme file.
    member version : ::String, "version"

    # The current revision associated with the package version.
    member version_revision : ::String, "versionRevision"

    # The text of the returned readme file.
    member readme : ::String, "readme"

    define_shape_methods
  end

  class GetRepositoryEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain that contains the repository. It does not include
    # dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # Returns which endpoint of a repository to return. A repository has one
    # endpoint for each package format.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # A string that specifies the type of endpoint.
    member endpoint_type : (AWS::CodeArtifact::EndpointType | ::String), "endpointType", converter: AWS::CodeArtifact::Converters::EndpointType, ignore_serialize: true, http: {location: :query, wire: "endpointType"}

    define_shape_methods
  end

  class GetRepositoryEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that specifies the URL of the returned endpoint.
    member repository_endpoint : ::String, "repositoryEndpoint"

    define_shape_methods
  end

  class GetRepositoryPermissionsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain containing the repository whose associated
    # resource policy is to be retrieved.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository whose associated resource policy is to be
    # retrieved.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    define_shape_methods
  end

  class GetRepositoryPermissionsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned resource policy.
    member policy : AWS::CodeArtifact::ResourcePolicy, "policy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::HashAlgorithm, HashAlgorithm,
    {Md5, "MD5", ""},
    {Sha1, "SHA-1", ""},
    {Sha256, "SHA-256", ""},
    {Sha512, "SHA-512", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation did not succeed because of an error that occurred inside
  # CodeArtifact.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Details of the license data.
  class LicenseInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the license.
    member name : ::String, "name"

    # The URL for license data.
    member url : ::String, "url"

    define_shape_methods
  end

  class ListAllowedRepositoriesForGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the package group from which to
    # list allowed repositories.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group from which to list allowed
    # repositories.
    member package_group : ::String, "packageGroup", ignore_serialize: true, required: true, http: {location: :query, wire: "package-group"}

    # **Required.**
    # The origin configuration restriction type of which to list allowed
    # repositories.
    member origin_restriction_type : (AWS::CodeArtifact::PackageGroupOriginRestrictionType | ::String), "originRestrictionType", converter: AWS::CodeArtifact::Converters::PackageGroupOriginRestrictionType, ignore_serialize: true, required: true, http: {location: :query, wire: "originRestrictionType"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListAllowedRepositoriesForGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of allowed repositories for the package group and origin
    # configuration restriction type.
    member allowed_repositories : ::Array(::String), "allowedRepositories"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssociatedPackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the package group from which to
    # list associated packages.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group from which to list associated
    # packages.
    member package_group : ::String, "packageGroup", ignore_serialize: true, required: true, http: {location: :query, wire: "package-group"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # When this flag is included, `ListAssociatedPackages` will return a
    # list of packages that would be associated with a package group, even
    # if it does not exist.
    member preview : ::Bool, "preview", ignore_serialize: true, http: {location: :query, wire: "preview"}

    define_shape_methods
  end

  class ListAssociatedPackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of packages associated with the requested package group.
    member packages : ::Array(AWS::CodeArtifact::AssociatedPackage), "packages"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned list of
    # [DomainSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_DomainSummary.html)
    # objects.
    member domains : ::Array(AWS::CodeArtifact::DomainSummary), "domains"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPackageGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain for which you want to list package groups.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # A prefix for which to search package groups. When included,
    # `ListPackageGroups` will return only package groups with patterns that
    # match the prefix.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    define_shape_methods
  end

  class ListPackageGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of package groups in the requested domain.
    member package_groups : ::Array(AWS::CodeArtifact::PackageGroupSummary), "packageGroups"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPackageVersionAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository associated with
    # the package version assets.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package that contains the
    # requested package version assets.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The format of the package that contains the requested package version
    # assets.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package version that contains the requested
    # package version assets. The package component that specifies its
    # namespace depends on its type. For example:
    #
    # **Note:**
    #
    # The namespace is required requesting assets from package versions of
    # the following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package that contains the requested package version
    # assets.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # A string that contains the package version (for example, `3.5.2`).
    member package_version : ::String, "packageVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "version"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListPackageVersionAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the package that contains the requested package version
    # assets.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package version that contains the requested
    # package version assets. The package component that specifies its
    # namespace depends on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the package that contains the requested package version
    # assets.
    member package : ::String, "package"

    # The version of the package associated with the requested assets.
    member version : ::String, "version"

    # The current revision associated with the package version.
    member version_revision : ::String, "versionRevision"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The returned list of
    # [AssetSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_AssetSummary.html)
    # objects.
    member assets : ::Array(AWS::CodeArtifact::AssetSummary), "assets"

    define_shape_methods
  end

  class ListPackageVersionDependenciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # requested package version dependencies.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the requested package
    # version.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The format of the package with the requested dependencies.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package version with the requested dependencies.
    # The package component that specifies its namespace depends on its
    # type. For example:
    #
    # **Note:**
    #
    # The namespace is required when listing dependencies from package
    # versions of the following formats:
    #
    # - Maven
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm package version is its `scope`.
    # - Python and NuGet package versions do not contain a corresponding
    #   component, package versions of those formats do not have a
    #   namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package versions' package.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # A string that contains the package version (for example, `3.5.2`).
    member package_version : ::String, "packageVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "version"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListPackageVersionDependenciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A format that specifies the type of the package that contains the
    # returned dependencies.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package version that contains the returned
    # dependencies. The package component that specifies its namespace
    # depends on its type. For example:
    #
    # **Note:**
    #
    # The namespace is required when listing dependencies from package
    # versions of the following formats:
    #
    # - Maven
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm package version is its `scope`.
    # - Python and NuGet package versions do not contain a corresponding
    #   component, package versions of those formats do not have a
    #   namespace.
    member namespace : ::String, "namespace"

    # The name of the package that contains the returned package versions
    # dependencies.
    member package : ::String, "package"

    # The version of the package that is specified in the request.
    member version : ::String, "version"

    # The current revision associated with the package version.
    member version_revision : ::String, "versionRevision"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The returned list of
    # [PackageDependency](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageDependency.html)
    # objects.
    member dependencies : ::Array(AWS::CodeArtifact::PackageDependency), "dependencies"

    define_shape_methods
  end

  class ListPackageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # requested package versions.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the requested package
    # versions.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # The format of the package versions you want to list.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package that contains the requested package
    # versions. The package component that specifies its namespace depends
    # on its type. For example:
    #
    # **Note:**
    #
    # The namespace is required when deleting package versions of the
    # following formats:
    #
    # - Maven
    # - Swift
    # - generic
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package for which you want to request package
    # versions.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # A string that filters the requested package versions by status.
    member status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::PackageVersionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # How to sort the requested list of package versions.
    member sort_by : (AWS::CodeArtifact::PackageVersionSortType | ::String), "sortBy", converter: AWS::CodeArtifact::Converters::PackageVersionSortType, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The `originType` used to filter package versions. Only package
    # versions with the provided `originType` will be returned.
    member origin_type : (AWS::CodeArtifact::PackageVersionOriginType | ::String), "originType", converter: AWS::CodeArtifact::Converters::PackageVersionOriginType, ignore_serialize: true, http: {location: :query, wire: "originType"}

    define_shape_methods
  end

  class ListPackageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default package version to display. This depends on the package
    # format:
    #
    # - For Maven and PyPI packages, it's the most recently published
    #   package version.
    # - For npm packages, it's the version referenced by the `latest` tag.
    #   If the `latest` tag is not set, it's the most recently published
    #   package version.
    member default_display_version : ::String, "defaultDisplayVersion"

    # A format of the package.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package that contains the requested package
    # versions. The package component that specifies its namespace depends
    # on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the package.
    member package : ::String, "package"

    # The returned list of
    # [PackageVersionSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionSummary.html)
    # objects.
    member versions : ::Array(AWS::CodeArtifact::PackageVersionSummary), "versions"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # requested packages.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the requested packages.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # The format used to filter requested packages. Only packages from the
    # provided format will be returned.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, http: {location: :query, wire: "format"}

    # The namespace prefix used to filter requested packages. Only packages
    # with a namespace that starts with the provided string value are
    # returned. Note that although this option is called `--namespace` and
    # not `--namespace-prefix`, it has prefix-matching behavior.
    #
    # Each package format uses namespace as follows:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # A prefix used to filter requested packages. Only packages with names
    # that start with `packagePrefix` are returned.
    member package_prefix : ::String, "packagePrefix", ignore_serialize: true, http: {location: :query, wire: "package-prefix"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The value of the `Publish` package origin control restriction used to
    # filter requested packages. Only packages with the provided restriction
    # are returned. For more information, see
    # [PackageOriginRestrictions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginRestrictions.html).
    member publish : (AWS::CodeArtifact::AllowPublish | ::String), "publish", converter: AWS::CodeArtifact::Converters::AllowPublish, ignore_serialize: true, http: {location: :query, wire: "publish"}

    # The value of the `Upstream` package origin control restriction used to
    # filter requested packages. Only packages with the provided restriction
    # are returned. For more information, see
    # [PackageOriginRestrictions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginRestrictions.html).
    member upstream : (AWS::CodeArtifact::AllowUpstream | ::String), "upstream", converter: AWS::CodeArtifact::Converters::AllowUpstream, ignore_serialize: true, http: {location: :query, wire: "upstream"}

    define_shape_methods
  end

  class ListPackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of returned
    # [PackageSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageSummary.html)
    # objects.
    member packages : ::Array(AWS::CodeArtifact::PackageSummary), "packages"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRepositoriesInDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the returned list of
    # repositories.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # Filter the list of repositories to only include those that are managed
    # by the Amazon Web Services account ID.
    member administrator_account : ::String, "administratorAccount", ignore_serialize: true, http: {location: :query, wire: "administrator-account"}

    # A prefix used to filter returned repositories. Only repositories with
    # names that start with `repositoryPrefix` are returned.
    member repository_prefix : ::String, "repositoryPrefix", ignore_serialize: true, http: {location: :query, wire: "repository-prefix"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRepositoriesInDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned list of repositories.
    member repositories : ::Array(AWS::CodeArtifact::RepositorySummary), "repositories"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A prefix used to filter returned repositories. Only repositories with
    # names that start with `repositoryPrefix` are returned.
    member repository_prefix : ::String, "repositoryPrefix", ignore_serialize: true, http: {location: :query, wire: "repository-prefix"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned list of
    # [RepositorySummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_RepositorySummary.html)
    # objects.
    member repositories : ::Array(AWS::CodeArtifact::RepositorySummary), "repositories"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSubPackageGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain which contains the package group from which to
    # list sub package groups.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group from which to list sub package
    # groups.
    member package_group : ::String, "packageGroup", ignore_serialize: true, required: true, http: {location: :query, wire: "package-group"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListSubPackageGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of sub package groups for the requested package group.
    member package_groups : ::Array(AWS::CodeArtifact::PackageGroupSummary), "packageGroups"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to get tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag key and value pairs associated with the specified
    # resource.
    member tags : ::Array(AWS::CodeArtifact::Tag), "tags"

    define_shape_methods
  end

  # Details about a package dependency.
  class PackageDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The namespace of the package that this package depends on. The package
    # component that specifies its namespace depends on its type. For
    # example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the package that this package depends on.
    member package : ::String, "package"

    # The type of a package dependency. The possible values depend on the
    # package type.
    #
    # - npm: `regular`, `dev`, `peer`, `optional`
    # - maven: `optional`, `parent`, `compile`, `runtime`, `test`, `system`,
    #   `provided`. Note that `parent` is not a regular Maven dependency
    #   type; instead this is extracted from the element if one is defined
    #   in the package version's POM file.
    # - nuget: The `dependencyType` field is never set for NuGet packages.
    # - pypi: `Requires-Dist`
    member dependency_type : ::String, "dependencyType"

    # The required version, or version range, of the package that this
    # package depends on. The version format is specific to the package
    # type. For example, the following are possible valid required versions:
    # `1.2.3`, `^2.3.4`, or `4.x`.
    member version_requirement : ::String, "versionRequirement"

    define_shape_methods
  end

  # Details about a package.
  class PackageDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A format that specifies the type of the package.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package. The package component that specifies its
    # namespace depends on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the package.
    member name : ::String, "name"

    # The package origin configuration for the package.
    member origin_configuration : AWS::CodeArtifact::PackageOriginConfiguration, "originConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageFormat, PackageFormat,
    {Npm, "npm", ""},
    {Pypi, "pypi", ""},
    {Maven, "maven", ""},
    {Nuget, "nuget", ""},
    {Generic, "generic", ""},
    {Ruby, "ruby", ""},
    {Swift, "swift", ""},
    {Cargo, "cargo", ""},
  )

  # Details about an allowed repository for a package group, including its
  # name and origin configuration.
  class PackageGroupAllowedRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the allowed repository.
    member repository_name : ::String, "repositoryName"

    # The origin configuration restriction type of the allowed repository.
    member origin_restriction_type : (AWS::CodeArtifact::PackageGroupOriginRestrictionType | ::String), "originRestrictionType", converter: AWS::CodeArtifact::Converters::PackageGroupOriginRestrictionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageGroupAllowedRepositoryUpdateType, PackageGroupAllowedRepositoryUpdateType,
    {Added, "ADDED", ""},
    {Removed, "REMOVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageGroupAssociationType, PackageGroupAssociationType,
    {Strong, "STRONG", ""},
    {Weak, "WEAK", ""},
  )

  # The description of the package group.
  class PackageGroupDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the package group.
    member arn : ::String, "arn"

    # The pattern of the package group. The pattern determines which
    # packages are associated with the package group.
    member pattern : ::String, "pattern"

    # The name of the domain that contains the package group.
    member domain_name : ::String, "domainName"

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner"

    # A timestamp that represents the date and time the package group was
    # created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    # The contact information of the package group.
    member contact_info : ::String, "contactInfo"

    # The description of the package group.
    member description : ::String, "description"

    # The package group origin configuration that determines how package
    # versions can enter repositories.
    member origin_configuration : AWS::CodeArtifact::PackageGroupOriginConfiguration, "originConfiguration"

    # The direct parent package group of the package group.
    member parent : AWS::CodeArtifact::PackageGroupReference, "parent"

    define_shape_methods
  end

  # The package group origin configuration that determines how package
  # versions can enter repositories.
  class PackageGroupOriginConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The origin configuration settings that determine how package versions
    # can enter repositories.
    member restrictions : ::Hash((AWS::CodeArtifact::PackageGroupOriginRestrictionType | ::String), AWS::CodeArtifact::PackageGroupOriginRestriction), "restrictions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeArtifact::PackageGroupOriginRestrictionType, AWS::JSON::IdentityConverter(AWS::CodeArtifact::PackageGroupOriginRestriction))

    define_shape_methods
  end

  # Contains information about the configured restrictions of the origin
  # controls of a package group.
  class PackageGroupOriginRestriction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The package group origin restriction setting. If the value of `mode`
    # is `ALLOW`, `ALLOW_SPECIFIC_REPOSITORIES`, or `BLOCK`, then the value
    # of `effectiveMode` is the same. Otherwise, when the value is
    # `INHERIT`, then the value of `effectiveMode` is the value of `mode` of
    # the first parent group which does not have a value of `INHERIT`.
    member mode : (AWS::CodeArtifact::PackageGroupOriginRestrictionMode | ::String), "mode", converter: AWS::CodeArtifact::Converters::PackageGroupOriginRestrictionMode

    # The effective package group origin restriction setting. If the value
    # of `mode` is `ALLOW`, `ALLOW_SPECIFIC_REPOSITORIES`, or `BLOCK`, then
    # the value of `effectiveMode` is the same. Otherwise, when the value of
    # `mode` is `INHERIT`, then the value of `effectiveMode` is the value of
    # `mode` of the first parent group which does not have a value of
    # `INHERIT`.
    member effective_mode : (AWS::CodeArtifact::PackageGroupOriginRestrictionMode | ::String), "effectiveMode", converter: AWS::CodeArtifact::Converters::PackageGroupOriginRestrictionMode

    # The parent package group that the package group origin restrictions
    # are inherited from.
    member inherited_from : AWS::CodeArtifact::PackageGroupReference, "inheritedFrom"

    # The number of repositories in the allowed repository list.
    member repositories_count : ::Int64, "repositoriesCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageGroupOriginRestrictionMode, PackageGroupOriginRestrictionMode,
    {Allow, "ALLOW", ""},
    {AllowSpecificRepositories, "ALLOW_SPECIFIC_REPOSITORIES", ""},
    {Block, "BLOCK", ""},
    {Inherit, "INHERIT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageGroupOriginRestrictionType, PackageGroupOriginRestrictionType,
    {ExternalUpstream, "EXTERNAL_UPSTREAM", ""},
    {InternalUpstream, "INTERNAL_UPSTREAM", ""},
    {Publish, "PUBLISH", ""},
  )

  # Information about the identifiers of a package group.
  class PackageGroupReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the package group.
    member arn : ::String, "arn"

    # The pattern of the package group. The pattern determines which
    # packages are associated with the package group, and is also the
    # identifier of the package group.
    member pattern : ::String, "pattern"

    define_shape_methods
  end

  # Details about a package group.
  class PackageGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the package group.
    member arn : ::String, "arn"

    # The pattern of the package group. The pattern determines which
    # packages are associated with the package group.
    member pattern : ::String, "pattern"

    # The domain that contains the package group.
    member domain_name : ::String, "domainName"

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner"

    # A timestamp that represents the date and time the repository was
    # created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    # The contact information of the package group.
    member contact_info : ::String, "contactInfo"

    # The description of the package group.
    member description : ::String, "description"

    # Details about the package origin configuration of a package group.
    member origin_configuration : AWS::CodeArtifact::PackageGroupOriginConfiguration, "originConfiguration"

    # The direct parent package group of the package group.
    member parent : AWS::CodeArtifact::PackageGroupReference, "parent"

    define_shape_methods
  end

  # Details about the package origin configuration of a package.
  class PackageOriginConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `PackageOriginRestrictions` object that contains information about
    # the upstream and publish package origin configuration for the package.
    member restrictions : AWS::CodeArtifact::PackageOriginRestrictions, "restrictions"

    define_shape_methods
  end

  # Details about the origin restrictions set on the package. The package
  # origin restrictions determine how new versions of a package can be added
  # to a specific repository.
  class PackageOriginRestrictions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The package origin configuration that determines if new versions of
    # the package can be published directly to the repository.
    member publish : (AWS::CodeArtifact::AllowPublish | ::String), "publish", converter: AWS::CodeArtifact::Converters::AllowPublish, required: true

    # **Required.**
    # The package origin configuration that determines if new versions of
    # the package can be added to the repository from an external connection
    # or upstream source.
    member upstream : (AWS::CodeArtifact::AllowUpstream | ::String), "upstream", converter: AWS::CodeArtifact::Converters::AllowUpstream, required: true

    define_shape_methods
  end

  # Details about a package, including its format, namespace, and name.
  class PackageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the package.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package. The package component that specifies its
    # namespace depends on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the package.
    member package : ::String, "package"

    # A
    # [PackageOriginConfiguration](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginConfiguration.html)
    # object that contains a
    # [PackageOriginRestrictions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginRestrictions.html)
    # object that contains information about the upstream and publish
    # package origin restrictions.
    member origin_configuration : AWS::CodeArtifact::PackageOriginConfiguration, "originConfiguration"

    define_shape_methods
  end

  # Details about a package version.
  class PackageVersionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the package version.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package version. The package component that
    # specifies its namespace depends on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace"

    # The name of the requested package.
    member package_name : ::String, "packageName"

    # The name of the package that is displayed. The `displayName` varies
    # depending on the package version's format. For example, if an npm
    # package is named `ui`, is in the namespace `vue`, and has the format
    # `npm`, then the `displayName` is `@vue/ui`.
    member display_name : ::String, "displayName"

    # The version of the package.
    member version : ::String, "version"

    # A summary of the package version. The summary is extracted from the
    # package. The information in and detail level of the summary depends on
    # the package version's format.
    member summary : ::String, "summary"

    # The homepage associated with the package.
    member home_page : ::String, "homePage"

    # The repository for the source code in the package version, or the
    # source code used to build it.
    member source_code_repository : ::String, "sourceCodeRepository"

    # A timestamp that contains the date and time the package version was
    # published.
    member published_time : ::Time, "publishedTime", converter: AWS::JSON::EpochSecondsConverter

    # Information about licenses associated with the package version.
    member licenses : ::Array(AWS::CodeArtifact::LicenseInfo), "licenses"

    # The revision of the package version.
    member revision : ::String, "revision"

    # A string that contains the status of the package version.
    member status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::PackageVersionStatus

    # A
    # [PackageVersionOrigin](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionOrigin.html)
    # object that contains information about how the package version was
    # added to the repository.
    member origin : AWS::CodeArtifact::PackageVersionOrigin, "origin"

    define_shape_methods
  end

  # l An error associated with package.
  class PackageVersionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code associated with the error. Valid error codes are:
    #
    # - `ALREADY_EXISTS`
    # - `MISMATCHED_REVISION`
    # - `MISMATCHED_STATUS`
    # - `NOT_ALLOWED`
    # - `NOT_FOUND`
    # - `SKIPPED`
    member error_code : (AWS::CodeArtifact::PackageVersionErrorCode | ::String), "errorCode", converter: AWS::CodeArtifact::Converters::PackageVersionErrorCode

    # The error message associated with the error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageVersionErrorCode, PackageVersionErrorCode,
    {AlreadyExists, "ALREADY_EXISTS", ""},
    {MismatchedRevision, "MISMATCHED_REVISION", ""},
    {MismatchedStatus, "MISMATCHED_STATUS", ""},
    {NotAllowed, "NOT_ALLOWED", ""},
    {NotFound, "NOT_FOUND", ""},
    {Skipped, "SKIPPED", ""},
  )

  # Information about how a package version was added to a repository.
  class PackageVersionOrigin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A
    # [DomainEntryPoint](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_DomainEntryPoint.html)
    # object that contains information about from which repository or
    # external connection the package version was added to the domain.
    member domain_entry_point : AWS::CodeArtifact::DomainEntryPoint, "domainEntryPoint"

    # Describes how the package version was originally added to the domain.
    # An `INTERNAL` origin type means the package version was published
    # directly to a repository in the domain. An `EXTERNAL` origin type
    # means the package version was ingested from an external connection.
    member origin_type : (AWS::CodeArtifact::PackageVersionOriginType | ::String), "originType", converter: AWS::CodeArtifact::Converters::PackageVersionOriginType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageVersionOriginType, PackageVersionOriginType,
    {Internal, "INTERNAL", ""},
    {External, "EXTERNAL", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageVersionSortType, PackageVersionSortType,
    {PublishedTime, "PUBLISHED_TIME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::PackageVersionStatus, PackageVersionStatus,
    {Published, "Published", ""},
    {Unfinished, "Unfinished", ""},
    {Unlisted, "Unlisted", ""},
    {Archived, "Archived", ""},
    {Disposed, "Disposed", ""},
    {Deleted, "Deleted", ""},
  )

  # Details about a package version, including its status, version, and
  # revision. The
  # [ListPackageVersions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_ListPackageVersions.html)
  # operation returns a list of `PackageVersionSummary` objects.
  class PackageVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about a package version.
    member version : ::String, "version", required: true

    # **Required.**
    # A string that contains the status of the package version. It can be
    # one of the following:
    member status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::PackageVersionStatus, required: true

    # The revision associated with a package version.
    member revision : ::String, "revision"

    # A
    # [PackageVersionOrigin](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionOrigin.html)
    # object that contains information about how the package version was
    # added to the repository.
    member origin : AWS::CodeArtifact::PackageVersionOrigin, "origin"

    define_shape_methods
  end

  class PublishPackageVersionRequest
    include ::JSON::Serializable

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package version to publish.
    @[::JSON::Field(key: "domain", ignore_serialize: true)]
    @domain : ::String? = nil
    define_field_accessors(domain, ::String)

    # The 12-digit account number of the AWS account that owns the domain.
    # It does not include dashes or spaces.
    @[::JSON::Field(key: "domainOwner", ignore_serialize: true)]
    @domain_owner : ::String? = nil
    define_field_accessors(domain_owner, ::String)

    # **Required.**
    # The name of the repository that the package version will be published
    # to.
    @[::JSON::Field(key: "repository", ignore_serialize: true)]
    @repository : ::String? = nil
    define_field_accessors(repository, ::String)

    # **Required.**
    # A format that specifies the type of the package version with the
    # requested asset file.
    #
    # The only supported value is `generic`.
    @[::JSON::Field(key: "format", ignore_serialize: true, converter: AWS::CodeArtifact::Converters::PackageFormat)]
    @format : (AWS::CodeArtifact::PackageFormat | ::String)? = nil
    define_field_accessors(format, (AWS::CodeArtifact::PackageFormat | ::String))

    # The namespace of the package version to publish.
    @[::JSON::Field(key: "namespace", ignore_serialize: true)]
    @namespace : ::String? = nil
    define_field_accessors(namespace, ::String)

    # **Required.**
    # The name of the package version to publish.
    @[::JSON::Field(key: "package", ignore_serialize: true)]
    @package : ::String? = nil
    define_field_accessors(package, ::String)

    # **Required.**
    # The package version to publish (for example, `3.5.2`).
    @[::JSON::Field(key: "packageVersion", ignore_serialize: true)]
    @package_version : ::String? = nil
    define_field_accessors(package_version, ::String)

    # **Required.**
    # The content of the asset to publish.
    @[::JSON::Field(key: "assetContent", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @asset_content : ::IO? = nil
    define_field_accessors(asset_content, ::IO)

    # **Required.**
    # The name of the asset to publish. Asset names can include Unicode
    # letters and numbers, and the following special characters: `~ ! @ ^ &
    # ( ) - ` _ + [ ] { } ; , . ``
    @[::JSON::Field(key: "assetName", ignore_serialize: true)]
    @asset_name : ::String? = nil
    define_field_accessors(asset_name, ::String)

    # **Required.**
    # The SHA256 hash of the `assetContent` to publish. This value must be
    # calculated by the caller and provided with the request (see
    # [Publishing a generic
    # package](https://docs.aws.amazon.com/codeartifact/latest/ug/using-generic.html#publishing-generic-packages)
    # in the *CodeArtifact User Guide*).
    #
    # This value is used as an integrity check to verify that the
    # `assetContent` has not changed after it was originally sent.
    @[::JSON::Field(key: "assetSHA256", ignore_serialize: true)]
    @asset_sha256 : ::String? = nil
    define_field_accessors(asset_sha256, ::String)

    # Specifies whether the package version should remain in the
    # `unfinished` state. If omitted, the package version status will be set
    # to `Published` (see [Package version
    # status](https://docs.aws.amazon.com/codeartifact/latest/ug/packages-overview.html#package-version-status)
    # in the *CodeArtifact User Guide*).
    #
    # Valid values: `unfinished`
    @[::JSON::Field(key: "unfinished", ignore_serialize: true)]
    @unfinished : ::Bool? = nil
    define_field_accessors(unfinished, ::Bool)

    def initialize(
      @domain : ::String? = nil,
      @domain_owner : ::String? = nil,
      @repository : ::String? = nil,
      @format : (AWS::CodeArtifact::PackageFormat | ::String)? = nil,
      @namespace : ::String? = nil,
      @package : ::String? = nil,
      @package_version : ::String? = nil,
      @asset_content : ::IO? = nil,
      @asset_name : ::String? = nil,
      @asset_sha256 : ::String? = nil,
      @unfinished : ::Bool? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __asset_sha256 = @asset_sha256
      headers.add("x-amz-content-sha256", AWS::Core::HttpField.to_header(__asset_sha256)) unless __asset_sha256.nil?
      headers
    end

    def make_params
      params = URI::Params.new
      __domain = @domain
      params.add("domain", AWS::Core::HttpField.to_query(__domain)) unless __domain.nil?
      __domain_owner = @domain_owner
      params.add("domain-owner", AWS::Core::HttpField.to_query(__domain_owner)) unless __domain_owner.nil?
      __repository = @repository
      params.add("repository", AWS::Core::HttpField.to_query(__repository)) unless __repository.nil?
      __format = @format
      params.add("format", AWS::Core::HttpField.to_query(__format)) unless __format.nil?
      __namespace = @namespace
      params.add("namespace", AWS::Core::HttpField.to_query(__namespace)) unless __namespace.nil?
      __package = @package
      params.add("package", AWS::Core::HttpField.to_query(__package)) unless __package.nil?
      __package_version = @package_version
      params.add("version", AWS::Core::HttpField.to_query(__package_version)) unless __package_version.nil?
      __asset_name = @asset_name
      params.add("asset", AWS::Core::HttpField.to_query(__asset_name)) unless __asset_name.nil?
      __unfinished = @unfinished
      params.add("unfinished", AWS::Core::HttpField.to_query(__unfinished)) unless __unfinished.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "domain") if @domain.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "repository") if @repository.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "format") if @format.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "package") if @package.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "package_version") if @package_version.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "asset_content") if @asset_content.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "asset_name") if @asset_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("PublishPackageVersionRequest", "asset_sha256") if @asset_sha256.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.asset_content = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.asset_sha256 = AWS::Core::HttpField.from_header(response.headers["x-amz-content-sha256"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.asset_content = __body_io
      result.asset_sha256 = AWS::Core::HttpField.from_header(response.headers["x-amz-content-sha256"]?, ::String)
      result
    end
  end

  class PublishPackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the package version.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The namespace of the package version.
    member namespace : ::String, "namespace"

    # The name of the package.
    member package : ::String, "package"

    # The version of the package.
    member version : ::String, "version"

    # The revision of the package version.
    member version_revision : ::String, "versionRevision"

    # A string that contains the status of the package version. For more
    # information, see [Package version
    # status](https://docs.aws.amazon.com/codeartifact/latest/ug/packages-overview.html#package-version-status.html#package-version-status)
    # in the *CodeArtifact User Guide*.
    member status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::PackageVersionStatus

    # An
    # [AssetSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_AssetSummary.html)
    # for the published asset.
    member asset : AWS::CodeArtifact::AssetSummary, "asset"

    define_shape_methods
  end

  class PutDomainPermissionsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain on which to set the resource policy.
    member domain : ::String, "domain", required: true

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner"

    # The current revision of the resource policy to be set. This revision
    # is used for optimistic locking, which prevents others from overwriting
    # your changes to the domain's resource policy.
    member policy_revision : ::String, "policyRevision"

    # **Required.**
    # A valid displayable JSON Aspen policy string to be set as the access
    # control resource policy on the provided domain.
    member policy_document : ::String, "policyDocument", required: true

    define_shape_methods
  end

  class PutDomainPermissionsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource policy that was set after processing the request.
    member policy : AWS::CodeArtifact::ResourcePolicy, "policy"

    define_shape_methods
  end

  class PutPackageOriginConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository that contains the package.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of the package to be updated.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package to be updated. The package component that
    # specifies its namespace depends on its type. For example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package to be updated.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # A
    # [PackageOriginRestrictions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginRestrictions.html)
    # object that contains information about the `upstream` and `publish`
    # package origin restrictions. The `upstream` restriction determines if
    # new package versions can be ingested or retained from external
    # connections or upstream repositories. The `publish` restriction
    # determines if new package versions can be published directly to the
    # repository.
    #
    # You must include both the desired `upstream` and `publish`
    # restrictions.
    member restrictions : AWS::CodeArtifact::PackageOriginRestrictions, "restrictions", required: true

    define_shape_methods
  end

  class PutPackageOriginConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A
    # [PackageOriginConfiguration](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginConfiguration.html)
    # object that describes the origin configuration set for the package. It
    # contains a
    # [PackageOriginRestrictions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageOriginRestrictions.html)
    # object that describes how new versions of the package can be
    # introduced to the repository.
    member origin_configuration : AWS::CodeArtifact::PackageOriginConfiguration, "originConfiguration"

    define_shape_methods
  end

  class PutRepositoryPermissionsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain containing the repository to set the resource
    # policy on.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository to set the resource policy on.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # Sets the revision of the resource policy that specifies permissions to
    # access the repository. This revision is used for optimistic locking,
    # which prevents others from overwriting your changes to the
    # repository's resource policy.
    member policy_revision : ::String, "policyRevision"

    # **Required.**
    # A valid displayable JSON Aspen policy string to be set as the access
    # control resource policy on the provided repository.
    member policy_document : ::String, "policyDocument", required: true

    define_shape_methods
  end

  class PutRepositoryPermissionsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource policy that was set after processing the request.
    member policy : AWS::CodeArtifact::ResourcePolicy, "policy"

    define_shape_methods
  end

  # The details of a repository stored in CodeArtifact. A CodeArtifact
  # repository contains a set of package versions, each of which maps to a
  # set of assets. Repositories are polyglot—a single repository can
  # contain packages of any supported type. Each repository exposes
  # endpoints for fetching and publishing packages using tools like the
  # `npm` CLI, the Maven CLI (`mvn`), and `pip`. You can create up to 100
  # repositories per Amazon Web Services account.
  class RepositoryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository.
    member name : ::String, "name"

    # The 12-digit account number of the Amazon Web Services account that
    # manages the repository.
    member administrator_account : ::String, "administratorAccount"

    # The name of the domain that contains the repository.
    member domain_name : ::String, "domainName"

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain that contains the repository. It does not include
    # dashes or spaces.
    member domain_owner : ::String, "domainOwner"

    # The Amazon Resource Name (ARN) of the repository.
    member arn : ::String, "arn"

    # A text description of the repository.
    member description : ::String, "description"

    # A list of upstream repositories to associate with the repository. The
    # order of the upstream repositories in the list determines their
    # priority order when CodeArtifact looks for a requested package
    # version. For more information, see [Working with upstream
    # repositories](https://docs.aws.amazon.com/codeartifact/latest/ug/repos-upstream.html).
    member upstreams : ::Array(AWS::CodeArtifact::UpstreamRepositoryInfo), "upstreams"

    # An array of external connections associated with the repository.
    member external_connections : ::Array(AWS::CodeArtifact::RepositoryExternalConnectionInfo), "externalConnections"

    # A timestamp that represents the date and time the repository was
    # created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about the external connection of a repository.
  class RepositoryExternalConnectionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the external connection associated with a repository.
    member external_connection_name : ::String, "externalConnectionName"

    # The package format associated with a repository's external connection.
    # The valid package formats are:
    #
    # - `npm`: A Node Package Manager (npm) package.
    # - `pypi`: A Python Package Index (PyPI) package.
    # - `maven`: A Maven package that contains compiled code in a
    #   distributable format, such as a JAR file.
    # - `nuget`: A NuGet package.
    # - `generic`: A generic package.
    # - `ruby`: A Ruby package.
    # - `swift`: A Swift package.
    # - `cargo`: A Cargo package.
    member package_format : (AWS::CodeArtifact::PackageFormat | ::String), "packageFormat", converter: AWS::CodeArtifact::Converters::PackageFormat

    # The status of the external connection of a repository. There is one
    # valid value, `Available`.
    member status : (AWS::CodeArtifact::ExternalConnectionStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::ExternalConnectionStatus

    define_shape_methods
  end

  # Details about a repository, including its Amazon Resource Name (ARN),
  # description, and domain information. The
  # [ListRepositories](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_ListRepositories.html)
  # operation returns a list of `RepositorySummary` objects.
  class RepositorySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository.
    member name : ::String, "name"

    # The Amazon Web Services account ID that manages the repository.
    member administrator_account : ::String, "administratorAccount"

    # The name of the domain that contains the repository.
    member domain_name : ::String, "domainName"

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner"

    # The ARN of the repository.
    member arn : ::String, "arn"

    # The description of the repository.
    member description : ::String, "description"

    # A timestamp that represents the date and time the repository was
    # created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # The type of Amazon Web Services resource.
    member resource_type : (AWS::CodeArtifact::ResourceType | ::String), "resourceType", converter: AWS::CodeArtifact::Converters::ResourceType

    define_shape_methods
  end

  # The operation did not succeed because the resource requested is not
  # found in the service.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An CodeArtifact resource policy that contains a resource ARN, document
  # details, and a revision.
  class ResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the resource associated with the resource policy
    member resource_arn : ::String, "resourceArn"

    # The current revision of the resource policy.
    member revision : ::String, "revision"

    # The resource policy formatted in JSON.
    member document : ::String, "document"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::ResourceType, ResourceType,
    {Domain, "domain", ""},
    {Repository, "repository", ""},
    {Package, "package", ""},
    {PackageVersion, "package-version", ""},
    {Asset, "asset", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # The type of Amazon Web Services resource.
    member resource_type : (AWS::CodeArtifact::ResourceType | ::String), "resourceType", converter: AWS::CodeArtifact::Converters::ResourceType

    define_shape_methods
  end

  # The operation did not succeed because it would have exceeded a service
  # limit for your account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Contains the revision and status of a package version.
  class SuccessfulPackageVersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The revision of a package version.
    member revision : ::String, "revision"

    # The status of a package version.
    member status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "status", converter: AWS::CodeArtifact::Converters::PackageVersionStatus

    define_shape_methods
  end

  # A tag is a key-value pair that can be used to manage, search for, or
  # filter resources in CodeArtifact.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to add or
    # update tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # The tags you want to modify or add to the resource.
    member tags : ::Array(AWS::CodeArtifact::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The time period, in seconds, to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The operation did not succeed because too many requests are sent to the
  # service.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # The tag key for each tag that you want to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePackageGroupOriginConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain which contains the package group for which to
    # update the origin configuration.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group for which to update the origin
    # configuration.
    member package_group : ::String, "packageGroup", ignore_serialize: true, required: true, http: {location: :query, wire: "package-group"}

    # The origin configuration settings that determine how package versions
    # can enter repositories.
    member restrictions : ::Hash((AWS::CodeArtifact::PackageGroupOriginRestrictionType | ::String), (AWS::CodeArtifact::PackageGroupOriginRestrictionMode | ::String)), "restrictions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeArtifact::PackageGroupOriginRestrictionType, AWS::CodeArtifact::Converters::PackageGroupOriginRestrictionMode)

    # The repository name and restrictions to add to the allowed repository
    # list of the specified package group.
    member add_allowed_repositories : ::Array(AWS::CodeArtifact::PackageGroupAllowedRepository), "addAllowedRepositories"

    # The repository name and restrictions to remove from the allowed
    # repository list of the specified package group.
    member remove_allowed_repositories : ::Array(AWS::CodeArtifact::PackageGroupAllowedRepository), "removeAllowedRepositories"

    define_shape_methods
  end

  class UpdatePackageGroupOriginConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The package group and information about it after processing the
    # request.
    member package_group : AWS::CodeArtifact::PackageGroupDescription, "packageGroup"

    # Information about the updated allowed repositories after processing
    # the request.
    member allowed_repository_updates : ::Hash((AWS::CodeArtifact::PackageGroupOriginRestrictionType | ::String), ::Hash((AWS::CodeArtifact::PackageGroupAllowedRepositoryUpdateType | ::String), ::Array(::String))), "allowedRepositoryUpdates", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeArtifact::PackageGroupOriginRestrictionType, AWS::JSON::EnumKeyedHashConverter(::AWS::CodeArtifact::PackageGroupAllowedRepositoryUpdateType, AWS::JSON::IdentityConverter(::Array(::String))))

    define_shape_methods
  end

  class UpdatePackageGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain which contains the package group to be updated.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The pattern of the package group to be updated.
    member package_group : ::String, "packageGroup", required: true

    # Contact information which you want to update the requested package
    # group with.
    member contact_info : ::String, "contactInfo"

    # The description you want to update the requested package group with.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdatePackageGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The package group and information about it after the request has been
    # processed.
    member package_group : AWS::CodeArtifact::PackageGroupDescription, "packageGroup"

    define_shape_methods
  end

  class UpdatePackageVersionsStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that contains the repository that contains the
    # package versions with a status to be updated.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The repository that contains the package versions with the status you
    # want to update.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # **Required.**
    # A format that specifies the type of the package with the statuses to
    # update.
    member format : (AWS::CodeArtifact::PackageFormat | ::String), "format", converter: AWS::CodeArtifact::Converters::PackageFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # The namespace of the package version to be updated. The package
    # component that specifies its namespace depends on its type. For
    # example:
    #
    # - The namespace of a Maven package version is its `groupId`.
    # - The namespace of an npm or Swift package version is its `scope`.
    # - The namespace of a generic package is its `namespace`.
    # - Python, NuGet, Ruby, and Cargo package versions do not contain a
    #   corresponding component, package versions of those formats do not
    #   have a namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # **Required.**
    # The name of the package with the version statuses to update.
    member package : ::String, "package", ignore_serialize: true, required: true, http: {location: :query, wire: "package"}

    # **Required.**
    # An array of strings that specify the versions of the package with the
    # statuses to update.
    member versions : ::Array(::String), "versions", required: true

    # A map of package versions and package version revisions. The map `key`
    # is the package version (for example, `3.5.2`), and the map `value` is
    # the package version revision.
    member version_revisions : ::Hash(::String, ::String), "versionRevisions"

    # The package version’s expected status before it is updated. If
    # `expectedStatus` is provided, the package version's status is updated
    # only if its status at the time `UpdatePackageVersionsStatus` is called
    # matches `expectedStatus`.
    member expected_status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "expectedStatus", converter: AWS::CodeArtifact::Converters::PackageVersionStatus

    # **Required.**
    # The status you want to change the package version status to.
    member target_status : (AWS::CodeArtifact::PackageVersionStatus | ::String), "targetStatus", converter: AWS::CodeArtifact::Converters::PackageVersionStatus, required: true

    define_shape_methods
  end

  class UpdatePackageVersionsStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `PackageVersionError` objects, one for each package version
    # with a status that failed to update.
    member successful_versions : ::Hash(::String, AWS::CodeArtifact::SuccessfulPackageVersionInfo), "successfulVersions"

    # A list of `SuccessfulPackageVersionInfo` objects, one for each package
    # version with a status that successfully updated.
    member failed_versions : ::Hash(::String, AWS::CodeArtifact::PackageVersionError), "failedVersions"

    define_shape_methods
  end

  class UpdateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain associated with the repository to update.
    member domain : ::String, "domain", ignore_serialize: true, required: true, http: {location: :query, wire: "domain"}

    # The 12-digit account number of the Amazon Web Services account that
    # owns the domain. It does not include dashes or spaces.
    member domain_owner : ::String, "domainOwner", ignore_serialize: true, http: {location: :query, wire: "domain-owner"}

    # **Required.**
    # The name of the repository to update.
    member repository : ::String, "repository", ignore_serialize: true, required: true, http: {location: :query, wire: "repository"}

    # An updated repository description.
    member description : ::String, "description"

    # A list of upstream repositories to associate with the repository. The
    # order of the upstream repositories in the list determines their
    # priority order when CodeArtifact looks for a requested package
    # version. For more information, see [Working with upstream
    # repositories](https://docs.aws.amazon.com/codeartifact/latest/ug/repos-upstream.html).
    member upstreams : ::Array(AWS::CodeArtifact::UpstreamRepository), "upstreams"

    define_shape_methods
  end

  class UpdateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated repository.
    member repository : AWS::CodeArtifact::RepositoryDescription, "repository"

    define_shape_methods
  end

  # Information about an upstream repository. A list of `UpstreamRepository`
  # objects is an input parameter to
  # [CreateRepository](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_CreateRepository.html)
  # and
  # [UpdateRepository](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_UpdateRepository.html).
  class UpstreamRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an upstream repository.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  # Information about an upstream repository.
  class UpstreamRepositoryInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an upstream repository.
    member repository_name : ::String, "repositoryName"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    member reason : (AWS::CodeArtifact::ValidationExceptionReason | ::String), "reason", converter: AWS::CodeArtifact::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The operation did not succeed because a parameter in the request was
  # sent with an invalid value.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeArtifact::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CANNOT_PARSE", ""},
    {EncryptionKeyError, "ENCRYPTION_KEY_ERROR", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {Other, "OTHER", ""},
  )
end
