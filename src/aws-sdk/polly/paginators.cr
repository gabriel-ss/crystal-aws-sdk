module AWS::Polly::Paginators
  class ListSpeechSynthesisTasks
    include ::Iterator(::AWS::Polly::ListSpeechSynthesisTasksResponse)

    @input : ::AWS::Polly::ListSpeechSynthesisTasksRequest

    def initialize(@client : ::AWS::Polly::Client, input : ::AWS::Polly::ListSpeechSynthesisTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_speech_synthesis_tasks(@input)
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

class AWS::Polly::ListSpeechSynthesisTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
