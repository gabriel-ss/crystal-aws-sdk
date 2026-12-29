module AWS::ACMPCA::Paginators
  class ListCertificateAuthorities
    include ::Iterator(::AWS::ACMPCA::ListCertificateAuthoritiesResponse)

    @input : ::AWS::ACMPCA::ListCertificateAuthoritiesRequest

    def initialize(@client : ::AWS::ACMPCA::Client, input : ::AWS::ACMPCA::ListCertificateAuthoritiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_authorities(@input)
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

  class ListCertificateAuthorityAssociations
    include ::Iterator(::AWS::ACMPCA::ListCertificateAuthorityAssociationsResponse)

    @input : ::AWS::ACMPCA::ListCertificateAuthorityAssociationsRequest

    def initialize(@client : ::AWS::ACMPCA::Client, input : ::AWS::ACMPCA::ListCertificateAuthorityAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_authority_associations(@input)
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

  class ListCertificateAuthorityReplicas
    include ::Iterator(::AWS::ACMPCA::ListCertificateAuthorityReplicasResponse)

    @input : ::AWS::ACMPCA::ListCertificateAuthorityReplicasRequest

    def initialize(@client : ::AWS::ACMPCA::Client, input : ::AWS::ACMPCA::ListCertificateAuthorityReplicasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_authority_replicas(@input)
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

  class ListPermissions
    include ::Iterator(::AWS::ACMPCA::ListPermissionsResponse)

    @input : ::AWS::ACMPCA::ListPermissionsRequest

    def initialize(@client : ::AWS::ACMPCA::Client, input : ::AWS::ACMPCA::ListPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permissions(@input)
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

  class ListTags
    include ::Iterator(::AWS::ACMPCA::ListTagsResponse)

    @input : ::AWS::ACMPCA::ListTagsRequest

    def initialize(@client : ::AWS::ACMPCA::Client, input : ::AWS::ACMPCA::ListTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags(@input)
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

class AWS::ACMPCA::ListCertificateAuthoritiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACMPCA::ListCertificateAuthorityAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACMPCA::ListCertificateAuthorityReplicasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACMPCA::ListPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACMPCA::ListTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
