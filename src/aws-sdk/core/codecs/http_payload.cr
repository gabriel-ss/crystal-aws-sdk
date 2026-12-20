require "http/client"
require "../errors"
require "../forward_compat"
require "../document"

module AWS::Core
  # Decoding of REST response bodies into generated structures: the
  # whole JSON body (`json_body`) or a single `@httpPayload`
  # member. A required payload must be present; an optional one is nil
  # when the body is empty. `shape` and `member` name the structure and
  # member in the error raised for a missing required structured payload.
  module HttpPayload
    extend self

    def json_body(response : ::HTTP::Client::Response, type : T) forall T
      body = response.body
      type.from_json(body.nil? || body.empty? ? "{}" : body)
    end

    def bytes(response : ::HTTP::Client::Response, *, required : Bool) : Bytes?
      return response.body.to_slice.dup if required
      response.body.try { |b| b.empty? ? nil : b.to_slice.dup }
    end

    def stream(response : ::HTTP::Client::Response, *, required : Bool) : ::IO?
      return ::IO::Memory.new(response.body.to_slice.dup) if required
      response.body.try { |b| b.empty? ? nil : ::IO::Memory.new(b.to_slice.dup) }
    end

    def string(response : ::HTTP::Client::Response, *, required : Bool) : String?
      return response.body if required
      response.body.try { |b| b.empty? ? nil : b }
    end

    def enum_value(response : ::HTTP::Client::Response, type : E.class, *, required : Bool) forall E
      body = response.body
      return if !required && body.empty?
      E.parse?(body) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(E, body)
    end

    # A structure, union or document payload; `type` is anything with
    # `from_json` (a structure, a union module, `AWS::Document`).
    def json(response : ::HTTP::Client::Response, type : T, *, required : Bool, shape : String = "", member : String = "") forall T
      body = response.body
      if required
        type.from_json(body.presence || raise ::AWS::EmptyResponseBodyError.new(shape, member, response))
      else
        body.empty? ? nil : type.from_json(body)
      end
    end
  end
end
