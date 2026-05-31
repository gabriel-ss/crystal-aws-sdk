require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/endpoint_path_prefix"

# `EndpointPathPrefixMiddleware` prepends a custom endpoint's path
# (`endpoint_url: "https://example.com/custom"`) to every operation path.

private def context_for(request_path : String, endpoint : String) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(path: request_path, endpoint: endpoint)
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::EndpointPathPrefixMiddleware do
  it "prepends the endpoint's path prefix to the operation path" do
    context = context_for("/MyOp", "https://example.com/custom")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/custom/MyOp")
  end

  it "strips a trailing slash from the prefix before joining" do
    context = context_for("/MyOp", "https://example.com/custom/")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/custom/MyOp")
  end

  it "handles a multi-segment prefix" do
    context = context_for("/Op", "https://example.com/a/b/c")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/a/b/c/Op")
  end

  it "no-ops when the endpoint has no path prefix" do
    context = context_for("/MyOp", "https://example.com")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/MyOp")
  end

  it "no-ops when the endpoint path is just `/`" do
    context = context_for("/MyOp", "https://example.com/")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/MyOp")
  end

  it "concatenates the prefix even when the operation path already starts with it" do
    # Joined unconditionally, like smithy-go's `JoinPath`: `/v1` + `/v1/MyOp` is
    # what the user configured, not a duplicate to collapse.
    {
      "/v1/MyOp"  => "/v1/v1/MyOp",
      "/v100/foo" => "/v1/v100/foo",
      "/v1"       => "/v1/v1",
    }.each do |path, expected|
      context = context_for(path, "https://example.com/v1")
      AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
      context.request.path.should eq(expected)
    end
  end

  it "treats `//` as a no-prefix endpoint (collapses degenerate leading-slash combinations)" do
    # `URI.parse("https://example.com//").path` is `"//"`, which strips to empty.
    context = context_for("/Op", "https://example.com//")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/Op")
  end

  it "normalizes a leading-slash prefix to single-slash on the wire" do
    # `//api/Op` would read as an authority (RFC 3986), so the prefix is
    # stripped and joined with a single `/`.
    context = context_for("/Op", "https://example.com//api")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/api/Op")
  end

  it "normalizes a request path missing its leading slash (defensive)" do
    # Codegen always emits a leading `/`; this guards against `/v1Op`.
    context = context_for("Op", "https://example.com/v1")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/v1/Op")
  end

  it "merges endpoint-URL query params into the request" do
    # E.g. a gateway's `?tenant=abc`.
    context = context_for("/Op", "https://example.com/v1?tenant=abc&trace=on")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.path.should eq("/v1/Op")
    query = context.request.query.not_nil!
    query.should contain("tenant=abc")
    query.should contain("trace=on")
  end

  it "still passes the request down the chain" do
    called = 0
    context = context_for("/Op", "https://example.com/x")
    AWS::EndpointPathPrefixMiddleware.new.call(context, ->(_ctx : AWS::Middleware::Context) {
      called += 1
      ::HTTP::Client::Response.new(200, body: "")
    })
    called.should eq(1)
  end

  # Endpoint query bytes are copied verbatim, not round-tripped through
  # URI::Params form encoding: SigV4 signs the query as RFC 3986, where `%20`
  # and `+` differ.
  it "preserves the endpoint-query bytes when no key collides" do
    context = context_for("/Op", "https://example.com/v1?key=val%20one")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.query.not_nil!.should contain("key=val%20one")
    context.request.query.not_nil!.should_not contain("key=val+one")
  end

  it "preserves literal `+` in the endpoint query" do
    context = context_for("/Op", "https://example.com/v1?key=a+b")
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    context.request.query.not_nil!.should contain("key=a+b")
  end

  it "filters colliding endpoint segments without reformatting the survivors" do
    # One endpoint key collides and is dropped; the other passes through verbatim.
    context = context_for("/Op", "https://example.com/v1?tenant=baked-in&trace=val%2Bplus")
    context.request.query = "tenant=request-set"
    AWS::EndpointPathPrefixMiddleware.new.call(context, NEXT_CALL)
    query = context.request.query.not_nil!
    query.should contain("tenant=request-set")
    query.should_not contain("tenant=baked-in")
    query.should contain("trace=val%2Bplus")
  end
end
