# Builds the `OperationTraits.new(...)` kwargs for every protocol-client
# writer. `include_streaming` is false for awsJson / awsQuery, which have no
# `@streaming` members; `for_stream_exec` marks the `stream_exec` (streaming
# or event-stream response) call sites.
require "../../aws-sdk/core/checksums/algorithm"

module AWS::Codegen::Render::TraitKwargs
  def self.build(operation_name : String, operation, *, include_streaming : Bool, for_stream_exec : Bool = false) : Array(String)
    out = [] of String
    if operation.request_compression_encoding == "gzip"
      out << "compress: true"
      # 10 KiB is `OperationTraits`' default, as in Smithy.
      if (min_size = operation.request_min_compression_size) && min_size != 10_240
        out << "request_min_compression_size: #{min_size}"
      end
    end
    # `aws.protocols#httpChecksum` request side:
    # - `requestChecksumRequired` without `requestAlgorithmMember`, or the
    #   legacy `@httpChecksumRequired`: MD5 in `Content-MD5`, as the trait
    #   requires.
    # - `requestChecksumRequired` with `requestAlgorithmMember`: a checksum
    #   is always sent (CRC32 unless the caller picks one).
    # - `requestAlgorithmMember` alone (S3 `PutObject`): see below.
    rich_md5 = operation.request_checksum_required? && operation.request_checksum_algorithm_member.nil?
    out << "compute_content_md5: true" if operation.http_checksum_required? || rich_md5
    out << "request_checksum_required: true" if operation.request_checksum_required? && !operation.request_checksum_algorithm_member.nil?
    # `smithy.api#auth: []` (e.g. STS `AssumeRoleWithSAML`): not signed.
    out << "unsigned: true" if operation.unsigned?
    # `aws.auth#unsignedPayload`: signed, with an `UNSIGNED-PAYLOAD` body hash.
    out << "unsigned_payload: true" if operation.unsigned_payload?
    # `aws.api#clientDiscoveredEndpoint`, and its `required: true`.
    out << "endpoint_discovery_modeled: true" if operation.endpoint_discovery_modeled?
    out << "endpoint_discovery_required: true" if operation.endpoint_discovery_required?
    if (algo_member = operation.request_checksum_algorithm_member) && !operation.unit_input?
      # `request_checksum_algorithm` is the caller's pick (`.to_s` gives the
      # wire name), nil when unset so `Config#request_checksum_calculation`
      # decides. `_modeled` lets the middleware add a default checksum on
      # ops like S3 `PutObject` that don't require one.
      out << "request_checksum_algorithm_modeled: true"
      out << %(request_checksum_algorithm: input.#{algo_member}.try(&.to_s))
    end
    # Streaming request body: signed as `UNSIGNED-PAYLOAD`, not read to hash.
    out << "request_streaming: true" if include_streaming && operation.streaming_payload?
    # `@requiresLength` payload: a body of unknown length raises before sending.
    out << "requires_length: true" if operation.requires_length?
    # Output reaches a `@sensitive` member (credentials): the response body
    # is not debug-logged.
    out << "response_contains_sensitive: true" if operation.response_contains_sensitive?
    # Streamed responses are checksummed while read, so the buffered-body
    # checksum check is skipped.
    out << "response_streaming: true" if for_stream_exec && (operation.streaming_output? || !operation.event_stream_output.nil?)
    # Event-stream bodies are unbounded: the connection is discarded after
    # the block rather than drained for reuse.
    out << "event_stream: true" if for_stream_exec && !operation.event_stream_output.nil?
    unless supported_response_checksums(operation).empty?
      # A class constant (`emit_checksum_constants`) avoids allocating the
      # list per call.
      out << "response_checksum_algorithms: #{checksum_constant_name(operation_name)}"
      # Validation is on by default whatever the input's validation-mode
      # member says ("clients MUST validate the checksum of the response by
      # default", `httpChecksum` trait); `Config#response_checksum_validation`
      # can relax it.
      if operation.response_checksum_validation_member && !operation.unit_input?
        out << "validate_response_checksum: true"
      end
    end
    # Modeled `smithy.api#retryable` errors, as class constants
    # (`emit_retry_constants`).
    errors = operation.errors
    if errors
      retryable_errs = errors.select(&.retryable?)
      throttling_errs = retryable_errs.select(&.throttling?)
      unless retryable_errs.empty?
        out << "retryable_error_codes: #{retryable_constant_name(operation_name)}"
      end
      unless throttling_errs.empty?
        out << "throttling_error_codes: #{throttling_constant_name(operation_name)}"
      end
    end
    out
  end

  def self.retryable_constant_name(operation_name : String) : String
    "RETRYABLE_ERRORS_#{operation_name.upcase}"
  end

  def self.throttling_constant_name(operation_name : String) : String
    "THROTTLING_ERRORS_#{operation_name.upcase}"
  end

  # Emits `RETRYABLE_ERRORS_<OP>` / `THROTTLING_ERRORS_<OP>` sets of the wire
  # codes of `@retryable` (and `throttling: true`) errors. Empty sets are not
  # emitted, matching `build`.
  def self.emit_retry_constants(io : IO, operations) : Nil
    operations.each do |operation_name, operation|
      errors = operation.errors
      next if errors.nil?
      retryable_errs = errors.select(&.retryable?)
      next if retryable_errs.empty?
      throttling_errs = retryable_errs.select(&.throttling?)
      io << "    private " << retryable_constant_name(operation_name) << " = ::Set(::String){"
      retryable_errs.each_with_index do |err, i|
        io << ", " unless i == 0
        io << err.wire_code.inspect
      end
      io << "}\n"
      next if throttling_errs.empty?
      io << "    private " << throttling_constant_name(operation_name) << " = ::Set(::String){"
      throttling_errs.each_with_index do |err, i|
        io << ", " unless i == 0
        io << err.wire_code.inspect
      end
      io << "}\n"
    end
  end

  def self.checksum_constant_name(operation_name : String) : String
    "RESPONSE_CHECKSUMS_#{operation_name.upcase}"
  end

  # The modeled response algorithms the SDK can compute (no XXHASH variants).
  def self.supported_response_checksums(operation) : Array(String)
    operation.response_checksum_algorithms.select { |name| AWS::Core::ChecksumAlgorithm::SUPPORTED_ALGORITHMS.includes?(name.upcase) }
  end

  # Emits `private RESPONSE_CHECKSUMS_<OP> = [...]` in the Client class for
  # each op with response checksum algorithms.
  def self.emit_checksum_constants(io : IO, operations) : Nil
    operations.each do |operation_name, operation|
      algos = supported_response_checksums(operation)
      next if algos.empty?
      io << "    private " << checksum_constant_name(operation_name) << " = " << algos.inspect << "\n"
    end
  end
end
