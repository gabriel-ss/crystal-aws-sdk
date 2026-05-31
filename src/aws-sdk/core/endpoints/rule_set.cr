require "json"
require "../errors"

# AST for a Smithy `@endpointRuleSet`
# (https://smithy.io/2.0/additional-specs/rules-engine/specification.html),
# parsed from the trait's JSON. Codegen lowers it into each service's
# `resolve_endpoint` method; there is no runtime interpreter, so the
# `JSON::Any` values here never reach generated code.
module AWS::Endpoints
  # Raised when resolution reaches an `error` rule or no rule matches.
  class ResolutionError < ::AWS::Error
  end

  # A resolved endpoint's auth scheme: the signer uses `signing_name` /
  # `signing_region` for the SigV4 scope and `signing_region_set` for SigV4a.
  # `disable_double_encoding` turns off SigV4's second path encoding (S3).
  record AuthScheme,
    name : String,
    signing_name : String? = nil,
    signing_region : String? = nil,
    disable_double_encoding : Bool? = nil,
    signing_region_set : Array(String)? = nil

  # A resolver's output. `extra_properties` holds rule-set properties other
  # than `authSchemes`, e.g. S3's `backend: "S3Express"` and DynamoDB's
  # `metricValues`.
  record ResolvedEndpoint,
    url : URI,
    headers : Hash(String, Array(String)) = {} of String => Array(String),
    auth_schemes : Array(AuthScheme) = [] of AuthScheme,
    extra_properties : Hash(String, String | Bool | Array(String))? = nil

  # A rule-set parameter. `built_in` ties it to an SDK-wide value
  # (`AWS::Region`, `AWS::UseFIPS`) that the config supplies.
  class Parameter
    include ::JSON::Serializable

    @[::JSON::Field(key: "type")]
    getter type : String
    @[::JSON::Field(key: "builtIn")]
    getter built_in : String?
    @[::JSON::Field(key: "required")]
    getter? required : Bool = false
    @[::JSON::Field(key: "default")]
    getter default : ::JSON::Any?
    @[::JSON::Field(key: "documentation")]
    getter documentation : String?
    @[::JSON::Field(key: "deprecated")]
    getter deprecated : Deprecated?

    class Deprecated
      include ::JSON::Serializable
      getter message : String?
      getter since : String?
    end
  end

  # A literal, `{"ref": "Name"}` or `{"fn": "...", "argv": [...]}`, kept as raw
  # JSON and discriminated by codegen.
  alias Expression = ::JSON::Any

  # A function call that must be truthy for its rule to apply; `assign` binds
  # the result for later conditions and templates (`{PartitionResult#dnsSuffix}`).
  class Condition
    include ::JSON::Serializable

    getter fn : String
    getter argv : Array(Expression) = [] of Expression
    getter assign : String?
  end

  # The JSON `type` field selects the subclass.
  abstract class Rule
    include ::JSON::Serializable

    use_json_discriminator "type", {
      tree:     TreeRule,
      endpoint: EndpointRule,
      error:    ErrorRule,
    }

    getter type : String
    getter conditions : Array(Condition) = [] of Condition
    getter documentation : String?
  end

  class TreeRule < Rule
    getter rules : Array(Rule) = [] of Rule
  end

  class EndpointRule < Rule
    getter endpoint : Endpoint
  end

  class ErrorRule < Rule
    getter error : Expression
  end

  # An endpoint rule's result: URL template, properties (`authSchemes` and
  # others) and headers added to the request.
  class Endpoint
    include ::JSON::Serializable

    getter url : Expression
    getter properties : Hash(String, ::JSON::Any) = {} of String => ::JSON::Any
    getter headers : Hash(String, Array(Expression)) = {} of String => Array(Expression)
  end

  class RuleSet
    include ::JSON::Serializable

    getter version : String
    getter parameters : Hash(String, Parameter)
    getter rules : Array(Rule)

    def self.from_trait(json : String) : self
      from_json(json)
    end
  end
end
