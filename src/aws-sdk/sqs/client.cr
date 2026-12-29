require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SQS
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonSQS", "sqs", "1.0", config, query_compatible: true, sdk_id: "SQS")
    end

    # Adds a permission to a queue for a specific
    # [principal](https://docs.aws.amazon.com/general/latest/gr/glos-chap.html#P).
    # This allows sharing access to the queue.
    #
    # When you create a queue, you have full control access rights for the
    # queue. Only you, the owner of the queue, can grant or deny permissions
    # to the queue. For more information about these permissions, see [Allow
    # Developers to Write Messages to a Shared
    # Queue](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-writing-an-sqs-policy.html#write-messages-to-shared-queue)
    # in the *Amazon SQS Developer Guide*.
    #
    # **Note:**
    #
    # - `AddPermission` generates a policy for you. You can use
    #   `SetQueueAttributes` to upload your policy. For more information,
    #   see [Using Custom Policies with the Amazon SQS Access Policy
    #   Language](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-creating-custom-policies.html)
    #   in the *Amazon SQS Developer Guide*.
    # - An Amazon SQS policy can have a maximum of seven actions per
    #   statement.
    # - To remove the ability to change queue permissions, you must deny
    #   permission to the `AddPermission`, `RemovePermission`, and
    #   `SetQueueAttributes` actions in your IAM policy.
    # - Amazon SQS `AddPermission` does not support adding a non-account
    #   principal.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    json_operation add_permission, "AddPermission", ::AWS::SQS::AddPermissionRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, OverLimit, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Cancels a specified message movement task. A message movement can only
    # be cancelled when the current status is RUNNING. Cancelling a message
    # movement task does not revert the messages that have already been
    # moved. It can only stop the messages that have not been moved yet.
    #
    # **Note:**
    #
    # - This action is currently limited to supporting message redrive from
    #   [dead-letter queues
    #   (DLQs)](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html)
    #   only. In this context, the source queue is the dead-letter queue
    #   (DLQ), while the destination queue can be the original source queue
    #   (from which the messages were driven to the dead-letter-queue), or a
    #   custom destination queue.
    # - Only one active message movement task is supported per queue at any
    #   given time.
    json_operation cancel_message_move_task, "CancelMessageMoveTask", ::AWS::SQS::CancelMessageMoveTaskRequest, ::AWS::SQS::CancelMessageMoveTaskResponse,
      errors: [InvalidAddress, InvalidSecurity, RequestThrottled, ResourceNotFoundException, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Changes the visibility timeout of a specified message in a queue to a
    # new value. The default visibility timeout for a message is 30 seconds.
    # The minimum is 0 seconds. The maximum is 12 hours. For more
    # information, see [Visibility
    # Timeout](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-visibility-timeout.html)
    # in the *Amazon SQS Developer Guide*.
    #
    # For example, if the default timeout for a queue is 60 seconds, 15
    # seconds have elapsed since you received the message, and you send a
    # ChangeMessageVisibility call with `VisibilityTimeout` set to 10
    # seconds, the 10 seconds begin to count from the time that you make the
    # `ChangeMessageVisibility` call. Thus, any attempt to change the
    # visibility timeout or to delete that message 10 seconds after you
    # initially change the visibility timeout (a total of 25 seconds) might
    # result in an error.
    #
    # An Amazon SQS message has three basic states:
    #
    # - Sent to a queue by a producer.
    # - Received from the queue by a consumer.
    # - Deleted from the queue.
    #
    # A message is considered to be *stored* after it is sent to a queue by
    # a producer, but not yet received from the queue by a consumer (that
    # is, between states 1 and 2). There is no limit to the number of stored
    # messages. A message is considered to be *in flight* after it is
    # received from a queue by a consumer, but not yet deleted from the
    # queue (that is, between states 2 and 3). There is a limit to the
    # number of in flight messages.
    #
    # Limits that apply to in flight messages are unrelated to the
    # *unlimited* number of stored messages.
    #
    # For most standard queues (depending on queue traffic and message
    # backlog), there can be a maximum of approximately 120,000 in flight
    # messages (received from a queue by a consumer, but not yet deleted
    # from the queue). If you reach this limit, Amazon SQS returns the
    # `OverLimit` error message. To avoid reaching the limit, you should
    # delete messages from the queue after they're processed. You can also
    # increase the number of queues you use to process your messages. To
    # request a limit increase, [file a support
    # request](https://console.aws.amazon.com/support/home#/case/create?issueType=service-limit-increase&limitType=service-code-sqs).
    #
    # For FIFO queues, there can be a maximum of 120,000 in flight messages
    # (received from a queue by a consumer, but not yet deleted from the
    # queue). If you reach this limit, Amazon SQS returns no error messages.
    #
    # **Important:**
    #
    # If you attempt to set the `VisibilityTimeout` to a value greater than
    # the maximum time left, Amazon SQS returns an error. Amazon SQS doesn't
    # automatically recalculate and increase the timeout to the maximum
    # remaining time.
    #
    # Unlike with a queue, when you change the visibility timeout for a
    # specific message the timeout value is applied immediately but isn't
    # saved in memory for that message. If you don't delete a message after
    # it is received, the visibility timeout for the message reverts to the
    # original timeout value (not to the value you set using the
    # `ChangeMessageVisibility` action) the next time the message is
    # received.
    json_operation change_message_visibility, "ChangeMessageVisibility", ::AWS::SQS::ChangeMessageVisibilityRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, {MessageNotInflight, "AWS.SimpleQueueService.MessageNotInflight", "MessageNotInflight"}, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, ReceiptHandleIsInvalid, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Changes the visibility timeout of multiple messages. This is a batch
    # version of `ChangeMessageVisibility.` The result of the action on each
    # message is reported individually in the response. You can send up to
    # 10 `ChangeMessageVisibility` requests with each
    # `ChangeMessageVisibilityBatch` action.
    #
    # **Important:**
    #
    # Because the batch request can result in a combination of successful
    # and unsuccessful actions, you should check for batch errors even when
    # the call returns an HTTP status code of `200`.
    json_operation change_message_visibility_batch, "ChangeMessageVisibilityBatch", ::AWS::SQS::ChangeMessageVisibilityBatchRequest, ::AWS::SQS::ChangeMessageVisibilityBatchResponse,
      errors: [{BatchEntryIdsNotDistinct, "AWS.SimpleQueueService.BatchEntryIdsNotDistinct", "BatchEntryIdsNotDistinct"}, {EmptyBatchRequest, "AWS.SimpleQueueService.EmptyBatchRequest", "EmptyBatchRequest"}, InvalidAddress, {InvalidBatchEntryId, "AWS.SimpleQueueService.InvalidBatchEntryId", "InvalidBatchEntryId"}, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {TooManyEntriesInBatchRequest, "AWS.SimpleQueueService.TooManyEntriesInBatchRequest", "TooManyEntriesInBatchRequest"}, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Creates a new standard or FIFO queue. You can pass one or more
    # attributes in the request. Keep the following in mind:
    #
    # - If you don't specify the `FifoQueue` attribute, Amazon SQS creates a
    #   standard queue. You can't change the queue type after you create it
    #   and you can't convert an existing standard queue into a FIFO queue.
    #   You must either create a new FIFO queue for your application or
    #   delete your existing standard queue and recreate it as a FIFO queue.
    #   For more information, see [Moving From a standard queue to a FIFO
    #   queue](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues.html#FIFO-queues-moving)
    #   in the *Amazon SQS Developer Guide*.
    # - If you don't provide a value for an attribute, the queue is created
    #   with the default value for the attribute.
    # - If you delete a queue, you must wait at least 60 seconds before
    #   creating a queue with the same name.
    #
    # To successfully create a new queue, you must provide a queue name that
    # adheres to the [limits related to
    # queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/limits-queues.html)
    # and is unique within the scope of your queues.
    #
    # **Note:**
    #
    # After you create a queue, you must wait at least one second after the
    # queue is created to be able to use the queue.
    #
    # To retrieve the URL of a queue, use the
    # [`GetQueueUrl`](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_GetQueueUrl.html)
    # action. This action only requires the
    # [`QueueName`](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_CreateQueue.html#API_CreateQueue_RequestSyntax)
    # parameter.
    #
    # When creating queues, keep the following points in mind:
    #
    # - If you specify the name of an existing queue and provide the exact
    #   same names and values for all its attributes, the
    #   [`CreateQueue`](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_CreateQueue.html)
    #   action will return the URL of the existing queue instead of creating
    #   a new one.
    # - If you attempt to create a queue with a name that already exists but
    #   with different attribute names or values, the `CreateQueue` action
    #   will return an error. This ensures that existing queues are not
    #   inadvertently altered.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    json_operation create_queue, "CreateQueue", ::AWS::SQS::CreateQueueRequest, ::AWS::SQS::CreateQueueResponse,
      errors: [InvalidAddress, InvalidAttributeName, InvalidAttributeValue, InvalidSecurity, {QueueDeletedRecently, "AWS.SimpleQueueService.QueueDeletedRecently", "QueueDeletedRecently"}, {QueueNameExists, "QueueAlreadyExists", "QueueNameExists"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Deletes the specified message from the specified queue. To select the
    # message to delete, use the `ReceiptHandle` of the message (*not* the
    # `MessageId` which you receive when you send the message). Amazon SQS
    # can delete a message from a queue even if a visibility timeout setting
    # causes the message to be locked by another consumer. Amazon SQS
    # automatically deletes messages left in a queue longer than the
    # retention period configured for the queue.
    #
    # **Note:**
    #
    # Each time you receive a message, meaning when a consumer retrieves a
    # message from the queue, it comes with a unique `ReceiptHandle`. If you
    # receive the same message more than once, you will get a different
    # `ReceiptHandle` each time. When you want to delete a message using the
    # `DeleteMessage` action, you must use the `ReceiptHandle` from the most
    # recent time you received the message. If you use an old
    # `ReceiptHandle`, the request will succeed, but the message might not
    # be deleted.
    #
    # For standard queues, it is possible to receive a message even after
    # you delete it. This might happen on rare occasions if one of the
    # servers which stores a copy of the message is unavailable when you
    # send the request to delete the message. The copy remains on the server
    # and might be returned to you during a subsequent receive request. You
    # should ensure that your application is idempotent, so that receiving a
    # message more than once does not cause issues.
    json_operation delete_message, "DeleteMessage", ::AWS::SQS::DeleteMessageRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidIdFormat, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, ReceiptHandleIsInvalid, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Deletes up to ten messages from the specified queue. This is a batch
    # version of `DeleteMessage.` The result of the action on each message
    # is reported individually in the response.
    #
    # **Important:**
    #
    # Because the batch request can result in a combination of successful
    # and unsuccessful actions, you should check for batch errors even when
    # the call returns an HTTP status code of `200`.
    json_operation delete_message_batch, "DeleteMessageBatch", ::AWS::SQS::DeleteMessageBatchRequest, ::AWS::SQS::DeleteMessageBatchResponse,
      errors: [{BatchEntryIdsNotDistinct, "AWS.SimpleQueueService.BatchEntryIdsNotDistinct", "BatchEntryIdsNotDistinct"}, {EmptyBatchRequest, "AWS.SimpleQueueService.EmptyBatchRequest", "EmptyBatchRequest"}, InvalidAddress, {InvalidBatchEntryId, "AWS.SimpleQueueService.InvalidBatchEntryId", "InvalidBatchEntryId"}, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {TooManyEntriesInBatchRequest, "AWS.SimpleQueueService.TooManyEntriesInBatchRequest", "TooManyEntriesInBatchRequest"}, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Deletes the queue specified by the `QueueUrl`, regardless of the
    # queue's contents.
    #
    # **Important:**
    #
    # Be careful with the `DeleteQueue` action: When you delete a queue, any
    # messages in the queue are no longer available.
    #
    # When you delete a queue, the deletion process takes up to 60 seconds.
    # Requests you send involving that queue during the 60 seconds might
    # succeed. For example, a `SendMessage` request might succeed, but after
    # 60 seconds the queue and the message you sent no longer exist.
    #
    # When you delete a queue, you must wait at least 60 seconds before
    # creating a queue with the same name.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    #
    # The delete operation uses the HTTP `GET` verb.
    json_operation delete_queue, "DeleteQueue", ::AWS::SQS::DeleteQueueRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Gets attributes for the specified queue.
    #
    # **Note:**
    #
    # To determine whether a queue is
    # [FIFO](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues.html),
    # you can check whether `QueueName` ends with the `.fifo` suffix.
    json_operation get_queue_attributes, "GetQueueAttributes", ::AWS::SQS::GetQueueAttributesRequest, ::AWS::SQS::GetQueueAttributesResponse,
      errors: [InvalidAddress, InvalidAttributeName, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # The `GetQueueUrl` API returns the URL of an existing Amazon SQS queue.
    # This is useful when you know the queue's name but need to retrieve its
    # URL for further operations.
    #
    # To access a queue owned by another Amazon Web Services account, use
    # the `QueueOwnerAWSAccountId` parameter to specify the account ID of
    # the queue's owner. Note that the queue owner must grant you the
    # necessary permissions to access the queue. For more information about
    # accessing shared queues, see the `AddPermission` API or [Allow
    # developers to write messages to a shared
    # queue](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-writing-an-sqs-policy.html#write-messages-to-shared-queue)
    # in the *Amazon SQS Developer Guide*.
    json_operation get_queue_url, "GetQueueUrl", ::AWS::SQS::GetQueueUrlRequest, ::AWS::SQS::GetQueueUrlResponse,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Returns a list of your queues that have the `RedrivePolicy` queue
    # attribute configured with a dead-letter queue.
    #
    # The `ListDeadLetterSourceQueues` methods supports pagination. Set
    # parameter `MaxResults` in the request to specify the maximum number of
    # results to be returned in the response. If you do not set
    # `MaxResults`, the response includes a maximum of 1,000 results. If you
    # set `MaxResults` and there are additional results to display, the
    # response includes a value for `NextToken`. Use `NextToken` as a
    # parameter in your next request to `ListDeadLetterSourceQueues` to
    # receive the next page of results.
    #
    # For more information about using dead-letter queues, see [Using Amazon
    # SQS Dead-Letter
    # Queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html)
    # in the *Amazon SQS Developer Guide*.
    json_operation list_dead_letter_source_queues, "ListDeadLetterSourceQueues", ::AWS::SQS::ListDeadLetterSourceQueuesRequest, ::AWS::SQS::ListDeadLetterSourceQueuesResponse,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Gets the most recent message movement tasks (up to 10) under a
    # specific source queue.
    #
    # **Note:**
    #
    # - This action is currently limited to supporting message redrive from
    #   [dead-letter queues
    #   (DLQs)](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html)
    #   only. In this context, the source queue is the dead-letter queue
    #   (DLQ), while the destination queue can be the original source queue
    #   (from which the messages were driven to the dead-letter-queue), or a
    #   custom destination queue.
    # - Only one active message movement task is supported per queue at any
    #   given time.
    json_operation list_message_move_tasks, "ListMessageMoveTasks", ::AWS::SQS::ListMessageMoveTasksRequest, ::AWS::SQS::ListMessageMoveTasksResponse,
      errors: [InvalidAddress, InvalidSecurity, RequestThrottled, ResourceNotFoundException, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Returns a list of your queues in the current region. The response
    # includes a maximum of 1,000 results. If you specify a value for the
    # optional `QueueNamePrefix` parameter, only queues with a name that
    # begins with the specified value are returned.
    #
    # The `listQueues` methods supports pagination. Set parameter
    # `MaxResults` in the request to specify the maximum number of results
    # to be returned in the response. If you do not set `MaxResults`, the
    # response includes a maximum of 1,000 results. If you set `MaxResults`
    # and there are additional results to display, the response includes a
    # value for `NextToken`. Use `NextToken` as a parameter in your next
    # request to `listQueues` to receive the next page of results.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    json_operation list_queues, "ListQueues", ::AWS::SQS::ListQueuesRequest, ::AWS::SQS::ListQueuesResponse,
      errors: [InvalidAddress, InvalidSecurity, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # List all cost allocation tags added to the specified Amazon SQS queue.
    # For an overview, see [Tagging Your Amazon SQS
    # Queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-queue-tags.html)
    # in the *Amazon SQS Developer Guide*.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    json_operation list_queue_tags, "ListQueueTags", ::AWS::SQS::ListQueueTagsRequest, ::AWS::SQS::ListQueueTagsResponse,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Deletes available messages in a queue (including in-flight messages)
    # specified by the `QueueURL` parameter.
    #
    # **Important:**
    #
    # When you use the `PurgeQueue` action, you can't retrieve any messages
    # deleted from a queue.
    #
    # The message deletion process takes up to 60 seconds. We recommend
    # waiting for 60 seconds regardless of your queue's size.
    #
    # Messages sent to the queue *before* you call `PurgeQueue` might be
    # received but are deleted within the next minute.
    #
    # Messages sent to the queue *after* you call `PurgeQueue` might be
    # deleted while the queue is being purged.
    json_operation purge_queue, "PurgeQueue", ::AWS::SQS::PurgeQueueRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, {PurgeQueueInProgress, "AWS.SimpleQueueService.PurgeQueueInProgress", "PurgeQueueInProgress"}, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Retrieves one or more messages (up to 10), from the specified queue.
    # Using the `WaitTimeSeconds` parameter enables long-poll support. For
    # more information, see [Amazon SQS Long
    # Polling](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-long-polling.html)
    # in the *Amazon SQS Developer Guide*.
    #
    # Short poll is the default behavior where a weighted random set of
    # machines is sampled on a `ReceiveMessage` call. Therefore, only the
    # messages on the sampled machines are returned. If the number of
    # messages in the queue is small (fewer than 1,000), you most likely get
    # fewer messages than you requested per `ReceiveMessage` call. If the
    # number of messages in the queue is extremely small, you might not
    # receive any messages in a particular `ReceiveMessage` response. If
    # this happens, repeat the request.
    #
    # For each message returned, the response includes the following:
    #
    # - The message body.
    # - An MD5 digest of the message body. For information about MD5, see
    #   [RFC1321](https://www.ietf.org/rfc/rfc1321.txt).
    # - The `MessageId` you received when you sent the message to the queue.
    # - The receipt handle.
    # - The message attributes.
    # - An MD5 digest of the message attributes.
    #
    # The receipt handle is the identifier you must provide when deleting
    # the message. For more information, see [Queue and Message
    # Identifiers](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-queue-message-identifiers.html)
    # in the *Amazon SQS Developer Guide*.
    #
    # You can provide the `VisibilityTimeout` parameter in your request. The
    # parameter is applied to the messages that Amazon SQS returns in the
    # response. If you don't include the parameter, the overall visibility
    # timeout for the queue is used for the returned messages. The default
    # visibility timeout for a queue is 30 seconds.
    #
    # **Note:**
    #
    # In the future, new attributes might be added. If you write code that
    # calls this action, we recommend that you structure your code so that
    # it can handle new attributes gracefully.
    json_operation receive_message, "ReceiveMessage", ::AWS::SQS::ReceiveMessageRequest, ::AWS::SQS::ReceiveMessageResponse,
      errors: [InvalidAddress, InvalidSecurity, {KmsAccessDenied, "KMS.AccessDeniedException", "KmsAccessDenied"}, {KmsDisabled, "KMS.DisabledException", "KmsDisabled"}, {KmsInvalidKeyUsage, "KMS.InvalidKeyUsageException", "KmsInvalidKeyUsage"}, {KmsInvalidState, "KMS.InvalidStateException", "KmsInvalidState"}, {KmsNotFound, "KMS.NotFoundException", "KmsNotFound"}, {KmsOptInRequired, "KMS.OptInRequired", "KmsOptInRequired"}, {KmsThrottled, "KMS.ThrottlingException", "KmsThrottled"}, OverLimit, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Revokes any permissions in the queue policy that matches the specified
    # `Label` parameter.
    #
    # **Note:**
    #
    # - Only the owner of a queue can remove permissions from it.
    # - Cross-account permissions don't apply to this action. For more
    #   information, see [Grant cross-account permissions to a role and a
    #   username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    #   in the *Amazon SQS Developer Guide*.
    # - To remove the ability to change queue permissions, you must deny
    #   permission to the `AddPermission`, `RemovePermission`, and
    #   `SetQueueAttributes` actions in your IAM policy.
    json_operation remove_permission, "RemovePermission", ::AWS::SQS::RemovePermissionRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Delivers a message to the specified queue.
    #
    # **Important:**
    #
    # A message can include only XML, JSON, and unformatted text. The
    # following Unicode characters are allowed. For more information, see
    # the [W3C specification for
    # characters](http://www.w3.org/TR/REC-xml/#charsets).
    #
    # `#x9` | `#xA` | `#xD` | `#x20` to `#xD7FF` | `#xE000` to `#xFFFD` |
    # `#x10000` to `#x10FFFF`
    #
    # If a message contains characters outside the allowed set, Amazon SQS
    # rejects the message and returns an InvalidMessageContents error.
    # Ensure that your message body includes only valid characters to avoid
    # this exception.
    json_operation send_message, "SendMessage", ::AWS::SQS::SendMessageRequest, ::AWS::SQS::SendMessageResponse,
      errors: [InvalidAddress, InvalidMessageContents, InvalidSecurity, {KmsAccessDenied, "KMS.AccessDeniedException", "KmsAccessDenied"}, {KmsDisabled, "KMS.DisabledException", "KmsDisabled"}, {KmsInvalidKeyUsage, "KMS.InvalidKeyUsageException", "KmsInvalidKeyUsage"}, {KmsInvalidState, "KMS.InvalidStateException", "KmsInvalidState"}, {KmsNotFound, "KMS.NotFoundException", "KmsNotFound"}, {KmsOptInRequired, "KMS.OptInRequired", "KmsOptInRequired"}, {KmsThrottled, "KMS.ThrottlingException", "KmsThrottled"}, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # You can use `SendMessageBatch` to send up to 10 messages to the
    # specified queue by assigning either identical or different values to
    # each message (or by not assigning values at all). This is a batch
    # version of `SendMessage.` For a FIFO queue, multiple messages within a
    # single batch are enqueued in the order they are sent.
    #
    # The result of sending each message is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of `200`.
    #
    # The maximum allowed individual message size and the maximum total
    # payload size (the sum of the individual lengths of all of the batched
    # messages) are both 1 MiB 1,048,576 bytes.
    #
    # **Important:**
    #
    # A message can include only XML, JSON, and unformatted text. The
    # following Unicode characters are allowed. For more information, see
    # the [W3C specification for
    # characters](http://www.w3.org/TR/REC-xml/#charsets).
    #
    # `#x9` | `#xA` | `#xD` | `#x20` to `#xD7FF` | `#xE000` to `#xFFFD` |
    # `#x10000` to `#x10FFFF`
    #
    # If a message contains characters outside the allowed set, Amazon SQS
    # rejects the message and returns an InvalidMessageContents error.
    # Ensure that your message body includes only valid characters to avoid
    # this exception.
    #
    # If you don't specify the `DelaySeconds` parameter for an entry, Amazon
    # SQS uses the default value for the queue.
    json_operation send_message_batch, "SendMessageBatch", ::AWS::SQS::SendMessageBatchRequest, ::AWS::SQS::SendMessageBatchResponse,
      errors: [{BatchEntryIdsNotDistinct, "AWS.SimpleQueueService.BatchEntryIdsNotDistinct", "BatchEntryIdsNotDistinct"}, {BatchRequestTooLong, "AWS.SimpleQueueService.BatchRequestTooLong", "BatchRequestTooLong"}, {EmptyBatchRequest, "AWS.SimpleQueueService.EmptyBatchRequest", "EmptyBatchRequest"}, InvalidAddress, {InvalidBatchEntryId, "AWS.SimpleQueueService.InvalidBatchEntryId", "InvalidBatchEntryId"}, InvalidSecurity, {KmsAccessDenied, "KMS.AccessDeniedException", "KmsAccessDenied"}, {KmsDisabled, "KMS.DisabledException", "KmsDisabled"}, {KmsInvalidKeyUsage, "KMS.InvalidKeyUsageException", "KmsInvalidKeyUsage"}, {KmsInvalidState, "KMS.InvalidStateException", "KmsInvalidState"}, {KmsNotFound, "KMS.NotFoundException", "KmsNotFound"}, {KmsOptInRequired, "KMS.OptInRequired", "KmsOptInRequired"}, {KmsThrottled, "KMS.ThrottlingException", "KmsThrottled"}, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {TooManyEntriesInBatchRequest, "AWS.SimpleQueueService.TooManyEntriesInBatchRequest", "TooManyEntriesInBatchRequest"}, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Sets the value of one or more queue attributes, like a policy. When
    # you change a queue's attributes, the change can take up to 60 seconds
    # for most of the attributes to propagate throughout the Amazon SQS
    # system. Changes made to the `MessageRetentionPeriod` attribute can
    # take up to 15 minutes and will impact existing messages in the queue
    # potentially causing them to be expired and deleted if the
    # `MessageRetentionPeriod` is reduced below the age of existing
    # messages.
    #
    # **Note:**
    #
    # - In the future, new attributes might be added. If you write code that
    #   calls this action, we recommend that you structure your code so that
    #   it can handle new attributes gracefully.
    # - Cross-account permissions don't apply to this action. For more
    #   information, see [Grant cross-account permissions to a role and a
    #   username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    #   in the *Amazon SQS Developer Guide*.
    # - To remove the ability to change queue permissions, you must deny
    #   permission to the `AddPermission`, `RemovePermission`, and
    #   `SetQueueAttributes` actions in your IAM policy.
    json_operation set_queue_attributes, "SetQueueAttributes", ::AWS::SQS::SetQueueAttributesRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidAttributeName, InvalidAttributeValue, InvalidSecurity, OverLimit, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Starts an asynchronous task to move messages from a specified source
    # queue to a specified destination queue.
    #
    # **Note:**
    #
    # - This action is currently limited to supporting message redrive from
    #   queues that are configured as [dead-letter queues
    #   (DLQs)](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html)
    #   of other Amazon SQS queues only. Non-SQS queue sources of
    #   dead-letter queues, such as Lambda or Amazon SNS topics, are
    #   currently not supported.
    # - In dead-letter queues redrive context, the `StartMessageMoveTask`
    #   the source queue is the DLQ, while the destination queue can be the
    #   original source queue (from which the messages were driven to the
    #   dead-letter-queue), or a custom destination queue.
    # - Only one active message movement task is supported per queue at any
    #   given time.
    json_operation start_message_move_task, "StartMessageMoveTask", ::AWS::SQS::StartMessageMoveTaskRequest, ::AWS::SQS::StartMessageMoveTaskResponse,
      errors: [InvalidAddress, InvalidSecurity, RequestThrottled, ResourceNotFoundException, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Add cost allocation tags to the specified Amazon SQS queue. For an
    # overview, see [Tagging Your Amazon SQS
    # Queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-queue-tags.html)
    # in the *Amazon SQS Developer Guide*.
    #
    # When you use queue tags, keep the following guidelines in mind:
    #
    # - Adding more than 50 tags to a queue isn't recommended.
    # - Tags don't have any semantic meaning. Amazon SQS interprets tags as
    #   character strings.
    # - Tags are case-sensitive.
    # - A new tag with a key identical to that of an existing tag overwrites
    #   the existing tag.
    #
    # For a full list of tag restrictions, see [Quotas related to
    # queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-limits.html#limits-queues)
    # in the *Amazon SQS Developer Guide*.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    json_operation tag_queue, "TagQueue", ::AWS::SQS::TagQueueRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    # Remove cost allocation tags from the specified Amazon SQS queue. For
    # an overview, see [Tagging Your Amazon SQS
    # Queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-queue-tags.html)
    # in the *Amazon SQS Developer Guide*.
    #
    # **Note:**
    #
    # Cross-account permissions don't apply to this action. For more
    # information, see [Grant cross-account permissions to a role and a
    # username](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name)
    # in the *Amazon SQS Developer Guide*.
    json_operation untag_queue, "UntagQueue", ::AWS::SQS::UntagQueueRequest, nil, return_type: Nil,
      errors: [InvalidAddress, InvalidSecurity, {QueueDoesNotExist, "AWS.SimpleQueueService.NonExistentQueue", "QueueDoesNotExist"}, RequestThrottled, {UnsupportedOperation, "AWS.SimpleQueueService.UnsupportedOperation", "UnsupportedOperation"}]

    def list_dead_letter_source_queues_pages(input : ListDeadLetterSourceQueuesRequest) : ::Iterator(ListDeadLetterSourceQueuesResponse)
      Paginators::ListDeadLetterSourceQueues.new(self, input)
    end

    define_kwargs_overload(:list_dead_letter_source_queues_pages, ListDeadLetterSourceQueuesRequest, ::Iterator(ListDeadLetterSourceQueuesResponse))

    def list_dead_letter_source_queues_each_item(input : ListDeadLetterSourceQueuesRequest) : ::Iterator(::String)
      list_dead_letter_source_queues_pages(input).flat_map do |page|
        page.queue_urls || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dead_letter_source_queues_each_item, ListDeadLetterSourceQueuesRequest, ::Iterator(::String))

    def list_queues_pages(input : ListQueuesRequest) : ::Iterator(ListQueuesResponse)
      Paginators::ListQueues.new(self, input)
    end

    define_kwargs_overload(:list_queues_pages, ListQueuesRequest, ::Iterator(ListQueuesResponse))

    def list_queues_each_item(input : ListQueuesRequest) : ::Iterator(::String)
      list_queues_pages(input).flat_map do |page|
        page.queue_urls || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queues_each_item, ListQueuesRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :add_permission, input: AddPermissionRequest, output: Nil, kind: :request},
      {name: :cancel_message_move_task, input: CancelMessageMoveTaskRequest, output: CancelMessageMoveTaskResponse, kind: :request},
      {name: :change_message_visibility, input: ChangeMessageVisibilityRequest, output: Nil, kind: :request},
      {name: :change_message_visibility_batch, input: ChangeMessageVisibilityBatchRequest, output: ChangeMessageVisibilityBatchResponse, kind: :request},
      {name: :create_queue, input: CreateQueueRequest, output: CreateQueueResponse, kind: :request},
      {name: :delete_message, input: DeleteMessageRequest, output: Nil, kind: :request},
      {name: :delete_message_batch, input: DeleteMessageBatchRequest, output: DeleteMessageBatchResponse, kind: :request},
      {name: :delete_queue, input: DeleteQueueRequest, output: Nil, kind: :request},
      {name: :get_queue_attributes, input: GetQueueAttributesRequest, output: GetQueueAttributesResponse, kind: :request},
      {name: :get_queue_url, input: GetQueueUrlRequest, output: GetQueueUrlResponse, kind: :request},
      {name: :list_dead_letter_source_queues, input: ListDeadLetterSourceQueuesRequest, output: ListDeadLetterSourceQueuesResponse, kind: :request},
      {name: :list_message_move_tasks, input: ListMessageMoveTasksRequest, output: ListMessageMoveTasksResponse, kind: :request},
      {name: :list_queues, input: ListQueuesRequest, output: ListQueuesResponse, kind: :request},
      {name: :list_queue_tags, input: ListQueueTagsRequest, output: ListQueueTagsResponse, kind: :request},
      {name: :purge_queue, input: PurgeQueueRequest, output: Nil, kind: :request},
      {name: :receive_message, input: ReceiveMessageRequest, output: ReceiveMessageResponse, kind: :request},
      {name: :remove_permission, input: RemovePermissionRequest, output: Nil, kind: :request},
      {name: :send_message, input: SendMessageRequest, output: SendMessageResponse, kind: :request},
      {name: :send_message_batch, input: SendMessageBatchRequest, output: SendMessageBatchResponse, kind: :request},
      {name: :set_queue_attributes, input: SetQueueAttributesRequest, output: Nil, kind: :request},
      {name: :start_message_move_task, input: StartMessageMoveTaskRequest, output: StartMessageMoveTaskResponse, kind: :request},
      {name: :tag_queue, input: TagQueueRequest, output: Nil, kind: :request},
      {name: :untag_queue, input: UntagQueueRequest, output: Nil, kind: :request},
    }
  end
end
