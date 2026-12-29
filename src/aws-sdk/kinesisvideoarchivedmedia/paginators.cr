module AWS::KinesisVideoArchivedMedia::Paginators
  class GetImages
    include ::Iterator(::AWS::KinesisVideoArchivedMedia::GetImagesResponse)

    @input : ::AWS::KinesisVideoArchivedMedia::GetImagesRequest

    def initialize(@client : ::AWS::KinesisVideoArchivedMedia::Client, input : ::AWS::KinesisVideoArchivedMedia::GetImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_images(@input)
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

  class ListFragments
    include ::Iterator(::AWS::KinesisVideoArchivedMedia::ListFragmentsResponse)

    @input : ::AWS::KinesisVideoArchivedMedia::ListFragmentsRequest

    def initialize(@client : ::AWS::KinesisVideoArchivedMedia::Client, input : ::AWS::KinesisVideoArchivedMedia::ListFragmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fragments(@input)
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

class AWS::KinesisVideoArchivedMedia::GetImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisVideoArchivedMedia::ListFragmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
