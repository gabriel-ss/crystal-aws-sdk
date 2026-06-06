require "./json_error_parsing"
require "./rest_common"

# restJson1 protocol client: `RestCommonClient` plus JSON error parsing.
private module AWS::RestJSONClient
  include RestCommonClient
  include JSONErrorParsing
end
