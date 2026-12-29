require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CognitoSync
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("cognito-sync", config, sdk_id: "Cognito Sync")
    end

    # Initiates a bulk publish of all existing datasets for an Identity Pool
    # to the configured stream. Customers are limited to one successful bulk
    # publish per 24 hours. Bulk publish is an asynchronous request,
    # customers can see the status of the request via the
    # GetBulkPublishDetails operation.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    rest_operation bulk_publish, "BulkPublish", ::AWS::CognitoSync::BulkPublishRequest, ::AWS::CognitoSync::BulkPublishResponse, "POST", "/identitypools/{IdentityPoolId}/bulkpublish", path_shape: "BulkPublishRequest",
      errors: [AlreadyStreamedException, DuplicateRequestException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException]

    # Deletes the specific dataset. The dataset will be deleted permanently,
    # and the action can't be undone. Datasets that this dataset was merged
    # with will no longer report the merge. Any subsequent operation on this
    # dataset will result in a ResourceNotFoundException.
    #
    # This API can be called with temporary user credentials provided by
    # Cognito Identity or with developer credentials.
    rest_operation delete_dataset, "DeleteDataset", ::AWS::CognitoSync::DeleteDatasetRequest, ::AWS::CognitoSync::DeleteDatasetResponse, "DELETE", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets/{DatasetName}", path_shape: "DeleteDatasetRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    # Gets meta data about a dataset by identity and dataset name. With
    # Amazon Cognito Sync, each identity has access only to its own data.
    # Thus, the credentials used to make this API call need to have access
    # to the identity data.
    #
    # This API can be called with temporary user credentials provided by
    # Cognito Identity or with developer credentials. You should use Cognito
    # Identity credentials to make this API call.
    rest_operation describe_dataset, "DescribeDataset", ::AWS::CognitoSync::DescribeDatasetRequest, ::AWS::CognitoSync::DescribeDatasetResponse, "GET", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets/{DatasetName}", path_shape: "DescribeDatasetRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Gets usage details (for example, data storage) about a particular
    # identity pool.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    #
    # DescribeIdentityPoolUsage The following examples have been edited for
    # readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # 8dc0e749-c8cd-48bd-8520-da6be00d528b X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.DescribeIdentityPoolUsage
    # HOST: cognito-sync.us-east-1.amazonaws.com:443 X-AMZ-DATE:
    # 20141111T205737Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;host;x-amz-date;x-amz-target;x-amzn-requestid,
    # Signature=
    #
    # { "Operation":
    # "com.amazonaws.cognito.sync.model#DescribeIdentityPoolUsage",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "IDENTITY_POOL_ID" } }
    #
    # 1.1 200 OK x-amzn-requestid: 8dc0e749-c8cd-48bd-8520-da6be00d528b
    # content-type: application/json content-length: 271 date: Tue, 11 Nov
    # 2014 20:57:37 GMT
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#DescribeIdentityPoolUsageResponse",
    # "IdentityPoolUsage": { "DataStorage": 0, "IdentityPoolId":
    # "IDENTITY_POOL_ID", "LastModifiedDate": 1.413231134115E9,
    # "SyncSessionsCount": null } }, "Version": "1.0" }
    rest_operation describe_identity_pool_usage, "DescribeIdentityPoolUsage", ::AWS::CognitoSync::DescribeIdentityPoolUsageRequest, ::AWS::CognitoSync::DescribeIdentityPoolUsageResponse, "GET", "/identitypools/{IdentityPoolId}", path_shape: "DescribeIdentityPoolUsageRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Gets usage information for an identity, including number of datasets
    # and data usage.
    #
    # This API can be called with temporary user credentials provided by
    # Cognito Identity or with developer credentials.
    #
    # DescribeIdentityUsage The following examples have been edited for
    # readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # 33f9b4e4-a177-4aad-a3bb-6edb7980b283 X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.DescribeIdentityUsage
    # HOST: cognito-sync.us-east-1.amazonaws.com:443 X-AMZ-DATE:
    # 20141111T215129Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;host;x-amz-date;x-amz-target;x-amzn-requestid,
    # Signature=
    #
    # { "Operation":
    # "com.amazonaws.cognito.sync.model#DescribeIdentityUsage", "Service":
    # "com.amazonaws.cognito.sync.model#AWSCognitoSyncService", "Input": {
    # "IdentityPoolId": "IDENTITY_POOL_ID", "IdentityId": "IDENTITY_ID" } }
    #
    # 1.1 200 OK x-amzn-requestid: 33f9b4e4-a177-4aad-a3bb-6edb7980b283
    # content-type: application/json content-length: 318 date: Tue, 11 Nov
    # 2014 21:51:29 GMT
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#DescribeIdentityUsageResponse",
    # "IdentityUsage": { "DataStorage": 16, "DatasetCount": 1, "IdentityId":
    # "IDENTITY_ID", "IdentityPoolId": "IDENTITY_POOL_ID",
    # "LastModifiedDate": 1.412974081336E9 } }, "Version": "1.0" }
    rest_operation describe_identity_usage, "DescribeIdentityUsage", ::AWS::CognitoSync::DescribeIdentityUsageRequest, ::AWS::CognitoSync::DescribeIdentityUsageResponse, "GET", "/identitypools/{IdentityPoolId}/identities/{IdentityId}", path_shape: "DescribeIdentityUsageRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Get the status of the last BulkPublish operation for an identity pool.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    rest_operation get_bulk_publish_details, "GetBulkPublishDetails", ::AWS::CognitoSync::GetBulkPublishDetailsRequest, ::AWS::CognitoSync::GetBulkPublishDetailsResponse, "POST", "/identitypools/{IdentityPoolId}/getBulkPublishDetails", path_shape: "GetBulkPublishDetailsRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException]

    # Gets the events and the corresponding Lambda functions associated with
    # an identity pool.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    rest_operation get_cognito_events, "GetCognitoEvents", ::AWS::CognitoSync::GetCognitoEventsRequest, ::AWS::CognitoSync::GetCognitoEventsResponse, "GET", "/identitypools/{IdentityPoolId}/events", path_shape: "GetCognitoEventsRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the configuration settings of an identity pool.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    #
    # GetIdentityPoolConfiguration The following examples have been edited
    # for readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # b1cfdd4b-f620-4fe4-be0f-02024a1d33da X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.GetIdentityPoolConfiguration
    # HOST: cognito-sync.us-east-1.amazonaws.com X-AMZ-DATE:
    # 20141004T195722Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;content-length;host;x-amz-date;x-amz-target,
    # Signature=
    #
    # { "Operation":
    # "com.amazonaws.cognito.sync.model#GetIdentityPoolConfiguration",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "ID_POOL_ID" } }
    #
    # 1.1 200 OK x-amzn-requestid: b1cfdd4b-f620-4fe4-be0f-02024a1d33da
    # date: Sat, 04 Oct 2014 19:57:22 GMT content-type: application/json
    # content-length: 332
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#GetIdentityPoolConfigurationResponse",
    # "IdentityPoolId": "ID_POOL_ID", "PushSync": { "ApplicationArns":
    # ["PLATFORMARN1", "PLATFORMARN2"], "RoleArn": "ROLEARN" } }, "Version":
    # "1.0" }
    rest_operation get_identity_pool_configuration, "GetIdentityPoolConfiguration", ::AWS::CognitoSync::GetIdentityPoolConfigurationRequest, ::AWS::CognitoSync::GetIdentityPoolConfigurationResponse, "GET", "/identitypools/{IdentityPoolId}/configuration", path_shape: "GetIdentityPoolConfigurationRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Lists datasets for an identity. With Amazon Cognito Sync, each
    # identity has access only to its own data. Thus, the credentials used
    # to make this API call need to have access to the identity data.
    #
    # ListDatasets can be called with temporary user credentials provided by
    # Cognito Identity or with developer credentials. You should use the
    # Cognito Identity credentials to make this API call.
    #
    # ListDatasets The following examples have been edited for readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # 15225768-209f-4078-aaed-7494ace9f2db X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.ListDatasets
    # HOST: cognito-sync.us-east-1.amazonaws.com:443 X-AMZ-DATE:
    # 20141111T215640Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;host;x-amz-date;x-amz-target;x-amzn-requestid,
    # Signature=
    #
    # { "Operation": "com.amazonaws.cognito.sync.model#ListDatasets",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "IDENTITY_POOL_ID", "IdentityId":
    # "IDENTITY_ID", "MaxResults": "3" } }
    #
    # 1.1 200 OK x-amzn-requestid: 15225768-209f-4078-aaed-7494ace9f2db,
    # 15225768-209f-4078-aaed-7494ace9f2db content-type: application/json
    # content-length: 355 date: Tue, 11 Nov 2014 21:56:40 GMT
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#ListDatasetsResponse", "Count": 1,
    # "Datasets": [ { "CreationDate": 1.412974057151E9, "DataStorage": 16,
    # "DatasetName": "my_list", "IdentityId": "IDENTITY_ID",
    # "LastModifiedBy": "123456789012", "LastModifiedDate":
    # 1.412974057244E9, "NumRecords": 1 }], "NextToken": null }, "Version":
    # "1.0" }
    rest_operation list_datasets, "ListDatasets", ::AWS::CognitoSync::ListDatasetsRequest, ::AWS::CognitoSync::ListDatasetsResponse, "GET", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets", path_shape: "ListDatasetsRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, TooManyRequestsException]

    # Gets a list of identity pools registered with Cognito.
    #
    # ListIdentityPoolUsage can only be called with developer credentials.
    # You cannot make this API call with the temporary user credentials
    # provided by Cognito Identity.
    #
    # ListIdentityPoolUsage The following examples have been edited for
    # readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # 9be7c425-ef05-48c0-aef3-9f0ff2fe17d3 X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.ListIdentityPoolUsage
    # HOST: cognito-sync.us-east-1.amazonaws.com:443 X-AMZ-DATE:
    # 20141111T211414Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;host;x-amz-date;x-amz-target;x-amzn-requestid,
    # Signature=
    #
    # { "Operation":
    # "com.amazonaws.cognito.sync.model#ListIdentityPoolUsage", "Service":
    # "com.amazonaws.cognito.sync.model#AWSCognitoSyncService", "Input": {
    # "MaxResults": "2" } }
    #
    # 1.1 200 OK x-amzn-requestid: 9be7c425-ef05-48c0-aef3-9f0ff2fe17d3
    # content-type: application/json content-length: 519 date: Tue, 11 Nov
    # 2014 21:14:14 GMT
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#ListIdentityPoolUsageResponse",
    # "Count": 2, "IdentityPoolUsages": [ { "DataStorage": 0,
    # "IdentityPoolId": "IDENTITY_POOL_ID", "LastModifiedDate":
    # 1.413836234607E9, "SyncSessionsCount": null }, { "DataStorage": 0,
    # "IdentityPoolId": "IDENTITY_POOL_ID", "LastModifiedDate":
    # 1.410892165601E9, "SyncSessionsCount": null }], "MaxResults": 2,
    # "NextToken":
    # "dXMtZWFzdC0xOjBjMWJhMDUyLWUwOTgtNDFmYS1hNzZlLWVhYTJjMTI1Zjg2MQ==" },
    # "Version": "1.0" }
    rest_operation list_identity_pool_usage, "ListIdentityPoolUsage", ::AWS::CognitoSync::ListIdentityPoolUsageRequest, ::AWS::CognitoSync::ListIdentityPoolUsageResponse, "GET", "/identitypools",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, TooManyRequestsException]

    # Gets paginated records, optionally changed after a particular sync
    # count for a dataset and identity. With Amazon Cognito Sync, each
    # identity has access only to its own data. Thus, the credentials used
    # to make this API call need to have access to the identity data.
    #
    # ListRecords can be called with temporary user credentials provided by
    # Cognito Identity or with developer credentials. You should use Cognito
    # Identity credentials to make this API call.
    #
    # ListRecords The following examples have been edited for readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # b3d2e31e-d6b7-4612-8e84-c9ba288dab5d X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.ListRecords
    # HOST: cognito-sync.us-east-1.amazonaws.com:443 X-AMZ-DATE:
    # 20141111T183230Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;host;x-amz-date;x-amz-target;x-amzn-requestid,
    # Signature=
    #
    # { "Operation": "com.amazonaws.cognito.sync.model#ListRecords",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "IDENTITY_POOL_ID", "IdentityId":
    # "IDENTITY_ID", "DatasetName": "newDataSet" } }
    #
    # 1.1 200 OK x-amzn-requestid: b3d2e31e-d6b7-4612-8e84-c9ba288dab5d
    # content-type: application/json content-length: 623 date: Tue, 11 Nov
    # 2014 18:32:30 GMT
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#ListRecordsResponse", "Count": 0,
    # "DatasetDeletedAfterRequestedSyncCount": false, "DatasetExists":
    # false, "DatasetSyncCount": 0, "LastModifiedBy": null,
    # "MergedDatasetNames": null, "NextToken": null, "Records": [],
    # "SyncSessionToken": "SYNC_SESSION_TOKEN" }, "Version": "1.0" }
    rest_operation list_records, "ListRecords", ::AWS::CognitoSync::ListRecordsRequest, ::AWS::CognitoSync::ListRecordsResponse, "GET", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets/{DatasetName}/records", path_shape: "ListRecordsRequest",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, TooManyRequestsException]

    # Registers a device to receive push sync notifications.
    #
    # This API can only be called with temporary credentials provided by
    # Cognito Identity. You cannot call this API with developer credentials.
    #
    # RegisterDevice The following examples have been edited for
    # readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # 368f9200-3eca-449e-93b3-7b9c08d8e185 X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.RegisterDevice
    # HOST: cognito-sync.us-east-1.amazonaws.com X-AMZ-DATE:
    # 20141004T194643Z X-AMZ-SECURITY-TOKEN: AUTHORIZATION: AWS4-HMAC-SHA256
    # Credential=,
    # SignedHeaders=content-type;content-length;host;x-amz-date;x-amz-target,
    # Signature=
    #
    # { "Operation": "com.amazonaws.cognito.sync.model#RegisterDevice",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "ID_POOL_ID", "IdentityId":
    # "IDENTITY_ID", "Platform": "GCM", "Token": "PUSH_TOKEN" } }
    #
    # 1.1 200 OK x-amzn-requestid: 368f9200-3eca-449e-93b3-7b9c08d8e185
    # date: Sat, 04 Oct 2014 19:46:44 GMT content-type: application/json
    # content-length: 145
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#RegisterDeviceResponse", "DeviceId":
    # "5cd28fbe-dd83-47ab-9f83-19093a5fb014" }, "Version": "1.0" }
    rest_operation register_device, "RegisterDevice", ::AWS::CognitoSync::RegisterDeviceRequest, ::AWS::CognitoSync::RegisterDeviceResponse, "POST", "/identitypools/{IdentityPoolId}/identity/{IdentityId}/device", path_shape: "RegisterDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalErrorException, InvalidConfigurationException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Sets the AWS Lambda function for a given event type for an identity
    # pool. This request only updates the key/value pair specified. Other
    # key/values pairs are not updated. To remove a key value pair, pass a
    # empty value for the particular key.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    rest_operation set_cognito_events, "SetCognitoEvents", ::AWS::CognitoSync::SetCognitoEventsRequest, nil, "POST", "/identitypools/{IdentityPoolId}/events", return_type: Nil, path_shape: "SetCognitoEventsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Sets the necessary configuration for push sync.
    #
    # This API can only be called with developer credentials. You cannot
    # call this API with the temporary user credentials provided by Cognito
    # Identity.
    #
    # SetIdentityPoolConfiguration The following examples have been edited
    # for readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # a46db021-f5dd-45d6-af5b-7069fa4a211b X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.SetIdentityPoolConfiguration
    # HOST: cognito-sync.us-east-1.amazonaws.com X-AMZ-DATE:
    # 20141004T200006Z AUTHORIZATION: AWS4-HMAC-SHA256 Credential=,
    # SignedHeaders=content-type;content-length;host;x-amz-date;x-amz-target,
    # Signature=
    #
    # { "Operation":
    # "com.amazonaws.cognito.sync.model#SetIdentityPoolConfiguration",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "ID_POOL_ID", "PushSync": {
    # "ApplicationArns": ["PLATFORMARN1", "PLATFORMARN2"], "RoleArn":
    # "ROLEARN" } } }
    #
    # 1.1 200 OK x-amzn-requestid: a46db021-f5dd-45d6-af5b-7069fa4a211b
    # date: Sat, 04 Oct 2014 20:00:06 GMT content-type: application/json
    # content-length: 332
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#SetIdentityPoolConfigurationResponse",
    # "IdentityPoolId": "ID_POOL_ID", "PushSync": { "ApplicationArns":
    # ["PLATFORMARN1", "PLATFORMARN2"], "RoleArn": "ROLEARN" } }, "Version":
    # "1.0" }
    rest_operation set_identity_pool_configuration, "SetIdentityPoolConfiguration", ::AWS::CognitoSync::SetIdentityPoolConfigurationRequest, ::AWS::CognitoSync::SetIdentityPoolConfigurationResponse, "POST", "/identitypools/{IdentityPoolId}/configuration", path_shape: "SetIdentityPoolConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Subscribes to receive notifications when a dataset is modified by
    # another device.
    #
    # This API can only be called with temporary credentials provided by
    # Cognito Identity. You cannot call this API with developer credentials.
    #
    # SubscribeToDataset The following examples have been edited for
    # readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json X-AMZN-REQUESTID:
    # 8b9932b7-201d-4418-a960-0a470e11de9f X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.SubscribeToDataset
    # HOST: cognito-sync.us-east-1.amazonaws.com X-AMZ-DATE:
    # 20141004T195350Z X-AMZ-SECURITY-TOKEN: AUTHORIZATION: AWS4-HMAC-SHA256
    # Credential=,
    # SignedHeaders=content-type;content-length;host;x-amz-date;x-amz-target,
    # Signature=
    #
    # { "Operation": "com.amazonaws.cognito.sync.model#SubscribeToDataset",
    # "Service": "com.amazonaws.cognito.sync.model#AWSCognitoSyncService",
    # "Input": { "IdentityPoolId": "ID_POOL_ID", "IdentityId":
    # "IDENTITY_ID", "DatasetName": "Rufus", "DeviceId":
    # "5cd28fbe-dd83-47ab-9f83-19093a5fb014" } }
    #
    # 1.1 200 OK x-amzn-requestid: 8b9932b7-201d-4418-a960-0a470e11de9f
    # date: Sat, 04 Oct 2014 19:53:50 GMT content-type: application/json
    # content-length: 99
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#SubscribeToDatasetResponse" },
    # "Version": "1.0" }
    rest_operation subscribe_to_dataset, "SubscribeToDataset", ::AWS::CognitoSync::SubscribeToDatasetRequest, ::AWS::CognitoSync::SubscribeToDatasetResponse, "POST", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets/{DatasetName}/subscriptions/{DeviceId}", path_shape: "SubscribeToDatasetRequest",
      errors: [InternalErrorException, InvalidConfigurationException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Unsubscribes from receiving notifications when a dataset is modified
    # by another device.
    #
    # This API can only be called with temporary credentials provided by
    # Cognito Identity. You cannot call this API with developer credentials.
    #
    # UnsubscribeFromDataset The following examples have been edited for
    # readability.
    #
    # POST / HTTP/1.1 CONTENT-TYPE: application/json
    # X-AMZ-REQUESTSUPERTRACE: true X-AMZN-REQUESTID:
    # 676896d6-14ca-45b1-8029-6d36b10a077e X-AMZ-TARGET:
    # com.amazonaws.cognito.sync.model.AWSCognitoSyncService.UnsubscribeFromDataset
    # HOST: cognito-sync.us-east-1.amazonaws.com X-AMZ-DATE:
    # 20141004T195446Z X-AMZ-SECURITY-TOKEN: AUTHORIZATION: AWS4-HMAC-SHA256
    # Credential=,
    # SignedHeaders=content-type;content-length;host;x-amz-date;x-amz-target,
    # Signature=
    #
    # { "Operation":
    # "com.amazonaws.cognito.sync.model#UnsubscribeFromDataset", "Service":
    # "com.amazonaws.cognito.sync.model#AWSCognitoSyncService", "Input": {
    # "IdentityPoolId": "ID_POOL_ID", "IdentityId": "IDENTITY_ID",
    # "DatasetName": "Rufus", "DeviceId":
    # "5cd28fbe-dd83-47ab-9f83-19093a5fb014" } }
    #
    # 1.1 200 OK x-amzn-requestid: 676896d6-14ca-45b1-8029-6d36b10a077e
    # date: Sat, 04 Oct 2014 19:54:46 GMT content-type: application/json
    # content-length: 103
    #
    # { "Output": { "__type":
    # "com.amazonaws.cognito.sync.model#UnsubscribeFromDatasetResponse" },
    # "Version": "1.0" }
    rest_operation unsubscribe_from_dataset, "UnsubscribeFromDataset", ::AWS::CognitoSync::UnsubscribeFromDatasetRequest, ::AWS::CognitoSync::UnsubscribeFromDatasetResponse, "DELETE", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets/{DatasetName}/subscriptions/{DeviceId}", path_shape: "UnsubscribeFromDatasetRequest",
      errors: [InternalErrorException, InvalidConfigurationException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Posts updates to records and adds and deletes records for a dataset
    # and user.
    #
    # The sync count in the record patch is your last known sync count for
    # that record. The server will reject an UpdateRecords request with a
    # ResourceConflictException if you try to patch a record with a new
    # value but a stale sync count.
    #
    # For example, if the sync count on the server is 5 for a key called
    # highScore and you try and submit a new highScore with sync count of 4,
    # the request will be rejected. To obtain the current sync count for a
    # record, call ListRecords. On a successful update of the record, the
    # response returns the new sync count for that record. You should
    # present that sync count the next time you try to update that same
    # record. When the record does not exist, specify the sync count as 0.
    #
    # This API can be called with temporary user credentials provided by
    # Cognito Identity or with developer credentials.
    rest_operation update_records, "UpdateRecords", ::AWS::CognitoSync::UpdateRecordsRequest, ::AWS::CognitoSync::UpdateRecordsResponse, "POST", "/identitypools/{IdentityPoolId}/identities/{IdentityId}/datasets/{DatasetName}", path_shape: "UpdateRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalErrorException, InvalidLambdaFunctionOutputException, InvalidParameterException, LambdaThrottledException, LimitExceededException, NotAuthorizedException, ResourceConflictException, ResourceNotFoundException, TooManyRequestsException]

    OPERATIONS = {
      {name: :bulk_publish, input: BulkPublishRequest, output: BulkPublishResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: DeleteDatasetResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_identity_pool_usage, input: DescribeIdentityPoolUsageRequest, output: DescribeIdentityPoolUsageResponse, kind: :request},
      {name: :describe_identity_usage, input: DescribeIdentityUsageRequest, output: DescribeIdentityUsageResponse, kind: :request},
      {name: :get_bulk_publish_details, input: GetBulkPublishDetailsRequest, output: GetBulkPublishDetailsResponse, kind: :request},
      {name: :get_cognito_events, input: GetCognitoEventsRequest, output: GetCognitoEventsResponse, kind: :request},
      {name: :get_identity_pool_configuration, input: GetIdentityPoolConfigurationRequest, output: GetIdentityPoolConfigurationResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_identity_pool_usage, input: ListIdentityPoolUsageRequest, output: ListIdentityPoolUsageResponse, kind: :request},
      {name: :list_records, input: ListRecordsRequest, output: ListRecordsResponse, kind: :request},
      {name: :register_device, input: RegisterDeviceRequest, output: RegisterDeviceResponse, kind: :request},
      {name: :set_cognito_events, input: SetCognitoEventsRequest, output: Nil, kind: :request},
      {name: :set_identity_pool_configuration, input: SetIdentityPoolConfigurationRequest, output: SetIdentityPoolConfigurationResponse, kind: :request},
      {name: :subscribe_to_dataset, input: SubscribeToDatasetRequest, output: SubscribeToDatasetResponse, kind: :request},
      {name: :unsubscribe_from_dataset, input: UnsubscribeFromDatasetRequest, output: UnsubscribeFromDatasetResponse, kind: :request},
      {name: :update_records, input: UpdateRecordsRequest, output: UpdateRecordsResponse, kind: :request},
    }
  end
end
