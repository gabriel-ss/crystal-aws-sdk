require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WAFRegional
  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The `ActivatedRule` object in an UpdateWebACL request specifies a `Rule`
  # that you want to insert or delete, 			the priority of the `Rule` in the
  # `WebACL`, and the action that you want AWS WAF to take when a web
  # request matches the `Rule` 			(`ALLOW`, `BLOCK`, or `COUNT`).
  #
  # To specify whether to insert or delete a `Rule`, use the `Action`
  # parameter in the WebACLUpdate data type.
  class ActivatedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the order in which the `Rules` in a `WebACL` are evaluated.
    # Rules with a lower value for 			`Priority` are evaluated before
    # `Rules` with a higher value. The value must be a unique integer. If
    # you add multiple 			`Rules` to a `WebACL`, the values don't need to be
    # consecutive.
    member priority : ::Int32, "Priority", required: true

    # **Required.**
    # The `RuleId` for a `Rule`. You use `RuleId` to get more information
    # about a `Rule` (see GetRule), 			update a `Rule` (see UpdateRule),
    # insert a `Rule` into a `WebACL` or delete a 			one from a `WebACL`
    # (see UpdateWebACL), or delete a `Rule` from AWS WAF (see DeleteRule).
    #
    # `RuleId` is returned by CreateRule and by ListRules.
    member rule_id : ::String, "RuleId", required: true

    # Specifies the action that CloudFront or AWS WAF takes when a web
    # request matches the conditions in the `Rule`. 			Valid values for
    # `Action` include the following:
    #
    # - `ALLOW`: CloudFront responds with the requested object.
    # - `BLOCK`: CloudFront responds with an HTTP 403 (Forbidden) status
    #   code.
    # - `COUNT`: AWS WAF increments a counter of requests that match the
    #   conditions in the rule and then continues to inspect the web request
    #   based on the remaining rules in the web ACL.
    #
    # `ActivatedRule|OverrideAction` applies only when updating or adding a
    # `RuleGroup` to a `WebACL`. In this case, you do not use
    # `ActivatedRule|Action`. For all other update requests,
    # `ActivatedRule|Action` is used instead of
    # `ActivatedRule|OverrideAction`.
    member action : AWS::WAFRegional::WafAction, "Action"

    # Use the `OverrideAction` to test your `RuleGroup`.
    #
    # Any rule in a `RuleGroup` can potentially block a request. If you set
    # the `OverrideAction` to `None`, the `RuleGroup` will block a request
    # if any individual rule in the `RuleGroup` matches the request and is
    # configured to block that request. However if you first want to test
    # the `RuleGroup`, set the `OverrideAction` to `Count`. The `RuleGroup`
    # will then override any block action specified by individual rules
    # contained within the group. Instead of blocking matching requests,
    # those requests will be counted. You can view a record of counted
    # requests using GetSampledRequests.
    #
    # `ActivatedRule|OverrideAction` applies only when updating or adding a
    # `RuleGroup` to a `WebACL`. In this case you do not use
    # `ActivatedRule|Action`. For all other update requests,
    # `ActivatedRule|Action` is used instead of
    # `ActivatedRule|OverrideAction`.
    member override_action : AWS::WAFRegional::WafOverrideAction, "OverrideAction"

    # The rule type, either `REGULAR`, as defined by Rule, `RATE_BASED`, as
    # defined by RateBasedRule, or `GROUP`, as defined by RuleGroup. The
    # default is REGULAR. Although this field is optional, be aware that if
    # you try to add a RATE_BASED rule to a web ACL without setting the
    # type, the UpdateWebACL request will fail because the request tries to
    # add a REGULAR rule with the specified ID, which does not exist.
    member type_ : (AWS::WAFRegional::WafRuleType | ::String), "Type", converter: AWS::WAFRegional::Converters::WafRuleType

    # An array of rules to exclude from a rule group. This is applicable
    # only when the `ActivatedRule` refers to a `RuleGroup`.
    #
    # Sometimes it is necessary to troubleshoot rule groups that are
    # blocking traffic unexpectedly (false positives). One troubleshooting
    # technique is to identify the specific rule within the rule group that
    # is blocking the legitimate traffic and then disable (exclude) that
    # particular rule. You can exclude rules from both your own rule groups
    # and AWS Marketplace rule groups that have been associated with a web
    # ACL.
    #
    # Specifying `ExcludedRules` does not remove those rules from the rule
    # group. Rather, it changes the action for the rules to `COUNT`.
    # Therefore, requests that match an `ExcludedRule` are counted but not
    # blocked. The `RuleGroup` owner will receive COUNT metrics for each
    # `ExcludedRule`.
    #
    # If you want to exclude rules from a rule group that is already
    # associated with a web ACL, perform the following steps:
    #
    # - Use the AWS WAF logs to identify the IDs of the rules that you want
    #   to exclude. For more information about the logs, see [Logging Web
    #   ACL Traffic
    #   Information](https://docs.aws.amazon.com/waf/latest/developerguide/logging.html).
    # - Submit an UpdateWebACL request that has two actions: - The first
    #   action deletes the existing rule group from the web ACL. That is, in
    #   the UpdateWebACL request, the first `Updates:Action` should be
    #   `DELETE` and `Updates:ActivatedRule:RuleId` should be the rule group
    #   that contains the rules that you want to exclude. - The second
    #   action inserts the same rule group back in, but specifying the rules
    #   to exclude. That is, the second `Updates:Action` should be `INSERT`,
    #   `Updates:ActivatedRule:RuleId` should be the rule group that you
    #   just removed, and `ExcludedRules` should contain the rules that you
    #   want to exclude.
    member excluded_rules : ::Array(AWS::WAFRegional::ExcludedRule), "ExcludedRules"

    define_shape_methods
  end

  class AssociateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier (ID) for the web ACL.
    member web_acl_id : ::String, "WebACLId", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) of the resource to be protected, either
    # an application load balancer or Amazon API Gateway stage.
    #
    # The ARN should be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Amazon API Gateway stage:
    #   `arn:aws:apigateway:region::/restapis/api-id/stages/stage-name`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class AssociateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # In a GetByteMatchSet request, `ByteMatchSet` is a complex type that
  # contains the `ByteMatchSetId` and 			`Name` of a `ByteMatchSet`, and the
  # values that you specified when you updated the `ByteMatchSet`.
  #
  # A complex type that contains `ByteMatchTuple` objects, which specify the
  # parts of web requests that you 			want AWS WAF to inspect and the values
  # that you want AWS WAF to search for. If a `ByteMatchSet` contains more
  # than one 			`ByteMatchTuple` object, a request needs to match the
  # settings in only one `ByteMatchTuple` 			to be considered a match.
  class ByteMatchSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `ByteMatchSetId` for a `ByteMatchSet`. You use `ByteMatchSetId` to
    # get information about a 			`ByteMatchSet` (see GetByteMatchSet),
    # update a `ByteMatchSet` (see UpdateByteMatchSet), 			insert a
    # `ByteMatchSet` into a `Rule` or delete one from a `Rule` (see
    # UpdateRule), and 			delete a `ByteMatchSet` from AWS WAF (see
    # DeleteByteMatchSet).
    #
    # `ByteMatchSetId` is returned by CreateByteMatchSet and by
    # ListByteMatchSets.
    member byte_match_set_id : ::String, "ByteMatchSetId", required: true

    # **Required.**
    # Specifies the bytes (typically a string that corresponds with ASCII
    # characters) that you want AWS WAF to search for in web requests, the
    # location in requests that you want AWS WAF to search, and other
    # settings.
    member byte_match_tuples : ::Array(AWS::WAFRegional::ByteMatchTuple), "ByteMatchTuples", required: true

    # A friendly name or description of the ByteMatchSet. You can't change
    # `Name` after you create a `ByteMatchSet`.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Returned by ListByteMatchSets. Each `ByteMatchSetSummary` object
  # includes the `Name` and 			`ByteMatchSetId` for one ByteMatchSet.
  class ByteMatchSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `ByteMatchSetId` for a `ByteMatchSet`. You use `ByteMatchSetId` to
    # get information about a `ByteMatchSet`, 			update a `ByteMatchSet`,
    # remove a `ByteMatchSet` from a `Rule`, and delete a `ByteMatchSet`
    # from AWS WAF.
    #
    # `ByteMatchSetId` is returned by CreateByteMatchSet and by
    # ListByteMatchSets.
    member byte_match_set_id : ::String, "ByteMatchSetId", required: true

    # **Required.**
    # A friendly name or description of the ByteMatchSet. You can't change
    # `Name` after you create a `ByteMatchSet`.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # In an UpdateByteMatchSet request, `ByteMatchSetUpdate` specifies whether
  # to insert or delete a 			ByteMatchTuple and includes the settings for
  # the `ByteMatchTuple`.
  class ByteMatchSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to insert or delete a ByteMatchTuple.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # Information about the part of a web request that you want AWS WAF to
    # inspect and the value that you want AWS WAF to search for. 			If you
    # specify `DELETE` for the value of `Action`, the `ByteMatchTuple`
    # values must 			exactly match the values in the `ByteMatchTuple` that
    # you want to delete from the `ByteMatchSet`.
    member byte_match_tuple : AWS::WAFRegional::ByteMatchTuple, "ByteMatchTuple", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The bytes (typically a string that corresponds with ASCII characters)
  # that you want AWS WAF to search for in web requests, the location in
  # requests that you want AWS WAF to search, and other settings.
  class ByteMatchTuple
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The part of a web request that you want AWS WAF to search, such as a
    # specified header or a query string. For more information, see
    # 			FieldToMatch.
    member field_to_match : AWS::WAFRegional::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # The value that you want AWS WAF to search for. AWS WAF searches for
    # the specified string in the part of web requests that you 			specified
    # in `FieldToMatch`. The maximum length of the value is 50 bytes.
    #
    # Valid values depend on the values that you specified for
    # `FieldToMatch`:
    #
    # - `HEADER`: The value that you want AWS WAF to search for in the
    #   request header that you specified in FieldToMatch, for example, the
    #   value of the `User-Agent` or `Referer` header.
    # - `METHOD`: The HTTP method, which indicates the type of operation
    #   specified in the request. CloudFront supports the following methods:
    #   `DELETE`, `GET`, `HEAD`, `OPTIONS`, `PATCH`, `POST`, and `PUT`.
    # - `QUERY_STRING`: The value that you want AWS WAF to search for in the
    #   query string, which is the part of a URL that appears after a `?`
    #   character.
    # - `URI`: The value that you want AWS WAF to search for in the part of
    #   a URL that identifies a resource, for example,
    #   `/images/daily-ad.jpg`.
    # - `BODY`: The part of a request that contains any additional data that
    #   you want to send to your web server as the HTTP request body, such
    #   as data from a form. The request body immediately follows the
    #   request headers. Note that only the first `8192` bytes of the
    #   request body are forwarded to AWS WAF for inspection. To allow or
    #   block requests based on the length of the body, you can create a
    #   size constraint set. For more information, see
    #   CreateSizeConstraintSet.
    # - `SINGLE_QUERY_ARG`: The parameter in the query string that you will
    #   inspect, such as *UserName* or *SalesRegion*. The maximum length for
    #   `SINGLE_QUERY_ARG` is 30 characters.
    # - `ALL_QUERY_ARGS`: Similar to `SINGLE_QUERY_ARG`, but instead of
    #   inspecting a single parameter, AWS WAF inspects all parameters
    #   within the query string for the value or regex pattern that you
    #   specify in `TargetString`.
    #
    # If `TargetString` includes alphabetic characters A-Z and a-z, note
    # that the value is case sensitive.
    #
    # **If you're using the AWS WAF API**
    #
    # Specify a base64-encoded version of the value. The maximum length of
    # the value before you base64-encode it is 50 bytes.
    #
    # For example, suppose the value of `Type` is `HEADER` and the value of
    # `Data` is `User-Agent`. If you want to search the `User-Agent` header
    # for the value `BadBot`, you base64-encode `BadBot` using MIME
    # base64-encoding and include the resulting value, `QmFkQm90`, in the
    # value of `TargetString`.
    #
    # **If you're using the AWS CLI or one of the AWS SDKs**
    #
    # The value that you want AWS WAF to search for. The SDK automatically
    # base64 encodes the value.
    member target_string : ::Bytes, "TargetString", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass AWS WAF. 			If
    # you specify a transformation, AWS WAF performs the transformation on
    # `FieldToMatch` before inspecting it for a match.
    #
    # You can only specify a single type of TextTransformation.
    #
    # **CMD_LINE**
    #
    # When you're concerned that attackers are injecting an operating system
    # command line command and using unusual formatting to disguise some or
    # all of the command, use this option to perform the following
    # transformations:
    #
    # - Delete the following characters: \ " ' ^
    # - Delete spaces before the following characters: / (
    # - Replace the following characters with a space: , ;
    # - Replace multiple spaces with one space
    # - Convert uppercase letters (A-Z) to lowercase (a-z)
    #
    # **COMPRESS_WHITE_SPACE**
    #
    # Use this option to replace the following characters with a space
    # character (decimal 32):
    #
    # - \f, formfeed, decimal 12
    # - \t, tab, decimal 9
    # - \n, newline, decimal 10
    # - \r, carriage return, decimal 13
    # - \v, vertical tab, decimal 11
    # - non-breaking space, decimal 160
    #
    # `COMPRESS_WHITE_SPACE` also replaces multiple spaces with one space.
    #
    # **HTML_ENTITY_DECODE**
    #
    # Use this option to replace HTML-encoded characters with unencoded
    # characters. `HTML_ENTITY_DECODE` performs 			the following operations:
    #
    # - Replaces `(ampersand)quot;` with `"`
    # - Replaces `(ampersand)nbsp;` with a non-breaking space, decimal 160
    # - Replaces `(ampersand)lt;` with a "less than" symbol
    # - Replaces `(ampersand)gt;` with `>`
    # - Replaces characters that are represented in hexadecimal format,
    #   `(ampersand)#xhhhh;`, with the corresponding characters
    # - Replaces characters that are represented in decimal format,
    #   `(ampersand)#nnnn;`, with the corresponding characters
    #
    # **LOWERCASE**
    #
    # Use this option to convert uppercase letters (A-Z) to lowercase (a-z).
    #
    # **URL_DECODE**
    #
    # Use this option to decode a URL-encoded value.
    #
    # **NONE**
    #
    # Specify `NONE` if you don't want to perform any text transformations.
    member text_transformation : (AWS::WAFRegional::TextTransformation | ::String), "TextTransformation", converter: AWS::WAFRegional::Converters::TextTransformation, required: true

    # **Required.**
    # Within the portion of a web request that you want to search (for
    # example, in the query string, if any), specify where you want AWS WAF
    # to search. Valid values include the following:
    #
    # **CONTAINS**
    #
    # The specified part of the web request must include the value of
    # `TargetString`, but the location doesn't matter.
    #
    # **CONTAINS_WORD**
    #
    # The specified part of the web request must include the value of
    # `TargetString`, and 			`TargetString` must contain only alphanumeric
    # characters or underscore (A-Z, a-z, 0-9, or _). In addition,
    # 			`TargetString` must be a word, which means one of the following:
    #
    # - `TargetString` exactly matches the value of the specified part of
    #   the web request, such as the value of a header.
    # - `TargetString` is at the beginning of the specified part of the web
    #   request and is followed by a character other than an alphanumeric
    #   character or underscore (_), for example, `BadBot;`.
    # - `TargetString` is at the end of the specified part of the web
    #   request and is preceded by a character other than an alphanumeric
    #   character or underscore (_), for example, `;BadBot`.
    # - `TargetString` is in the middle of the specified part of the web
    #   request and is preceded and followed by characters other than
    #   alphanumeric characters or underscore (_), for example, `-BadBot;`.
    #
    # **EXACTLY**
    #
    # The value of the specified part of the web request must exactly match
    # the value of `TargetString`.
    #
    # **STARTS_WITH**
    #
    # The value of `TargetString` must appear at the beginning of the
    # specified part of the web request.
    #
    # **ENDS_WITH**
    #
    # The value of `TargetString` must appear at the end of the specified
    # part of the web request.
    member positional_constraint : (AWS::WAFRegional::PositionalConstraint | ::String), "PositionalConstraint", converter: AWS::WAFRegional::Converters::PositionalConstraint, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::ChangeAction, ChangeAction,
    {Insert, "INSERT", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::ChangeTokenStatus, ChangeTokenStatus,
    {Provisioned, "PROVISIONED", ""},
    {Pending, "PENDING", ""},
    {Insync, "INSYNC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::ComparisonOperator, ComparisonOperator,
    {Eq, "EQ", ""},
    {Ne, "NE", ""},
    {Le, "LE", ""},
    {Lt, "LT", ""},
    {Ge, "GE", ""},
    {Gt, "GT", ""},
  )

  class CreateByteMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the ByteMatchSet. You can't change
    # `Name` after you create a 			`ByteMatchSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class CreateByteMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A ByteMatchSet that contains no `ByteMatchTuple` objects.
    member byte_match_set : AWS::WAFRegional::ByteMatchSet, "ByteMatchSet"

    # The `ChangeToken` that you used to submit the `CreateByteMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateGeoMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the GeoMatchSet. You can't change
    # `Name` after you create the `GeoMatchSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class CreateGeoMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The GeoMatchSet returned in the `CreateGeoMatchSet` response. The
    # `GeoMatchSet` contains no `GeoMatchConstraints`.
    member geo_match_set : AWS::WAFRegional::GeoMatchSet, "GeoMatchSet"

    # The `ChangeToken` that you used to submit the `CreateGeoMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the IPSet. You can't change `Name`
    # after you create the `IPSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class CreateIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IPSet returned in the `CreateIPSet` response.
    member ip_set : AWS::WAFRegional::IPSet, "IPSet"

    # The `ChangeToken` that you used to submit the `CreateIPSet` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateRateBasedRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the RateBasedRule. You can't change
    # the name of a `RateBasedRule` after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # A friendly name or description for the metrics for this
    # `RateBasedRule`. The name can contain only alphanumeric characters
    # (A-Z, a-z, 0-9), with maximum length 128 and minimum length one. It
    # can't contain whitespace or metric names reserved for AWS WAF,
    # including "All" and "Default_Action." You can't change the name of the
    # metric after you create the `RateBasedRule`.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The field that AWS WAF uses to determine if requests are likely
    # arriving from a single source and thus subject to rate monitoring. The
    # only valid value for `RateKey` is `IP`. `IP` indicates that requests
    # that arrive from the same IP address are subject to the `RateLimit`
    # that is specified in the `RateBasedRule`.
    member rate_key : (AWS::WAFRegional::RateKey | ::String), "RateKey", converter: AWS::WAFRegional::Converters::RateKey, required: true

    # **Required.**
    # The maximum number of requests, which have an identical value in the
    # field that is specified by `RateKey`, allowed in a five-minute period.
    # If the number of requests exceeds the `RateLimit` and the other
    # predicates specified in the rule are also met, AWS WAF triggers the
    # action that is specified for this rule.
    member rate_limit : ::Int64, "RateLimit", required: true

    # **Required.**
    # The `ChangeToken` that you used to submit the `CreateRateBasedRule`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken", required: true

    member tags : ::Array(AWS::WAFRegional::Tag), "Tags"

    define_shape_methods
  end

  class CreateRateBasedRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The RateBasedRule that is returned in the `CreateRateBasedRule`
    # response.
    member rule : AWS::WAFRegional::RateBasedRule, "Rule"

    # The `ChangeToken` that you used to submit the `CreateRateBasedRule`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateRegexMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the RegexMatchSet. You can't change
    # `Name` after you create a 			`RegexMatchSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class CreateRegexMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A RegexMatchSet that contains no `RegexMatchTuple` objects.
    member regex_match_set : AWS::WAFRegional::RegexMatchSet, "RegexMatchSet"

    # The `ChangeToken` that you used to submit the `CreateRegexMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the RegexPatternSet. You can't
    # change `Name` after you create a 			`RegexPatternSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class CreateRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A RegexPatternSet that contains no objects.
    member regex_pattern_set : AWS::WAFRegional::RegexPatternSet, "RegexPatternSet"

    # The `ChangeToken` that you used to submit the `CreateRegexPatternSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the RuleGroup. You can't change
    # `Name` after you create a `RuleGroup`.
    member name : ::String, "Name", required: true

    # **Required.**
    # A friendly name or description for the metrics for this `RuleGroup`.
    # The name can contain only alphanumeric characters (A-Z, a-z, 0-9),
    # with maximum length 128 and minimum length one. It can't contain
    # whitespace or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change the name of the metric after you
    # create the `RuleGroup`.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    member tags : ::Array(AWS::WAFRegional::Tag), "Tags"

    define_shape_methods
  end

  class CreateRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An empty RuleGroup.
    member rule_group : AWS::WAFRegional::RuleGroup, "RuleGroup"

    # The `ChangeToken` that you used to submit the `CreateRuleGroup`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the Rule. You can't change the name
    # of a `Rule` after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # A friendly name or description for the metrics for this `Rule`. The
    # name can contain only alphanumeric characters (A-Z, a-z, 0-9), with
    # maximum length 128 and minimum length one. It can't contain
    # whitespace or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change the name of the metric after you
    # create the `Rule`.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    member tags : ::Array(AWS::WAFRegional::Tag), "Tags"

    define_shape_methods
  end

  class CreateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Rule returned in the `CreateRule` response.
    member rule : AWS::WAFRegional::Rule, "Rule"

    # The `ChangeToken` that you used to submit the `CreateRule` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateSizeConstraintSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the SizeConstraintSet. You can't
    # change `Name` after you create a 			`SizeConstraintSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class CreateSizeConstraintSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A SizeConstraintSet that contains no `SizeConstraint` objects.
    member size_constraint_set : AWS::WAFRegional::SizeConstraintSet, "SizeConstraintSet"

    # The `ChangeToken` that you used to submit the
    # `CreateSizeConstraintSet` request. You can also use this value 			to
    # query the status of the request. For more information, see
    # GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  # A request to create a SqlInjectionMatchSet.
  class CreateSqlInjectionMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description for the SqlInjectionMatchSet that
    # you're creating. You can't change `Name` 			after you create the
    # `SqlInjectionMatchSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  # The response to a `CreateSqlInjectionMatchSet` request.
  class CreateSqlInjectionMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A SqlInjectionMatchSet.
    member sql_injection_match_set : AWS::WAFRegional::SqlInjectionMatchSet, "SqlInjectionMatchSet"

    # The `ChangeToken` that you used to submit the
    # `CreateSqlInjectionMatchSet` request. You can also use this value
    # 			to query the status of the request. For more information, see
    # GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class CreateWebACLMigrationStackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The UUID of the WAF Classic web ACL that you want to migrate to WAF
    # v2.
    member web_acl_id : ::String, "WebACLId", required: true

    # **Required.**
    # The name of the Amazon S3 bucket to store the CloudFormation template
    # in. The S3 bucket must be configured as follows for the migration:
    #
    # - The bucket name must start with `aws-waf-migration-`. For example,
    #   `aws-waf-migration-my-web-acl`.
    # - The bucket must be in the Region where you are deploying the
    #   template. For example, for a web ACL in us-west-2, you must use an
    #   Amazon S3 bucket in us-west-2 and you must deploy the template stack
    #   to us-west-2.
    # - The bucket policies must permit the migration process to write data.
    #   For listings of the bucket policies, see the Examples section.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # **Required.**
    # Indicates whether to exclude entities that can't be migrated or to
    # stop the migration. Set this to true to ignore unsupported entities in
    # the web ACL during the migration. Otherwise, if AWS WAF encounters
    # unsupported entities, it stops the process and throws an exception.
    member ignore_unsupported_type : ::Bool, "IgnoreUnsupportedType", required: true

    define_shape_methods
  end

  class CreateWebACLMigrationStackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the template created in Amazon S3.
    member s3_object_url : ::String, "S3ObjectUrl", required: true

    define_shape_methods
  end

  class CreateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description of the WebACL. You can't change `Name`
    # after you create the `WebACL`.
    member name : ::String, "Name", required: true

    # **Required.**
    # A friendly name or description for the metrics for this `WebACL`.The
    # name can contain only alphanumeric characters (A-Z, a-z, 0-9), with
    # maximum length 128 and minimum length one. It can't contain
    # whitespace or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change `MetricName` after you create the
    # `WebACL`.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The action that you want AWS WAF to take when a request doesn't match
    # the criteria specified in any of the `Rule` 			objects that are
    # associated with the `WebACL`.
    member default_action : AWS::WAFRegional::WafAction, "DefaultAction", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    member tags : ::Array(AWS::WAFRegional::Tag), "Tags"

    define_shape_methods
  end

  class CreateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The WebACL returned in the `CreateWebACL` response.
    member web_acl : AWS::WAFRegional::WebACL, "WebACL"

    # The `ChangeToken` that you used to submit the `CreateWebACL` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  # A request to create an XssMatchSet.
  class CreateXssMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name or description for the XssMatchSet that you're
    # creating. You can't change `Name` 			after you create the
    # `XssMatchSet`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  # The response to a `CreateXssMatchSet` request.
  class CreateXssMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An XssMatchSet.
    member xss_match_set : AWS::WAFRegional::XssMatchSet, "XssMatchSet"

    # The `ChangeToken` that you used to submit the `CreateXssMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteByteMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `ByteMatchSetId` of the ByteMatchSet that you want to delete.
    # `ByteMatchSetId` is returned by CreateByteMatchSet and by
    # 			ListByteMatchSets.
    member byte_match_set_id : ::String, "ByteMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteByteMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteByteMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteGeoMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `GeoMatchSetID` of the GeoMatchSet that you want to delete.
    # `GeoMatchSetId` is returned by CreateGeoMatchSet and by
    # 			ListGeoMatchSets.
    member geo_match_set_id : ::String, "GeoMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteGeoMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteGeoMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `IPSetId` of the IPSet that you want to delete. `IPSetId` is
    # returned by CreateIPSet and by 			ListIPSets.
    member ip_set_id : ::String, "IPSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteIPSet` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL from which you want to
    # delete the LoggingConfiguration.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePermissionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the RuleGroup from which you want to
    # delete the policy.
    #
    # The user making the request must be the owner of the RuleGroup.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeletePermissionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRateBasedRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the RateBasedRule that you want to delete. `RuleId` is
    # returned by CreateRateBasedRule and by ListRateBasedRules.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteRateBasedRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteRateBasedRule`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteRegexMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexMatchSetId` of the RegexMatchSet that you want to delete.
    # `RegexMatchSetId` is returned by CreateRegexMatchSet and by
    # 			ListRegexMatchSets.
    member regex_match_set_id : ::String, "RegexMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteRegexMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteRegexMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexPatternSetId` of the RegexPatternSet that you want to
    # delete. `RegexPatternSetId` is returned by CreateRegexPatternSet and
    # by 			ListRegexPatternSets.
    member regex_pattern_set_id : ::String, "RegexPatternSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteRegexPatternSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleGroupId` of the RuleGroup that you want to delete.
    # `RuleGroupId` is returned by CreateRuleGroup and by ListRuleGroups.
    member rule_group_id : ::String, "RuleGroupId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteRuleGroup`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the Rule that you want to delete. `RuleId` is returned
    # by CreateRule and by 			ListRules.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteRule` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteSizeConstraintSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `SizeConstraintSetId` of the SizeConstraintSet that you want to
    # delete. `SizeConstraintSetId` 			is returned by
    # CreateSizeConstraintSet and by ListSizeConstraintSets.
    member size_constraint_set_id : ::String, "SizeConstraintSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteSizeConstraintSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the
    # `DeleteSizeConstraintSet` request. You can also use this value 			to
    # query the status of the request. For more information, see
    # GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  # A request to delete a SqlInjectionMatchSet from AWS WAF.
  class DeleteSqlInjectionMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `SqlInjectionMatchSetId` of the SqlInjectionMatchSet that you want
    # to delete. 			`SqlInjectionMatchSetId` is returned by
    # CreateSqlInjectionMatchSet and by ListSqlInjectionMatchSets.
    member sql_injection_match_set_id : ::String, "SqlInjectionMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  # The response to a request to delete a SqlInjectionMatchSet from AWS WAF.
  class DeleteSqlInjectionMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the
    # `DeleteSqlInjectionMatchSet` request. You can also use this value
    # 			to query the status of the request. For more information, see
    # GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DeleteWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `WebACLId` of the WebACL that you want to delete. `WebACLId` is
    # returned by CreateWebACL and by 			ListWebACLs.
    member web_acl_id : ::String, "WebACLId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class DeleteWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteWebACL` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  # A request to delete an XssMatchSet from AWS WAF.
  class DeleteXssMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `XssMatchSetId` of the XssMatchSet that you want to delete.
    # 			`XssMatchSetId` is returned by CreateXssMatchSet and by
    # ListXssMatchSets.
    member xss_match_set_id : ::String, "XssMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  # The response to a request to delete an XssMatchSet from AWS WAF.
  class DeleteXssMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `DeleteXssMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class DisassociateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (Amazon Resource Name) of the resource from which the web ACL
    # is being removed, either an application load balancer or Amazon API
    # Gateway stage.
    #
    # The ARN should be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Amazon API Gateway stage:
    #   `arn:aws:apigateway:region::/restapis/api-id/stages/stage-name`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DisassociateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The rule to exclude from a rule group. This is applicable only when the
  # `ActivatedRule` refers to a `RuleGroup`. The rule must belong to the
  # `RuleGroup` that is specified by the `ActivatedRule`.
  class ExcludedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the rule to exclude from the rule group.
    member rule_id : ::String, "RuleId", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies where in a web request to look for `TargetString`.
  class FieldToMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The part of the web request that you want AWS WAF to search for a
    # specified string. Parts of a request that you can search include the
    # following:
    #
    # - `HEADER`: A specified request header, for example, the value of the
    #   `User-Agent` or `Referer` header. If you choose `HEADER` for the
    #   type, specify the name of the header in `Data`.
    # - `METHOD`: The HTTP method, which indicated the type of operation
    #   that the request is asking the origin to perform. Amazon CloudFront
    #   supports the following methods: `DELETE`, `GET`, `HEAD`, `OPTIONS`,
    #   `PATCH`, `POST`, and `PUT`.
    # - `QUERY_STRING`: A query string, which is the part of a URL that
    #   appears after a `?` character, if any.
    # - `URI`: The part of a web request that identifies a resource, for
    #   example, `/images/daily-ad.jpg`.
    # - `BODY`: The part of a request that contains any additional data that
    #   you want to send to your web server as the HTTP request body, such
    #   as data from a form. The request body immediately follows the
    #   request headers. Note that only the first `8192` bytes of the
    #   request body are forwarded to AWS WAF for inspection. To allow or
    #   block requests based on the length of the body, you can create a
    #   size constraint set. For more information, see
    #   CreateSizeConstraintSet.
    # - `SINGLE_QUERY_ARG`: The parameter in the query string that you will
    #   inspect, such as *UserName* or *SalesRegion*. The maximum length for
    #   `SINGLE_QUERY_ARG` is 30 characters.
    # - `ALL_QUERY_ARGS`: Similar to `SINGLE_QUERY_ARG`, but rather than
    #   inspecting a single parameter, AWS WAF will inspect all parameters
    #   within the query for the value or regex pattern that you specify in
    #   `TargetString`.
    member type_ : (AWS::WAFRegional::MatchFieldType | ::String), "Type", converter: AWS::WAFRegional::Converters::MatchFieldType, required: true

    # When the value of `Type` is `HEADER`, enter the name of the header
    # that you want AWS WAF to search, 			for example, `User-Agent` or
    # `Referer`. The name of the header is not case sensitive.
    #
    # When the value of `Type` is `SINGLE_QUERY_ARG`, enter the name of the
    # parameter that you want AWS WAF to search, 	 for example, `UserName`
    # or `SalesRegion`. The parameter name is not case sensitive.
    #
    # If the value of `Type` is any other value, omit `Data`.
    member data : ::String, "Data"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The country from which web requests originate that you want AWS WAF to
  # search for.
  class GeoMatchConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of geographical area you want AWS WAF to search for.
    # Currently `Country` is the only valid value.
    member type_ : (AWS::WAFRegional::GeoMatchConstraintType | ::String), "Type", converter: AWS::WAFRegional::Converters::GeoMatchConstraintType, required: true

    # **Required.**
    # The country that you want AWS WAF to search for.
    member value : (AWS::WAFRegional::GeoMatchConstraintValue | ::String), "Value", converter: AWS::WAFRegional::Converters::GeoMatchConstraintValue, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::GeoMatchConstraintType, GeoMatchConstraintType,
    {Country, "Country", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::GeoMatchConstraintValue, GeoMatchConstraintValue,
    {Af, "AF", ""},
    {Ax, "AX", ""},
    {Al, "AL", ""},
    {Dz, "DZ", ""},
    {As, "AS", ""},
    {Ad, "AD", ""},
    {Ao, "AO", ""},
    {Ai, "AI", ""},
    {Aq, "AQ", ""},
    {Ag, "AG", ""},
    {Ar, "AR", ""},
    {Am, "AM", ""},
    {Aw, "AW", ""},
    {Au, "AU", ""},
    {At, "AT", ""},
    {Az, "AZ", ""},
    {Bs, "BS", ""},
    {Bh, "BH", ""},
    {Bd, "BD", ""},
    {Bb, "BB", ""},
    {By, "BY", ""},
    {Be, "BE", ""},
    {Bz, "BZ", ""},
    {Bj, "BJ", ""},
    {Bm, "BM", ""},
    {Bt, "BT", ""},
    {Bo, "BO", ""},
    {Bq, "BQ", ""},
    {Ba, "BA", ""},
    {Bw, "BW", ""},
    {Bv, "BV", ""},
    {Br, "BR", ""},
    {Io, "IO", ""},
    {Bn, "BN", ""},
    {Bg, "BG", ""},
    {Bf, "BF", ""},
    {Bi, "BI", ""},
    {Kh, "KH", ""},
    {Cm, "CM", ""},
    {Ca, "CA", ""},
    {Cv, "CV", ""},
    {Ky, "KY", ""},
    {Cf, "CF", ""},
    {Td, "TD", ""},
    {Cl, "CL", ""},
    {Cn, "CN", ""},
    {Cx, "CX", ""},
    {Cc, "CC", ""},
    {Co, "CO", ""},
    {Km, "KM", ""},
    {Cg, "CG", ""},
    {Cd, "CD", ""},
    {Ck, "CK", ""},
    {Cr, "CR", ""},
    {Ci, "CI", ""},
    {Hr, "HR", ""},
    {Cu, "CU", ""},
    {Cw, "CW", ""},
    {Cy, "CY", ""},
    {Cz, "CZ", ""},
    {Dk, "DK", ""},
    {Dj, "DJ", ""},
    {Dm, "DM", ""},
    {Do, "DO", ""},
    {Ec, "EC", ""},
    {Eg, "EG", ""},
    {Sv, "SV", ""},
    {Gq, "GQ", ""},
    {Er, "ER", ""},
    {Ee, "EE", ""},
    {Et, "ET", ""},
    {Fk, "FK", ""},
    {Fo, "FO", ""},
    {Fj, "FJ", ""},
    {Fi, "FI", ""},
    {Fr, "FR", ""},
    {Gf, "GF", ""},
    {Pf, "PF", ""},
    {Tf, "TF", ""},
    {Ga, "GA", ""},
    {Gm, "GM", ""},
    {Ge, "GE", ""},
    {De, "DE", ""},
    {Gh, "GH", ""},
    {Gi, "GI", ""},
    {Gr, "GR", ""},
    {Gl, "GL", ""},
    {Gd, "GD", ""},
    {Gp, "GP", ""},
    {Gu, "GU", ""},
    {Gt, "GT", ""},
    {Gg, "GG", ""},
    {Gn, "GN", ""},
    {Gw, "GW", ""},
    {Gy, "GY", ""},
    {Ht, "HT", ""},
    {Hm, "HM", ""},
    {Va, "VA", ""},
    {Hn, "HN", ""},
    {Hk, "HK", ""},
    {Hu, "HU", ""},
    {Is, "IS", ""},
    {In, "IN", ""},
    {Id, "ID", ""},
    {Ir, "IR", ""},
    {Iq, "IQ", ""},
    {Ie, "IE", ""},
    {Im, "IM", ""},
    {Il, "IL", ""},
    {It, "IT", ""},
    {Jm, "JM", ""},
    {Jp, "JP", ""},
    {Je, "JE", ""},
    {Jo, "JO", ""},
    {Kz, "KZ", ""},
    {Ke, "KE", ""},
    {Ki, "KI", ""},
    {Kp, "KP", ""},
    {Kr, "KR", ""},
    {Kw, "KW", ""},
    {Kg, "KG", ""},
    {La, "LA", ""},
    {Lv, "LV", ""},
    {Lb, "LB", ""},
    {Ls, "LS", ""},
    {Lr, "LR", ""},
    {Ly, "LY", ""},
    {Li, "LI", ""},
    {Lt, "LT", ""},
    {Lu, "LU", ""},
    {Mo, "MO", ""},
    {Mk, "MK", ""},
    {Mg, "MG", ""},
    {Mw, "MW", ""},
    {My, "MY", ""},
    {Mv, "MV", ""},
    {Ml, "ML", ""},
    {Mt, "MT", ""},
    {Mh, "MH", ""},
    {Mq, "MQ", ""},
    {Mr, "MR", ""},
    {Mu, "MU", ""},
    {Yt, "YT", ""},
    {Mx, "MX", ""},
    {Fm, "FM", ""},
    {Md, "MD", ""},
    {Mc, "MC", ""},
    {Mn, "MN", ""},
    {Me, "ME", ""},
    {Ms, "MS", ""},
    {Ma, "MA", ""},
    {Mz, "MZ", ""},
    {Mm, "MM", ""},
    {Na, "NA", ""},
    {Nr, "NR", ""},
    {Np, "NP", ""},
    {Nl, "NL", ""},
    {Nc, "NC", ""},
    {Nz, "NZ", ""},
    {Ni, "NI", ""},
    {Ne, "NE", ""},
    {Ng, "NG", ""},
    {Nu, "NU", ""},
    {Nf, "NF", ""},
    {Mp, "MP", ""},
    {No, "NO", ""},
    {Om, "OM", ""},
    {Pk, "PK", ""},
    {Pw, "PW", ""},
    {Ps, "PS", ""},
    {Pa, "PA", ""},
    {Pg, "PG", ""},
    {Py, "PY", ""},
    {Pe, "PE", ""},
    {Ph, "PH", ""},
    {Pn, "PN", ""},
    {Pl, "PL", ""},
    {Pt, "PT", ""},
    {Pr, "PR", ""},
    {Qa, "QA", ""},
    {Re, "RE", ""},
    {Ro, "RO", ""},
    {Ru, "RU", ""},
    {Rw, "RW", ""},
    {Bl, "BL", ""},
    {Sh, "SH", ""},
    {Kn, "KN", ""},
    {Lc, "LC", ""},
    {Mf, "MF", ""},
    {Pm, "PM", ""},
    {Vc, "VC", ""},
    {Ws, "WS", ""},
    {Sm, "SM", ""},
    {St, "ST", ""},
    {Sa, "SA", ""},
    {Sn, "SN", ""},
    {Rs, "RS", ""},
    {Sc, "SC", ""},
    {Sl, "SL", ""},
    {Sg, "SG", ""},
    {Sx, "SX", ""},
    {Sk, "SK", ""},
    {Si, "SI", ""},
    {Sb, "SB", ""},
    {So, "SO", ""},
    {Za, "ZA", ""},
    {Gs, "GS", ""},
    {Ss, "SS", ""},
    {Es, "ES", ""},
    {Lk, "LK", ""},
    {Sd, "SD", ""},
    {Sr, "SR", ""},
    {Sj, "SJ", ""},
    {Sz, "SZ", ""},
    {Se, "SE", ""},
    {Ch, "CH", ""},
    {Sy, "SY", ""},
    {Tw, "TW", ""},
    {Tj, "TJ", ""},
    {Tz, "TZ", ""},
    {Th, "TH", ""},
    {Tl, "TL", ""},
    {Tg, "TG", ""},
    {Tk, "TK", ""},
    {To, "TO", ""},
    {Tt, "TT", ""},
    {Tn, "TN", ""},
    {Tr, "TR", ""},
    {Tm, "TM", ""},
    {Tc, "TC", ""},
    {Tv, "TV", ""},
    {Ug, "UG", ""},
    {Ua, "UA", ""},
    {Ae, "AE", ""},
    {Gb, "GB", ""},
    {Us, "US", ""},
    {Um, "UM", ""},
    {Uy, "UY", ""},
    {Uz, "UZ", ""},
    {Vu, "VU", ""},
    {Ve, "VE", ""},
    {Vn, "VN", ""},
    {Vg, "VG", ""},
    {Vi, "VI", ""},
    {Wf, "WF", ""},
    {Eh, "EH", ""},
    {Ye, "YE", ""},
    {Zm, "ZM", ""},
    {Zw, "ZW", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains one or more countries that AWS WAF will search for.
  class GeoMatchSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `GeoMatchSetId` for an `GeoMatchSet`. You use `GeoMatchSetId` to
    # get information about a 			`GeoMatchSet` (see GeoMatchSet), update a
    # `GeoMatchSet` (see UpdateGeoMatchSet), insert a `GeoMatchSet` into a
    # `Rule` or delete one from a `Rule` (see UpdateRule), and delete a
    # `GeoMatchSet` from AWS WAF (see DeleteGeoMatchSet).
    #
    # `GeoMatchSetId` is returned by CreateGeoMatchSet and by
    # ListGeoMatchSets.
    member geo_match_set_id : ::String, "GeoMatchSetId", required: true

    # **Required.**
    # An array of GeoMatchConstraint objects, which contain the country that
    # you want AWS WAF to search for.
    member geo_match_constraints : ::Array(AWS::WAFRegional::GeoMatchConstraint), "GeoMatchConstraints", required: true

    # A friendly name or description of the GeoMatchSet. You can't change
    # the name of an `GeoMatchSet` after you create it.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains the identifier and the name of the `GeoMatchSet`.
  class GeoMatchSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `GeoMatchSetId` for an GeoMatchSet. You can use `GeoMatchSetId` in
    # a GetGeoMatchSet request to get detailed	information about an
    # GeoMatchSet.
    member geo_match_set_id : ::String, "GeoMatchSetId", required: true

    # **Required.**
    # A friendly name or description of the GeoMatchSet. You can't change
    # the name of an `GeoMatchSet` after you create it.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the type of update to perform to an GeoMatchSet with
  # UpdateGeoMatchSet.
  class GeoMatchSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to insert or delete a country with
    # UpdateGeoMatchSet.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # The country from which web requests originate that you want AWS WAF to
    # search for.
    member geo_match_constraint : AWS::WAFRegional::GeoMatchConstraint, "GeoMatchConstraint", required: true

    define_shape_methods
  end

  class GetByteMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `ByteMatchSetId` of the ByteMatchSet that you want to get.
    # `ByteMatchSetId` is returned by 			CreateByteMatchSet and by
    # ListByteMatchSets.
    member byte_match_set_id : ::String, "ByteMatchSetId", required: true

    define_shape_methods
  end

  class GetByteMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the ByteMatchSet that you specified in the
    # `GetByteMatchSet` request. For more information, see the 			following
    # topics:
    #
    # - ByteMatchSet: Contains `ByteMatchSetId`, `ByteMatchTuples`, and
    #   `Name`
    # - `ByteMatchTuples`: Contains an array of ByteMatchTuple objects. Each
    #   `ByteMatchTuple` object contains FieldToMatch,
    #   `PositionalConstraint`, `TargetString`, and `TextTransformation`
    # - FieldToMatch: Contains `Data` and `Type`
    member byte_match_set : AWS::WAFRegional::ByteMatchSet, "ByteMatchSet"

    define_shape_methods
  end

  class GetChangeTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetChangeTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used in the request. Use this value in a
    # `GetChangeTokenStatus` request 			to get the current status of the
    # request.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class GetChangeTokenStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The change token for which you want to get the status. This change
    # token was previously returned in the `GetChangeToken` response.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class GetChangeTokenStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the change token.
    member change_token_status : (AWS::WAFRegional::ChangeTokenStatus | ::String), "ChangeTokenStatus", converter: AWS::WAFRegional::Converters::ChangeTokenStatus

    define_shape_methods
  end

  class GetGeoMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `GeoMatchSetId` of the GeoMatchSet that you want to get.
    # `GeoMatchSetId` is returned by CreateGeoMatchSet and by
    # 			ListGeoMatchSets.
    member geo_match_set_id : ::String, "GeoMatchSetId", required: true

    define_shape_methods
  end

  class GetGeoMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the GeoMatchSet that you specified in the
    # `GetGeoMatchSet` request. This includes the `Type`, which for a
    # `GeoMatchContraint` is always `Country`, as well as the `Value`, which
    # is the identifier for a specific country.
    member geo_match_set : AWS::WAFRegional::GeoMatchSet, "GeoMatchSet"

    define_shape_methods
  end

  class GetIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `IPSetId` of the IPSet that you want to get. `IPSetId` is returned
    # by CreateIPSet and by 			ListIPSets.
    member ip_set_id : ::String, "IPSetId", required: true

    define_shape_methods
  end

  class GetIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the IPSet that you specified in the `GetIPSet`
    # request. For more information, see the 			following topics:
    #
    # - IPSet: Contains `IPSetDescriptors`, `IPSetId`, and `Name`
    # - `IPSetDescriptors`: Contains an array of IPSetDescriptor objects.
    #   Each `IPSetDescriptor` object contains `Type` and `Value`
    member ip_set : AWS::WAFRegional::IPSet, "IPSet"

    define_shape_methods
  end

  class GetLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL for which you want to
    # get the LoggingConfiguration.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The LoggingConfiguration for the specified web ACL.
    member logging_configuration : AWS::WAFRegional::LoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class GetPermissionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the RuleGroup for which you want to
    # get the policy.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetPermissionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM policy attached to the specified RuleGroup.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class GetRateBasedRuleManagedKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the RateBasedRule for which you want to get a list of
    # `ManagedKeys`. `RuleId` is returned by CreateRateBasedRule and by
    # ListRateBasedRules.
    member rule_id : ::String, "RuleId", required: true

    # A null value and not currently used. Do not include this in your
    # request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class GetRateBasedRuleManagedKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of IP addresses that currently are blocked by the specified
    # RateBasedRule.
    member managed_keys : ::Array(::String), "ManagedKeys"

    # A null value and not currently used.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class GetRateBasedRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the RateBasedRule that you want to get. `RuleId` is
    # returned by CreateRateBasedRule and by ListRateBasedRules.
    member rule_id : ::String, "RuleId", required: true

    define_shape_methods
  end

  class GetRateBasedRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the RateBasedRule that you specified in the
    # `GetRateBasedRule` request.
    member rule : AWS::WAFRegional::RateBasedRule, "Rule"

    define_shape_methods
  end

  class GetRegexMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexMatchSetId` of the RegexMatchSet that you want to get.
    # `RegexMatchSetId` is returned by 			CreateRegexMatchSet and by
    # ListRegexMatchSets.
    member regex_match_set_id : ::String, "RegexMatchSetId", required: true

    define_shape_methods
  end

  class GetRegexMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the RegexMatchSet that you specified in the
    # `GetRegexMatchSet` request. For more information, see RegexMatchTuple.
    member regex_match_set : AWS::WAFRegional::RegexMatchSet, "RegexMatchSet"

    define_shape_methods
  end

  class GetRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexPatternSetId` of the RegexPatternSet that you want to get.
    # `RegexPatternSetId` is returned by 			CreateRegexPatternSet and by
    # ListRegexPatternSets.
    member regex_pattern_set_id : ::String, "RegexPatternSetId", required: true

    define_shape_methods
  end

  class GetRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the RegexPatternSet that you specified in the
    # `GetRegexPatternSet` request, including the identifier of the pattern
    # set and the regular expression patterns you want AWS WAF to search
    # for.
    member regex_pattern_set : AWS::WAFRegional::RegexPatternSet, "RegexPatternSet"

    define_shape_methods
  end

  class GetRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleGroupId` of the RuleGroup that you want to get. `RuleGroupId`
    # is returned by CreateRuleGroup and by ListRuleGroups.
    member rule_group_id : ::String, "RuleGroupId", required: true

    define_shape_methods
  end

  class GetRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the RuleGroup that you specified in the
    # `GetRuleGroup` request.
    member rule_group : AWS::WAFRegional::RuleGroup, "RuleGroup"

    define_shape_methods
  end

  class GetRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the Rule that you want to get. `RuleId` is returned by
    # CreateRule and by 			ListRules.
    member rule_id : ::String, "RuleId", required: true

    define_shape_methods
  end

  class GetRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Rule that you specified in the `GetRule`
    # request. 			For more information, see the following topics:
    #
    # - Rule: Contains `MetricName`, `Name`, an array of `Predicate`
    #   objects, and `RuleId`
    # - Predicate: Each `Predicate` object contains `DataId`, `Negated`, and
    #   `Type`
    member rule : AWS::WAFRegional::Rule, "Rule"

    define_shape_methods
  end

  class GetSampledRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `WebACLId` of the `WebACL` for which you want `GetSampledRequests`
    # to return a sample of requests.
    member web_acl_id : ::String, "WebAclId", required: true

    # **Required.**
    # `RuleId` is one of three values:
    #
    # - The `RuleId` of the `Rule` or the `RuleGroupId` of the `RuleGroup`
    #   for which you want `GetSampledRequests` to return a sample of
    #   requests.
    # - `Default_Action`, which causes `GetSampledRequests` to return a
    #   sample of the requests that didn't match any of the rules in the
    #   specified `WebACL`.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The start date and time and the end date and time of the range for
    # which you want `GetSampledRequests` to return a sample of requests.
    # You must specify the times in Coordinated Universal Time (UTC) format.
    # UTC format includes the special designator, `Z`. For example,
    # `"2016-09-27T14:50Z"`. You can specify any time range in the previous
    # three hours.
    member time_window : AWS::WAFRegional::TimeWindow, "TimeWindow", required: true

    # **Required.**
    # The number of requests that you want AWS WAF to return from among the
    # first 5,000 requests that your AWS resource received 			during the
    # time range. If your resource received fewer requests than the value of
    # `MaxItems`, `GetSampledRequests` 			returns information about all of
    # them.
    member max_items : ::Int64, "MaxItems", required: true

    define_shape_methods
  end

  class GetSampledRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex type that contains detailed information about each of the
    # requests in the sample.
    member sampled_requests : ::Array(AWS::WAFRegional::SampledHTTPRequest), "SampledRequests"

    # The total number of requests from which `GetSampledRequests` got a
    # sample of `MaxItems` requests. 			If `PopulationSize` is less than
    # `MaxItems`, the sample includes every request that your AWS resource
    # 			received during the specified time range.
    member population_size : ::Int64, "PopulationSize", default: 0_i64

    # Usually, `TimeWindow` is the time range that you specified in the
    # `GetSampledRequests` request. However, 			if your AWS resource
    # received more than 5,000 requests during the time range that you
    # specified in the request, 			`GetSampledRequests` returns the time
    # range for the first 5,000 requests. Times are in Coordinated Universal
    # Time (UTC) format.
    member time_window : AWS::WAFRegional::TimeWindow, "TimeWindow"

    define_shape_methods
  end

  class GetSizeConstraintSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `SizeConstraintSetId` of the SizeConstraintSet that you want to
    # get. `SizeConstraintSetId` is returned by 			CreateSizeConstraintSet
    # and by ListSizeConstraintSets.
    member size_constraint_set_id : ::String, "SizeConstraintSetId", required: true

    define_shape_methods
  end

  class GetSizeConstraintSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SizeConstraintSet that you specified in the
    # `GetSizeConstraintSet` request. For more information, see the
    # 			following topics:
    #
    # - SizeConstraintSet: Contains `SizeConstraintSetId`,
    #   `SizeConstraints`, and `Name`
    # - `SizeConstraints`: Contains an array of SizeConstraint objects. Each
    #   `SizeConstraint` object contains FieldToMatch, `TextTransformation`,
    #   `ComparisonOperator`, and `Size`
    # - FieldToMatch: Contains `Data` and `Type`
    member size_constraint_set : AWS::WAFRegional::SizeConstraintSet, "SizeConstraintSet"

    define_shape_methods
  end

  # A request to get a SqlInjectionMatchSet.
  class GetSqlInjectionMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `SqlInjectionMatchSetId` of the SqlInjectionMatchSet that you want
    # to get. `SqlInjectionMatchSetId` 			is returned by
    # CreateSqlInjectionMatchSet and by ListSqlInjectionMatchSets.
    member sql_injection_match_set_id : ::String, "SqlInjectionMatchSetId", required: true

    define_shape_methods
  end

  # The response to a GetSqlInjectionMatchSet request.
  class GetSqlInjectionMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SqlInjectionMatchSet that you specified in the
    # `GetSqlInjectionMatchSet` request. 			For more information, see the
    # following topics:
    #
    # - SqlInjectionMatchSet: Contains `Name`, `SqlInjectionMatchSetId`, and
    #   an array of `SqlInjectionMatchTuple` objects
    # - SqlInjectionMatchTuple: Each `SqlInjectionMatchTuple` object
    #   contains `FieldToMatch` and `TextTransformation`
    # - FieldToMatch: Contains `Data` and `Type`
    member sql_injection_match_set : AWS::WAFRegional::SqlInjectionMatchSet, "SqlInjectionMatchSet"

    define_shape_methods
  end

  class GetWebACLForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (Amazon Resource Name) of the resource for which to get the
    # web ACL, either an application load balancer or Amazon API Gateway
    # stage.
    #
    # The ARN should be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Amazon API Gateway stage:
    #   `arn:aws:apigateway:region::/restapis/api-id/stages/stage-name`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetWebACLForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the web ACL that you specified in the
    # `GetWebACLForResource` request. If there is no associated resource, a
    # null WebACLSummary is returned.
    member web_acl_summary : AWS::WAFRegional::WebACLSummary, "WebACLSummary"

    define_shape_methods
  end

  class GetWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `WebACLId` of the WebACL that you want to get. `WebACLId` is
    # returned by CreateWebACL and by 			ListWebACLs.
    member web_acl_id : ::String, "WebACLId", required: true

    define_shape_methods
  end

  class GetWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the WebACL that you specified in the `GetWebACL`
    # request. 			For more information, see the following topics:
    #
    # - WebACL: Contains `DefaultAction`, `MetricName`, `Name`, an array of
    #   `Rule` objects, and `WebACLId`
    # - `DefaultAction` (Data type is WafAction): Contains `Type`
    # - `Rules`: Contains an array of `ActivatedRule` objects, which contain
    #   `Action`, `Priority`, and `RuleId`
    # - `Action`: Contains `Type`
    member web_acl : AWS::WAFRegional::WebACL, "WebACL"

    define_shape_methods
  end

  # A request to get an XssMatchSet.
  class GetXssMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `XssMatchSetId` of the XssMatchSet that you want to get.
    # `XssMatchSetId` 			is returned by CreateXssMatchSet and by
    # ListXssMatchSets.
    member xss_match_set_id : ::String, "XssMatchSetId", required: true

    define_shape_methods
  end

  # The response to a GetXssMatchSet request.
  class GetXssMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the XssMatchSet that you specified in the
    # `GetXssMatchSet` request. 			For more information, see the following
    # topics:
    #
    # - XssMatchSet: Contains `Name`, `XssMatchSetId`, and an array of
    #   `XssMatchTuple` objects
    # - XssMatchTuple: Each `XssMatchTuple` object contains `FieldToMatch`
    #   and `TextTransformation`
    # - FieldToMatch: Contains `Data` and `Type`
    member xss_match_set : AWS::WAFRegional::XssMatchSet, "XssMatchSet"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The response from a GetSampledRequests request includes an `HTTPHeader`
  # complex type that 			appears as `Headers` in the response syntax.
  # `HTTPHeader` contains the names and values of 			all of the headers that
  # appear in one of the web requests that were returned by
  # `GetSampledRequests`.
  class HTTPHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of one of the headers in the sampled web request.
    member name : ::String, "Name"

    # The value of one of the headers in the sampled web request.
    member value : ::String, "Value"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The response from a GetSampledRequests request includes an `HTTPRequest`
  # complex type that 			appears as `Request` in the response syntax.
  # `HTTPRequest` contains information about 			one of the web requests that
  # were returned by `GetSampledRequests`.
  class HTTPRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address that the request originated from. If the `WebACL` is
    # associated with a CloudFront distribution, 			this is the value of one
    # of the following fields in CloudFront access logs:
    #
    # - `c-ip`, if the viewer did not use an HTTP proxy or a load balancer
    #   to send the request
    # - `x-forwarded-for`, if the viewer did use an HTTP proxy or a load
    #   balancer to send the request
    member client_ip : ::String, "ClientIP"

    # The two-letter country code for the country that the request
    # originated from. For a current list of country codes, 			see the
    # Wikipedia entry [ISO 3166-1
    # alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2).
    member country : ::String, "Country"

    # The part of a web request that identifies the resource, for example,
    # `/images/daily-ad.jpg`.
    member uri : ::String, "URI"

    # The HTTP method specified in the sampled web request. CloudFront
    # supports the following methods: `DELETE`, 			`GET`, `HEAD`, `OPTIONS`,
    # `PATCH`, `POST`, and `PUT`.
    member method : ::String, "Method"

    # The HTTP version specified in the sampled web request, for example,
    # `HTTP/1.1`.
    member http_version : ::String, "HTTPVersion"

    # A complex type that contains two values for each header in the sampled
    # web request: the name of the header and the value of the header.
    member headers : ::Array(AWS::WAFRegional::HTTPHeader), "Headers"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains one or more IP addresses or blocks of IP addresses specified in
  # Classless Inter-Domain Routing (CIDR) notation. AWS WAF supports IPv4
  # address ranges: /8 and any range between /16 through /32. AWS WAF
  # supports IPv6 address ranges: /24, /32, /48, /56, /64, and /128.
  #
  # To specify an individual IP address, you specify the four-part IP
  # address followed by a `/32`, for example, 192.0.2.0/32. To block a range
  # of IP addresses, you can specify /8 or any range between /16 through /32
  # (for IPv4) or /24, /32, /48, /56, /64, or /128 (for IPv6). For more
  # information about CIDR notation, see the Wikipedia entry [Classless
  # Inter-Domain
  # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
  class IPSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `IPSetId` for an `IPSet`. You use `IPSetId` to get information
    # about an 			`IPSet` (see GetIPSet), update an `IPSet` (see
    # UpdateIPSet), 			insert an `IPSet` into a `Rule` or delete one from a
    # `Rule` (see UpdateRule), and 			delete an `IPSet` from AWS WAF (see
    # DeleteIPSet).
    #
    # `IPSetId` is returned by CreateIPSet and by ListIPSets.
    member ip_set_id : ::String, "IPSetId", required: true

    # **Required.**
    # The IP address type (`IPV4` or `IPV6`) and the IP address range (in
    # CIDR notation) that web requests originate from. 			If the `WebACL` is
    # associated with a CloudFront distribution and the viewer did not use
    # an HTTP proxy or a load balancer to send the request, this is the
    # value of the c-ip field in the CloudFront access logs.
    member ip_set_descriptors : ::Array(AWS::WAFRegional::IPSetDescriptor), "IPSetDescriptors", required: true

    # A friendly name or description of the IPSet. You can't change the name
    # of an `IPSet` after you create it.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the IP address type (`IPV4` or `IPV6`) and the IP address
  # range (in CIDR format) that web requests originate from.
  class IPSetDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify `IPV4` or `IPV6`.
    member type_ : (AWS::WAFRegional::IPSetDescriptorType | ::String), "Type", converter: AWS::WAFRegional::Converters::IPSetDescriptorType, required: true

    # **Required.**
    # Specify an IPv4 address by using CIDR notation. For example:
    #
    # - To configure AWS WAF to allow, block, or count requests that
    #   originated from the IP address 192.0.2.44, specify `192.0.2.44/32`.
    # - To configure AWS WAF to allow, block, or count requests that
    #   originated from IP addresses from 192.0.2.0 to 192.0.2.255, specify
    #   `192.0.2.0/24`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    #
    # Specify an IPv6 address by using CIDR notation. For example:
    #
    # - To configure AWS WAF to allow, block, or count requests that
    #   originated from the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - To configure AWS WAF to allow, block, or count requests that
    #   originated from IP addresses 1111:0000:0000:0000:0000:0000:0000:0000
    #   to 1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::IPSetDescriptorType, IPSetDescriptorType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains the identifier and the name of the `IPSet`.
  class IPSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `IPSetId` for an IPSet. You can use `IPSetId` in a GetIPSet
    # request to get detailed 			information about an IPSet.
    member ip_set_id : ::String, "IPSetId", required: true

    # **Required.**
    # A friendly name or description of the IPSet. You can't change the name
    # of an `IPSet` after you create it.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the type of update to perform to an IPSet with UpdateIPSet.
  class IPSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to insert or delete an IP address with UpdateIPSet.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # The IP address type (`IPV4` or `IPV6`) and the IP address range (in
    # CIDR notation) that web requests originate from.
    member ip_set_descriptor : AWS::WAFRegional::IPSetDescriptor, "IPSetDescriptor", required: true

    define_shape_methods
  end

  class ListActivatedRulesInRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `RuleGroupId` of the RuleGroup for which you want to get a list of
    # ActivatedRule objects.
    member rule_group_id : ::String, "RuleGroupId"

    # If you specify a value for `Limit` and you have more `ActivatedRules`
    # than the value of `Limit`, AWS WAF returns a `NextMarker` value in the
    # response that allows you to list another group of `ActivatedRules`.
    # For the second and subsequent `ListActivatedRulesInRuleGroup`
    # requests, specify the value of `NextMarker` from the previous response
    # to get information about another batch of `ActivatedRules`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `ActivatedRules` that you want AWS WAF to
    # return for this request. If you have more `ActivatedRules` than the
    # number that you specify for `Limit`, the response includes a
    # `NextMarker` value that you can use to get another batch of
    # `ActivatedRules`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListActivatedRulesInRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `ActivatedRules` than the number that you specified
    # for `Limit` in the request, the response includes a `NextMarker`
    # value. To list more `ActivatedRules`, submit another
    # `ListActivatedRulesInRuleGroup` request, and specify the `NextMarker`
    # value from the response in the `NextMarker` value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of `ActivatedRules` objects.
    member activated_rules : ::Array(AWS::WAFRegional::ActivatedRule), "ActivatedRules"

    define_shape_methods
  end

  class ListByteMatchSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `ByteMatchSets`
    # than the value of `Limit`, 			AWS WAF returns a `NextMarker` value in
    # the response that allows you to list another group of `ByteMatchSets`.
    # 			For the second and subsequent `ListByteMatchSets` requests, specify
    # the value of `NextMarker` 			from the previous response to get
    # information about another batch of `ByteMatchSets`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `ByteMatchSet` objects that you want AWS WAF
    # to return for this request. If you have more 			`ByteMatchSets`
    # objects than the number you specify for `Limit`, the response includes
    # a 			`NextMarker` value that you can use to get another batch of
    # `ByteMatchSet` objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListByteMatchSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `ByteMatchSet` objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `ByteMatchSet` objects, submit
    # another 			`ListByteMatchSets` request, and specify the `NextMarker`
    # value from the response in the 			`NextMarker` value in the next
    # request.
    member next_marker : ::String, "NextMarker"

    # An array of ByteMatchSetSummary objects.
    member byte_match_sets : ::Array(AWS::WAFRegional::ByteMatchSetSummary), "ByteMatchSets"

    define_shape_methods
  end

  class ListGeoMatchSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `GeoMatchSet`s
    # than the value of `Limit`, 			AWS WAF returns a `NextMarker` value in
    # the response that allows you to list another group of `GeoMatchSet`
    # objects. 			For the second and subsequent `ListGeoMatchSets` requests,
    # specify the value of `NextMarker` 			from the previous response to get
    # information about another batch of `GeoMatchSet` objects.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `GeoMatchSet` objects that you want AWS WAF to
    # return for this request. If you have more 			`GeoMatchSet` objects
    # than the number you specify for `Limit`, the response includes a
    # 			`NextMarker` value that you can use to get another batch of
    # `GeoMatchSet` objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListGeoMatchSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `GeoMatchSet` objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `GeoMatchSet` objects, submit another
    # 			`ListGeoMatchSets` request, and specify the `NextMarker` value from
    # the response in the 			`NextMarker` value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of GeoMatchSetSummary objects.
    member geo_match_sets : ::Array(AWS::WAFRegional::GeoMatchSetSummary), "GeoMatchSets"

    define_shape_methods
  end

  class ListIPSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AWS WAF returns a `NextMarker` value in the response that allows you
    # to list another group of `IPSets`. For the second and subsequent
    # `ListIPSets` requests, specify the value of `NextMarker` from the
    # previous response to get information about another batch of `IPSets`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `IPSet` objects that you want AWS WAF to
    # return for this request. If you have more 			`IPSet` objects than the
    # number you specify for `Limit`, the response includes a
    # 			`NextMarker` value that you can use to get another batch of `IPSet`
    # objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListIPSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To list more `IPSet` objects, submit another `ListIPSets` request, and
    # in the next request use the `NextMarker` response value as the
    # `NextMarker` value.
    member next_marker : ::String, "NextMarker"

    # An array of IPSetSummary objects.
    member ip_sets : ::Array(AWS::WAFRegional::IPSetSummary), "IPSets"

    define_shape_methods
  end

  class ListLoggingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more
    # `LoggingConfigurations` than the value of `Limit`, 			AWS WAF returns
    # a `NextMarker` value in the response that allows you to list another
    # group of `LoggingConfigurations`. 			For the second and subsequent
    # `ListLoggingConfigurations` requests, specify the value of
    # `NextMarker` 			from the previous response to get information about
    # another batch of `ListLoggingConfigurations`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `LoggingConfigurations` that you want AWS WAF
    # to return for this request. If you have more `LoggingConfigurations`
    # than the number that you specify for `Limit`, the response includes a
    # `NextMarker` value that you can use to get another batch of
    # `LoggingConfigurations`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListLoggingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of LoggingConfiguration objects.
    member logging_configurations : ::Array(AWS::WAFRegional::LoggingConfiguration), "LoggingConfigurations"

    # If you have more `LoggingConfigurations` than the number that you
    # specified for `Limit` in the request, the response includes a
    # `NextMarker` value. To list more `LoggingConfigurations`, submit
    # another `ListLoggingConfigurations` request, and specify the
    # `NextMarker` value from the response in the `NextMarker` value in the
    # next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListRateBasedRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `Rules` than the
    # value of `Limit`, AWS WAF returns a `NextMarker` value in the response
    # that allows you to list another group of `Rules`. For the second and
    # subsequent `ListRateBasedRules` requests, specify the value of
    # `NextMarker` from the previous response to get information about
    # another batch of `Rules`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `Rules` that you want AWS WAF to return for
    # this request. If you have more `Rules` than the number that you
    # specify for `Limit`, the response includes a `NextMarker` value that
    # you can use to get another batch of `Rules`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRateBasedRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `Rules` than the number that you specified for
    # `Limit` in the request, the response includes a `NextMarker` value. To
    # list more `Rules`, submit another `ListRateBasedRules` request, and
    # specify the `NextMarker` value from the response in the `NextMarker`
    # value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of RuleSummary objects.
    member rules : ::Array(AWS::WAFRegional::RuleSummary), "Rules"

    define_shape_methods
  end

  class ListRegexMatchSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `RegexMatchSet`
    # objects than the value of `Limit`, 			AWS WAF returns a `NextMarker`
    # value in the response that allows you to list another group of
    # `ByteMatchSets`. 			For the second and subsequent `ListRegexMatchSets`
    # requests, specify the value of `NextMarker` 			from the previous
    # response to get information about another batch of `RegexMatchSet`
    # objects.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `RegexMatchSet` objects that you want AWS WAF
    # to return for this request. If you have more 			`RegexMatchSet`
    # objects than the number you specify for `Limit`, the response includes
    # a 			`NextMarker` value that you can use to get another batch of
    # `RegexMatchSet` objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRegexMatchSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `RegexMatchSet` objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `RegexMatchSet` objects, submit
    # another 			`ListRegexMatchSets` request, and specify the `NextMarker`
    # value from the response in the 			`NextMarker` value in the next
    # request.
    member next_marker : ::String, "NextMarker"

    # An array of RegexMatchSetSummary objects.
    member regex_match_sets : ::Array(AWS::WAFRegional::RegexMatchSetSummary), "RegexMatchSets"

    define_shape_methods
  end

  class ListRegexPatternSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `RegexPatternSet`
    # objects than the value of `Limit`, 			AWS WAF returns a `NextMarker`
    # value in the response that allows you to list another group of
    # `RegexPatternSet` objects. 			For the second and subsequent
    # `ListRegexPatternSets` requests, specify the value of `NextMarker`
    # 			from the previous response to get information about another batch
    # of `RegexPatternSet` objects.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `RegexPatternSet` objects that you want AWS
    # WAF to return for this request. If you have more 			`RegexPatternSet`
    # objects than the number you specify for `Limit`, the response includes
    # a 			`NextMarker` value that you can use to get another batch of
    # `RegexPatternSet` objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRegexPatternSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `RegexPatternSet` objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `RegexPatternSet` objects, submit
    # another 			`ListRegexPatternSets` request, and specify the
    # `NextMarker` value from the response in the 			`NextMarker` value in
    # the next request.
    member next_marker : ::String, "NextMarker"

    # An array of RegexPatternSetSummary objects.
    member regex_pattern_sets : ::Array(AWS::WAFRegional::RegexPatternSetSummary), "RegexPatternSets"

    define_shape_methods
  end

  class ListResourcesForWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier (ID) of the web ACL for which to list the
    # associated resources.
    member web_acl_id : ::String, "WebACLId", required: true

    # The type of resource to list, either an application load balancer or
    # Amazon API Gateway.
    member resource_type : (AWS::WAFRegional::ResourceType | ::String), "ResourceType", converter: AWS::WAFRegional::Converters::ResourceType

    define_shape_methods
  end

  class ListResourcesForWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of ARNs (Amazon Resource Names) of the resources associated
    # with the specified web ACL. An array with zero elements is returned if
    # there are no resources associated with the web ACL.
    member resource_arns : ::Array(::String), "ResourceArns"

    define_shape_methods
  end

  class ListRuleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `RuleGroups` than
    # the value of `Limit`, AWS WAF returns a `NextMarker` value in the
    # response that allows you to list another group of `RuleGroups`. For
    # the second and subsequent `ListRuleGroups` requests, specify the value
    # of `NextMarker` from the previous response to get information about
    # another batch of `RuleGroups`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `RuleGroups` that you want AWS WAF to return
    # for this request. If you have more `RuleGroups` than the number that
    # you specify for `Limit`, the response includes a `NextMarker` value
    # that you can use to get another batch of `RuleGroups`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRuleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `RuleGroups` than the number that you specified for
    # `Limit` in the request, the response includes a `NextMarker` value. To
    # list more `RuleGroups`, submit another `ListRuleGroups` request, and
    # specify the `NextMarker` value from the response in the `NextMarker`
    # value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of RuleGroup objects.
    member rule_groups : ::Array(AWS::WAFRegional::RuleGroupSummary), "RuleGroups"

    define_shape_methods
  end

  class ListRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `Rules` than the
    # value of `Limit`, 			AWS WAF returns a `NextMarker` value in the
    # response that allows you to list another group of `Rules`. 			For the
    # second and subsequent `ListRules` requests, specify the value of
    # `NextMarker` 			from the previous response to get information about
    # another batch of `Rules`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `Rules` that you want AWS WAF to return for
    # this request. If you have more 			`Rules` than the number that you
    # specify for `Limit`, the response includes a 			`NextMarker` value
    # that you can use to get another batch of `Rules`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `Rules` than the number that you specified for
    # `Limit` in the request, 			the response includes a `NextMarker` value.
    # To list more `Rules`, submit another 			`ListRules` request, and
    # specify the `NextMarker` value from the response in the
    # 			`NextMarker` value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of RuleSummary objects.
    member rules : ::Array(AWS::WAFRegional::RuleSummary), "Rules"

    define_shape_methods
  end

  class ListSizeConstraintSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more
    # `SizeConstraintSets` than the value of `Limit`, 			AWS WAF returns a
    # `NextMarker` value in the response that allows you to list another
    # group of `SizeConstraintSets`. 			For the second and subsequent
    # `ListSizeConstraintSets` requests, specify the value of `NextMarker`
    # 			from the previous response to get information about another batch
    # of `SizeConstraintSets`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `SizeConstraintSet` objects that you want AWS
    # WAF to return for this request. If you have more
    # 			`SizeConstraintSets` objects than the number you specify for
    # `Limit`, the response includes a 			`NextMarker` value that you can
    # use to get another batch of `SizeConstraintSet` objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListSizeConstraintSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `SizeConstraintSet` objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `SizeConstraintSet` objects, submit
    # another 			`ListSizeConstraintSets` request, and specify the
    # `NextMarker` value from the response in the 			`NextMarker` value in
    # the next request.
    member next_marker : ::String, "NextMarker"

    # An array of SizeConstraintSetSummary objects.
    member size_constraint_sets : ::Array(AWS::WAFRegional::SizeConstraintSetSummary), "SizeConstraintSets"

    define_shape_methods
  end

  # A request to list the SqlInjectionMatchSet objects created by the
  # current AWS account.
  class ListSqlInjectionMatchSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more
    # SqlInjectionMatchSet objects than the value of 			`Limit`, AWS WAF
    # returns a `NextMarker` value in the response that allows you to list
    # another group of 			`SqlInjectionMatchSets`. For the second and
    # subsequent `ListSqlInjectionMatchSets` requests, specify the 			value
    # of `NextMarker` from the previous response to get information about
    # another batch of `SqlInjectionMatchSets`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of SqlInjectionMatchSet objects that you want AWS
    # WAF to return for this request. If you have more
    # 			`SqlInjectionMatchSet` objects than the number you specify for
    # `Limit`, the response includes a 			`NextMarker` value that you can
    # use to get another batch of `Rules`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # The response to a ListSqlInjectionMatchSets request.
  class ListSqlInjectionMatchSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more SqlInjectionMatchSet objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `SqlInjectionMatchSet` objects,
    # submit another 			`ListSqlInjectionMatchSets` request, and specify the
    # `NextMarker` value from the response in the 			`NextMarker` value in
    # the next request.
    member next_marker : ::String, "NextMarker"

    # An array of SqlInjectionMatchSetSummary objects.
    member sql_injection_match_sets : ::Array(AWS::WAFRegional::SqlInjectionMatchSetSummary), "SqlInjectionMatchSets"

    define_shape_methods
  end

  class ListSubscribedRuleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more
    # `ByteMatchSets`subscribed rule groups than the value of `Limit`,
    # 			AWS WAF returns a `NextMarker` value in the response that allows
    # you to list another group of subscribed rule groups. 			For the second
    # and subsequent `ListSubscribedRuleGroupsRequest` requests, specify the
    # value of `NextMarker` 			from the previous response to get information
    # about another batch of subscribed rule groups.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of subscribed rule groups that you want AWS WAF
    # to return for this request. If you have more 			objects than the
    # number you specify for `Limit`, the response includes a
    # 			`NextMarker` value that you can use to get another batch of
    # objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListSubscribedRuleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more objects than the number that you specified for
    # `Limit` in the request, 			the response includes a `NextMarker` value.
    # To list more objects, submit another 			`ListSubscribedRuleGroups`
    # request, and specify the `NextMarker` value from the response in the
    # 			`NextMarker` value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of RuleGroup objects.
    member rule_groups : ::Array(AWS::WAFRegional::SubscribedRuleGroupSummary), "RuleGroups"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_marker : ::String, "NextMarker"

    member limit : ::Int32, "Limit"

    # **Required.**
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_marker : ::String, "NextMarker"

    member tag_info_for_resource : AWS::WAFRegional::TagInfoForResource, "TagInfoForResource"

    define_shape_methods
  end

  class ListWebACLsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more `WebACL` objects
    # than the number that you specify 			for `Limit`, AWS WAF returns a
    # `NextMarker` value in the response that allows you to list another
    # group of 			`WebACL` objects. For the second and subsequent
    # `ListWebACLs` requests, specify the value of `NextMarker` 			from the
    # previous response to get information about another batch of `WebACL`
    # objects.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of `WebACL` objects that you want AWS WAF to
    # return for this request. If you have more 			`WebACL` objects than the
    # number that you specify for `Limit`, the response includes a
    # 			`NextMarker` value that you can use to get another batch of
    # `WebACL` objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListWebACLsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more `WebACL` objects than the number that you specified
    # for `Limit` in the request, 			the response includes a `NextMarker`
    # value. To list more `WebACL` objects, submit another 			`ListWebACLs`
    # request, and specify the `NextMarker` value from the response in the
    # 			`NextMarker` value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of WebACLSummary objects.
    member web_ac_ls : ::Array(AWS::WAFRegional::WebACLSummary), "WebACLs"

    define_shape_methods
  end

  # A request to list the XssMatchSet objects created by the current AWS
  # account.
  class ListXssMatchSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a value for `Limit` and you have more XssMatchSet
    # objects than the value of 			`Limit`, AWS WAF returns a `NextMarker`
    # value in the response that allows you to list another group of
    # 			`XssMatchSets`. For the second and subsequent `ListXssMatchSets`
    # requests, specify the 			value of `NextMarker` from the previous
    # response to get information about another batch of `XssMatchSets`.
    member next_marker : ::String, "NextMarker"

    # Specifies the number of XssMatchSet objects that you want AWS WAF to
    # return for this request. If you have more 			`XssMatchSet` objects
    # than the number you specify for `Limit`, the response includes a
    # 			`NextMarker` value that you can use to get another batch of
    # `Rules`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # The response to a ListXssMatchSets request.
  class ListXssMatchSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you have more XssMatchSet objects than the number that you
    # specified for `Limit` in the request, 			the response includes a
    # `NextMarker` value. To list more `XssMatchSet` objects, submit another
    # 			`ListXssMatchSets` request, and specify the `NextMarker` value from
    # the response in the 			`NextMarker` value in the next request.
    member next_marker : ::String, "NextMarker"

    # An array of XssMatchSetSummary objects.
    member xss_match_sets : ::Array(AWS::WAFRegional::XssMatchSetSummary), "XssMatchSets"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The Amazon Kinesis Data Firehose, `RedactedFields` information, and the
  # web ACL Amazon Resource Name (ARN).
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL that you want to
    # associate with `LogDestinationConfigs`.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An array of Amazon Kinesis Data Firehose ARNs.
    member log_destination_configs : ::Array(::String), "LogDestinationConfigs", required: true

    # The parts of the request that you want redacted from the logs. For
    # example, if you redact the cookie field, the cookie field in the
    # firehose will be `xxx`.
    member redacted_fields : ::Array(AWS::WAFRegional::FieldToMatch), "RedactedFields"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::MatchFieldType, MatchFieldType,
    {Uri, "URI", ""},
    {QueryString, "QUERY_STRING", ""},
    {Header, "HEADER", ""},
    {Method, "METHOD", ""},
    {Body, "BODY", ""},
    {SingleQueryArg, "SINGLE_QUERY_ARG", ""},
    {AllQueryArgs, "ALL_QUERY_ARGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::MigrationErrorType, MigrationErrorType,
    {EntityNotSupported, "ENTITY_NOT_SUPPORTED", ""},
    {EntityNotFound, "ENTITY_NOT_FOUND", ""},
    {S3BucketNoPermission, "S3_BUCKET_NO_PERMISSION", ""},
    {S3BucketNotAccessible, "S3_BUCKET_NOT_ACCESSIBLE", ""},
    {S3BucketNotFound, "S3_BUCKET_NOT_FOUND", ""},
    {S3BucketInvalidRegion, "S3_BUCKET_INVALID_REGION", ""},
    {S3InternalError, "S3_INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::ParameterExceptionField, ParameterExceptionField,
    {ChangeAction, "CHANGE_ACTION", ""},
    {WafAction, "WAF_ACTION", ""},
    {WafOverrideAction, "WAF_OVERRIDE_ACTION", ""},
    {PredicateType, "PREDICATE_TYPE", ""},
    {IpsetType, "IPSET_TYPE", ""},
    {ByteMatchFieldType, "BYTE_MATCH_FIELD_TYPE", ""},
    {SqlInjectionMatchFieldType, "SQL_INJECTION_MATCH_FIELD_TYPE", ""},
    {ByteMatchTextTransformation, "BYTE_MATCH_TEXT_TRANSFORMATION", ""},
    {ByteMatchPositionalConstraint, "BYTE_MATCH_POSITIONAL_CONSTRAINT", ""},
    {SizeConstraintComparisonOperator, "SIZE_CONSTRAINT_COMPARISON_OPERATOR", ""},
    {GeoMatchLocationType, "GEO_MATCH_LOCATION_TYPE", ""},
    {GeoMatchLocationValue, "GEO_MATCH_LOCATION_VALUE", ""},
    {RateKey, "RATE_KEY", ""},
    {RuleType, "RULE_TYPE", ""},
    {NextMarker, "NEXT_MARKER", ""},
    {ResourceArn, "RESOURCE_ARN", ""},
    {Tags, "TAGS", ""},
    {TagKeys, "TAG_KEYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::ParameterExceptionReason, ParameterExceptionReason,
    {InvalidOption, "INVALID_OPTION", ""},
    {IllegalCombination, "ILLEGAL_COMBINATION", ""},
    {IllegalArgument, "ILLEGAL_ARGUMENT", ""},
    {InvalidTagKey, "INVALID_TAG_KEY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::PositionalConstraint, PositionalConstraint,
    {Exactly, "EXACTLY", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
    {ContainsWord, "CONTAINS_WORD", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the ByteMatchSet, IPSet, SqlInjectionMatchSet, XssMatchSet,
  # RegexMatchSet, GeoMatchSet, and SizeConstraintSet objects 			that you
  # want to add to a `Rule` and, for each object, indicates whether you want
  # to negate the settings, for example, requests that do 			NOT originate
  # from the IP address 192.0.2.44.
  class Predicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Set `Negated` to `False` if you want AWS WAF to allow, block, or count
    # requests based on the settings in the 		 specified ByteMatchSet,
    # IPSet, SqlInjectionMatchSet, XssMatchSet, RegexMatchSet, GeoMatchSet,
    # or SizeConstraintSet. 			For example, if an `IPSet` includes the IP
    # address `192.0.2.44`, AWS WAF will allow or block requests based on
    # that IP address.
    #
    # Set `Negated` to `True` if you want AWS WAF to allow or block a
    # request based on the negation 		 of the settings in the ByteMatchSet,
    # IPSet, SqlInjectionMatchSet, XssMatchSet, RegexMatchSet, GeoMatchSet,
    # or SizeConstraintSet. 			For example, if an `IPSet` includes the IP
    # address `192.0.2.44`, AWS WAF will allow, block, or count requests
    # based on 			all IP addresses *except* `192.0.2.44`.
    member negated : ::Bool, "Negated", required: true

    # **Required.**
    # The type of predicate in a `Rule`, such as `ByteMatch` or `IPSet`.
    member type_ : (AWS::WAFRegional::PredicateType | ::String), "Type", converter: AWS::WAFRegional::Converters::PredicateType, required: true

    # **Required.**
    # A unique identifier for a predicate in a `Rule`, such as
    # `ByteMatchSetId` or `IPSetId`. 			The ID is returned by the
    # corresponding `Create` or `List` command.
    member data_id : ::String, "DataId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::PredicateType, PredicateType,
    {IpMatch, "IPMatch", ""},
    {ByteMatch, "ByteMatch", ""},
    {SqlInjectionMatch, "SqlInjectionMatch", ""},
    {GeoMatch, "GeoMatch", ""},
    {SizeConstraint, "SizeConstraint", ""},
    {XssMatch, "XssMatch", ""},
    {RegexMatch, "RegexMatch", ""},
  )

  class PutLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Kinesis Data Firehose that contains the inspected traffic
    # information, the redacted fields details, and the Amazon Resource Name
    # (ARN) of the web ACL to monitor.
    #
    # **Note:**
    #
    # When specifying `Type` in `RedactedFields`, you must use one of the
    # following values: `URI`, `QUERY_STRING`, `HEADER`, or `METHOD`.
    member logging_configuration : AWS::WAFRegional::LoggingConfiguration, "LoggingConfiguration", required: true

    define_shape_methods
  end

  class PutLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The LoggingConfiguration that you submitted in the request.
    member logging_configuration : AWS::WAFRegional::LoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class PutPermissionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the RuleGroup to which you want to
    # attach the policy.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The policy to attach to the specified RuleGroup.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutPermissionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A `RateBasedRule` is identical to a regular Rule, with one addition: a
  # `RateBasedRule` counts the number of requests that arrive from a
  # specified IP address every five minutes. For example, based on recent
  # requests that you've seen from an attacker, you might create a
  # `RateBasedRule` that includes the following conditions:
  #
  # - The requests come from 192.0.2.44.
  # - They contain the value `BadBot` in the `User-Agent` header.
  #
  # In the rule, you also define the rate limit as 1,000.
  #
  # Requests that meet both of these conditions and exceed 1,000 requests
  # every five minutes trigger the rule's action (block or count), which is
  # defined in the web ACL.
  class RateBasedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `RateBasedRule`. You use `RuleId` to get
    # more information about a `RateBasedRule` (see GetRateBasedRule),
    # update a `RateBasedRule` (see UpdateRateBasedRule), insert a
    # `RateBasedRule` into a `WebACL` or delete one from a `WebACL` (see
    # UpdateWebACL), or delete a `RateBasedRule` from AWS WAF (see
    # DeleteRateBasedRule).
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The `Predicates` object contains one `Predicate` element for each
    # ByteMatchSet, IPSet, or SqlInjectionMatchSet object that you want to
    # include in a `RateBasedRule`.
    member match_predicates : ::Array(AWS::WAFRegional::Predicate), "MatchPredicates", required: true

    # **Required.**
    # The field that AWS WAF uses to determine if requests are likely
    # arriving from single source and thus subject to rate monitoring. The
    # only valid value for `RateKey` is `IP`. `IP` indicates that requests
    # arriving from the same IP address are subject to the `RateLimit` that
    # is specified in the `RateBasedRule`.
    member rate_key : (AWS::WAFRegional::RateKey | ::String), "RateKey", converter: AWS::WAFRegional::Converters::RateKey, required: true

    # **Required.**
    # The maximum number of requests, which have an identical value in the
    # field specified by the `RateKey`, allowed in a five-minute period. If
    # the number of requests exceeds the `RateLimit` and the other
    # predicates specified in the rule are also met, AWS WAF triggers the
    # action that is specified for this rule.
    member rate_limit : ::Int64, "RateLimit", required: true

    # A friendly name or description for a `RateBasedRule`. You can't change
    # the name of a `RateBasedRule` after you create it.
    member name : ::String, "Name"

    # A friendly name or description for the metrics for a `RateBasedRule`.
    # The name can contain only alphanumeric characters (A-Z, a-z, 0-9),
    # with maximum length 128 and minimum length one. It can't contain
    # whitespace or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change the name of the metric after you
    # create the `RateBasedRule`.
    member metric_name : ::String, "MetricName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::RateKey, RateKey,
    {Ip, "IP", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # In a GetRegexMatchSet request, `RegexMatchSet` is a complex type that
  # contains the `RegexMatchSetId` and 			`Name` of a `RegexMatchSet`, and
  # the values that you specified when you updated the `RegexMatchSet`.
  #
  # The values are contained in a `RegexMatchTuple` object, which specify
  # the parts of web requests that you want AWS WAF to inspect and the
  # values that you want AWS WAF to search for. If a `RegexMatchSet`
  # contains more than one 			`RegexMatchTuple` object, a request needs to
  # match the settings in only one `ByteMatchTuple` 			to be considered a
  # match.
  class RegexMatchSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `RegexMatchSetId` for a `RegexMatchSet`. You use `RegexMatchSetId`
    # to get information about a 			`RegexMatchSet` (see GetRegexMatchSet),
    # update a `RegexMatchSet` (see UpdateRegexMatchSet), 			insert a
    # `RegexMatchSet` into a `Rule` or delete one from a `Rule` (see
    # UpdateRule), and 			delete a `RegexMatchSet` from AWS WAF (see
    # DeleteRegexMatchSet).
    #
    # `RegexMatchSetId` is returned by CreateRegexMatchSet and by
    # ListRegexMatchSets.
    member regex_match_set_id : ::String, "RegexMatchSetId"

    # A friendly name or description of the RegexMatchSet. You can't change
    # `Name` after you create a 			`RegexMatchSet`.
    member name : ::String, "Name"

    # Contains an array of RegexMatchTuple objects. Each `RegexMatchTuple`
    # 				object contains:
    #
    # - The part of a web request that you want AWS WAF to inspect, such as
    #   a query string or the value of the `User-Agent` header.
    # - The identifier of the pattern (a regular expression) that you want
    #   AWS WAF to look for. For more information, see RegexPatternSet.
    # - Whether to perform any conversions on the request, such as
    #   converting it to lowercase, before inspecting it for the specified
    #   string.
    member regex_match_tuples : ::Array(AWS::WAFRegional::RegexMatchTuple), "RegexMatchTuples"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Returned by ListRegexMatchSets. Each `RegexMatchSetSummary` object
  # includes the `Name` and 			`RegexMatchSetId` for one RegexMatchSet.
  class RegexMatchSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexMatchSetId` for a `RegexMatchSet`. You use `RegexMatchSetId`
    # to get information about a `RegexMatchSet`, 			update a
    # `RegexMatchSet`, remove a `RegexMatchSet` from a `Rule`, and delete a
    # `RegexMatchSet` from AWS WAF.
    #
    # `RegexMatchSetId` is returned by CreateRegexMatchSet and by
    # ListRegexMatchSets.
    member regex_match_set_id : ::String, "RegexMatchSetId", required: true

    # **Required.**
    # A friendly name or description of the RegexMatchSet. You can't change
    # `Name` after you create a `RegexMatchSet`.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # In an UpdateRegexMatchSet request, `RegexMatchSetUpdate` specifies
  # whether to insert or delete a RegexMatchTuple and includes the settings
  # for the `RegexMatchTuple`.
  class RegexMatchSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to insert or delete a RegexMatchTuple.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # Information about the part of a web request that you want AWS WAF to
    # inspect and the identifier of the regular expression (regex) pattern
    # that you want AWS WAF to search for. If you specify `DELETE` for the
    # value of `Action`, the `RegexMatchTuple` values must exactly match the
    # values in the `RegexMatchTuple` that you want to delete from the
    # `RegexMatchSet`.
    member regex_match_tuple : AWS::WAFRegional::RegexMatchTuple, "RegexMatchTuple", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The regular expression pattern that you want AWS WAF to search for in
  # web requests, the location in requests that you want AWS WAF to search,
  # and other settings. Each `RegexMatchTuple` object contains:
  #
  # - The part of a web request that you want AWS WAF to inspect, such as a
  #   query string or the value of the `User-Agent` header.
  # - The identifier of the pattern (a regular expression) that you want AWS
  #   WAF to look for. For more information, see RegexPatternSet.
  # - Whether to perform any conversions on the request, such as converting
  #   it to lowercase, before inspecting it for the specified string.
  class RegexMatchTuple
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies where in a web request to look for the `RegexPatternSet`.
    member field_to_match : AWS::WAFRegional::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass AWS WAF. 			If
    # you specify a transformation, AWS WAF performs the transformation on
    # `RegexPatternSet` before inspecting a request for a match.
    #
    # You can only specify a single type of TextTransformation.
    #
    # **CMD_LINE**
    #
    # When you're concerned that attackers are injecting an operating system
    # commandline command and using unusual formatting to disguise some or
    # all of the command, use this option to perform the following
    # transformations:
    #
    # - Delete the following characters: \ " ' ^
    # - Delete spaces before the following characters: / (
    # - Replace the following characters with a space: , ;
    # - Replace multiple spaces with one space
    # - Convert uppercase letters (A-Z) to lowercase (a-z)
    #
    # **COMPRESS_WHITE_SPACE**
    #
    # Use this option to replace the following characters with a space
    # character (decimal 32):
    #
    # - \f, formfeed, decimal 12
    # - \t, tab, decimal 9
    # - \n, newline, decimal 10
    # - \r, carriage return, decimal 13
    # - \v, vertical tab, decimal 11
    # - non-breaking space, decimal 160
    #
    # `COMPRESS_WHITE_SPACE` also replaces multiple spaces with one space.
    #
    # **HTML_ENTITY_DECODE**
    #
    # Use this option to replace HTML-encoded characters with unencoded
    # characters. `HTML_ENTITY_DECODE` performs 			the following operations:
    #
    # - Replaces `(ampersand)quot;` with `"`
    # - Replaces `(ampersand)nbsp;` with a non-breaking space, decimal 160
    # - Replaces `(ampersand)lt;` with a "less than" symbol
    # - Replaces `(ampersand)gt;` with `>`
    # - Replaces characters that are represented in hexadecimal format,
    #   `(ampersand)#xhhhh;`, with the corresponding characters
    # - Replaces characters that are represented in decimal format,
    #   `(ampersand)#nnnn;`, with the corresponding characters
    #
    # **LOWERCASE**
    #
    # Use this option to convert uppercase letters (A-Z) to lowercase (a-z).
    #
    # **URL_DECODE**
    #
    # Use this option to decode a URL-encoded value.
    #
    # **NONE**
    #
    # Specify `NONE` if you don't want to perform any text transformations.
    member text_transformation : (AWS::WAFRegional::TextTransformation | ::String), "TextTransformation", converter: AWS::WAFRegional::Converters::TextTransformation, required: true

    # **Required.**
    # The `RegexPatternSetId` for a `RegexPatternSet`. You use
    # `RegexPatternSetId` to get information about a 			`RegexPatternSet`
    # (see GetRegexPatternSet), update a `RegexPatternSet` (see
    # UpdateRegexPatternSet), 			insert a `RegexPatternSet` into a
    # `RegexMatchSet` or delete one from a `RegexMatchSet` (see
    # UpdateRegexMatchSet), and 			delete an `RegexPatternSet` from AWS WAF
    # (see DeleteRegexPatternSet).
    #
    # 		 `RegexPatternSetId` is returned by CreateRegexPatternSet and by
    # ListRegexPatternSets.
    member regex_pattern_set_id : ::String, "RegexPatternSetId", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The `RegexPatternSet` specifies the regular expression (regex) pattern
  # that you want AWS WAF to search for, such as `B[a@]dB[o0]t`. You can
  # then configure AWS WAF to reject those requests.
  class RegexPatternSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the `RegexPatternSet`. You use `RegexPatternSetId`
    # to get information about a `RegexPatternSet`, update a
    # `RegexPatternSet`, remove a `RegexPatternSet` from a `RegexMatchSet`,
    # and delete a `RegexPatternSet` from AWS WAF.
    #
    # `RegexMatchSetId` is returned by CreateRegexPatternSet and by
    # ListRegexPatternSets.
    member regex_pattern_set_id : ::String, "RegexPatternSetId", required: true

    # **Required.**
    # Specifies the regular expression (regex) patterns that you want AWS
    # WAF to search for, such as `B[a@]dB[o0]t`.
    member regex_pattern_strings : ::Array(::String), "RegexPatternStrings", required: true

    # A friendly name or description of the RegexPatternSet. You can't
    # change `Name` after you create a `RegexPatternSet`.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Returned by ListRegexPatternSets. Each `RegexPatternSetSummary` object
  # includes the `Name` and `RegexPatternSetId` for one RegexPatternSet.
  class RegexPatternSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexPatternSetId` for a `RegexPatternSet`. You use
    # `RegexPatternSetId` to get information about a `RegexPatternSet`,
    # update a `RegexPatternSet`, remove a `RegexPatternSet` from a
    # `RegexMatchSet`, and delete a `RegexPatternSet` from AWS WAF.
    #
    # `RegexPatternSetId` is returned by CreateRegexPatternSet and by
    # ListRegexPatternSets.
    member regex_pattern_set_id : ::String, "RegexPatternSetId", required: true

    # **Required.**
    # A friendly name or description of the RegexPatternSet. You can't
    # change `Name` after you create a `RegexPatternSet`.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # In an UpdateRegexPatternSet request, `RegexPatternSetUpdate` specifies
  # whether to insert or delete a `RegexPatternString` and includes the
  # settings for the `RegexPatternString`.
  class RegexPatternSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to insert or delete a `RegexPatternString`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # Specifies the regular expression (regex) pattern that you want AWS WAF
    # to search for, such as `B[a@]dB[o0]t`.
    member regex_pattern_string : ::String, "RegexPatternString", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::ResourceType, ResourceType,
    {ApplicationLoadBalancer, "APPLICATION_LOAD_BALANCER", ""},
    {ApiGateway, "API_GATEWAY", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A combination of ByteMatchSet, IPSet, and/or SqlInjectionMatchSet
  # objects that identify the web requests that you 			want to allow, block,
  # or count. For example, you might create a `Rule` that includes the
  # following predicates:
  #
  # - An `IPSet` that causes AWS WAF to search for web requests that
  #   originate from the IP address `192.0.2.44`
  # - A `ByteMatchSet` that causes AWS WAF to search for web requests for
  #   which the value of the `User-Agent` header is `BadBot`.
  #
  # To match the settings in this `Rule`, a request must originate from
  # `192.0.2.44` AND include a `User-Agent` 			header for which the value is
  # `BadBot`.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `Rule`. You use `RuleId` to get more
    # information about a `Rule` (see GetRule), 			update a `Rule` (see
    # UpdateRule), insert a `Rule` into a `WebACL` or delete a 			one from a
    # `WebACL` (see UpdateWebACL), or delete a `Rule` from AWS WAF (see
    # DeleteRule).
    #
    # `RuleId` is returned by CreateRule and by ListRules.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The `Predicates` object contains one `Predicate` element for each
    # ByteMatchSet, IPSet, or 			SqlInjectionMatchSet object that you want
    # to include in a `Rule`.
    member predicates : ::Array(AWS::WAFRegional::Predicate), "Predicates", required: true

    # The friendly name or description for the `Rule`. You can't change the
    # name of a `Rule` after you create it.
    member name : ::String, "Name"

    # A friendly name or description for the metrics for this `Rule`. The
    # name can contain only alphanumeric characters (A-Z, a-z, 0-9), with
    # maximum length 128 and minimum length one. It can't contain whitespace
    # or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change `MetricName` after you create the
    # `Rule`.
    member metric_name : ::String, "MetricName"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A collection of predefined rules that you can add to a web ACL.
  #
  # Rule groups are subject to the following limits:
  #
  # - Three rule groups per account. You can request an increase to this
  #   limit by contacting customer support.
  # - One rule group per web ACL.
  # - Ten rules per rule group.
  class RuleGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `RuleGroup`. You use `RuleGroupId` to get
    # more information about a `RuleGroup` (see GetRuleGroup), update a
    # `RuleGroup` (see UpdateRuleGroup), insert a `RuleGroup` into a
    # `WebACL` or delete a one from a `WebACL` (see UpdateWebACL), or delete
    # a `RuleGroup` from AWS WAF (see DeleteRuleGroup).
    #
    # `RuleGroupId` is returned by CreateRuleGroup and by ListRuleGroups.
    member rule_group_id : ::String, "RuleGroupId", required: true

    # The friendly name or description for the `RuleGroup`. You can't change
    # the name of a `RuleGroup` after you create it.
    member name : ::String, "Name"

    # A friendly name or description for the metrics for this `RuleGroup`.
    # The name can contain only alphanumeric characters (A-Z, a-z, 0-9),
    # with maximum length 128 and minimum length one. It can't contain
    # whitespace or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change the name of the metric after you
    # create the `RuleGroup`.
    member metric_name : ::String, "MetricName"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains the identifier and the friendly name or description of the
  # `RuleGroup`.
  class RuleGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `RuleGroup`. You use `RuleGroupId` to get
    # more information about a `RuleGroup` (see GetRuleGroup), update a
    # `RuleGroup` (see UpdateRuleGroup), insert a `RuleGroup` into a
    # `WebACL` or delete one from a `WebACL` (see UpdateWebACL), or delete a
    # `RuleGroup` from AWS WAF (see DeleteRuleGroup).
    #
    # `RuleGroupId` is returned by CreateRuleGroup and by ListRuleGroups.
    member rule_group_id : ::String, "RuleGroupId", required: true

    # **Required.**
    # A friendly name or description of the RuleGroup. You can't change the
    # name of a `RuleGroup` after you create it.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies an `ActivatedRule` and indicates whether you want to add it to
  # a `RuleGroup` or delete it from a `RuleGroup`.
  class RuleGroupUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify `INSERT` to add an `ActivatedRule` to a `RuleGroup`. Use
    # `DELETE` to remove an `ActivatedRule` from a `RuleGroup`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # The `ActivatedRule` object specifies a `Rule` that you want to insert
    # or delete, the priority of the `Rule` in the `WebACL`, and the action
    # that you want AWS WAF to take when a web request matches the `Rule`
    # (`ALLOW`, `BLOCK`, or `COUNT`).
    member activated_rule : AWS::WAFRegional::ActivatedRule, "ActivatedRule", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains the identifier and the friendly name or description of the
  # `Rule`.
  class RuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `Rule`. You use `RuleId` to get more
    # information about a `Rule` (see GetRule), 			update a `Rule` (see
    # UpdateRule), insert a `Rule` into a `WebACL` or delete 			one from a
    # `WebACL` (see UpdateWebACL), or delete a `Rule` from AWS WAF (see
    # DeleteRule).
    #
    # `RuleId` is returned by CreateRule and by ListRules.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # A friendly name or description of the Rule. You can't change the name
    # of a `Rule` after you create it.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies a `Predicate` (such as an `IPSet`) and indicates whether you
  # want to add it to a 			`Rule` or delete it from a `Rule`.
  class RuleUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify `INSERT` to add a `Predicate` to a `Rule`. Use `DELETE` to
    # remove a 			`Predicate` from a `Rule`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # The ID of the `Predicate` (such as an `IPSet`) that you want to add to
    # a `Rule`.
    member predicate : AWS::WAFRegional::Predicate, "Predicate", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The response from a GetSampledRequests request includes a
  # `SampledHTTPRequests` complex type that 			appears as `SampledRequests`
  # in the response syntax. `SampledHTTPRequests` contains one
  # 			`SampledHTTPRequest` object for each web request that is returned by
  # `GetSampledRequests`.
  class SampledHTTPRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A complex type that contains detailed information about the request.
    member request : AWS::WAFRegional::HTTPRequest, "Request", required: true

    # **Required.**
    # A value that indicates how one result in the response relates
    # proportionally to other results in the response. 			A result that has
    # a weight of `2` represents roughly twice as many CloudFront web
    # requests as a result 			that has a weight of `1`.
    member weight : ::Int64, "Weight", default: 0_i64, required: true

    # The time at which AWS WAF received the request from your AWS resource,
    # in Unix time format (in seconds).
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The action for the `Rule` that the request matched: `ALLOW`, `BLOCK`,
    # or `COUNT`.
    member action : ::String, "Action"

    # This value is returned if the `GetSampledRequests` request specifies
    # the ID of a `RuleGroup` rather than the ID of an individual rule.
    # `RuleWithinRuleGroup` is the rule within the specified `RuleGroup`
    # that matched the request listed in the response.
    member rule_within_rule_group : ::String, "RuleWithinRuleGroup"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies a constraint on the size of a part of the web request. AWS WAF
  # uses the `Size`, `ComparisonOperator`, and `FieldToMatch` to build 			an
  # expression in the form of "`Size` `ComparisonOperator` size in bytes of
  # `FieldToMatch`". If that expression is true, the 			`SizeConstraint` is
  # considered to match.
  class SizeConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies where in a web request to look for the size constraint.
    member field_to_match : AWS::WAFRegional::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass AWS WAF. 			If
    # you specify a transformation, AWS WAF performs the transformation on
    # `FieldToMatch` before inspecting it for a match.
    #
    # You can only specify a single type of TextTransformation.
    #
    # Note that if you choose `BODY` for the value of `Type`, you must
    # choose `NONE` for `TextTransformation` 			because CloudFront forwards
    # only the first 8192 bytes for inspection.
    #
    # **NONE**
    #
    # Specify `NONE` if you don't want to perform any text transformations.
    #
    # **CMD_LINE**
    #
    # When you're concerned that attackers are injecting an operating system
    # command line command and using unusual formatting to disguise some or
    # all of the command, use this option to perform the following
    # transformations:
    #
    # - Delete the following characters: \ " ' ^
    # - Delete spaces before the following characters: / (
    # - Replace the following characters with a space: , ;
    # - Replace multiple spaces with one space
    # - Convert uppercase letters (A-Z) to lowercase (a-z)
    #
    # **COMPRESS_WHITE_SPACE**
    #
    # Use this option to replace the following characters with a space
    # character (decimal 32):
    #
    # - \f, formfeed, decimal 12
    # - \t, tab, decimal 9
    # - \n, newline, decimal 10
    # - \r, carriage return, decimal 13
    # - \v, vertical tab, decimal 11
    # - non-breaking space, decimal 160
    #
    # `COMPRESS_WHITE_SPACE` also replaces multiple spaces with one space.
    #
    # **HTML_ENTITY_DECODE**
    #
    # Use this option to replace HTML-encoded characters with unencoded
    # characters. `HTML_ENTITY_DECODE` performs 			the following operations:
    #
    # - Replaces `(ampersand)quot;` with `"`
    # - Replaces `(ampersand)nbsp;` with a non-breaking space, decimal 160
    # - Replaces `(ampersand)lt;` with a "less than" symbol
    # - Replaces `(ampersand)gt;` with `>`
    # - Replaces characters that are represented in hexadecimal format,
    #   `(ampersand)#xhhhh;`, with the corresponding characters
    # - Replaces characters that are represented in decimal format,
    #   `(ampersand)#nnnn;`, with the corresponding characters
    #
    # **LOWERCASE**
    #
    # Use this option to convert uppercase letters (A-Z) to lowercase (a-z).
    #
    # **URL_DECODE**
    #
    # Use this option to decode a URL-encoded value.
    member text_transformation : (AWS::WAFRegional::TextTransformation | ::String), "TextTransformation", converter: AWS::WAFRegional::Converters::TextTransformation, required: true

    # **Required.**
    # The type of comparison you want AWS WAF to perform. AWS WAF uses this
    # in combination with the provided `Size` and `FieldToMatch` 			to build
    # an expression in the form of "`Size` `ComparisonOperator` size in
    # bytes of `FieldToMatch`". If that expression 			is true, the
    # `SizeConstraint` is considered to match.
    #
    # **EQ**: Used to test if the `Size` is equal to the size of the
    # `FieldToMatch`
    #
    # **NE**: Used to test if the `Size` is not equal to the size of the
    # `FieldToMatch`
    #
    # **LE**: Used to test if the `Size` is less than or equal to the size
    # of the `FieldToMatch`
    #
    # **LT**: Used to test if the `Size` is strictly less than the size of
    # the `FieldToMatch`
    #
    # **GE**: Used to test if the `Size` is greater than or equal to the
    # size of the `FieldToMatch`
    #
    # **GT**: Used to test if the `Size` is strictly greater than the size
    # of the `FieldToMatch`
    member comparison_operator : (AWS::WAFRegional::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::WAFRegional::Converters::ComparisonOperator, required: true

    # **Required.**
    # The size in bytes that you want AWS WAF to compare against the size of
    # the specified `FieldToMatch`. AWS WAF uses this in combination 			with
    # `ComparisonOperator` and `FieldToMatch` to build an expression in the
    # form of "`Size` `ComparisonOperator` size 			in bytes of
    # `FieldToMatch`". If that expression is true, the `SizeConstraint` is
    # considered to match.
    #
    # Valid values for size are 0 - 21474836480 bytes (0 - 20 GB).
    #
    # If you specify `URI` for the value of `Type`, the / in the URI counts
    # as one character. 			For example, the URI `/logo.jpg` is nine
    # characters long.
    member size : ::Int64, "Size", default: 0_i64, required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A complex type that contains `SizeConstraint` objects, which specify the
  # parts of web requests that you 			want AWS WAF to inspect the size of.
  # If a `SizeConstraintSet` contains more than one `SizeConstraint`
  # 			object, a request only needs to match one constraint to be considered
  # a match.
  class SizeConstraintSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `SizeConstraintSet`. You use
    # `SizeConstraintSetId` to get information about a
    # 			`SizeConstraintSet` (see GetSizeConstraintSet), update a
    # `SizeConstraintSet` 			(see UpdateSizeConstraintSet), insert a
    # `SizeConstraintSet` into a `Rule` or 			delete one from a `Rule` (see
    # UpdateRule), and delete a `SizeConstraintSet` from AWS WAF 			(see
    # DeleteSizeConstraintSet).
    #
    # `SizeConstraintSetId` is returned by CreateSizeConstraintSet and by
    # ListSizeConstraintSets.
    member size_constraint_set_id : ::String, "SizeConstraintSetId", required: true

    # **Required.**
    # Specifies the parts of web requests that you want to inspect the size
    # of.
    member size_constraints : ::Array(AWS::WAFRegional::SizeConstraint), "SizeConstraints", required: true

    # The name, if any, of the `SizeConstraintSet`.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The `Id` and `Name` of a `SizeConstraintSet`.
  class SizeConstraintSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `SizeConstraintSet`. You use
    # `SizeConstraintSetId` to get information about a
    # 			`SizeConstraintSet` (see GetSizeConstraintSet), update a
    # `SizeConstraintSet` 			(see UpdateSizeConstraintSet), insert a
    # `SizeConstraintSet` into a `Rule` or 			delete one from a `Rule` (see
    # UpdateRule), and delete a `SizeConstraintSet` from AWS WAF 			(see
    # DeleteSizeConstraintSet).
    #
    # `SizeConstraintSetId` is returned by CreateSizeConstraintSet and by
    # ListSizeConstraintSets.
    member size_constraint_set_id : ::String, "SizeConstraintSetId", required: true

    # **Required.**
    # The name of the `SizeConstraintSet`, if any.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the part of a web request that you want to inspect the size of
  # and indicates whether you want to 			add the specification to a
  # SizeConstraintSet or delete it from a `SizeConstraintSet`.
  class SizeConstraintSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify `INSERT` to add a SizeConstraintSetUpdate to a
    # SizeConstraintSet. 			Use `DELETE` to remove a
    # `SizeConstraintSetUpdate` from a `SizeConstraintSet`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # Specifies a constraint on the size of a part of the web request. AWS
    # WAF uses the `Size`, `ComparisonOperator`, and `FieldToMatch` to build
    # 			an expression in the form of "`Size` `ComparisonOperator` size in
    # bytes of `FieldToMatch`". If that expression is true, the
    # 			`SizeConstraint` is considered to match.
    member size_constraint : AWS::WAFRegional::SizeConstraint, "SizeConstraint", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A complex type that contains `SqlInjectionMatchTuple` objects, which
  # specify the parts of web requests that you 			want AWS WAF to inspect
  # for snippets of malicious SQL code and, if you want AWS WAF to inspect a
  # header, the name of the header. If a 			`SqlInjectionMatchSet` contains
  # more than one `SqlInjectionMatchTuple` object, a request needs to
  # 			include snippets of SQL code in only one of the specified parts of
  # the request to be considered a match.
  class SqlInjectionMatchSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `SqlInjectionMatchSet`. You use
    # `SqlInjectionMatchSetId` to get information about a
    # 			`SqlInjectionMatchSet` (see GetSqlInjectionMatchSet), update a
    # `SqlInjectionMatchSet` 			(see UpdateSqlInjectionMatchSet), insert a
    # `SqlInjectionMatchSet` into a `Rule` or 			delete one from a `Rule`
    # (see UpdateRule), and delete a `SqlInjectionMatchSet` from AWS WAF
    # 			(see DeleteSqlInjectionMatchSet).
    #
    # `SqlInjectionMatchSetId` is returned by CreateSqlInjectionMatchSet and
    # by ListSqlInjectionMatchSets.
    member sql_injection_match_set_id : ::String, "SqlInjectionMatchSetId", required: true

    # **Required.**
    # Specifies the parts of web requests that you want to inspect for
    # snippets of malicious SQL code.
    member sql_injection_match_tuples : ::Array(AWS::WAFRegional::SqlInjectionMatchTuple), "SqlInjectionMatchTuples", required: true

    # The name, if any, of the `SqlInjectionMatchSet`.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The `Id` and `Name` of a `SqlInjectionMatchSet`.
  class SqlInjectionMatchSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `SqlInjectionMatchSet`. You use
    # `SqlInjectionMatchSetId` to get information about a
    # 			`SqlInjectionMatchSet` (see GetSqlInjectionMatchSet), update a
    # `SqlInjectionMatchSet` 			(see UpdateSqlInjectionMatchSet), insert a
    # `SqlInjectionMatchSet` into a `Rule` or 			delete one from a `Rule`
    # (see UpdateRule), and delete a `SqlInjectionMatchSet` from AWS WAF
    # 			(see DeleteSqlInjectionMatchSet).
    #
    # `SqlInjectionMatchSetId` is returned by CreateSqlInjectionMatchSet and
    # by ListSqlInjectionMatchSets.
    member sql_injection_match_set_id : ::String, "SqlInjectionMatchSetId", required: true

    # **Required.**
    # The name of the `SqlInjectionMatchSet`, if any, specified by `Id`.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the part of a web request that you want to inspect for
  # snippets of malicious SQL code and indicates whether you want to 			add
  # the specification to a SqlInjectionMatchSet or delete it from a
  # `SqlInjectionMatchSet`.
  class SqlInjectionMatchSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify `INSERT` to add a SqlInjectionMatchSetUpdate to a
    # SqlInjectionMatchSet. 			Use `DELETE` to remove a
    # `SqlInjectionMatchSetUpdate` from a `SqlInjectionMatchSet`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # Specifies the part of a web request that you want AWS WAF to inspect
    # for snippets of malicious SQL code and, if you want AWS WAF to inspect
    # a header, the name of the header.
    member sql_injection_match_tuple : AWS::WAFRegional::SqlInjectionMatchTuple, "SqlInjectionMatchTuple", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the part of a web request that you want AWS WAF to inspect for
  # snippets of malicious SQL code and, if you want AWS WAF to inspect a
  # header, the name of the header.
  class SqlInjectionMatchTuple
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies where in a web request to look for snippets of malicious SQL
    # code.
    member field_to_match : AWS::WAFRegional::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass AWS WAF. 			If
    # you specify a transformation, AWS WAF performs the transformation on
    # `FieldToMatch` before inspecting it for a match.
    #
    # You can only specify a single type of TextTransformation.
    #
    # **CMD_LINE**
    #
    # When you're concerned that attackers are injecting an operating system
    # command line command and using unusual formatting to disguise some or
    # all of the command, use this option to perform the following
    # transformations:
    #
    # - Delete the following characters: \ " ' ^
    # - Delete spaces before the following characters: / (
    # - Replace the following characters with a space: , ;
    # - Replace multiple spaces with one space
    # - Convert uppercase letters (A-Z) to lowercase (a-z)
    #
    # **COMPRESS_WHITE_SPACE**
    #
    # Use this option to replace the following characters with a space
    # character (decimal 32):
    #
    # - \f, formfeed, decimal 12
    # - \t, tab, decimal 9
    # - \n, newline, decimal 10
    # - \r, carriage return, decimal 13
    # - \v, vertical tab, decimal 11
    # - non-breaking space, decimal 160
    #
    # `COMPRESS_WHITE_SPACE` also replaces multiple spaces with one space.
    #
    # **HTML_ENTITY_DECODE**
    #
    # Use this option to replace HTML-encoded characters with unencoded
    # characters. `HTML_ENTITY_DECODE` performs 			the following operations:
    #
    # - Replaces `(ampersand)quot;` with `"`
    # - Replaces `(ampersand)nbsp;` with a non-breaking space, decimal 160
    # - Replaces `(ampersand)lt;` with a "less than" symbol
    # - Replaces `(ampersand)gt;` with `>`
    # - Replaces characters that are represented in hexadecimal format,
    #   `(ampersand)#xhhhh;`, with the corresponding characters
    # - Replaces characters that are represented in decimal format,
    #   `(ampersand)#nnnn;`, with the corresponding characters
    #
    # **LOWERCASE**
    #
    # Use this option to convert uppercase letters (A-Z) to lowercase (a-z).
    #
    # **URL_DECODE**
    #
    # Use this option to decode a URL-encoded value.
    #
    # **NONE**
    #
    # Specify `NONE` if you don't want to perform any text transformations.
    member text_transformation : (AWS::WAFRegional::TextTransformation | ::String), "TextTransformation", converter: AWS::WAFRegional::Converters::TextTransformation, required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A summary of the rule groups you are subscribed to.
  class SubscribedRuleGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `RuleGroup`.
    member rule_group_id : ::String, "RuleGroupId", required: true

    # **Required.**
    # A friendly name or description of the `RuleGroup`. You can't change
    # the name of a `RuleGroup` after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # A friendly name or description for the metrics for this `RuleGroup`.
    # The name can contain only alphanumeric characters (A-Z, a-z, 0-9),
    # with maximum length 128 and minimum length one. It can't contain
    # whitespace or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change the name of the metric after you
    # create the `RuleGroup`.
    member metric_name : ::String, "MetricName", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A tag associated with an AWS resource. Tags are key:value pairs that you
  # can use to categorize and manage your resources, for purposes like
  # billing. For example, you might set the tag key to "customer" and the
  # value to the customer name or ID. You can specify one or more tags to
  # add to each AWS resource, up to 50 tags for a resource.
  #
  # Tagging is only available through the API, SDKs, and CLI. You can't
  # manage or view tags through the AWS WAF Classic console. You can tag the
  # AWS resources that you manage through AWS WAF Classic: web ACLs, rule
  # groups, and rules.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member key : ::String, "Key", required: true

    # **Required.**
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Information for a tag associated with an AWS resource. Tags are
  # key:value pairs that you can use to categorize and manage your
  # resources, for purposes like billing. For example, you might set the tag
  # key to "customer" and the value to the customer name or ID. You can
  # specify one or more tags to add to each AWS resource, up to 50 tags for
  # a resource.
  #
  # Tagging is only available through the API, SDKs, and CLI. You can't
  # manage or view tags through the AWS WAF Classic console. You can tag the
  # AWS resources that you manage through AWS WAF Classic: web ACLs, rule
  # groups, and rules.
  class TagInfoForResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    member tag_list : ::Array(AWS::WAFRegional::Tag), "TagList"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    member tags : ::Array(AWS::WAFRegional::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::TextTransformation, TextTransformation,
    {None, "NONE", ""},
    {CompressWhiteSpace, "COMPRESS_WHITE_SPACE", ""},
    {HtmlEntityDecode, "HTML_ENTITY_DECODE", ""},
    {Lowercase, "LOWERCASE", ""},
    {CmdLine, "CMD_LINE", ""},
    {UrlDecode, "URL_DECODE", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # In a GetSampledRequests request, the `StartTime` and `EndTime` objects
  # specify the time range 			for which you want AWS WAF to return a sample
  # of web requests.
  #
  # You must specify the times in Coordinated Universal Time (UTC) format.
  # UTC format includes the special designator, `Z`. For example,
  # `"2016-09-27T14:50Z"`.
  #
  # In a GetSampledRequests response, the `StartTime` and `EndTime` objects
  # specify the time range 			for which AWS WAF actually returned a sample
  # of web requests. AWS WAF gets the specified number of requests from
  # among the first 			5,000 requests that your AWS resource receives during
  # the specified time period. If your resource receives more than 5,000
  # 			requests during that period, AWS WAF stops sampling after the 5,000th
  # request. In that case, `EndTime` 			is the time that AWS WAF received
  # the 5,000th request.
  class TimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning of the time range from which you want
    # `GetSampledRequests` to return a sample of the requests that your AWS
    # resource received. You must specify the date and time in Coordinated
    # Universal Time (UTC) format. UTC format includes the special
    # designator, `Z`. For example, `"2016-09-27T14:50Z"`. You can specify
    # any time range in the previous three hours.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time range from which you want `GetSampledRequests` to
    # return a sample of the requests that your AWS resource received. You
    # must specify the date and time in Coordinated Universal Time (UTC)
    # format. UTC format includes the special designator, `Z`. For example,
    # `"2016-09-27T14:50Z"`. You can specify any time range in the previous
    # three hours.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateByteMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `ByteMatchSetId` of the ByteMatchSet that you want to update.
    # `ByteMatchSetId` is returned by CreateByteMatchSet and by
    # 			ListByteMatchSets.
    member byte_match_set_id : ::String, "ByteMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `ByteMatchSetUpdate` objects that you want to insert into
    # or delete from a ByteMatchSet. 			For more information, see the
    # applicable data types:
    #
    # - ByteMatchSetUpdate: Contains `Action` and `ByteMatchTuple`
    # - ByteMatchTuple: Contains `FieldToMatch`, `PositionalConstraint`,
    #   `TargetString`, and `TextTransformation`
    # - FieldToMatch: Contains `Data` and `Type`
    member updates : ::Array(AWS::WAFRegional::ByteMatchSetUpdate), "Updates", required: true

    define_shape_methods
  end

  class UpdateByteMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateByteMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateGeoMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `GeoMatchSetId` of the GeoMatchSet that you want to update.
    # `GeoMatchSetId` is returned by CreateGeoMatchSet and by
    # 			ListGeoMatchSets.
    member geo_match_set_id : ::String, "GeoMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `GeoMatchSetUpdate` objects that you want to insert into
    # or delete from an GeoMatchSet. 			For more information, see the
    # applicable data types:
    #
    # - GeoMatchSetUpdate: Contains `Action` and `GeoMatchConstraint`
    # - GeoMatchConstraint: Contains `Type` and `Value` You can have only
    #   one `Type` and `Value` per `GeoMatchConstraint`. To add multiple
    #   countries, include multiple `GeoMatchSetUpdate` objects in your
    #   request.
    member updates : ::Array(AWS::WAFRegional::GeoMatchSetUpdate), "Updates", required: true

    define_shape_methods
  end

  class UpdateGeoMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateGeoMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `IPSetId` of the IPSet that you want to update. `IPSetId` is
    # returned by CreateIPSet and by 			ListIPSets.
    member ip_set_id : ::String, "IPSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `IPSetUpdate` objects that you want to insert into or
    # delete from an IPSet. 			For more information, see the applicable data
    # types:
    #
    # - IPSetUpdate: Contains `Action` and `IPSetDescriptor`
    # - IPSetDescriptor: Contains `Type` and `Value`
    #
    # You can insert a maximum of 1000 addresses in a single request.
    member updates : ::Array(AWS::WAFRegional::IPSetUpdate), "Updates", required: true

    define_shape_methods
  end

  class UpdateIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateIPSet` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateRateBasedRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the `RateBasedRule` that you want to update. `RuleId`
    # is returned by `CreateRateBasedRule` and by ListRateBasedRules.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `RuleUpdate` objects that you want to insert into or
    # delete from a RateBasedRule.
    member updates : ::Array(AWS::WAFRegional::RuleUpdate), "Updates", required: true

    # **Required.**
    # The maximum number of requests, which have an identical value in the
    # field specified by the `RateKey`, allowed in a five-minute period. If
    # the number of requests exceeds the `RateLimit` and the other
    # predicates specified in the rule are also met, AWS WAF triggers the
    # action that is specified for this rule.
    member rate_limit : ::Int64, "RateLimit", required: true

    define_shape_methods
  end

  class UpdateRateBasedRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateRateBasedRule`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateRegexMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexMatchSetId` of the RegexMatchSet that you want to update.
    # `RegexMatchSetId` is returned by CreateRegexMatchSet and by
    # 			ListRegexMatchSets.
    member regex_match_set_id : ::String, "RegexMatchSetId", required: true

    # **Required.**
    # An array of `RegexMatchSetUpdate` objects that you want to insert into
    # or delete from a RegexMatchSet. 			For more information, see
    # RegexMatchTuple.
    member updates : ::Array(AWS::WAFRegional::RegexMatchSetUpdate), "Updates", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class UpdateRegexMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateRegexMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RegexPatternSetId` of the RegexPatternSet that you want to
    # update. `RegexPatternSetId` is returned by CreateRegexPatternSet and
    # by 			ListRegexPatternSets.
    member regex_pattern_set_id : ::String, "RegexPatternSetId", required: true

    # **Required.**
    # An array of `RegexPatternSetUpdate` objects that you want to insert
    # into or delete from a RegexPatternSet.
    member updates : ::Array(AWS::WAFRegional::RegexPatternSetUpdate), "Updates", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class UpdateRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateRegexPatternSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleGroupId` of the RuleGroup that you want to update.
    # `RuleGroupId` is returned by CreateRuleGroup and by ListRuleGroups.
    member rule_group_id : ::String, "RuleGroupId", required: true

    # **Required.**
    # An array of `RuleGroupUpdate` objects that you want to insert into or
    # delete from a RuleGroup.
    #
    # You can only insert `REGULAR` rules into a rule group.
    #
    # `ActivatedRule|OverrideAction` applies only when updating or adding a
    # `RuleGroup` to a `WebACL`. In this case you do not use
    # `ActivatedRule|Action`. For all other update requests,
    # `ActivatedRule|Action` is used instead of
    # `ActivatedRule|OverrideAction`.
    member updates : ::Array(AWS::WAFRegional::RuleGroupUpdate), "Updates", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    define_shape_methods
  end

  class UpdateRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateRuleGroup`
    # request. You can also use this value to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RuleId` of the `Rule` that you want to update. `RuleId` is
    # returned by 			`CreateRule` and by ListRules.
    member rule_id : ::String, "RuleId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `RuleUpdate` objects that you want to insert into or
    # delete from a 			Rule. For more information, see the applicable data
    # types:
    #
    # - RuleUpdate: Contains `Action` and `Predicate`
    # - Predicate: Contains `DataId`, `Negated`, and `Type`
    # - FieldToMatch: Contains `Data` and `Type`
    member updates : ::Array(AWS::WAFRegional::RuleUpdate), "Updates", required: true

    define_shape_methods
  end

  class UpdateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateRule` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateSizeConstraintSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `SizeConstraintSetId` of the SizeConstraintSet that you want to
    # update. `SizeConstraintSetId` 			is returned by
    # CreateSizeConstraintSet and by ListSizeConstraintSets.
    member size_constraint_set_id : ::String, "SizeConstraintSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `SizeConstraintSetUpdate` objects that you want to insert
    # into or delete from a SizeConstraintSet. 			For more information, see
    # the applicable data types:
    #
    # - SizeConstraintSetUpdate: Contains `Action` and `SizeConstraint`
    # - SizeConstraint: Contains `FieldToMatch`, `TextTransformation`,
    #   `ComparisonOperator`, and `Size`
    # - FieldToMatch: Contains `Data` and `Type`
    member updates : ::Array(AWS::WAFRegional::SizeConstraintSetUpdate), "Updates", required: true

    define_shape_methods
  end

  class UpdateSizeConstraintSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the
    # `UpdateSizeConstraintSet` request. You can also use this value 			to
    # query the status of the request. For more information, see
    # GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  # A request to update a SqlInjectionMatchSet.
  class UpdateSqlInjectionMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `SqlInjectionMatchSetId` of the `SqlInjectionMatchSet` that you
    # want to update. 			`SqlInjectionMatchSetId` is returned by
    # CreateSqlInjectionMatchSet and by ListSqlInjectionMatchSets.
    member sql_injection_match_set_id : ::String, "SqlInjectionMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `SqlInjectionMatchSetUpdate` objects that you want to
    # insert into or delete from a 			SqlInjectionMatchSet. For more
    # information, see the applicable data types:
    #
    # - SqlInjectionMatchSetUpdate: Contains `Action` and
    #   `SqlInjectionMatchTuple`
    # - SqlInjectionMatchTuple: Contains `FieldToMatch` and
    #   `TextTransformation`
    # - FieldToMatch: Contains `Data` and `Type`
    member updates : ::Array(AWS::WAFRegional::SqlInjectionMatchSetUpdate), "Updates", required: true

    define_shape_methods
  end

  # The response to an UpdateSqlInjectionMatchSets request.
  class UpdateSqlInjectionMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the
    # `UpdateSqlInjectionMatchSet` request. You can also use this value
    # 			to query the status of the request. For more information, see
    # GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  class UpdateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `WebACLId` of the WebACL that you want to update. `WebACLId` is
    # returned by CreateWebACL and by 			ListWebACLs.
    member web_acl_id : ::String, "WebACLId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # An array of updates to make to the WebACL.
    #
    # An array of `WebACLUpdate` objects that you want to insert into or
    # delete from a 			WebACL. For more information, see the applicable data
    # types:
    #
    # - WebACLUpdate: Contains `Action` and `ActivatedRule`
    # - ActivatedRule: Contains `Action`, `OverrideAction`, `Priority`,
    #   `RuleId`, and `Type`. `ActivatedRule|OverrideAction` applies only
    #   when updating or adding a `RuleGroup` to a `WebACL`. In this case,
    #   you do not use `ActivatedRule|Action`. For all other update
    #   requests, `ActivatedRule|Action` is used instead of
    #   `ActivatedRule|OverrideAction`.
    # - WafAction: Contains `Type`
    member updates : ::Array(AWS::WAFRegional::WebACLUpdate), "Updates"

    # A default action for the web ACL, either ALLOW or BLOCK. AWS WAF
    # performs the default action if a request doesn't match the criteria in
    # any of the rules in a web ACL.
    member default_action : AWS::WAFRegional::WafAction, "DefaultAction"

    define_shape_methods
  end

  class UpdateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateWebACL` request.
    # You can also use this value 			to query the status of the request. For
    # more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  # A request to update an XssMatchSet.
  class UpdateXssMatchSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `XssMatchSetId` of the `XssMatchSet` that you want to update.
    # 			`XssMatchSetId` is returned by CreateXssMatchSet and by
    # ListXssMatchSets.
    member xss_match_set_id : ::String, "XssMatchSetId", required: true

    # **Required.**
    # The value returned by the most recent call to GetChangeToken.
    member change_token : ::String, "ChangeToken", required: true

    # **Required.**
    # An array of `XssMatchSetUpdate` objects that you want to insert into
    # or delete from an XssMatchSet. For more information, see the
    # applicable data types:
    #
    # - XssMatchSetUpdate: Contains `Action` and `XssMatchTuple`
    # - XssMatchTuple: Contains `FieldToMatch` and `TextTransformation`
    # - FieldToMatch: Contains `Data` and `Type`
    member updates : ::Array(AWS::WAFRegional::XssMatchSetUpdate), "Updates", required: true

    define_shape_methods
  end

  # The response to an UpdateXssMatchSets request.
  class UpdateXssMatchSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChangeToken` that you used to submit the `UpdateXssMatchSet`
    # request. You can also use this value 			to query the status of the
    # request. For more information, see GetChangeTokenStatus.
    member change_token : ::String, "ChangeToken"

    define_shape_methods
  end

  struct WAFBadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class WAFBadRequestException < ServiceError
    json_error WAFBadRequestExceptionPayload, message: message, message_key: "message"
  end

  struct WAFDisallowedNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The name specified is invalid.
  class WAFDisallowedNameException < ServiceError
    json_error WAFDisallowedNameExceptionPayload, message: message, message_key: "message"
  end

  struct WAFEntityMigrationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member migration_error_type : (AWS::WAFRegional::MigrationErrorType | ::String), "MigrationErrorType", converter: AWS::WAFRegional::Converters::MigrationErrorType

    member migration_error_reason : ::String, "MigrationErrorReason"

    define_shape_methods
  end

  # The operation failed due to a problem with the migration. The failure
  # cause is provided in the exception, in the `MigrationErrorType`:
  #
  # - `ENTITY_NOT_SUPPORTED` - The web ACL has an unsupported entity but the
  #   `IgnoreUnsupportedType` is not set to true.
  # - `ENTITY_NOT_FOUND` - The web ACL doesn't exist.
  # - `S3_BUCKET_NO_PERMISSION` - You don't have permission to perform the
  #   `PutObject` action to the specified Amazon S3 bucket.
  # - `S3_BUCKET_NOT_ACCESSIBLE` - The bucket policy doesn't allow AWS WAF
  #   to perform the `PutObject` action in the bucket.
  # - `S3_BUCKET_NOT_FOUND` - The S3 bucket doesn't exist.
  # - `S3_BUCKET_INVALID_REGION` - The S3 bucket is not in the same Region
  #   as the web ACL.
  # - `S3_INTERNAL_ERROR` - AWS WAF failed to create the template in the S3
  #   bucket for another reason.
  class WAFEntityMigrationException < ServiceError
    json_error WAFEntityMigrationExceptionPayload, message: message, message_key: "message"
  end

  struct WAFInternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because of a system problem, even though the
  # request was valid. Retry your request.
  class WAFInternalErrorException < ServiceError
    json_error WAFInternalErrorExceptionPayload, message: message, message_key: "message"
  end

  struct WAFInvalidAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The operation failed because you tried to create, update, or delete an
  # object by using an invalid account identifier.
  class WAFInvalidAccountException < ServiceError
    json_error WAFInvalidAccountExceptionPayload
  end

  struct WAFInvalidOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because there was nothing to do. For example:
  #
  # - You tried to remove a `Rule` from a `WebACL`, but the `Rule` isn't in
  #   the specified `WebACL`.
  # - You tried to remove an IP address from an `IPSet`, but the IP address
  #   isn't in the specified `IPSet`.
  # - You tried to remove a `ByteMatchTuple` from a `ByteMatchSet`, but the
  #   `ByteMatchTuple` isn't in the specified `WebACL`.
  # - You tried to add a `Rule` to a `WebACL`, but the `Rule` already exists
  #   in the specified `WebACL`.
  # - You tried to add a `ByteMatchTuple` to a `ByteMatchSet`, but the
  #   `ByteMatchTuple` already exists in the specified `WebACL`.
  class WAFInvalidOperationException < ServiceError
    json_error WAFInvalidOperationExceptionPayload, message: message, message_key: "message"
  end

  struct WAFInvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member field : (AWS::WAFRegional::ParameterExceptionField | ::String), "field", converter: AWS::WAFRegional::Converters::ParameterExceptionField

    member parameter : ::String, "parameter"

    member reason : (AWS::WAFRegional::ParameterExceptionReason | ::String), "reason", converter: AWS::WAFRegional::Converters::ParameterExceptionReason

    define_shape_methods
  end

  # The operation failed because AWS WAF didn't recognize a parameter in the
  # request. For example:
  #
  # - You specified an invalid parameter name.
  # - You specified an invalid value.
  # - You tried to update an object (`ByteMatchSet`, `IPSet`, `Rule`, or
  #   `WebACL`) using an action other than `INSERT` or `DELETE`.
  # - You tried to create a `WebACL` with a `DefaultAction` `Type` other
  #   than `ALLOW`, `BLOCK`, or `COUNT`.
  # - You tried to create a `RateBasedRule` with a `RateKey` value other
  #   than `IP`.
  # - You tried to update a `WebACL` with a `WafAction` `Type` other than
  #   `ALLOW`, `BLOCK`, or `COUNT`.
  # - You tried to update a `ByteMatchSet` with a `FieldToMatch` `Type`
  #   other than HEADER, METHOD, QUERY_STRING, URI, or BODY.
  # - You tried to update a `ByteMatchSet` with a `Field` of `HEADER` but no
  #   value for `Data`.
  # - Your request references an ARN that is malformed, or corresponds to a
  #   resource with which a web ACL cannot be associated.
  class WAFInvalidParameterException < ServiceError
    json_error WAFInvalidParameterExceptionPayload
  end

  struct WAFInvalidPermissionPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified policy is not in the proper
  # format.
  #
  # The policy is subject to the following restrictions:
  #
  # - You can attach only one policy with each `PutPermissionPolicy`
  #   request.
  # - The policy must include an `Effect`, `Action` and `Principal`.
  # - `Effect` must specify `Allow`.
  # - The `Action` in the policy must be `waf:UpdateWebACL`,
  #   `waf-regional:UpdateWebACL`, `waf:GetRuleGroup` and
  #   `waf-regional:GetRuleGroup` . Any extra or wildcard actions in the
  #   policy will be rejected.
  # - The policy cannot include a `Resource` parameter.
  # - The ARN in the request must be a valid WAF RuleGroup ARN and the
  #   RuleGroup must exist in the same region.
  # - The user making the request must be the owner of the RuleGroup.
  # - Your policy must be composed using IAM Policy version 2012-10-17.
  class WAFInvalidPermissionPolicyException < ServiceError
    json_error WAFInvalidPermissionPolicyExceptionPayload, message: message, message_key: "message"
  end

  struct WAFInvalidRegexPatternExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The regular expression (regex) you specified in `RegexPatternString` is
  # invalid.
  class WAFInvalidRegexPatternException < ServiceError
    json_error WAFInvalidRegexPatternExceptionPayload, message: message, message_key: "message"
  end

  struct WAFLimitsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation exceeds a resource limit, for example, the maximum number
  # of `WebACL` objects that you can create 			for an AWS account. For more
  # information, see
  # 			[Limits](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
  # in the *AWS WAF Developer Guide*.
  class WAFLimitsExceededException < ServiceError
    json_error WAFLimitsExceededExceptionPayload, message: message, message_key: "message"
  end

  struct WAFNonEmptyEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because you tried to delete an object that isn't
  # empty. For example:
  #
  # - You tried to delete a `WebACL` that still contains one or more `Rule`
  #   objects.
  # - You tried to delete a `Rule` that still contains one or more
  #   `ByteMatchSet` objects or other predicates.
  # - You tried to delete a `ByteMatchSet` that contains one or more
  #   `ByteMatchTuple` objects.
  # - You tried to delete an `IPSet` that references one or more IP
  #   addresses.
  class WAFNonEmptyEntityException < ServiceError
    json_error WAFNonEmptyEntityExceptionPayload, message: message, message_key: "message"
  end

  struct WAFNonexistentContainerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because you tried to add an object to or delete an
  # object from another object that doesn't exist. For example:
  #
  # - You tried to add a `Rule` to or delete a `Rule` from a `WebACL` that
  #   doesn't exist.
  # - You tried to add a `ByteMatchSet` to or delete a `ByteMatchSet` from a
  #   `Rule` that doesn't exist.
  # - You tried to add an IP address to or delete an IP address from an
  #   `IPSet` that doesn't exist.
  # - You tried to add a `ByteMatchTuple` to or delete a `ByteMatchTuple`
  #   from a `ByteMatchSet` that doesn't exist.
  class WAFNonexistentContainerException < ServiceError
    json_error WAFNonexistentContainerExceptionPayload, message: message, message_key: "message"
  end

  struct WAFNonexistentItemExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the referenced object doesn't exist.
  class WAFNonexistentItemException < ServiceError
    json_error WAFNonexistentItemExceptionPayload, message: message, message_key: "message"
  end

  struct WAFReferencedItemExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because you tried to delete an object that is still
  # in use. For example:
  #
  # - You tried to delete a `ByteMatchSet` that is still referenced by a
  #   `Rule`.
  # - You tried to delete a `Rule` that is still referenced by a `WebACL`.
  class WAFReferencedItemException < ServiceError
    json_error WAFReferencedItemExceptionPayload, message: message, message_key: "message"
  end

  struct WAFServiceLinkedRoleErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # AWS WAF is not able to access the service linked role. This can be
  # caused by a previous `PutLoggingConfiguration` request, which can lock
  # the service linked role for about 20 seconds. Please try your request
  # again. The service linked role can also be locked by a previous
  # `DeleteServiceLinkedRole` request, which can lock the role for 15
  # minutes or more. If you recently made a `DeleteServiceLinkedRole`, wait
  # at least 15 minutes and try the request again. If you receive this same
  # exception again, you will have to wait additional time until the role is
  # unlocked.
  class WAFServiceLinkedRoleErrorException < ServiceError
    json_error WAFServiceLinkedRoleErrorExceptionPayload, message: message, message_key: "message"
  end

  struct WAFStaleDataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because you tried to create, update, or delete an
  # object by using a change token that has already been used.
  class WAFStaleDataException < ServiceError
    json_error WAFStaleDataExceptionPayload, message: message, message_key: "message"
  end

  struct WAFSubscriptionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subscription does not exist.
  class WAFSubscriptionNotFoundException < ServiceError
    json_error WAFSubscriptionNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct WAFTagOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class WAFTagOperationException < ServiceError
    json_error WAFTagOperationExceptionPayload, message: message, message_key: "message"
  end

  struct WAFTagOperationInternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class WAFTagOperationInternalErrorException < ServiceError
    json_error WAFTagOperationInternalErrorExceptionPayload, message: message, message_key: "message"
  end

  struct WAFUnavailableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the entity referenced is temporarily
  # unavailable. Retry your request.
  class WAFUnavailableEntityException < ServiceError
    json_error WAFUnavailableEntityExceptionPayload, message: message, message_key: "message"
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # For the action that is associated with a rule in a `WebACL`, specifies
  # the action that you want AWS WAF to perform when a 			web request
  # matches all of the conditions in a rule. For the default action in a
  # `WebACL`, specifies the action that you want 			AWS WAF to take when a
  # web request doesn't match all of the conditions in any of the rules in a
  # `WebACL`.
  class WafAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies how you want AWS WAF to respond to requests that match the
    # settings in a `Rule`. Valid settings include the following:
    #
    # - `ALLOW`: AWS WAF allows requests
    # - `BLOCK`: AWS WAF blocks requests
    # - `COUNT`: AWS WAF increments a counter of the requests that match all
    #   of the conditions in the rule. AWS WAF then continues to inspect the
    #   web request based on the remaining rules in the web ACL. You can't
    #   specify `COUNT` for the default action for a `WebACL`.
    member type_ : (AWS::WAFRegional::WafActionType | ::String), "Type", converter: AWS::WAFRegional::Converters::WafActionType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::WafActionType, WafActionType,
    {Block, "BLOCK", ""},
    {Allow, "ALLOW", ""},
    {Count, "COUNT", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The action to take if any rule within the `RuleGroup` matches a request.
  class WafOverrideAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # `COUNT` overrides the action specified by the individual rule within a
    # `RuleGroup` . If set to `NONE`, the rule's action will take place.
    member type_ : (AWS::WAFRegional::WafOverrideActionType | ::String), "Type", converter: AWS::WAFRegional::Converters::WafOverrideActionType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::WafOverrideActionType, WafOverrideActionType,
    {None, "NONE", ""},
    {Count, "COUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFRegional::WafRuleType, WafRuleType,
    {Regular, "REGULAR", ""},
    {RateBased, "RATE_BASED", ""},
    {Group, "GROUP", ""},
  )

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains the `Rules` that identify the requests that you want to allow,
  # block, or count. In a `WebACL`, you also specify a 			default action
  # (`ALLOW` or `BLOCK`), and the action for each `Rule` that you add to a
  # 			`WebACL`, for example, block requests from specified IP addresses or
  # block requests from specified referrers. 			You also associate the
  # `WebACL` with a CloudFront distribution to identify the requests that
  # you want AWS WAF to filter. 			If you add more than one `Rule` to a
  # `WebACL`, a request needs to match only one of the specifications 			to
  # be allowed, blocked, or counted. For more information, see UpdateWebACL.
  class WebACL
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `WebACL`. You use `WebACLId` to get
    # information about a `WebACL` 			(see GetWebACL), update a `WebACL`
    # (see UpdateWebACL), and delete a `WebACL` from AWS WAF 			(see
    # DeleteWebACL).
    #
    # `WebACLId` is returned by CreateWebACL and by ListWebACLs.
    member web_acl_id : ::String, "WebACLId", required: true

    # **Required.**
    # The action to perform if none of the `Rules` contained in the `WebACL`
    # match. The action is specified by the 			WafAction object.
    member default_action : AWS::WAFRegional::WafAction, "DefaultAction", required: true

    # **Required.**
    # An array that contains the action for each `Rule` in a `WebACL`, the
    # priority of the `Rule`, 			and the ID of the `Rule`.
    member rules : ::Array(AWS::WAFRegional::ActivatedRule), "Rules", required: true

    # A friendly name or description of the `WebACL`. You can't change the
    # name of a `WebACL` after you create it.
    member name : ::String, "Name"

    # A friendly name or description for the metrics for this `WebACL`. The
    # name can contain only alphanumeric characters (A-Z, a-z, 0-9), with
    # maximum length 128 and minimum length one. It can't contain whitespace
    # or metric names reserved for AWS WAF, including "All" and
    # "Default_Action." You can't change `MetricName` after you create the
    # `WebACL`.
    member metric_name : ::String, "MetricName"

    # Tha Amazon Resource Name (ARN) of the web ACL.
    member web_acl_arn : ::String, "WebACLArn"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Contains the identifier and the name or description of the WebACL.
  class WebACLSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a `WebACL`. You use `WebACLId` to get
    # information about a `WebACL` 			(see GetWebACL), update a `WebACL`
    # (see UpdateWebACL), and delete a `WebACL` from AWS WAF 			(see
    # DeleteWebACL).
    #
    # `WebACLId` is returned by CreateWebACL and by ListWebACLs.
    member web_acl_id : ::String, "WebACLId", required: true

    # **Required.**
    # A friendly name or description of the WebACL. You can't change the
    # name of a `WebACL` after you create it.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies whether to insert a `Rule` into or delete a `Rule` from a
  # `WebACL`.
  class WebACLUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether to insert a `Rule` into or delete a `Rule` from a
    # `WebACL`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # The `ActivatedRule` object in an UpdateWebACL request specifies a
    # `Rule` that you want to insert or delete, the priority of the `Rule`
    # in the `WebACL`, and the action that you want AWS WAF to take when a
    # web request matches the `Rule` (`ALLOW`, `BLOCK`, or `COUNT`).
    member activated_rule : AWS::WAFRegional::ActivatedRule, "ActivatedRule", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # A complex type that contains `XssMatchTuple` objects, which specify the
  # parts of web requests that you 			want AWS WAF to inspect for cross-site
  # scripting attacks and, if you want AWS WAF to inspect a header, the name
  # of the header. If a 			`XssMatchSet` contains more than one
  # `XssMatchTuple` object, a request needs to 			include cross-site
  # scripting attacks in only one of the specified parts of the request to
  # be considered a match.
  class XssMatchSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for an `XssMatchSet`. You use `XssMatchSetId` to
    # get information about an 			`XssMatchSet` (see GetXssMatchSet), update
    # an `XssMatchSet` 			(see UpdateXssMatchSet), insert an `XssMatchSet`
    # into a `Rule` or 			delete one from a `Rule` (see UpdateRule), and
    # delete an `XssMatchSet` from AWS WAF 			(see DeleteXssMatchSet).
    #
    # `XssMatchSetId` is returned by CreateXssMatchSet and by
    # ListXssMatchSets.
    member xss_match_set_id : ::String, "XssMatchSetId", required: true

    # **Required.**
    # Specifies the parts of web requests that you want to inspect for
    # cross-site scripting attacks.
    member xss_match_tuples : ::Array(AWS::WAFRegional::XssMatchTuple), "XssMatchTuples", required: true

    # The name, if any, of the `XssMatchSet`.
    member name : ::String, "Name"

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # The `Id` and `Name` of an `XssMatchSet`.
  class XssMatchSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for an `XssMatchSet`. You use `XssMatchSetId` to
    # get information about a 			`XssMatchSet` (see GetXssMatchSet), update
    # an `XssMatchSet` 			(see UpdateXssMatchSet), insert an `XssMatchSet`
    # into a `Rule` or 			delete one from a `Rule` (see UpdateRule), and
    # delete an `XssMatchSet` from AWS WAF 			(see DeleteXssMatchSet).
    #
    # `XssMatchSetId` is returned by CreateXssMatchSet and by
    # ListXssMatchSets.
    member xss_match_set_id : ::String, "XssMatchSetId", required: true

    # **Required.**
    # The name of the `XssMatchSet`, if any, specified by `Id`.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the part of a web request that you want to inspect for
  # cross-site scripting attacks and indicates whether you want to 			add
  # the specification to an XssMatchSet or delete it from an `XssMatchSet`.
  class XssMatchSetUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify `INSERT` to add an XssMatchSetUpdate to an XssMatchSet. Use
    # `DELETE` to remove an `XssMatchSetUpdate` from an `XssMatchSet`.
    member action : (AWS::WAFRegional::ChangeAction | ::String), "Action", converter: AWS::WAFRegional::Converters::ChangeAction, required: true

    # **Required.**
    # Specifies the part of a web request that you want AWS WAF to inspect
    # for cross-site scripting attacks and, if you want AWS WAF to inspect a
    # header, the name of the header.
    member xss_match_tuple : AWS::WAFRegional::XssMatchTuple, "XssMatchTuple", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This is **AWS WAF Classic** documentation. For more information, see
  # [AWS WAF
  # Classic](https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html)
  # in the developer guide.
  #
  # **For the latest version of AWS WAF**, use the AWS WAFV2 API and see the
  # [AWS WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  # With the latest version, AWS WAF has a single set of endpoints for
  # regional and global use.
  #
  # Specifies the part of a web request that you want AWS WAF to inspect for
  # cross-site scripting attacks and, if you want AWS WAF to inspect a
  # header, the name of the header.
  class XssMatchTuple
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies where in a web request to look for cross-site scripting
    # attacks.
    member field_to_match : AWS::WAFRegional::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass AWS WAF. 			If
    # you specify a transformation, AWS WAF performs the transformation on
    # `FieldToMatch` before inspecting it for a match.
    #
    # You can only specify a single type of TextTransformation.
    #
    # **CMD_LINE**
    #
    # When you're concerned that attackers are injecting an operating system
    # command line command and using unusual formatting to disguise some or
    # all of the command, use this option to perform the following
    # transformations:
    #
    # - Delete the following characters: \ " ' ^
    # - Delete spaces before the following characters: / (
    # - Replace the following characters with a space: , ;
    # - Replace multiple spaces with one space
    # - Convert uppercase letters (A-Z) to lowercase (a-z)
    #
    # **COMPRESS_WHITE_SPACE**
    #
    # Use this option to replace the following characters with a space
    # character (decimal 32):
    #
    # - \f, formfeed, decimal 12
    # - \t, tab, decimal 9
    # - \n, newline, decimal 10
    # - \r, carriage return, decimal 13
    # - \v, vertical tab, decimal 11
    # - non-breaking space, decimal 160
    #
    # `COMPRESS_WHITE_SPACE` also replaces multiple spaces with one space.
    #
    # **HTML_ENTITY_DECODE**
    #
    # Use this option to replace HTML-encoded characters with unencoded
    # characters. `HTML_ENTITY_DECODE` performs 			the following operations:
    #
    # - Replaces `(ampersand)quot;` with `"`
    # - Replaces `(ampersand)nbsp;` with a non-breaking space, decimal 160
    # - Replaces `(ampersand)lt;` with a "less than" symbol
    # - Replaces `(ampersand)gt;` with `>`
    # - Replaces characters that are represented in hexadecimal format,
    #   `(ampersand)#xhhhh;`, with the corresponding characters
    # - Replaces characters that are represented in decimal format,
    #   `(ampersand)#nnnn;`, with the corresponding characters
    #
    # **LOWERCASE**
    #
    # Use this option to convert uppercase letters (A-Z) to lowercase (a-z).
    #
    # **URL_DECODE**
    #
    # Use this option to decode a URL-encoded value.
    #
    # **NONE**
    #
    # Specify `NONE` if you don't want to perform any text transformations.
    member text_transformation : (AWS::WAFRegional::TextTransformation | ::String), "TextTransformation", converter: AWS::WAFRegional::Converters::TextTransformation, required: true

    define_shape_methods
  end
end
