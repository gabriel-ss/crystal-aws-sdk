require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::S3Tables
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "s3tables", sdk_id: "S3Tables")
    end

    private RETRYABLE_ERRORS_PUTROWS = ::Set(::String){"ServiceUnavailableException"}
    # Lists all of the tags applied to a specified Amazon S3 Tables
    # resource. Each tag is a label consisting of a key and value pair. Tags
    # can help you organize, track costs for, and control access to
    # resources.
    #
    # **Note:**
    #
    # For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    #
    # Permissions
    #
    # For tables, table buckets, and S3 Storage Lens for Tables
    # configurations, you must have the `s3tables:ListTagsForResource`
    # permission to use this operation.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::S3Tables::ListTagsForResourceRequest, ::AWS::S3Tables::ListTagsForResourceResponse, "GET", "/tag/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Applies one or more user-defined tags to an Amazon S3 Tables resource
    # or updates existing tags. Each tag is a label consisting of a key and
    # value pair. Tags can help you organize, track costs for, and control
    # access to your resources. You can add up to 50 tags for each S3
    # resource.
    #
    # **Note:**
    #
    # For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    #
    # Permissions
    #
    # For tables, table buckets, and S3 Storage Lens for Tables
    # configurations, you must have the `s3tables:TagResource` permission to
    # use this operation.
    rest_operation tag_resource, "TagResource", ::AWS::S3Tables::TagResourceRequest, ::AWS::S3Tables::TagResourceResponse, "POST", "/tag/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Removes the specified user-defined tags from an Amazon S3 Tables
    # resource. You can pass one or more tag keys.
    #
    # **Note:**
    #
    # For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    #
    # Permissions
    #
    # For tables, table buckets, and S3 Storage Lens for Tables
    # configurations, you must have the `s3tables:UntagResource` permission
    # to use this operation.
    rest_operation untag_resource, "UntagResource", ::AWS::S3Tables::UntagResourceRequest, ::AWS::S3Tables::UntagResourceResponse, "DELETE", "/tag/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a namespace. A namespace is a logical grouping of tables
    # within your table bucket, which you can use to organize tables. For
    # more information, see [Create a
    # namespace](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace-create.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:CreateNamespace` permission to use this
    # operation.
    rest_operation create_namespace, "CreateNamespace", ::AWS::S3Tables::CreateNamespaceRequest, ::AWS::S3Tables::CreateNamespaceResponse, "PUT", "/namespaces/{tableBucketARN}", path_shape: "CreateNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a namespace. For more information, see [Delete a
    # namespace](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace-delete.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteNamespace` permission to use this
    # operation.
    rest_operation delete_namespace, "DeleteNamespace", ::AWS::S3Tables::DeleteNamespaceRequest, nil, "DELETE", "/namespaces/{tableBucketARN}/{namespace}", return_type: Nil, path_shape: "DeleteNamespaceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about a namespace. For more information, see [Table
    # namespaces](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetNamespace` permission to use this
    # operation.
    rest_operation get_namespace, "GetNamespace", ::AWS::S3Tables::GetNamespaceRequest, ::AWS::S3Tables::GetNamespaceResponse, "GET", "/namespaces/{tableBucketARN}/{namespace}", path_shape: "GetNamespaceRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists the namespaces within a table bucket. For more information, see
    # [Table
    # namespaces](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:ListNamespaces` permission to use this
    # operation.
    rest_operation list_namespaces, "ListNamespaces", ::AWS::S3Tables::ListNamespacesRequest, ::AWS::S3Tables::ListNamespacesResponse, "GET", "/namespaces/{tableBucketARN}", path_shape: "ListNamespacesRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes an Amazon S3 Storage Lens for Tables configuration. Send the
    # request to the configuration's home Region. For more information, see
    # [Gaining visibility into your S3 Tables storage activity and usage
    # with Amazon S3 Storage Lens for
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteStorageLensConfiguration` permission
    # to use this operation. For more information, see [Setting Amazon S3
    # Storage Lens for Tables
    # permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation delete_storage_lens_configuration, "DeleteStorageLensConfiguration", ::AWS::S3Tables::DeleteStorageLensConfigurationRequest, nil, "DELETE", "/storagelens/{storageLensId}", return_type: Nil, path_shape: "DeleteStorageLensConfigurationRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets an Amazon S3 Storage Lens for Tables configuration. Send the
    # request to the configuration's home Region. For more information, see
    # [Gaining visibility into your S3 Tables storage activity and usage
    # with Amazon S3 Storage Lens for
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
    # in the *Amazon Simple Storage Service User Guide*. For a complete list
    # of S3 Storage Lens for Tables metrics, see [Amazon S3 Storage Lens for
    # Tables metrics
    # glossary](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-metrics-glossary.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetStorageLensConfiguration` permission to
    # use this operation. For more information, see [Setting Amazon S3
    # Storage Lens for Tables
    # permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation get_storage_lens_configuration, "GetStorageLensConfiguration", ::AWS::S3Tables::GetStorageLensConfigurationRequest, ::AWS::S3Tables::GetStorageLensConfigurationResponse, "GET", "/storagelens/{storageLensId}", path_shape: "GetStorageLensConfigurationRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists the Amazon S3 Storage Lens for Tables configurations in your
    # account whose home Region is the Region that you send the request to.
    # For more information, see [Gaining visibility into your S3 Tables
    # storage activity and usage with Amazon S3 Storage Lens for
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Results are paginated. To get the next page of results, pass the
    # `nextToken` from a response in your next request. Continue until a
    # response has no `nextToken`.
    #
    # Permissions
    #
    # You must have the `s3tables:ListStorageLensConfigurations` permission
    # to use this operation. For more information, see [Setting Amazon S3
    # Storage Lens for Tables
    # permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation list_storage_lens_configurations, "ListStorageLensConfigurations", ::AWS::S3Tables::ListStorageLensConfigurationsRequest, ::AWS::S3Tables::ListStorageLensConfigurationsResponse, "GET", "/storagelens",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a new Amazon S3 Storage Lens for Tables configuration, or
    # replaces an existing configuration that has the same ID. A
    # configuration reports daily metrics about how the data in your table
    # buckets is stored, accessed, and maintained. For more information, see
    # [Gaining visibility into your S3 Tables storage activity and usage
    # with Amazon S3 Storage Lens for
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
    # in the *Amazon Simple Storage Service User Guide*. For a complete list
    # of S3 Storage Lens for Tables metrics, see [Amazon S3 Storage Lens for
    # Tables metrics
    # glossary](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-metrics-glossary.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # The Amazon Web Services Region that you send the request to becomes
    # the configuration's home Region, and you can't change it later. You
    # can create a configuration only in a supported home Region.
    #
    # Permissions
    #
    # To use this operation, you must have the following permissions:
    #
    # - `s3tables:PutStorageLensConfiguration`
    # - `s3tables:TagResource` – Required if you specify `tags`.
    # - `s3tables:UntagResource` – Required if the request removes tags
    #   from an existing configuration.
    # - `s3tables:CreateTableBucket` and `s3tables:PutTableBucketPolicy` –
    #   Required if you enable `storageLensTableDestination`. S3 Storage
    #   Lens uses them to create the Amazon Web Services managed table
    #   bucket `aws-s3` in your account.
    # - `organizations:DescribeOrganization` and
    #   `organizations:ListAWSServiceAccessForOrganization` – Required if
    #   you specify `awsOrg`.
    # - `organizations:ListDelegatedAdministrators` – Required if you
    #   specify `awsOrg` in a delegated administrator account.
    # - `iam:CreateServiceLinkedRole` – Required if you specify `awsOrg`
    #   and the service-linked role `AWSServiceRoleForS3StorageLens` doesn't
    #   exist in your account.
    #
    # For more information, see [Setting Amazon S3 Storage Lens for Tables
    # permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation put_storage_lens_configuration, "PutStorageLensConfiguration", ::AWS::S3Tables::PutStorageLensConfigurationRequest, ::AWS::S3Tables::PutStorageLensConfigurationResponse, "PUT", "/storagelens/{storageLensId}", path_shape: "PutStorageLensConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, TooManyRequestsException]

    # Deletes the encryption configuration for a table bucket.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTableBucketEncryption` permission to
    # use this operation.
    rest_operation delete_table_bucket_encryption, "DeleteTableBucketEncryption", ::AWS::S3Tables::DeleteTableBucketEncryptionRequest, nil, "DELETE", "/buckets/{tableBucketARN}/encryption", return_type: Nil, path_shape: "DeleteTableBucketEncryptionRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the encryption configuration for a table bucket.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketEncryption` permission to
    # use this operation.
    rest_operation get_table_bucket_encryption, "GetTableBucketEncryption", ::AWS::S3Tables::GetTableBucketEncryptionRequest, ::AWS::S3Tables::GetTableBucketEncryptionResponse, "GET", "/buckets/{tableBucketARN}/encryption", path_shape: "GetTableBucketEncryptionRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Sets the encryption configuration for a table bucket.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableBucketEncryption` permission to
    # use this operation.
    #
    # **Note:**
    #
    # If you choose SSE-KMS encryption you must grant the S3 Tables
    # maintenance principal access to your KMS key. For more information,
    # see [Permissions requirements for S3 Tables SSE-KMS
    # encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation put_table_bucket_encryption, "PutTableBucketEncryption", ::AWS::S3Tables::PutTableBucketEncryptionRequest, nil, "PUT", "/buckets/{tableBucketARN}/encryption", return_type: Nil, path_shape: "PutTableBucketEncryptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the server access logging configuration for a table bucket. For
    # more information, see [Server access logging for table
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-server-logs.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketLogging` permission to use
    # this operation.
    rest_operation get_table_bucket_logging, "GetTableBucketLogging", ::AWS::S3Tables::GetTableBucketLoggingRequest, ::AWS::S3Tables::GetTableBucketLoggingResponse, "GET", "/buckets/{tableBucketARN}/logging", path_shape: "GetTableBucketLoggingRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Sets, updates, or removes the server access logging configuration for
    # a table bucket. When logging is enabled, Amazon S3 delivers a record
    # of the requests made to the table bucket and its tables to the target
    # general purpose bucket that you specify. To disable logging, call this
    # operation with an empty `tableBucketLoggingStatus`. For more
    # information, see [Server access logging for table
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-server-logs.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableBucketLogging` permission to use
    # this operation.
    rest_operation put_table_bucket_logging, "PutTableBucketLogging", ::AWS::S3Tables::PutTableBucketLoggingRequest, nil, "PUT", "/buckets/{tableBucketARN}/logging", return_type: Nil, path_shape: "PutTableBucketLoggingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a table bucket policy. For more information, see [Deleting a
    # table bucket
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-delete)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTableBucketPolicy` permission to use
    # this operation.
    rest_operation delete_table_bucket_policy, "DeleteTableBucketPolicy", ::AWS::S3Tables::DeleteTableBucketPolicyRequest, nil, "DELETE", "/buckets/{tableBucketARN}/policy", return_type: Nil, path_shape: "DeleteTableBucketPolicyRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about a table bucket policy. For more information, see
    # [Viewing a table bucket
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-get)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketPolicy` permission to use
    # this operation.
    rest_operation get_table_bucket_policy, "GetTableBucketPolicy", ::AWS::S3Tables::GetTableBucketPolicyRequest, ::AWS::S3Tables::GetTableBucketPolicyResponse, "GET", "/buckets/{tableBucketARN}/policy", path_shape: "GetTableBucketPolicyRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a new table bucket policy or replaces an existing table bucket
    # policy for a table bucket. For more information, see [Adding a table
    # bucket
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-add)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableBucketPolicy` permission to use
    # this operation.
    rest_operation put_table_bucket_policy, "PutTableBucketPolicy", ::AWS::S3Tables::PutTableBucketPolicyRequest, nil, "PUT", "/buckets/{tableBucketARN}/policy", return_type: Nil, path_shape: "PutTableBucketPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes the replication configuration for a table bucket. After
    # deletion, new table updates will no longer be replicated to
    # destination buckets, though existing replicated tables will remain in
    # destination buckets.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTableBucketReplication` permission
    # to use this operation.
    rest_operation delete_table_bucket_replication, "DeleteTableBucketReplication", ::AWS::S3Tables::DeleteTableBucketReplicationRequest, nil, "DELETE", "/table-bucket-replication", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the replication configuration for a table bucket.This
    # operation returns the IAM role, `versionToken`, and replication rules
    # that define how tables in this bucket are replicated to other buckets.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketReplication` permission to
    # use this operation.
    rest_operation get_table_bucket_replication, "GetTableBucketReplication", ::AWS::S3Tables::GetTableBucketReplicationRequest, ::AWS::S3Tables::GetTableBucketReplicationResponse, "GET", "/table-bucket-replication",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates or updates the replication configuration for a table bucket.
    # This operation defines how tables in the source bucket are replicated
    # to destination buckets. Replication helps ensure data availability and
    # disaster recovery across regions or accounts.
    #
    # Permissions
    #
    # - You must have the `s3tables:PutTableBucketReplication` permission to
    #   use this operation. The IAM role specified in the configuration must
    #   have permissions to read from the source bucket and write
    #   permissions to all destination buckets.
    # - You must also have the following permissions: `s3tables:GetTable`
    #   permission on the source table.
    # - `s3tables:ListTables` permission on the bucket containing the table.
    # - `s3tables:CreateTable` permission for the destination.
    # - `s3tables:CreateNamespace` permission for the destination.
    # - `s3tables:GetTableMaintenanceConfig` permission for the source
    #   bucket.
    # - `s3tables:PutTableMaintenanceConfig` permission for the destination
    #   bucket.
    #
    # You must have `iam:PassRole` permission with condition allowing roles
    # to be passed to `replication.s3tables.amazonaws.com`.
    rest_operation put_table_bucket_replication, "PutTableBucketReplication", ::AWS::S3Tables::PutTableBucketReplicationRequest, ::AWS::S3Tables::PutTableBucketReplicationResponse, "PUT", "/table-bucket-replication",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a table bucket. For more information, see [Creating a table
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-create.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # - You must have the `s3tables:CreateTableBucket` permission to use
    #   this operation.
    # - If you use this operation with the optional
    #   `encryptionConfiguration` parameter you must have the
    #   `s3tables:PutTableBucketEncryption` permission.
    # - If you use this operation with the `storageClassConfiguration`
    #   request parameter, you must have the
    #   `s3tables:PutTableBucketStorageClass` permission.
    # - To create a table bucket with tags, you must have the
    #   `s3tables:TagResource` permission in addition to
    #   `s3tables:CreateTableBucket` permission.
    rest_operation create_table_bucket, "CreateTableBucket", ::AWS::S3Tables::CreateTableBucketRequest, ::AWS::S3Tables::CreateTableBucketResponse, "PUT", "/buckets",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a table bucket. For more information, see [Deleting a table
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-delete.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTableBucket` permission to use this
    # operation.
    rest_operation delete_table_bucket, "DeleteTableBucket", ::AWS::S3Tables::DeleteTableBucketRequest, nil, "DELETE", "/buckets/{tableBucketARN}", return_type: Nil, path_shape: "DeleteTableBucketRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes the metrics configuration for a table bucket.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTableBucketMetricsConfiguration`
    # permission to use this operation.
    rest_operation delete_table_bucket_metrics_configuration, "DeleteTableBucketMetricsConfiguration", ::AWS::S3Tables::DeleteTableBucketMetricsConfigurationRequest, nil, "DELETE", "/buckets/{tableBucketARN}/metrics", return_type: Nil, path_shape: "DeleteTableBucketMetricsConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details on a table bucket. For more information, see [Viewing
    # details about an Amazon S3 table
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-details.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucket` permission to use this
    # operation.
    rest_operation get_table_bucket, "GetTableBucket", ::AWS::S3Tables::GetTableBucketRequest, ::AWS::S3Tables::GetTableBucketResponse, "GET", "/buckets/{tableBucketARN}", path_shape: "GetTableBucketRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about a maintenance configuration for a given table
    # bucket. For more information, see [Amazon S3 table bucket
    # maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-table-buckets-maintenance.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketMaintenanceConfiguration`
    # permission to use this operation.
    rest_operation get_table_bucket_maintenance_configuration, "GetTableBucketMaintenanceConfiguration", ::AWS::S3Tables::GetTableBucketMaintenanceConfigurationRequest, ::AWS::S3Tables::GetTableBucketMaintenanceConfigurationResponse, "GET", "/buckets/{tableBucketARN}/maintenance", path_shape: "GetTableBucketMaintenanceConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the metrics configuration for a table bucket.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketMetricsConfiguration`
    # permission to use this operation.
    rest_operation get_table_bucket_metrics_configuration, "GetTableBucketMetricsConfiguration", ::AWS::S3Tables::GetTableBucketMetricsConfigurationRequest, ::AWS::S3Tables::GetTableBucketMetricsConfigurationResponse, "GET", "/buckets/{tableBucketARN}/metrics", path_shape: "GetTableBucketMetricsConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the storage class configuration for a specific table. This
    # allows you to view the storage class settings that apply to an
    # individual table, which may differ from the table bucket's default
    # configuration.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableBucketStorageClass` permission to
    # use this operation.
    rest_operation get_table_bucket_storage_class, "GetTableBucketStorageClass", ::AWS::S3Tables::GetTableBucketStorageClassRequest, ::AWS::S3Tables::GetTableBucketStorageClassResponse, "GET", "/buckets/{tableBucketARN}/storage-class", path_shape: "GetTableBucketStorageClassRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists table buckets for your account. For more information, see [S3
    # Table
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:ListTableBuckets` permission to use this
    # operation.
    rest_operation list_table_buckets, "ListTableBuckets", ::AWS::S3Tables::ListTableBucketsRequest, ::AWS::S3Tables::ListTableBucketsResponse, "GET", "/buckets",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a new maintenance configuration or replaces an existing
    # maintenance configuration for a table bucket. For more information,
    # see [Amazon S3 table bucket
    # maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-table-buckets-maintenance.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableBucketMaintenanceConfiguration`
    # permission to use this operation.
    rest_operation put_table_bucket_maintenance_configuration, "PutTableBucketMaintenanceConfiguration", ::AWS::S3Tables::PutTableBucketMaintenanceConfigurationRequest, nil, "PUT", "/buckets/{tableBucketARN}/maintenance/{type}", return_type: Nil, path_shape: "PutTableBucketMaintenanceConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Sets the metrics configuration for a table bucket.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableBucketMetricsConfiguration`
    # permission to use this operation.
    rest_operation put_table_bucket_metrics_configuration, "PutTableBucketMetricsConfiguration", ::AWS::S3Tables::PutTableBucketMetricsConfigurationRequest, nil, "PUT", "/buckets/{tableBucketARN}/metrics", return_type: Nil, path_shape: "PutTableBucketMetricsConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Sets or updates the storage class configuration for a table bucket.
    # This configuration serves as the default storage class for all new
    # tables created in the bucket, allowing you to optimize storage costs
    # at the bucket level.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableBucketStorageClass` permission to
    # use this operation.
    rest_operation put_table_bucket_storage_class, "PutTableBucketStorageClass", ::AWS::S3Tables::PutTableBucketStorageClassRequest, nil, "PUT", "/buckets/{tableBucketARN}/storage-class", return_type: Nil, path_shape: "PutTableBucketStorageClassRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the encryption configuration for a table.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableEncryption` permission to use this
    # operation.
    rest_operation get_table_encryption, "GetTableEncryption", ::AWS::S3Tables::GetTableEncryptionRequest, ::AWS::S3Tables::GetTableEncryptionResponse, "GET", "/tables/{tableBucketARN}/{namespace}/{name}/encryption", path_shape: "GetTableEncryptionRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a table policy. For more information, see [Deleting a table
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-delete)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTablePolicy` permission to use this
    # operation.
    rest_operation delete_table_policy, "DeleteTablePolicy", ::AWS::S3Tables::DeleteTablePolicyRequest, nil, "DELETE", "/tables/{tableBucketARN}/{namespace}/{name}/policy", return_type: Nil, path_shape: "DeleteTablePolicyRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about a table policy. For more information, see [Viewing
    # a table
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-get)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTablePolicy` permission to use this
    # operation.
    rest_operation get_table_policy, "GetTablePolicy", ::AWS::S3Tables::GetTablePolicyRequest, ::AWS::S3Tables::GetTablePolicyResponse, "GET", "/tables/{tableBucketARN}/{namespace}/{name}/policy", path_shape: "GetTablePolicyRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a new table policy or replaces an existing table policy for a
    # table. For more information, see [Adding a table
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-add)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTablePolicy` permission to use this
    # operation.
    rest_operation put_table_policy, "PutTablePolicy", ::AWS::S3Tables::PutTablePolicyRequest, nil, "PUT", "/tables/{tableBucketARN}/{namespace}/{name}/policy", return_type: Nil, path_shape: "PutTablePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes the replication configuration for a specific table. After
    # deletion, new updates to this table will no longer be replicated to
    # destination tables, though existing replicated copies will remain in
    # destination buckets.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTableReplication` permission to use
    # this operation.
    rest_operation delete_table_replication, "DeleteTableReplication", ::AWS::S3Tables::DeleteTableReplicationRequest, nil, "DELETE", "/table-replication", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Disassociates a replica table from replication, making it a standalone
    # writable table. Any in-progress replication to the table stops, and
    # in-flight commits fail without being committed to the table.
    # Disassociating a table from replication is permanent and can't be
    # reversed.
    #
    # You can only disassociate a replica table. If you call this operation
    # on a table that isn't a replica table, including a table that you have
    # already disassociated, the request fails.
    #
    # After you disassociate a table from replication, you can write to the
    # table as you do any other table. `GetTable` no longer returns
    # `managedByService` and `managedTableInformation` for the table, and
    # `ListTables` no longer returns `managedByService` for it. On the
    # source table, `GetTableReplicationStatus` reports a failure for this
    # destination the next time replication to it is attempted.
    #
    # Disassociating a table from replication doesn't change its maintenance
    # configuration. Review the maintenance settings of the table, such as
    # compaction, after you disassociate it.
    #
    # Permissions
    #
    # You must have the `s3tables:DisassociateTableReplication` permission
    # to use this operation.
    rest_operation disassociate_table_replication, "DisassociateTableReplication", ::AWS::S3Tables::DisassociateTableReplicationRequest, ::AWS::S3Tables::DisassociateTableReplicationResponse, "PUT", "/table-replication/disassociate",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the replication configuration for a specific table.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableReplication` permission to use
    # this operation.
    rest_operation get_table_replication, "GetTableReplication", ::AWS::S3Tables::GetTableReplicationRequest, ::AWS::S3Tables::GetTableReplicationResponse, "GET", "/table-replication",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the replication status for a table, including the status of
    # replication to each destination. This operation provides visibility
    # into replication health and progress.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableReplicationStatus` permission to
    # use this operation.
    rest_operation get_table_replication_status, "GetTableReplicationStatus", ::AWS::S3Tables::GetTableReplicationStatusRequest, ::AWS::S3Tables::GetTableReplicationStatusResponse, "GET", "/replication-status",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates or updates the replication configuration for a specific table.
    # This operation allows you to define table-level replication
    # independently of bucket-level replication, providing granular control
    # over which tables are replicated and where.
    #
    # Permissions
    #
    # - You must have the `s3tables:PutTableReplication` permission to use
    #   this operation. The IAM role specified in the configuration must
    #   have permissions to read from the source table and write to all
    #   destination tables.
    # - You must also have the following permissions: `s3tables:GetTable`
    #   permission on the source table being replicated.
    # - `s3tables:CreateTable` permission for the destination.
    # - `s3tables:CreateNamespace` permission for the destination.
    # - `s3tables:GetTableMaintenanceConfig` permission for the source
    #   table.
    # - `s3tables:PutTableMaintenanceConfig` permission for the destination
    #   table.
    #
    # You must have `iam:PassRole` permission with condition allowing roles
    # to be passed to `replication.s3tables.amazonaws.com`.
    rest_operation put_table_replication, "PutTableReplication", ::AWS::S3Tables::PutTableReplicationRequest, ::AWS::S3Tables::PutTableReplicationResponse, "PUT", "/table-replication",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Completes the migration of a table. The table's most recent migration
    # must be in the `succeeded`, `failed` or `cancelled` state. After you
    # complete the migration, you can't sync the table again, and you can
    # write to and maintain the table as you do any other table: compaction
    # starts, and unreferenced file removal follows the table bucket's
    # configuration. You can't undo this operation. Calling it again for the
    # same table returns a `ConflictException`.
    #
    # Permissions
    #
    # - You must have the `s3tables:CompleteTableMigration` permission to
    #   use this operation.
    rest_operation complete_table_migration, "CompleteTableMigration", ::AWS::S3Tables::CompleteTableMigrationRequest, nil, "POST", "/complete-table-migration", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates a new table associated with the given namespace in a table
    # bucket. For more information, see [Creating an Amazon S3
    # table](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-create.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # - You must have the `s3tables:CreateTable` permission to use this
    #   operation.
    # - If you use this operation with the optional `metadata` request
    #   parameter you must have the `s3tables:PutTableData` permission.
    # - If you use this operation with the optional
    #   `encryptionConfiguration` request parameter you must have the
    #   `s3tables:PutTableEncryption` permission.
    # - If you use this operation with the `storageClassConfiguration`
    #   request parameter, you must have the `s3tables:PutTableStorageClass`
    #   permission.
    # - To create a table with tags, you must have the
    #   `s3tables:TagResource` permission in addition to
    #   `s3tables:CreateTable` permission.
    #
    # **Note:**
    #
    # Additionally, If you choose SSE-KMS encryption you must grant the S3
    # Tables maintenance principal access to your KMS key. For more
    # information, see [Permissions requirements for S3 Tables SSE-KMS
    # encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
    rest_operation create_table, "CreateTable", ::AWS::S3Tables::CreateTableRequest, ::AWS::S3Tables::CreateTableResponse, "PUT", "/tables/{tableBucketARN}/{namespace}", path_shape: "CreateTableRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a table. For more information, see [Deleting an Amazon S3
    # table](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-delete.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:DeleteTable` permission to use this
    # operation.
    rest_operation delete_table, "DeleteTable", ::AWS::S3Tables::DeleteTableRequest, nil, "DELETE", "/tables/{tableBucketARN}/{namespace}/{name}", return_type: Nil, path_shape: "DeleteTableRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the current state of a table's channel in Amazon S3 Tables.
    #
    # The operation returns the following information about the channel:
    #
    # - The state of the channel
    # - The approximate number of rows that the channel has buffered and not
    #   yet committed to the table
    # - An error code and a message that describe the error, if an error
    #   blocks commits
    #
    # The default channel is created the first time that `PutRows` writes to
    # the table. Until then, `GetChannel` fails with a `NotFoundException`
    # error.
    #
    # Permissions
    #
    # To use this operation, you must have the `s3tables:GetChannel`
    # permission on the table.
    rest_operation get_channel, "GetChannel", ::AWS::S3Tables::GetChannelRequest, ::AWS::S3Tables::GetChannelResponse, "GET", "/tables/channel",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      endpoint_params: input.context_params,
      static_endpoint_params: ::AWS::S3Tables::Client::EndpointParams.new(is_put_rows_endpoint: true)

    # Gets details about a table. For more information, see [S3
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTable` permission to use this
    # operation.
    rest_operation get_table, "GetTable", ::AWS::S3Tables::GetTableRequest, ::AWS::S3Tables::GetTableResponse, "GET", "/get-table",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about the maintenance configuration of a table. For more
    # information, see [S3 Tables
    # maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # - You must have the `s3tables:GetTableMaintenanceConfiguration`
    #   permission to use this operation.
    # - You must have the `s3tables:GetTableData` permission to use set the
    #   compaction strategy to `sort` or `zorder`.
    rest_operation get_table_maintenance_configuration, "GetTableMaintenanceConfiguration", ::AWS::S3Tables::GetTableMaintenanceConfigurationRequest, ::AWS::S3Tables::GetTableMaintenanceConfigurationResponse, "GET", "/tables/{tableBucketARN}/{namespace}/{name}/maintenance", path_shape: "GetTableMaintenanceConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the status of a maintenance job for a table. For more
    # information, see [S3 Tables
    # maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableMaintenanceJobStatus` permission
    # to use this operation.
    rest_operation get_table_maintenance_job_status, "GetTableMaintenanceJobStatus", ::AWS::S3Tables::GetTableMaintenanceJobStatusRequest, ::AWS::S3Tables::GetTableMaintenanceJobStatusResponse, "GET", "/tables/{tableBucketARN}/{namespace}/{name}/maintenance-job-status", path_shape: "GetTableMaintenanceJobStatusRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the location of the table metadata.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableMetadataLocation` permission to
    # use this operation.
    rest_operation get_table_metadata_location, "GetTableMetadataLocation", ::AWS::S3Tables::GetTableMetadataLocationRequest, ::AWS::S3Tables::GetTableMetadataLocationResponse, "GET", "/tables/{tableBucketARN}/{namespace}/{name}/metadata-location", path_shape: "GetTableMetadataLocationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the details of a migration, including its state, the reason it
    # failed, its statistics and the location of its reports. Identify the
    # migration by its `migrationId`, or specify the `tableARN` of a
    # destination table to get that table's most recent migration.
    #
    # Permissions
    #
    # - You must have the `s3tables:GetTableMigration` permission to use
    #   this operation.
    rest_operation get_table_migration, "GetTableMigration", ::AWS::S3Tables::GetTableMigrationRequest, ::AWS::S3Tables::GetTableMigrationResponse, "GET", "/get-table-migration",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the expiration configuration settings for records in a
    # table, and the status of the configuration. If the status of the
    # configuration is `enabled`, records expire and are automatically
    # removed from the table after the specified number of days.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableRecordExpirationConfiguration`
    # permission to use this operation.
    rest_operation get_table_record_expiration_configuration, "GetTableRecordExpirationConfiguration", ::AWS::S3Tables::GetTableRecordExpirationConfigurationRequest, ::AWS::S3Tables::GetTableRecordExpirationConfigurationResponse, "GET", "/table-record-expiration",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Retrieves the status, metrics, and details of the latest record
    # expiration job for a table. This includes when the job ran, and
    # whether it succeeded or failed. If the job ran successfully, this also
    # includes statistics about the records that were removed.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableRecordExpirationJobStatus`
    # permission to use this operation.
    rest_operation get_table_record_expiration_job_status, "GetTableRecordExpirationJobStatus", ::AWS::S3Tables::GetTableRecordExpirationJobStatusRequest, ::AWS::S3Tables::GetTableRecordExpirationJobStatusResponse, "GET", "/table-record-expiration-job-status",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Retrieves the storage class configuration for a specific table. This
    # allows you to view the storage class settings that apply to an
    # individual table, which may differ from the table bucket's default
    # configuration.
    #
    # Permissions
    #
    # You must have the `s3tables:GetTableStorageClass` permission to use
    # this operation.
    rest_operation get_table_storage_class, "GetTableStorageClass", ::AWS::S3Tables::GetTableStorageClassRequest, ::AWS::S3Tables::GetTableStorageClassResponse, "GET", "/tables/{tableBucketARN}/{namespace}/{name}/storage-class", path_shape: "GetTableStorageClassRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists the migrations whose destination is in a table bucket, a
    # namespace or a table. Specify a `tableBucketARN` to list the
    # migrations into a table bucket, and add a `namespace`, or a
    # `namespace` and a `name`, to narrow the list. Or specify a `tableARN`
    # to list the migrations into a table.
    #
    # Migrations are listed newest first. Results are paginated: use
    # `maxResults` to set the page size, and pass the `nextToken` from a
    # response to retrieve the next page of results. A page can contain
    # fewer migrations than `maxResults`, or none, and still return a
    # `nextToken`. Continue until a response has no `nextToken`.
    #
    # Permissions
    #
    # - You must have the `s3tables:ListTableMigrations` permission to use
    #   this operation.
    rest_operation list_table_migrations, "ListTableMigrations", ::AWS::S3Tables::ListTableMigrationsRequest, ::AWS::S3Tables::ListTableMigrationsResponse, "GET", "/list-table-migrations",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # List tables in the given table bucket. For more information, see [S3
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:ListTables` permission to use this
    # operation.
    rest_operation list_tables, "ListTables", ::AWS::S3Tables::ListTablesRequest, ::AWS::S3Tables::ListTablesResponse, "GET", "/tables/{tableBucketARN}", path_shape: "ListTablesRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # The `PutRows` operation writes rows to a channel of a table in Amazon
    # S3 Tables, so that you can stream data into the table.
    #
    # The following limits apply to each request:
    #
    # - The maximum payload size is 50 MiB (52,428,800 bytes). If the
    #   payload is larger, the request fails with a `BadRequestException`
    #   error.
    # - The maximum number of rows in a payload is 100,000. If the payload
    #   contains more rows, the request fails with a `BadRequestException`
    #   error.
    # - Only the `default` channel is supported. If you specify any other
    #   `channelId`, the request fails with a `BadRequestException` error.
    #
    # You can gzip-compress the request body and set `Content-Encoding:
    # gzip`. The 50 MiB limit applies to the request body and, if the body
    # is compressed, also to the decompressed body. The data decoded from
    # the payload is also limited to 50 MiB.
    #
    # To send Avro, set `payloadFormat` to `AVRO`. The payload of each
    # request must be a single Apache Avro Object Container File (OCF) with
    # at least one row. To write more files, send a separate request for
    # each one. Each field of the writer schema must match a column of the
    # table. The row limit counts the rows in the file.
    #
    # Permissions
    #
    # To use this operation, you must have all of the following permissions
    # on the table. Amazon S3 Tables doesn't have a separate
    # `s3tables:PutRows` permission.
    #
    # - `s3tables:GetTableData`
    # - `s3tables:PutTableData`
    # - `s3tables:GetTableMetadataLocation`
    # - `s3tables:UpdateTableMetadataLocation`
    rest_operation put_rows, "PutRows", ::AWS::S3Tables::PutRowsRequest, ::AWS::S3Tables::PutRowsResponse, "POST", "/tables/rows",
      body: input.payload, content_type: "application/octet-stream",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {request_checksum_required: true, unsigned_payload: true, request_checksum_algorithm_modeled: true, request_checksum_algorithm: input.checksum_algorithm.try(&.to_s), retryable_error_codes: RETRYABLE_ERRORS_PUTROWS},
      endpoint_params: input.context_params,
      static_endpoint_params: ::AWS::S3Tables::Client::EndpointParams.new(is_put_rows_endpoint: true)

    # Creates a new maintenance configuration or replaces an existing
    # maintenance configuration for a table. For more information, see [S3
    # Tables
    # maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableMaintenanceConfiguration`
    # permission to use this operation.
    rest_operation put_table_maintenance_configuration, "PutTableMaintenanceConfiguration", ::AWS::S3Tables::PutTableMaintenanceConfigurationRequest, nil, "PUT", "/tables/{tableBucketARN}/{namespace}/{name}/maintenance/{type}", return_type: Nil, path_shape: "PutTableMaintenanceConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Creates or updates the expiration configuration settings for records
    # in a table, including the status of the configuration. If you enable
    # record expiration for a table, records expire and are automatically
    # removed from the table after the number of days that you specify.
    #
    # Permissions
    #
    # You must have the `s3tables:PutTableRecordExpirationConfiguration`
    # permission to use this operation.
    rest_operation put_table_record_expiration_configuration, "PutTableRecordExpirationConfiguration", ::AWS::S3Tables::PutTableRecordExpirationConfigurationRequest, nil, "PUT", "/table-record-expiration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Renames a table or a namespace. For more information, see [S3
    # Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3tables:RenameTable` permission to use this
    # operation.
    rest_operation rename_table, "RenameTable", ::AWS::S3Tables::RenameTableRequest, nil, "PUT", "/tables/{tableBucketARN}/{namespace}/{name}/rename", return_type: Nil, path_shape: "RenameTableRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Starts migrating an Amazon Web Services Glue Data Catalog table into a
    # new table in a table bucket. The migration runs asynchronously: this
    # operation returns the migration ID and its initial state, and you
    # track progress with `GetTableMigration`.
    #
    # The namespace must already exist. If a table with the specified name
    # already exists, the request fails with a `ConflictException`. The
    # request has no client token. If a request times out, call
    # `ListTableMigrations` to check whether the migration started before
    # you retry.
    #
    # The migration creates the table during planning and commits data to it
    # as it runs. Until you call `CompleteTableMigration`, you can read the
    # table, but you can't write to it. If the migration fails or is
    # cancelled, the table and the data already committed to it remain.
    #
    # The migration first checks the source and the destination, and writes
    # the table compatibility and object compatibility reports to the bucket
    # that you specify in `migrationOutput`. If you set
    # `reviewMigrationPlan` to `true`, the migration waits in the
    # `pendingReview` state so that you can review the reports, and
    # continues only when you call `UpdateTableMigration` with
    # `requestedState` set to `queued`. Otherwise, it continues to migrate
    # the data, and writes the object migration report when the migration
    # ends. If planning fails, the migration writes no object migration
    # report.
    #
    # Permissions
    #
    # - You must have the `s3tables:StartTableMigration` permission to use
    #   this operation.
    # - You must have the `iam:PassRole` permission on the role that you
    #   specify in `roleARN`, with a condition that allows passing it to
    #   `migration.s3tables.amazonaws.com`. Set the
    #   `iam:AssociatedResourceArn` condition key to the table bucket ARN.
    # - If `destinationTable` specifies SSE-KMS encryption, you must have
    #   the `kms:DescribeKey` and `kms:GenerateDataKey` permissions on the
    #   KMS key. You must also grant the S3 Tables maintenance principal
    #   access to the key. For more information, see [Permissions
    #   requirements for S3 Tables SSE-KMS
    #   encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
    rest_operation start_table_migration, "StartTableMigration", ::AWS::S3Tables::StartTableMigrationRequest, ::AWS::S3Tables::StartTableMigrationResponse, "POST", "/start-table-migration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Migrates the changes in the source table since the previous start or
    # sync, such as added and deleted source objects, into the destination
    # table. The sync runs asynchronously: this operation returns the
    # migration ID of the sync and its initial state, and you track progress
    # with `GetTableMigration`.
    #
    # A sync uses the source, destination, and data migration settings of
    # the table's migration, and plans the work and writes its reports in
    # the same way as `StartTableMigration`. You can sync after a start or
    # sync that succeeded, failed, or was cancelled, if an earlier start or
    # sync of the table has a valid plan (`hasValidPlan`). You can't sync a
    # table while a start or sync is in progress for it, and you can sync a
    # table until you call `CompleteTableMigration` for it.
    #
    # If you overwrite a source object after an earlier migration migrated
    # it, the sync fails. If no earlier start or sync of the table has a
    # valid plan, you can't sync the table. To migrate it again, delete the
    # destination table and start a new migration.
    #
    # Permissions
    #
    # - You must have the `s3tables:SyncTableMigration` permission to use
    #   this operation.
    # - You must have the `iam:PassRole` permission on the role that you
    #   specify in `roleARN`, with a condition that allows passing it to
    #   `migration.s3tables.amazonaws.com`. Set the
    #   `iam:AssociatedResourceArn` condition key to the table ARN.
    rest_operation sync_table_migration, "SyncTableMigration", ::AWS::S3Tables::SyncTableMigrationRequest, ::AWS::S3Tables::SyncTableMigrationResponse, "POST", "/sync-table-migration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Updates the metadata location for a table. The metadata location of a
    # table must be an S3 URI that begins with the table's warehouse
    # location. The metadata location for an Apache Iceberg table must end
    # with `.metadata.json`, or if the metadata file is Gzip-compressed,
    # `.metadata.json.gz`.
    #
    # Permissions
    #
    # You must have the `s3tables:UpdateTableMetadataLocation` permission to
    # use this operation.
    rest_operation update_table_metadata_location, "UpdateTableMetadataLocation", ::AWS::S3Tables::UpdateTableMetadataLocationRequest, ::AWS::S3Tables::UpdateTableMetadataLocationResponse, "PUT", "/tables/{tableBucketARN}/{namespace}/{name}/metadata-location", path_shape: "UpdateTableMetadataLocationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Requests a state change for a migration. Identify the migration by its
    # `migrationId` or by the `tableARN` of its destination table.
    #
    # Set `requestedState` to `queued` to continue a migration in the
    # `pendingReview` state. The migration then moves to `queued` or
    # `migrating`. Set it to `cancelled` to cancel a migration that's `new`,
    # `planning`, `pendingReview`, `queued`, or `migrating`. A migration in
    # the `new` state moves directly to `cancelled`. From the other states,
    # the migration moves to `cancelling` and finishes the work in progress.
    # It then ends in the `cancelled` state, or in the `failed` state if any
    # objects failed to migrate. Data that the migration already committed
    # stays in the destination table.
    #
    # If you request `queued` for a migration that's already `queued` or
    # `migrating`, the request fails with a `ConflictException`. From any
    # other state except `pendingReview`, it fails with a
    # `BadRequestException`.
    #
    # Permissions
    #
    # - You must have the `s3tables:UpdateTableMigration` permission to use
    #   this operation.
    rest_operation update_table_migration, "UpdateTableMigration", ::AWS::S3Tables::UpdateTableMigrationRequest, ::AWS::S3Tables::UpdateTableMigrationResponse, "POST", "/update-table-migration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    def list_namespaces_pages(input : ListNamespacesRequest) : ::Iterator(ListNamespacesResponse)
      Paginators::ListNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_namespaces_pages, ListNamespacesRequest, ::Iterator(ListNamespacesResponse))

    def list_namespaces_each_item(input : ListNamespacesRequest) : ::Iterator(NamespaceSummary)
      list_namespaces_pages(input).flat_map do |page|
        page.namespaces || ::Array(NamespaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_namespaces_each_item, ListNamespacesRequest, ::Iterator(NamespaceSummary))

    def list_storage_lens_configurations_pages(input : ListStorageLensConfigurationsRequest) : ::Iterator(ListStorageLensConfigurationsResponse)
      Paginators::ListStorageLensConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_storage_lens_configurations_pages, ListStorageLensConfigurationsRequest, ::Iterator(ListStorageLensConfigurationsResponse))

    def list_storage_lens_configurations_each_item(input : ListStorageLensConfigurationsRequest) : ::Iterator(StorageLensConfigurationSummary)
      list_storage_lens_configurations_pages(input).flat_map do |page|
        page.storage_lens_configurations || ::Array(StorageLensConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_storage_lens_configurations_each_item, ListStorageLensConfigurationsRequest, ::Iterator(StorageLensConfigurationSummary))

    def list_table_buckets_pages(input : ListTableBucketsRequest) : ::Iterator(ListTableBucketsResponse)
      Paginators::ListTableBuckets.new(self, input)
    end

    define_kwargs_overload(:list_table_buckets_pages, ListTableBucketsRequest, ::Iterator(ListTableBucketsResponse))

    def list_table_buckets_each_item(input : ListTableBucketsRequest) : ::Iterator(TableBucketSummary)
      list_table_buckets_pages(input).flat_map do |page|
        page.table_buckets || ::Array(TableBucketSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_table_buckets_each_item, ListTableBucketsRequest, ::Iterator(TableBucketSummary))

    def list_table_migrations_pages(input : ListTableMigrationsRequest) : ::Iterator(ListTableMigrationsResponse)
      Paginators::ListTableMigrations.new(self, input)
    end

    define_kwargs_overload(:list_table_migrations_pages, ListTableMigrationsRequest, ::Iterator(ListTableMigrationsResponse))

    def list_table_migrations_each_item(input : ListTableMigrationsRequest) : ::Iterator(MigrationSummary)
      list_table_migrations_pages(input).flat_map do |page|
        page.migrations || ::Array(MigrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_table_migrations_each_item, ListTableMigrationsRequest, ::Iterator(MigrationSummary))

    def list_tables_pages(input : ListTablesRequest) : ::Iterator(ListTablesResponse)
      Paginators::ListTables.new(self, input)
    end

    define_kwargs_overload(:list_tables_pages, ListTablesRequest, ::Iterator(ListTablesResponse))

    def list_tables_each_item(input : ListTablesRequest) : ::Iterator(TableSummary)
      list_tables_pages(input).flat_map do |page|
        page.tables || ::Array(TableSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tables_each_item, ListTablesRequest, ::Iterator(TableSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_namespace, input: CreateNamespaceRequest, output: CreateNamespaceResponse, kind: :request},
      {name: :delete_namespace, input: DeleteNamespaceRequest, output: Nil, kind: :request},
      {name: :get_namespace, input: GetNamespaceRequest, output: GetNamespaceResponse, kind: :request},
      {name: :list_namespaces, input: ListNamespacesRequest, output: ListNamespacesResponse, kind: :request},
      {name: :delete_storage_lens_configuration, input: DeleteStorageLensConfigurationRequest, output: Nil, kind: :request},
      {name: :get_storage_lens_configuration, input: GetStorageLensConfigurationRequest, output: GetStorageLensConfigurationResponse, kind: :request},
      {name: :list_storage_lens_configurations, input: ListStorageLensConfigurationsRequest, output: ListStorageLensConfigurationsResponse, kind: :request},
      {name: :put_storage_lens_configuration, input: PutStorageLensConfigurationRequest, output: PutStorageLensConfigurationResponse, kind: :request},
      {name: :delete_table_bucket_encryption, input: DeleteTableBucketEncryptionRequest, output: Nil, kind: :request},
      {name: :get_table_bucket_encryption, input: GetTableBucketEncryptionRequest, output: GetTableBucketEncryptionResponse, kind: :request},
      {name: :put_table_bucket_encryption, input: PutTableBucketEncryptionRequest, output: Nil, kind: :request},
      {name: :get_table_bucket_logging, input: GetTableBucketLoggingRequest, output: GetTableBucketLoggingResponse, kind: :request},
      {name: :put_table_bucket_logging, input: PutTableBucketLoggingRequest, output: Nil, kind: :request},
      {name: :delete_table_bucket_policy, input: DeleteTableBucketPolicyRequest, output: Nil, kind: :request},
      {name: :get_table_bucket_policy, input: GetTableBucketPolicyRequest, output: GetTableBucketPolicyResponse, kind: :request},
      {name: :put_table_bucket_policy, input: PutTableBucketPolicyRequest, output: Nil, kind: :request},
      {name: :delete_table_bucket_replication, input: DeleteTableBucketReplicationRequest, output: Nil, kind: :request},
      {name: :get_table_bucket_replication, input: GetTableBucketReplicationRequest, output: GetTableBucketReplicationResponse, kind: :request},
      {name: :put_table_bucket_replication, input: PutTableBucketReplicationRequest, output: PutTableBucketReplicationResponse, kind: :request},
      {name: :create_table_bucket, input: CreateTableBucketRequest, output: CreateTableBucketResponse, kind: :request},
      {name: :delete_table_bucket, input: DeleteTableBucketRequest, output: Nil, kind: :request},
      {name: :delete_table_bucket_metrics_configuration, input: DeleteTableBucketMetricsConfigurationRequest, output: Nil, kind: :request},
      {name: :get_table_bucket, input: GetTableBucketRequest, output: GetTableBucketResponse, kind: :request},
      {name: :get_table_bucket_maintenance_configuration, input: GetTableBucketMaintenanceConfigurationRequest, output: GetTableBucketMaintenanceConfigurationResponse, kind: :request},
      {name: :get_table_bucket_metrics_configuration, input: GetTableBucketMetricsConfigurationRequest, output: GetTableBucketMetricsConfigurationResponse, kind: :request},
      {name: :get_table_bucket_storage_class, input: GetTableBucketStorageClassRequest, output: GetTableBucketStorageClassResponse, kind: :request},
      {name: :list_table_buckets, input: ListTableBucketsRequest, output: ListTableBucketsResponse, kind: :request},
      {name: :put_table_bucket_maintenance_configuration, input: PutTableBucketMaintenanceConfigurationRequest, output: Nil, kind: :request},
      {name: :put_table_bucket_metrics_configuration, input: PutTableBucketMetricsConfigurationRequest, output: Nil, kind: :request},
      {name: :put_table_bucket_storage_class, input: PutTableBucketStorageClassRequest, output: Nil, kind: :request},
      {name: :get_table_encryption, input: GetTableEncryptionRequest, output: GetTableEncryptionResponse, kind: :request},
      {name: :delete_table_policy, input: DeleteTablePolicyRequest, output: Nil, kind: :request},
      {name: :get_table_policy, input: GetTablePolicyRequest, output: GetTablePolicyResponse, kind: :request},
      {name: :put_table_policy, input: PutTablePolicyRequest, output: Nil, kind: :request},
      {name: :delete_table_replication, input: DeleteTableReplicationRequest, output: Nil, kind: :request},
      {name: :disassociate_table_replication, input: DisassociateTableReplicationRequest, output: DisassociateTableReplicationResponse, kind: :request},
      {name: :get_table_replication, input: GetTableReplicationRequest, output: GetTableReplicationResponse, kind: :request},
      {name: :get_table_replication_status, input: GetTableReplicationStatusRequest, output: GetTableReplicationStatusResponse, kind: :request},
      {name: :put_table_replication, input: PutTableReplicationRequest, output: PutTableReplicationResponse, kind: :request},
      {name: :complete_table_migration, input: CompleteTableMigrationRequest, output: Nil, kind: :request},
      {name: :create_table, input: CreateTableRequest, output: CreateTableResponse, kind: :request},
      {name: :delete_table, input: DeleteTableRequest, output: Nil, kind: :request},
      {name: :get_channel, input: GetChannelRequest, output: GetChannelResponse, kind: :request},
      {name: :get_table, input: GetTableRequest, output: GetTableResponse, kind: :request},
      {name: :get_table_maintenance_configuration, input: GetTableMaintenanceConfigurationRequest, output: GetTableMaintenanceConfigurationResponse, kind: :request},
      {name: :get_table_maintenance_job_status, input: GetTableMaintenanceJobStatusRequest, output: GetTableMaintenanceJobStatusResponse, kind: :request},
      {name: :get_table_metadata_location, input: GetTableMetadataLocationRequest, output: GetTableMetadataLocationResponse, kind: :request},
      {name: :get_table_migration, input: GetTableMigrationRequest, output: GetTableMigrationResponse, kind: :request},
      {name: :get_table_record_expiration_configuration, input: GetTableRecordExpirationConfigurationRequest, output: GetTableRecordExpirationConfigurationResponse, kind: :request},
      {name: :get_table_record_expiration_job_status, input: GetTableRecordExpirationJobStatusRequest, output: GetTableRecordExpirationJobStatusResponse, kind: :request},
      {name: :get_table_storage_class, input: GetTableStorageClassRequest, output: GetTableStorageClassResponse, kind: :request},
      {name: :list_table_migrations, input: ListTableMigrationsRequest, output: ListTableMigrationsResponse, kind: :request},
      {name: :list_tables, input: ListTablesRequest, output: ListTablesResponse, kind: :request},
      {name: :put_rows, input: PutRowsRequest, output: PutRowsResponse, kind: :request, presign_unsafe: true},
      {name: :put_table_maintenance_configuration, input: PutTableMaintenanceConfigurationRequest, output: Nil, kind: :request},
      {name: :put_table_record_expiration_configuration, input: PutTableRecordExpirationConfigurationRequest, output: Nil, kind: :request},
      {name: :rename_table, input: RenameTableRequest, output: Nil, kind: :request},
      {name: :start_table_migration, input: StartTableMigrationRequest, output: StartTableMigrationResponse, kind: :request},
      {name: :sync_table_migration, input: SyncTableMigrationRequest, output: SyncTableMigrationResponse, kind: :request},
      {name: :update_table_metadata_location, input: UpdateTableMetadataLocationRequest, output: UpdateTableMetadataLocationResponse, kind: :request},
      {name: :update_table_migration, input: UpdateTableMigrationRequest, output: UpdateTableMigrationResponse, kind: :request},
    }
  end
end
