module AWS::ConnectContactLens::Paginators
  class ListRealtimeContactAnalysisSegments
    include ::Iterator(::AWS::ConnectContactLens::ListRealtimeContactAnalysisSegmentsResponse)

    @input : ::AWS::ConnectContactLens::ListRealtimeContactAnalysisSegmentsRequest

    def initialize(@client : ::AWS::ConnectContactLens::Client, input : ::AWS::ConnectContactLens::ListRealtimeContactAnalysisSegmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_realtime_contact_analysis_segments(@input)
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

class AWS::ConnectContactLens::ListRealtimeContactAnalysisSegmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
