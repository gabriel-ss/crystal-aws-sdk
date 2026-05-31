require "json"

# Extracts the error message from an AWS JSON error body. Services often send
# it under a generic key rather than the modeled one, so the modeled key and
# `message`, `Message`, `errorMessage` are tried in turn, as other AWS SDKs
# do. nil for a malformed body, a non-object root or no matching string.
module AWS::Core::JsonErrorMessage
  GENERIC_ALIASES = {"message", "Message", "errorMessage"}

  def self.extract(body : String, *, modeled_key : String) : String?
    return if body.empty?
    parsed = begin
      ::JSON.parse(body)
    rescue ::JSON::ParseException
      return
    end
    root = parsed.as_h?
    return if root.nil?
    # The modeled member may have deserialized to nil (e.g. a non-string
    # value), so it is checked here too.
    if value = lookup_string(root, modeled_key)
      return value
    end
    GENERIC_ALIASES.each do |alias_key|
      next if alias_key == modeled_key
      if value = lookup_string(root, alias_key)
        return value
      end
    end
    nil
  end

  private def self.lookup_string(root : ::Hash(::String, ::JSON::Any), key : ::String) : ::String?
    value = root[key]?
    return if value.nil?
    str = value.as_s?
    str unless str.nil? || str.empty?
  end
end
