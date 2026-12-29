module AWS::SecretsManager::Paginators
  class BatchGetSecretValue
    include ::Iterator(::AWS::SecretsManager::BatchGetSecretValueResponse)

    @input : ::AWS::SecretsManager::BatchGetSecretValueRequest

    def initialize(@client : ::AWS::SecretsManager::Client, input : ::AWS::SecretsManager::BatchGetSecretValueRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.batch_get_secret_value(@input)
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

  class ListResourcePolicies
    include ::Iterator(::AWS::SecretsManager::ListResourcePoliciesResponse)

    @input : ::AWS::SecretsManager::ListResourcePoliciesRequest

    def initialize(@client : ::AWS::SecretsManager::Client, input : ::AWS::SecretsManager::ListResourcePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_policies(@input)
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

  class ListSecrets
    include ::Iterator(::AWS::SecretsManager::ListSecretsResponse)

    @input : ::AWS::SecretsManager::ListSecretsRequest

    def initialize(@client : ::AWS::SecretsManager::Client, input : ::AWS::SecretsManager::ListSecretsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_secrets(@input)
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

  class ListSecretVersionIds
    include ::Iterator(::AWS::SecretsManager::ListSecretVersionIdsResponse)

    @input : ::AWS::SecretsManager::ListSecretVersionIdsRequest

    def initialize(@client : ::AWS::SecretsManager::Client, input : ::AWS::SecretsManager::ListSecretVersionIdsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_secret_version_ids(@input)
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

class AWS::SecretsManager::BatchGetSecretValueRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecretsManager::ListResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecretsManager::ListSecretsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecretsManager::ListSecretVersionIdsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
