module AWS::PartnerCentralAccount::Paginators
  class ListBusinessPlans
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlansResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlansRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plans(@input)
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

  class ListBusinessPlanAttachmentImportTasks
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentImportTasksResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentImportTasksRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentImportTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plan_attachment_import_tasks(@input)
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

  class ListBusinessPlanAttachments
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentsResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentsRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plan_attachments(@input)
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

  class ListBusinessPlanHistory
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlanHistoryResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlanHistoryRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlanHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plan_history(@input)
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

  class ListBusinessPlanSubmissionTasks
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlanSubmissionTasksResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlanSubmissionTasksRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlanSubmissionTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plan_submission_tasks(@input)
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

  class ListBusinessPlanAssociations
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlanAssociationsResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlanAssociationsRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlanAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plan_associations(@input)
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

  class ListBusinessPlanItems
    include ::Iterator(::AWS::PartnerCentralAccount::ListBusinessPlanItemsResponse)

    @input : ::AWS::PartnerCentralAccount::ListBusinessPlanItemsRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListBusinessPlanItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_plan_items(@input)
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

  class ListConnectionInvitations
    include ::Iterator(::AWS::PartnerCentralAccount::ListConnectionInvitationsResponse)

    @input : ::AWS::PartnerCentralAccount::ListConnectionInvitationsRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListConnectionInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connection_invitations(@input)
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

  class ListConnections
    include ::Iterator(::AWS::PartnerCentralAccount::ListConnectionsResponse)

    @input : ::AWS::PartnerCentralAccount::ListConnectionsRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connections(@input)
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

  class ListPartners
    include ::Iterator(::AWS::PartnerCentralAccount::ListPartnersResponse)

    @input : ::AWS::PartnerCentralAccount::ListPartnersRequest

    def initialize(@client : ::AWS::PartnerCentralAccount::Client, input : ::AWS::PartnerCentralAccount::ListPartnersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_partners(@input)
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

class AWS::PartnerCentralAccount::ListBusinessPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListBusinessPlanAttachmentImportTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListBusinessPlanAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListBusinessPlanHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListBusinessPlanSubmissionTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListBusinessPlanAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListBusinessPlanItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListConnectionInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralAccount::ListPartnersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
