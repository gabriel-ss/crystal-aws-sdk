require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Keyspaces
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("KeyspacesService", "cassandra", config, sdk_id: "Keyspaces")
    end

    # The `CreateKeyspace` operation adds a new keyspace to your account. In
    # an Amazon Web Services account, keyspace names must be unique within
    # each Region.
    #
    # `CreateKeyspace` is an asynchronous operation. You can monitor the
    # creation status of the new keyspace by using the `GetKeyspace`
    # operation.
    #
    # For more information, see [Create a
    # keyspace](https://docs.aws.amazon.com/keyspaces/latest/devguide/getting-started.keyspaces.html)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation create_keyspace, "CreateKeyspace", ::AWS::Keyspaces::CreateKeyspaceRequest, ::AWS::Keyspaces::CreateKeyspaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # The `CreateTable` operation adds a new table to the specified
    # keyspace. Within a keyspace, table names must be unique.
    #
    # `CreateTable` is an asynchronous operation. When the request is
    # received, the status of the table is set to `CREATING`. You can
    # monitor the creation status of the new table by using the `GetTable`
    # operation, which returns the current `status` of the table. You can
    # start using a table when the status is `ACTIVE`.
    #
    # For more information, see [Create a
    # table](https://docs.aws.amazon.com/keyspaces/latest/devguide/getting-started.tables.html)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation create_table, "CreateTable", ::AWS::Keyspaces::CreateTableRequest, ::AWS::Keyspaces::CreateTableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `CreateType` operation creates a new user-defined type in the
    # specified keyspace.
    #
    # To configure the required permissions, see [Permissions to create a
    # UDT](https://docs.aws.amazon.com/keyspaces/latest/devguide/configure-udt-permissions.html#udt-permissions-create)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # For more information, see [User-defined types
    # (UDTs)](https://docs.aws.amazon.com/keyspaces/latest/devguide/udts.html)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation create_type, "CreateType", ::AWS::Keyspaces::CreateTypeRequest, ::AWS::Keyspaces::CreateTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `DeleteKeyspace` operation deletes a keyspace and all of its
    # tables.
    cbor_operation delete_keyspace, "DeleteKeyspace", ::AWS::Keyspaces::DeleteKeyspaceRequest, ::AWS::Keyspaces::DeleteKeyspaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `DeleteTable` operation deletes a table and all of its data. After
    # a `DeleteTable` request is received, the specified table is in the
    # `DELETING` state until Amazon Keyspaces completes the deletion. If the
    # table is in the `ACTIVE` state, you can delete it. If a table is
    # either in the `CREATING` or `UPDATING` states, then Amazon Keyspaces
    # returns a `ResourceInUseException`. If the specified table does not
    # exist, Amazon Keyspaces returns a `ResourceNotFoundException`. If the
    # table is already in the `DELETING` state, no error is returned.
    cbor_operation delete_table, "DeleteTable", ::AWS::Keyspaces::DeleteTableRequest, ::AWS::Keyspaces::DeleteTableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `DeleteType` operation deletes a user-defined type (UDT). You can
    # only delete a type that is not used in a table or another UDT.
    #
    # To configure the required permissions, see [Permissions to delete a
    # UDT](https://docs.aws.amazon.com/keyspaces/latest/devguide/configure-udt-permissions.html#udt-permissions-drop)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation delete_type, "DeleteType", ::AWS::Keyspaces::DeleteTypeRequest, ::AWS::Keyspaces::DeleteTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Returns the name of the specified keyspace, the Amazon Resource Name
    # (ARN), the replication strategy, the Amazon Web Services Regions of a
    # multi-Region keyspace, and the status of newly added Regions after an
    # `UpdateKeyspace` operation.
    cbor_operation get_keyspace, "GetKeyspace", ::AWS::Keyspaces::GetKeyspaceRequest, ::AWS::Keyspaces::GetKeyspaceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Returns information about the table, including the table's name and
    # current status, the keyspace name, configuration settings, and
    # metadata.
    #
    # To read table metadata using `GetTable`, the IAM principal needs
    # `Select` action permissions for the table and the system keyspace.
    cbor_operation get_table, "GetTable", ::AWS::Keyspaces::GetTableRequest, ::AWS::Keyspaces::GetTableResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Returns auto scaling related settings of the specified table in JSON
    # format. If the table is a multi-Region table, the Amazon Web Services
    # Region specific auto scaling settings of the table are included.
    #
    # Amazon Keyspaces auto scaling helps you provision throughput capacity
    # for variable workloads efficiently by increasing and decreasing your
    # table's read and write capacity automatically in response to
    # application traffic. For more information, see [Managing throughput
    # capacity automatically with Amazon Keyspaces auto
    # scaling](https://docs.aws.amazon.com/keyspaces/latest/devguide/autoscaling.html)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # **Important:**
    #
    # `GetTableAutoScalingSettings` can't be used as an action in an IAM
    # policy.
    #
    # To define permissions for `GetTableAutoScalingSettings`, you must
    # allow the following two actions in the IAM policy statement's `Action`
    # element:
    #
    # - `application-autoscaling:DescribeScalableTargets`
    # - `application-autoscaling:DescribeScalingPolicies`
    cbor_operation get_table_auto_scaling_settings, "GetTableAutoScalingSettings", ::AWS::Keyspaces::GetTableAutoScalingSettingsRequest, ::AWS::Keyspaces::GetTableAutoScalingSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `GetType` operation returns information about the type, for
    # example the field definitions, the timestamp when the type was last
    # modified, the level of nesting, the status, and details about if the
    # type is used in other types and tables.
    #
    # To read keyspace metadata using `GetType`, the IAM principal needs
    # `Select` action permissions for the system keyspace. To configure the
    # required permissions, see [Permissions to view a
    # UDT](https://docs.aws.amazon.com/keyspaces/latest/devguide/configure-udt-permissions.html#udt-permissions-view)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation get_type, "GetType", ::AWS::Keyspaces::GetTypeRequest, ::AWS::Keyspaces::GetTypeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `ListKeyspaces` operation returns a list of keyspaces.
    cbor_operation list_keyspaces, "ListKeyspaces", ::AWS::Keyspaces::ListKeyspacesRequest, ::AWS::Keyspaces::ListKeyspacesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `ListTables` operation returns a list of tables for a specified
    # keyspace.
    #
    # To read keyspace metadata using `ListTables`, the IAM principal needs
    # `Select` action permissions for the system keyspace.
    cbor_operation list_tables, "ListTables", ::AWS::Keyspaces::ListTablesRequest, ::AWS::Keyspaces::ListTablesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Returns a list of all tags associated with the specified Amazon
    # Keyspaces resource.
    #
    # To read keyspace metadata using `ListTagsForResource`, the IAM
    # principal needs `Select` action permissions for the specified resource
    # and the system keyspace.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Keyspaces::ListTagsForResourceRequest, ::AWS::Keyspaces::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # The `ListTypes` operation returns a list of types for a specified
    # keyspace.
    #
    # To read keyspace metadata using `ListTypes`, the IAM principal needs
    # `Select` action permissions for the system keyspace. To configure the
    # required permissions, see [Permissions to view a
    # UDT](https://docs.aws.amazon.com/keyspaces/latest/devguide/configure-udt-permissions.html#udt-permissions-view)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation list_types, "ListTypes", ::AWS::Keyspaces::ListTypesRequest, ::AWS::Keyspaces::ListTypesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Restores the table to the specified point in time within the
    # `earliest_restorable_timestamp` and the current time. For more
    # information about restore points, see [Time window for PITR continuous
    # backups](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery_HowItWorks.html#howitworks_backup_window)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # Any number of users can execute up to 4 concurrent restores (any type
    # of restore) in a given account.
    #
    # When you restore using point in time recovery, Amazon Keyspaces
    # restores your source table's schema and data to the state based on the
    # selected timestamp `(day:hour:minute:second)` to a new table. The Time
    # to Live (TTL) settings are also restored to the state based on the
    # selected timestamp.
    #
    # In addition to the table's schema, data, and TTL settings,
    # `RestoreTable` restores the capacity mode, auto scaling settings,
    # encryption settings, and point-in-time recovery settings from the
    # source table. Unlike the table's schema data and TTL settings, which
    # are restored based on the selected timestamp, these settings are
    # always restored based on the table's settings as of the current time
    # or when the table was deleted.
    #
    # You can also overwrite these settings during restore:
    #
    # - Read/write capacity mode
    # - Provisioned throughput capacity units
    # - Auto scaling settings
    # - Point-in-time (PITR) settings
    # - Tags
    #
    # For more information, see [PITR restore
    # settings](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery_HowItWorks.html#howitworks_backup_settings)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # Note that the following settings are not restored, and you must
    # configure them manually for the new table:
    #
    # - Identity and Access Management (IAM) policies
    # - Amazon CloudWatch metrics and alarms
    cbor_operation restore_table, "RestoreTable", ::AWS::Keyspaces::RestoreTableRequest, ::AWS::Keyspaces::RestoreTableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Associates a set of tags with a Amazon Keyspaces resource. You can
    # then activate these user-defined tags so that they appear on the Cost
    # Management Console for cost allocation tracking. For more information,
    # see [Adding tags and labels to Amazon Keyspaces
    # resources](https://docs.aws.amazon.com/keyspaces/latest/devguide/tagging-keyspaces.html)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # For IAM policy examples that show how to control access to Amazon
    # Keyspaces resources based on tags, see [Amazon Keyspaces resource
    # access based on
    # tags](https://docs.aws.amazon.com/keyspaces/latest/devguide/security_iam_id-based-policy-examples.html#security_iam_id-based-policy-examples-tags)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation tag_resource, "TagResource", ::AWS::Keyspaces::TagResourceRequest, ::AWS::Keyspaces::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Removes the association of tags from a Amazon Keyspaces resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::Keyspaces::UntagResourceRequest, ::AWS::Keyspaces::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Adds a new Amazon Web Services Region to the keyspace. You can add a
    # new Region to a keyspace that is either a single or a multi-Region
    # keyspace. Amazon Keyspaces is going to replicate all tables in the
    # keyspace to the new Region. To successfully replicate all tables to
    # the new Region, they must use client-side timestamps for conflict
    # resolution. To enable client-side timestamps, specify
    # `clientSideTimestamps.status = enabled` when invoking the API. For
    # more information about client-side timestamps, see [Client-side
    # timestamps in Amazon
    # Keyspaces](https://docs.aws.amazon.com/keyspaces/latest/devguide/client-side-timestamps.html)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # To add a Region to a keyspace using the `UpdateKeyspace` API, the IAM
    # principal needs permissions for the following IAM actions:
    #
    # - `cassandra:Alter`
    # - `cassandra:AlterMultiRegionResource`
    # - `cassandra:Create`
    # - `cassandra:CreateMultiRegionResource`
    # - `cassandra:Select`
    # - `cassandra:SelectMultiRegionResource`
    # - `cassandra:Modify`
    # - `cassandra:ModifyMultiRegionResource`
    #
    # If the keyspace contains a table that is configured in provisioned
    # mode with auto scaling enabled, the following additional IAM actions
    # need to be allowed.
    #
    # - `application-autoscaling:RegisterScalableTarget`
    # - `application-autoscaling:DeregisterScalableTarget`
    # - `application-autoscaling:DescribeScalableTargets`
    # - `application-autoscaling:PutScalingPolicy`
    # - `application-autoscaling:DescribeScalingPolicies`
    #
    # To use the `UpdateKeyspace` API, the IAM principal also needs
    # permissions to create a service-linked role with the following
    # elements:
    #
    # - `iam:CreateServiceLinkedRole` - The **action** the principal can
    #   perform.
    # - `arn:aws:iam::*:role/aws-service-role/replication.cassandra.amazonaws.com/AWSServiceRoleForKeyspacesReplication`
    #   - The **resource** that the action can be performed on.
    # - `iam:AWSServiceName: replication.cassandra.amazonaws.com` - The only
    #   Amazon Web Services service that this role can be attached to is
    #   Amazon Keyspaces.
    #
    # For more information, see [Configure the IAM permissions required to
    # add an Amazon Web Services Region to a
    # keyspace](https://docs.aws.amazon.com/keyspaces/latest/devguide/howitworks_replication_permissions_addReplica.html)
    # in the *Amazon Keyspaces Developer Guide*.
    cbor_operation update_keyspace, "UpdateKeyspace", ::AWS::Keyspaces::UpdateKeyspaceRequest, ::AWS::Keyspaces::UpdateKeyspaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Adds new columns to the table or updates one of the table's settings,
    # for example capacity mode, auto scaling, encryption, point-in-time
    # recovery, or ttl settings. Note that you can only update one specific
    # table setting per update operation.
    cbor_operation update_table, "UpdateTable", ::AWS::Keyspaces::UpdateTableRequest, ::AWS::Keyspaces::UpdateTableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    def list_keyspaces_pages(input : ListKeyspacesRequest) : ::Iterator(ListKeyspacesResponse)
      Paginators::ListKeyspaces.new(self, input)
    end

    define_kwargs_overload(:list_keyspaces_pages, ListKeyspacesRequest, ::Iterator(ListKeyspacesResponse))

    def list_keyspaces_each_item(input : ListKeyspacesRequest) : ::Iterator(KeyspaceSummary)
      list_keyspaces_pages(input).flat_map do |page|
        page.keyspaces || ::Array(KeyspaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_keyspaces_each_item, ListKeyspacesRequest, ::Iterator(KeyspaceSummary))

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

    def list_types_pages(input : ListTypesRequest) : ::Iterator(ListTypesResponse)
      Paginators::ListTypes.new(self, input)
    end

    define_kwargs_overload(:list_types_pages, ListTypesRequest, ::Iterator(ListTypesResponse))

    def list_types_each_item(input : ListTypesRequest) : ::Iterator(::String)
      list_types_pages(input).flat_map do |page|
        page.types || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_types_each_item, ListTypesRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :create_keyspace, input: CreateKeyspaceRequest, output: CreateKeyspaceResponse, kind: :request},
      {name: :create_table, input: CreateTableRequest, output: CreateTableResponse, kind: :request},
      {name: :create_type, input: CreateTypeRequest, output: CreateTypeResponse, kind: :request},
      {name: :delete_keyspace, input: DeleteKeyspaceRequest, output: DeleteKeyspaceResponse, kind: :request},
      {name: :delete_table, input: DeleteTableRequest, output: DeleteTableResponse, kind: :request},
      {name: :delete_type, input: DeleteTypeRequest, output: DeleteTypeResponse, kind: :request},
      {name: :get_keyspace, input: GetKeyspaceRequest, output: GetKeyspaceResponse, kind: :request},
      {name: :get_table, input: GetTableRequest, output: GetTableResponse, kind: :request},
      {name: :get_table_auto_scaling_settings, input: GetTableAutoScalingSettingsRequest, output: GetTableAutoScalingSettingsResponse, kind: :request},
      {name: :get_type, input: GetTypeRequest, output: GetTypeResponse, kind: :request},
      {name: :list_keyspaces, input: ListKeyspacesRequest, output: ListKeyspacesResponse, kind: :request},
      {name: :list_tables, input: ListTablesRequest, output: ListTablesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_types, input: ListTypesRequest, output: ListTypesResponse, kind: :request},
      {name: :restore_table, input: RestoreTableRequest, output: RestoreTableResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_keyspace, input: UpdateKeyspaceRequest, output: UpdateKeyspaceResponse, kind: :request},
      {name: :update_table, input: UpdateTableRequest, output: UpdateTableResponse, kind: :request},
    }
  end
end
