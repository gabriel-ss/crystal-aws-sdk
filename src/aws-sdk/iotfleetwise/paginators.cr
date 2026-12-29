module AWS::IoTFleetWise::Paginators
  class GetVehicleStatus
    include ::Iterator(::AWS::IoTFleetWise::GetVehicleStatusResponse)

    @input : ::AWS::IoTFleetWise::GetVehicleStatusRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::GetVehicleStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_vehicle_status(@input)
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

  class ListCampaigns
    include ::Iterator(::AWS::IoTFleetWise::ListCampaignsResponse)

    @input : ::AWS::IoTFleetWise::ListCampaignsRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListCampaignsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_campaigns(@input)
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

  class ListDecoderManifests
    include ::Iterator(::AWS::IoTFleetWise::ListDecoderManifestsResponse)

    @input : ::AWS::IoTFleetWise::ListDecoderManifestsRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListDecoderManifestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_decoder_manifests(@input)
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

  class ListDecoderManifestNetworkInterfaces
    include ::Iterator(::AWS::IoTFleetWise::ListDecoderManifestNetworkInterfacesResponse)

    @input : ::AWS::IoTFleetWise::ListDecoderManifestNetworkInterfacesRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListDecoderManifestNetworkInterfacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_decoder_manifest_network_interfaces(@input)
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

  class ListDecoderManifestSignals
    include ::Iterator(::AWS::IoTFleetWise::ListDecoderManifestSignalsResponse)

    @input : ::AWS::IoTFleetWise::ListDecoderManifestSignalsRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListDecoderManifestSignalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_decoder_manifest_signals(@input)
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

  class ListFleets
    include ::Iterator(::AWS::IoTFleetWise::ListFleetsResponse)

    @input : ::AWS::IoTFleetWise::ListFleetsRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleets(@input)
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

  class ListVehiclesInFleet
    include ::Iterator(::AWS::IoTFleetWise::ListVehiclesInFleetResponse)

    @input : ::AWS::IoTFleetWise::ListVehiclesInFleetRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListVehiclesInFleetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vehicles_in_fleet(@input)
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

  class ListModelManifests
    include ::Iterator(::AWS::IoTFleetWise::ListModelManifestsResponse)

    @input : ::AWS::IoTFleetWise::ListModelManifestsRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListModelManifestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_manifests(@input)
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

  class ListModelManifestNodes
    include ::Iterator(::AWS::IoTFleetWise::ListModelManifestNodesResponse)

    @input : ::AWS::IoTFleetWise::ListModelManifestNodesRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListModelManifestNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_manifest_nodes(@input)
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

  class ListSignalCatalogs
    include ::Iterator(::AWS::IoTFleetWise::ListSignalCatalogsResponse)

    @input : ::AWS::IoTFleetWise::ListSignalCatalogsRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListSignalCatalogsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signal_catalogs(@input)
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

  class ListSignalCatalogNodes
    include ::Iterator(::AWS::IoTFleetWise::ListSignalCatalogNodesResponse)

    @input : ::AWS::IoTFleetWise::ListSignalCatalogNodesRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListSignalCatalogNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signal_catalog_nodes(@input)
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

  class ListStateTemplates
    include ::Iterator(::AWS::IoTFleetWise::ListStateTemplatesResponse)

    @input : ::AWS::IoTFleetWise::ListStateTemplatesRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListStateTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_state_templates(@input)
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

  class ListVehicles
    include ::Iterator(::AWS::IoTFleetWise::ListVehiclesResponse)

    @input : ::AWS::IoTFleetWise::ListVehiclesRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListVehiclesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vehicles(@input)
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

  class ListFleetsForVehicle
    include ::Iterator(::AWS::IoTFleetWise::ListFleetsForVehicleResponse)

    @input : ::AWS::IoTFleetWise::ListFleetsForVehicleRequest

    def initialize(@client : ::AWS::IoTFleetWise::Client, input : ::AWS::IoTFleetWise::ListFleetsForVehicleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleets_for_vehicle(@input)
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

class AWS::IoTFleetWise::GetVehicleStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListCampaignsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListDecoderManifestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListDecoderManifestNetworkInterfacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListDecoderManifestSignalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListVehiclesInFleetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListModelManifestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListModelManifestNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListSignalCatalogsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListSignalCatalogNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListStateTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListVehiclesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTFleetWise::ListFleetsForVehicleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
