# Auth spec helpers: `with_env` sets and restores env vars; `with_aws_files`
# points `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE` at temp files;
# `with_isolated_aws` does both with the host's own AWS settings out of the way.

require "digest/sha1"
require "file_utils"
require "json"

module AuthSpecHelpers
  # Sets the given env vars for the block and restores them after, even on
  # raise. A nil value unsets the var.
  def self.with_env(vars : Hash(String, String?), &)
    saved = {} of String => String?
    vars.each do |k, v|
      saved[k] = ENV[k]?
      if v.nil?
        ENV.delete(k)
      else
        ENV[k] = v
      end
    end
    yield
  ensure
    saved.try &.each do |k, v|
      if v.nil?
        ENV.delete(k)
      else
        ENV[k] = v
      end
    end
  end

  # Writes the INI strings to temp files and points the env vars at them. A
  # nil argument writes an empty file rather than unsetting the var, so the
  # host's real `~/.aws` files never leak in.
  def self.with_aws_files(credentials : String? = nil, config : String? = nil, &)
    dir = ::File.tempname("aws-auth-spec", "")
    ::Dir.mkdir_p(dir)
    creds_path = ::Path[dir, "credentials"].to_s
    config_path = ::Path[dir, "config"].to_s
    ::File.write(creds_path, credentials || "")
    ::File.write(config_path, config || "")

    env = {
      "AWS_SHARED_CREDENTIALS_FILE" => creds_path,
      "AWS_CONFIG_FILE"             => config_path,
    } of String => String?

    with_env(env) { yield }
  ensure
    dir.try { |d| ::FileUtils.rm_rf(d) }
  end

  # Unsets every `AWS_*` env var, points the config files at temp files, and
  # turns IMDS off; `vars` applies on top.
  def self.with_isolated_aws(vars = {} of String => String?, *, credentials : String? = nil, config : String? = nil, &)
    ambient = ENV.keys.select(&.starts_with?("AWS_")).to_h { |key| {key, nil.as(String?)} }
    ambient["AWS_EC2_METADATA_DISABLED"] = "true"
    with_env(ambient) do
      with_aws_files(credentials: credentials, config: config) do
        with_env(vars.to_h { |key, value| {key, value.as(String?)} }) { yield }
      end
    end
  end

  # Points `HOME` at a temp directory with an empty SSO token cache and yields
  # the directory.
  def self.with_sso_home(&)
    dir = ::File.tempname("aws-sso-home", "")
    ::Dir.mkdir_p(::Path[dir, ".aws", "sso", "cache"].to_s)
    with_env({"HOME" => dir, "AWS_SDK_SSO_CACHE_DIR" => nil, "AWS_CONFIG_FILE" => nil} of String => String?) do
      yield dir
    end
  ensure
    dir.try { |d| ::FileUtils.rm_rf(d) }
  end

  # Writes the token cache file for `key`, a session name or start URL.
  def self.write_sso_cache(home : String, key : String, payload) : Nil
    sha = ::Digest::SHA1.hexdigest(key)
    ::File.write(::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s, payload.to_json)
  end
end
