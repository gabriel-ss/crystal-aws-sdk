require "http/client"

{% unless flag?(:without_openssl) %}
  require "openssl"

  # Bindings the stdlib doesn't declare. `X509_STORE_load_locations` is
  # deprecated in OpenSSL 3.0, but LibreSSL lacks `X509_STORE_load_file`.
  lib LibCrypto
    fun x509_store_new = X509_STORE_new : X509_STORE
    fun x509_store_free = X509_STORE_free(store : X509_STORE)
    fun x509_store_load_locations = X509_STORE_load_locations(store : X509_STORE, file : Char*, dir : Char*) : Int
  end

  lib LibSSL
    fun ssl_ctx_set_cert_store = SSL_CTX_set_cert_store(ctx : SSLContext, store : LibCrypto::X509_STORE)
  end
{% end %}

module AWS::Core::TLS
  {% unless flag?(:without_openssl) %}
    # A client TLS context that trusts only the CA certificates in the PEM
    # file `ca_bundle`. As in every AWS SDK, the bundle replaces the system
    # trust store rather than adding to it.
    #
    # The default context already loaded the system paths and
    # `ca_certificates=` only adds, so the store is swapped for one holding
    # just the bundle; other context settings are kept.
    #
    # Raises `AWS::Error` naming the path when the file can't be read or
    # holds no certificate.
    def self.client_context(ca_bundle : String) : ::OpenSSL::SSL::Context::Client
      store = LibCrypto.x509_store_new
      raise ::AWS::Error.new("Couldn't allocate an X509 store for ca_bundle #{ca_bundle.inspect}") if store.null?
      if LibCrypto.x509_store_load_locations(store, ca_bundle, Pointer(UInt8).null) != 1
        LibCrypto.x509_store_free(store)
        detail = ::OpenSSL::Error.new("X509_STORE_load_locations").message
        raise ::AWS::Error.new(
          "Couldn't load the CA bundle #{ca_bundle.inspect} (ca_bundle / AWS_CA_BUNDLE): " \
          "it must be a readable PEM file with at least one certificate (#{detail})"
        )
      end
      context = ::OpenSSL::SSL::Context::Client.new
      # Takes ownership of `store` and frees the default one.
      LibSSL.ssl_ctx_set_cert_store(context.to_unsafe, store)
      context
    end
  {% end %}

  # The TLS context for `uri`: the caller's own `tls` context wins;
  # otherwise a context from `ca_bundle` for an https URI; otherwise `tls`
  # unchanged.
  def self.context_for(uri : ::URI, tls : ::HTTP::Client::TLSContext, ca_bundle : String?) : ::HTTP::Client::TLSContext
    {% if flag?(:without_openssl) %}
      tls
    {% else %}
      return tls if tls.is_a?(::OpenSSL::SSL::Context::Client) || tls == false
      return tls unless ca_bundle && uri.scheme.try(&.downcase) == "https"
      client_context(ca_bundle)
    {% end %}
  end
end
