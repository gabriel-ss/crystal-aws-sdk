module AWS::Rekognition::Paginators
  class DescribeProjects
    include ::Iterator(::AWS::Rekognition::DescribeProjectsResponse)

    @input : ::AWS::Rekognition::DescribeProjectsRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::DescribeProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_projects(@input)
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

  class DescribeProjectVersions
    include ::Iterator(::AWS::Rekognition::DescribeProjectVersionsResponse)

    @input : ::AWS::Rekognition::DescribeProjectVersionsRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::DescribeProjectVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_project_versions(@input)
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

  class GetCelebrityRecognition
    include ::Iterator(::AWS::Rekognition::GetCelebrityRecognitionResponse)

    @input : ::AWS::Rekognition::GetCelebrityRecognitionRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetCelebrityRecognitionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_celebrity_recognition(@input)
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

  class GetContentModeration
    include ::Iterator(::AWS::Rekognition::GetContentModerationResponse)

    @input : ::AWS::Rekognition::GetContentModerationRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetContentModerationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_content_moderation(@input)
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

  class GetFaceDetection
    include ::Iterator(::AWS::Rekognition::GetFaceDetectionResponse)

    @input : ::AWS::Rekognition::GetFaceDetectionRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetFaceDetectionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_face_detection(@input)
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

  class GetFaceSearch
    include ::Iterator(::AWS::Rekognition::GetFaceSearchResponse)

    @input : ::AWS::Rekognition::GetFaceSearchRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetFaceSearchRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_face_search(@input)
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

  class GetLabelDetection
    include ::Iterator(::AWS::Rekognition::GetLabelDetectionResponse)

    @input : ::AWS::Rekognition::GetLabelDetectionRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetLabelDetectionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_label_detection(@input)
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

  class GetPersonTracking
    include ::Iterator(::AWS::Rekognition::GetPersonTrackingResponse)

    @input : ::AWS::Rekognition::GetPersonTrackingRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetPersonTrackingRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_person_tracking(@input)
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

  class GetSegmentDetection
    include ::Iterator(::AWS::Rekognition::GetSegmentDetectionResponse)

    @input : ::AWS::Rekognition::GetSegmentDetectionRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetSegmentDetectionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_segment_detection(@input)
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

  class GetTextDetection
    include ::Iterator(::AWS::Rekognition::GetTextDetectionResponse)

    @input : ::AWS::Rekognition::GetTextDetectionRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::GetTextDetectionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_text_detection(@input)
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

  class ListCollections
    include ::Iterator(::AWS::Rekognition::ListCollectionsResponse)

    @input : ::AWS::Rekognition::ListCollectionsRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListCollectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collections(@input)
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

  class ListDatasetEntries
    include ::Iterator(::AWS::Rekognition::ListDatasetEntriesResponse)

    @input : ::AWS::Rekognition::ListDatasetEntriesRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListDatasetEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_entries(@input)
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

  class ListDatasetLabels
    include ::Iterator(::AWS::Rekognition::ListDatasetLabelsResponse)

    @input : ::AWS::Rekognition::ListDatasetLabelsRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListDatasetLabelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_labels(@input)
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

  class ListFaces
    include ::Iterator(::AWS::Rekognition::ListFacesResponse)

    @input : ::AWS::Rekognition::ListFacesRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListFacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_faces(@input)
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

  class ListMediaAnalysisJobs
    include ::Iterator(::AWS::Rekognition::ListMediaAnalysisJobsResponse)

    @input : ::AWS::Rekognition::ListMediaAnalysisJobsRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListMediaAnalysisJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_media_analysis_jobs(@input)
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

  class ListProjectPolicies
    include ::Iterator(::AWS::Rekognition::ListProjectPoliciesResponse)

    @input : ::AWS::Rekognition::ListProjectPoliciesRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListProjectPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_project_policies(@input)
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

  class ListStreamProcessors
    include ::Iterator(::AWS::Rekognition::ListStreamProcessorsResponse)

    @input : ::AWS::Rekognition::ListStreamProcessorsRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListStreamProcessorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_processors(@input)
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

  class ListUsers
    include ::Iterator(::AWS::Rekognition::ListUsersResponse)

    @input : ::AWS::Rekognition::ListUsersRequest

    def initialize(@client : ::AWS::Rekognition::Client, input : ::AWS::Rekognition::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users(@input)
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

class AWS::Rekognition::DescribeProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::DescribeProjectVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetCelebrityRecognitionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetContentModerationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetFaceDetectionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetFaceSearchRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetLabelDetectionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetPersonTrackingRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetSegmentDetectionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::GetTextDetectionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListCollectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListDatasetEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListDatasetLabelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListFacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListMediaAnalysisJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListProjectPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListStreamProcessorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Rekognition::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
