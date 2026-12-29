require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::B2bi
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("B2BI", "b2bi", "1.0", config, sdk_id: "b2bi")
    end

    private RETRYABLE_ERRORS_CREATESTARTERMAPPINGTEMPLATE = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GENERATEMAPPING              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETTRANSFORMERJOB            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTTRANSFORMERJOB          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TESTCONVERSION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TESTMAPPING                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TESTPARSING                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATECAPABILITY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAPABILITY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECAPABILITY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECAPABILITY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCAPABILITIES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPARTNERSHIP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPARTNERSHIP               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPARTNERSHIP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPARTNERSHIP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPARTNERSHIPS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETRANSFORMER            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETTRANSFORMER               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETRANSFORMER            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETRANSFORMER            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRANSFORMERS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Amazon Web Services B2B Data Interchange uses a mapping template in
    # JSONata or XSLT format to transform a customer input file into a JSON
    # or XML file that can be converted to EDI.
    #
    # If you provide a sample EDI file with the same structure as the EDI
    # files that you wish to generate, then the service can generate a
    # mapping template. The starter template contains placeholder values
    # which you can replace with JSONata or XSLT expressions to take data
    # from your input file and insert it into the JSON or XML file that is
    # used to generate the EDI.
    #
    # If you do not provide a sample EDI file, then the service can generate
    # a mapping template based on the EDI settings in the `templateDetails`
    # parameter.
    #
    # Currently, we only support generating a template that can generate the
    # input to produce an Outbound X12 EDI file.
    json_operation create_starter_mapping_template, "CreateStarterMappingTemplate", ::AWS::B2bi::CreateStarterMappingTemplateRequest, ::AWS::B2bi::CreateStarterMappingTemplateResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESTARTERMAPPINGTEMPLATE}

    # Takes sample input and output documents and uses Amazon Bedrock to
    # generate a mapping automatically. Depending on the accuracy and other
    # factors, you can then edit the mapping for your needs.
    #
    # **Note:**
    #
    # Before you can use the AI-assisted feature for Amazon Web Services B2B
    # Data Interchange you must enable models in Amazon Bedrock. For
    # details, see [AI-assisted template mapping
    # prerequisites](https://docs.aws.amazon.com/b2bi/latest/userguide/ai-assisted-mapping.html#ai-assist-prereq)
    # in the *Amazon Web Services B2B Data Interchange User guide*.
    #
    # To generate a mapping, perform the following steps:
    #
    # - Start with an X12 EDI document to use as the input.
    # - Call `TestMapping` using your EDI document.
    # - Use the output from the `TestMapping` operation as either input or
    #   output for your GenerateMapping call, along with your sample file.
    json_operation generate_mapping, "GenerateMapping", ::AWS::B2bi::GenerateMappingRequest, ::AWS::B2bi::GenerateMappingResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GENERATEMAPPING}

    # Returns the details of the transformer run, based on the Transformer
    # job ID.
    #
    # **Note:**
    #
    # If 30 days have elapsed since your transformer job was started, the
    # system deletes it. So, if you run `GetTransformerJob` and supply a
    # `transformerId` and `transformerJobId` for a job that was started more
    # than 30 days previously, you receive a 404 response.
    json_operation get_transformer_job, "GetTransformerJob", ::AWS::B2bi::GetTransformerJobRequest, ::AWS::B2bi::GetTransformerJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTRANSFORMERJOB}

    # Lists all of the tags associated with the Amazon Resource Name (ARN)
    # that you specify. The resource can be a capability, partnership,
    # profile, or transformer.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::B2bi::ListTagsForResourceRequest, ::AWS::B2bi::ListTagsForResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Runs a job, using a transformer, to parse input EDI (electronic data
    # interchange) file into the output structures used by Amazon Web
    # Services B2B Data Interchange.
    #
    # If you only want to transform EDI (electronic data interchange)
    # documents, you don't need to create profiles, partnerships or
    # capabilities. Just create and configure a transformer, and then run
    # the `StartTransformerJob` API to process your files.
    #
    # **Note:**
    #
    # The system stores transformer jobs for 30 days. During that period,
    # you can run
    # [GetTransformerJob](https://docs.aws.amazon.com/b2bi/latest/APIReference/API_GetTransformerJob.html)
    # and supply its `transformerId` and `transformerJobId` to return
    # details of the job.
    json_operation start_transformer_job, "StartTransformerJob", ::AWS::B2bi::StartTransformerJobRequest, ::AWS::B2bi::StartTransformerJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTTRANSFORMERJOB},
      idempotency_token: true

    # Attaches a key-value pair to a resource, as identified by its Amazon
    # Resource Name (ARN). Resources are capability, partnership, profile,
    # transformers and other entities.
    #
    # There is no response returned from this call.
    json_operation tag_resource, "TagResource", ::AWS::B2bi::TagResourceRequest, nil, return_type: Nil,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # This operation mimics the latter half of a typical Outbound EDI
    # request. It takes an input JSON/XML in the B2Bi shape as input,
    # converts it to an X12 EDI string, and return that string.
    json_operation test_conversion, "TestConversion", ::AWS::B2bi::TestConversionRequest, ::AWS::B2bi::TestConversionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TESTCONVERSION}

    # Maps the input file according to the provided template file. The API
    # call downloads the file contents from the Amazon S3 location, and
    # passes the contents in as a string, to the `inputFileContent`
    # parameter.
    json_operation test_mapping, "TestMapping", ::AWS::B2bi::TestMappingRequest, ::AWS::B2bi::TestMappingResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TESTMAPPING}

    # Parses the input EDI (electronic data interchange) file. The input
    # file has a file size limit of 250 KB.
    json_operation test_parsing, "TestParsing", ::AWS::B2bi::TestParsingRequest, ::AWS::B2bi::TestParsingResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TESTPARSING}

    # Detaches a key-value pair from the specified resource, as identified
    # by its Amazon Resource Name (ARN). Resources are capability,
    # partnership, profile, transformers and other entities.
    json_operation untag_resource, "UntagResource", ::AWS::B2bi::UntagResourceRequest, nil, return_type: Nil,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Instantiates a capability based on the specified parameters. A trading
    # capability contains the information required to transform incoming EDI
    # documents into JSON or XML outputs.
    json_operation create_capability, "CreateCapability", ::AWS::B2bi::CreateCapabilityRequest, ::AWS::B2bi::CreateCapabilityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECAPABILITY},
      idempotency_token: true

    # Retrieves the details for the specified capability. A trading
    # capability contains the information required to transform incoming EDI
    # documents into JSON or XML outputs.
    json_operation get_capability, "GetCapability", ::AWS::B2bi::GetCapabilityRequest, ::AWS::B2bi::GetCapabilityResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAPABILITY}

    # Updates some of the parameters for a capability, based on the
    # specified parameters. A trading capability contains the information
    # required to transform incoming EDI documents into JSON or XML outputs.
    json_operation update_capability, "UpdateCapability", ::AWS::B2bi::UpdateCapabilityRequest, ::AWS::B2bi::UpdateCapabilityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAPABILITY}

    # Deletes the specified capability. A trading capability contains the
    # information required to transform incoming EDI documents into JSON or
    # XML outputs.
    json_operation delete_capability, "DeleteCapability", ::AWS::B2bi::DeleteCapabilityRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAPABILITY}

    # Lists the capabilities associated with your Amazon Web Services
    # account for your current or specified region. A trading capability
    # contains the information required to transform incoming EDI documents
    # into JSON or XML outputs.
    json_operation list_capabilities, "ListCapabilities", ::AWS::B2bi::ListCapabilitiesRequest, ::AWS::B2bi::ListCapabilitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAPABILITIES}

    # Creates a partnership between a customer and a trading partner, based
    # on the supplied parameters. A partnership represents the connection
    # between you and your trading partner. It ties together a profile and
    # one or more trading capabilities.
    json_operation create_partnership, "CreatePartnership", ::AWS::B2bi::CreatePartnershipRequest, ::AWS::B2bi::CreatePartnershipResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPARTNERSHIP},
      idempotency_token: true

    # Retrieves the details for a partnership, based on the partner and
    # profile IDs specified. A partnership represents the connection between
    # you and your trading partner. It ties together a profile and one or
    # more trading capabilities.
    json_operation get_partnership, "GetPartnership", ::AWS::B2bi::GetPartnershipRequest, ::AWS::B2bi::GetPartnershipResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPARTNERSHIP}

    # Updates some of the parameters for a partnership between a customer
    # and trading partner. A partnership represents the connection between
    # you and your trading partner. It ties together a profile and one or
    # more trading capabilities.
    json_operation update_partnership, "UpdatePartnership", ::AWS::B2bi::UpdatePartnershipRequest, ::AWS::B2bi::UpdatePartnershipResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPARTNERSHIP}

    # Deletes the specified partnership. A partnership represents the
    # connection between you and your trading partner. It ties together a
    # profile and one or more trading capabilities.
    json_operation delete_partnership, "DeletePartnership", ::AWS::B2bi::DeletePartnershipRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPARTNERSHIP}

    # Lists the partnerships associated with your Amazon Web Services
    # account for your current or specified region. A partnership represents
    # the connection between you and your trading partner. It ties together
    # a profile and one or more trading capabilities.
    json_operation list_partnerships, "ListPartnerships", ::AWS::B2bi::ListPartnershipsRequest, ::AWS::B2bi::ListPartnershipsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPARTNERSHIPS}

    # Creates a customer profile. You can have up to five customer profiles,
    # each representing a distinct private network. A profile is the
    # mechanism used to create the concept of a private network.
    json_operation create_profile, "CreateProfile", ::AWS::B2bi::CreateProfileRequest, ::AWS::B2bi::CreateProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILE},
      idempotency_token: true

    # Retrieves the details for the profile specified by the profile ID. A
    # profile is the mechanism used to create the concept of a private
    # network.
    json_operation get_profile, "GetProfile", ::AWS::B2bi::GetProfileRequest, ::AWS::B2bi::GetProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPROFILE}

    # Updates the specified parameters for a profile. A profile is the
    # mechanism used to create the concept of a private network.
    json_operation update_profile, "UpdateProfile", ::AWS::B2bi::UpdateProfileRequest, ::AWS::B2bi::UpdateProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILE}

    # Deletes the specified profile. A profile is the mechanism used to
    # create the concept of a private network.
    json_operation delete_profile, "DeleteProfile", ::AWS::B2bi::DeleteProfileRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILE}

    # Lists the profiles associated with your Amazon Web Services account
    # for your current or specified region. A profile is the mechanism used
    # to create the concept of a private network.
    json_operation list_profiles, "ListProfiles", ::AWS::B2bi::ListProfilesRequest, ::AWS::B2bi::ListProfilesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILES}

    # Creates a transformer. Amazon Web Services B2B Data Interchange
    # currently supports two scenarios:
    #
    # - *Inbound EDI*: the Amazon Web Services customer receives an EDI file
    #   from their trading partner. Amazon Web Services B2B Data Interchange
    #   converts this EDI file into a JSON or XML file with a
    #   service-defined structure. A mapping template provided by the
    #   customer, in JSONata or XSLT format, is optionally applied to this
    #   file to produce a JSON or XML file with the structure the customer
    #   requires.
    # - *Outbound EDI*: the Amazon Web Services customer has a JSON or XML
    #   file containing data that they wish to use in an EDI file. A mapping
    #   template, provided by the customer (in either JSONata or XSLT
    #   format) is applied to this file to generate a JSON or XML file in
    #   the service-defined structure. This file is then converted to an EDI
    #   file.
    #
    # **Note:**
    #
    # The following fields are provided for backwards compatibility only:
    # `fileFormat`, `mappingTemplate`, `ediType`, and `sampleDocument`.
    #
    # - Use the `mapping` data type in place of `mappingTemplate` and
    #   `fileFormat`
    # - Use the `sampleDocuments` data type in place of `sampleDocument`
    # - Use either the `inputConversion` or `outputConversion` in place of
    #   `ediType`
    json_operation create_transformer, "CreateTransformer", ::AWS::B2bi::CreateTransformerRequest, ::AWS::B2bi::CreateTransformerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETRANSFORMER},
      idempotency_token: true

    # Retrieves the details for the transformer specified by the transformer
    # ID. A transformer can take an EDI file as input and transform it into
    # a JSON-or XML-formatted document. Alternatively, a transformer can
    # take a JSON-or XML-formatted document as input and transform it into
    # an EDI file.
    json_operation get_transformer, "GetTransformer", ::AWS::B2bi::GetTransformerRequest, ::AWS::B2bi::GetTransformerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTRANSFORMER}

    # Updates the specified parameters for a transformer. A transformer can
    # take an EDI file as input and transform it into a JSON-or
    # XML-formatted document. Alternatively, a transformer can take a
    # JSON-or XML-formatted document as input and transform it into an EDI
    # file.
    json_operation update_transformer, "UpdateTransformer", ::AWS::B2bi::UpdateTransformerRequest, ::AWS::B2bi::UpdateTransformerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETRANSFORMER}

    # Deletes the specified transformer. A transformer can take an EDI file
    # as input and transform it into a JSON-or XML-formatted document.
    # Alternatively, a transformer can take a JSON-or XML-formatted document
    # as input and transform it into an EDI file.
    json_operation delete_transformer, "DeleteTransformer", ::AWS::B2bi::DeleteTransformerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETRANSFORMER}

    # Lists the available transformers. A transformer can take an EDI file
    # as input and transform it into a JSON-or XML-formatted document.
    # Alternatively, a transformer can take a JSON-or XML-formatted document
    # as input and transform it into an EDI file.
    json_operation list_transformers, "ListTransformers", ::AWS::B2bi::ListTransformersRequest, ::AWS::B2bi::ListTransformersResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRANSFORMERS}

    def list_capabilities_pages(input : ListCapabilitiesRequest) : ::Iterator(ListCapabilitiesResponse)
      Paginators::ListCapabilities.new(self, input)
    end

    define_kwargs_overload(:list_capabilities_pages, ListCapabilitiesRequest, ::Iterator(ListCapabilitiesResponse))

    def list_capabilities_each_item(input : ListCapabilitiesRequest) : ::Iterator(CapabilitySummary)
      list_capabilities_pages(input).flat_map do |page|
        page.capabilities || ::Array(CapabilitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capabilities_each_item, ListCapabilitiesRequest, ::Iterator(CapabilitySummary))

    def list_partnerships_pages(input : ListPartnershipsRequest) : ::Iterator(ListPartnershipsResponse)
      Paginators::ListPartnerships.new(self, input)
    end

    define_kwargs_overload(:list_partnerships_pages, ListPartnershipsRequest, ::Iterator(ListPartnershipsResponse))

    def list_partnerships_each_item(input : ListPartnershipsRequest) : ::Iterator(PartnershipSummary)
      list_partnerships_pages(input).flat_map do |page|
        page.partnerships || ::Array(PartnershipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_partnerships_each_item, ListPartnershipsRequest, ::Iterator(PartnershipSummary))

    def list_profiles_pages(input : ListProfilesRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListProfilesRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListProfilesRequest) : ::Iterator(ProfileSummary)
      list_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(ProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListProfilesRequest, ::Iterator(ProfileSummary))

    def list_transformers_pages(input : ListTransformersRequest) : ::Iterator(ListTransformersResponse)
      Paginators::ListTransformers.new(self, input)
    end

    define_kwargs_overload(:list_transformers_pages, ListTransformersRequest, ::Iterator(ListTransformersResponse))

    def list_transformers_each_item(input : ListTransformersRequest) : ::Iterator(TransformerSummary)
      list_transformers_pages(input).flat_map do |page|
        page.transformers || ::Array(TransformerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_transformers_each_item, ListTransformersRequest, ::Iterator(TransformerSummary))

    def wait_until_transformer_job_succeeded(input : GetTransformerJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetTransformerJobResponse
      AWS::Waiters.poll(
        waiter_name: "TransformerJobSucceeded",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetTransformerJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_transformer_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "succeeded" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "failed" }))))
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
      end.as(GetTransformerJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_transformer_job_succeeded, GetTransformerJobRequest, GetTransformerJobResponse)
    OPERATIONS = {
      {name: :create_starter_mapping_template, input: CreateStarterMappingTemplateRequest, output: CreateStarterMappingTemplateResponse, kind: :request},
      {name: :generate_mapping, input: GenerateMappingRequest, output: GenerateMappingResponse, kind: :request},
      {name: :get_transformer_job, input: GetTransformerJobRequest, output: GetTransformerJobResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_transformer_job, input: StartTransformerJobRequest, output: StartTransformerJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :test_conversion, input: TestConversionRequest, output: TestConversionResponse, kind: :request},
      {name: :test_mapping, input: TestMappingRequest, output: TestMappingResponse, kind: :request},
      {name: :test_parsing, input: TestParsingRequest, output: TestParsingResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_capability, input: CreateCapabilityRequest, output: CreateCapabilityResponse, kind: :request},
      {name: :get_capability, input: GetCapabilityRequest, output: GetCapabilityResponse, kind: :request},
      {name: :update_capability, input: UpdateCapabilityRequest, output: UpdateCapabilityResponse, kind: :request},
      {name: :delete_capability, input: DeleteCapabilityRequest, output: Nil, kind: :request},
      {name: :list_capabilities, input: ListCapabilitiesRequest, output: ListCapabilitiesResponse, kind: :request},
      {name: :create_partnership, input: CreatePartnershipRequest, output: CreatePartnershipResponse, kind: :request},
      {name: :get_partnership, input: GetPartnershipRequest, output: GetPartnershipResponse, kind: :request},
      {name: :update_partnership, input: UpdatePartnershipRequest, output: UpdatePartnershipResponse, kind: :request},
      {name: :delete_partnership, input: DeletePartnershipRequest, output: Nil, kind: :request},
      {name: :list_partnerships, input: ListPartnershipsRequest, output: ListPartnershipsResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :get_profile, input: GetProfileRequest, output: GetProfileResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: UpdateProfileResponse, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: Nil, kind: :request},
      {name: :list_profiles, input: ListProfilesRequest, output: ListProfilesResponse, kind: :request},
      {name: :create_transformer, input: CreateTransformerRequest, output: CreateTransformerResponse, kind: :request},
      {name: :get_transformer, input: GetTransformerRequest, output: GetTransformerResponse, kind: :request},
      {name: :update_transformer, input: UpdateTransformerRequest, output: UpdateTransformerResponse, kind: :request},
      {name: :delete_transformer, input: DeleteTransformerRequest, output: Nil, kind: :request},
      {name: :list_transformers, input: ListTransformersRequest, output: ListTransformersResponse, kind: :request},
    }
  end
end
