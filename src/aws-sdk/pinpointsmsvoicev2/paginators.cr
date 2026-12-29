module AWS::PinpointSMSVoiceV2::Paginators
  class DescribeAccountAttributes
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeAccountAttributesResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeAccountAttributesRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeAccountAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_account_attributes(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeAccountLimits
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeAccountLimitsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeAccountLimitsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeAccountLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_account_limits(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeConfigurationSets
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeConfigurationSetsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeConfigurationSetsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeConfigurationSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_configuration_sets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeKeywords
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeKeywordsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeKeywordsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeKeywordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_keywords(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeNotifyConfigurations
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeNotifyConfigurationsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeNotifyConfigurationsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeNotifyConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_notify_configurations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeNotifyTemplates
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeNotifyTemplatesResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeNotifyTemplatesRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeNotifyTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_notify_templates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeOptedOutNumbers
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeOptedOutNumbersResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeOptedOutNumbersRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeOptedOutNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_opted_out_numbers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeOptOutLists
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeOptOutListsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeOptOutListsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeOptOutListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_opt_out_lists(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribePhoneNumbers
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribePhoneNumbersResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribePhoneNumbersRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribePhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_phone_numbers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribePools
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribePoolsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribePoolsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribePoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_pools(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeProtectConfigurations
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeProtectConfigurationsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeProtectConfigurationsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeProtectConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_protect_configurations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRcsAgentCountryLaunchStatus
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRcsAgentCountryLaunchStatusResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentCountryLaunchStatusRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentCountryLaunchStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_rcs_agent_country_launch_status(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRcsAgents
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRcsAgentsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_rcs_agents(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrationAttachments
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationAttachmentsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationAttachmentsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registration_attachments(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrationFieldDefinitions
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldDefinitionsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldDefinitionsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registration_field_definitions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrationFieldValues
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldValuesResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldValuesRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registration_field_values(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrations
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registrations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrationSectionDefinitions
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationSectionDefinitionsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationSectionDefinitionsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationSectionDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registration_section_definitions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrationTypeDefinitions
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationTypeDefinitionsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationTypeDefinitionsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationTypeDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registration_type_definitions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeRegistrationVersions
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeRegistrationVersionsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationVersionsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeRegistrationVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registration_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeSenderIds
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeSenderIdsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeSenderIdsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeSenderIdsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_sender_ids(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeSpendLimits
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeSpendLimitsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeSpendLimitsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeSpendLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_spend_limits(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeVerifiedDestinationNumbers
    include ::Iterator(::AWS::PinpointSMSVoiceV2::DescribeVerifiedDestinationNumbersResponse)

    @input : ::AWS::PinpointSMSVoiceV2::DescribeVerifiedDestinationNumbersRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::DescribeVerifiedDestinationNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_verified_destination_numbers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAvailablePhoneNumbers
    include ::Iterator(::AWS::PinpointSMSVoiceV2::ListAvailablePhoneNumbersResponse)

    @input : ::AWS::PinpointSMSVoiceV2::ListAvailablePhoneNumbersRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::ListAvailablePhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_available_phone_numbers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNotifyCountries
    include ::Iterator(::AWS::PinpointSMSVoiceV2::ListNotifyCountriesResponse)

    @input : ::AWS::PinpointSMSVoiceV2::ListNotifyCountriesRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::ListNotifyCountriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notify_countries(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPoolOriginationIdentities
    include ::Iterator(::AWS::PinpointSMSVoiceV2::ListPoolOriginationIdentitiesResponse)

    @input : ::AWS::PinpointSMSVoiceV2::ListPoolOriginationIdentitiesRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::ListPoolOriginationIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pool_origination_identities(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListProtectConfigurationRuleSetNumberOverrides
    include ::Iterator(::AWS::PinpointSMSVoiceV2::ListProtectConfigurationRuleSetNumberOverridesResponse)

    @input : ::AWS::PinpointSMSVoiceV2::ListProtectConfigurationRuleSetNumberOverridesRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::ListProtectConfigurationRuleSetNumberOverridesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protect_configuration_rule_set_number_overrides(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRegistrationAssociations
    include ::Iterator(::AWS::PinpointSMSVoiceV2::ListRegistrationAssociationsResponse)

    @input : ::AWS::PinpointSMSVoiceV2::ListRegistrationAssociationsRequest

    def initialize(@client : ::AWS::PinpointSMSVoiceV2::Client, input : ::AWS::PinpointSMSVoiceV2::ListRegistrationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registration_associations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end
end

class AWS::PinpointSMSVoiceV2::DescribeAccountAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeAccountLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeConfigurationSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeKeywordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeNotifyConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeNotifyTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeOptedOutNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeOptOutListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribePhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribePoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeProtectConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRcsAgentCountryLaunchStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRcsAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationSectionDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationTypeDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeRegistrationVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeSenderIdsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeSpendLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::DescribeVerifiedDestinationNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::ListAvailablePhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::ListNotifyCountriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::ListPoolOriginationIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::ListProtectConfigurationRuleSetNumberOverridesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointSMSVoiceV2::ListRegistrationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
