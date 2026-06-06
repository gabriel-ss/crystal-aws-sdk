require "./rest_common"

# restXml protocol client. Error parsing lives in the generated
# `*Error.from_response` methods.
private module AWS::RestXMLClient
  include RestCommonClient
end
