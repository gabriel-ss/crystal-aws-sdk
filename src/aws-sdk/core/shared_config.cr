require "./shared_config_parser"

# Lookup in the shared `~/.aws/config` and `~/.aws/credentials` files:
# default paths, section naming, and merging the two files into one
# profile. Every resolver that reads these files goes through here.
#
# https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-files.html
module AWS::SharedConfig
  extend self

  # One parsed INI file, tagged with the filesystem identity it was
  # parsed from.
  private record CachedFile,
    stamp : {Time, Int64},
    sections : Hash(String, Hash(String, String))

  # Parsed files, keyed by path and stamped with mtime and size, so one
  # client construction parses each file once and a rewritten file
  # (`aws configure`, `aws sso login`) is re-read. One entry per path.
  #
  # The stamp misses a rewrite that keeps the size within one mtime tick,
  # and a symlink repointed at a same-size target with a pinned mtime
  # (Nix); `clear_cache!` covers both.
  @@cache = {} of String => CachedFile
  @@cache_mutex = Mutex.new

  # Drops every cached parse, for changes the stamp can't see.
  def clear_cache! : Nil
    @@cache_mutex.synchronize { @@cache.clear }
  end

  # `AWS_CONFIG_FILE` when set and non-empty (as Go's SDK), else
  # `~/.aws/config`. `HOME` is read only in the fallback.
  def config_file_path : String | Path
    ENV["AWS_CONFIG_FILE"]?.presence || default_aws_config_file
  end

  # `AWS_SHARED_CREDENTIALS_FILE` when set and non-empty, else
  # `~/.aws/credentials`.
  def credentials_file_path : String | Path
    ENV["AWS_SHARED_CREDENTIALS_FILE"]?.presence || default_shared_credentials_file
  end

  private def default_aws_config_file : Path
    Path[home_or_raise("AWS_CONFIG_FILE"), ".aws", "config"]
  end

  private def default_shared_credentials_file : Path
    Path[home_or_raise("AWS_SHARED_CREDENTIALS_FILE"), ".aws", "credentials"]
  end

  # `Path.home`, raising an `AWS::Error` that names the override env var
  # when `HOME` is unset.
  def home_or_raise(override_env_var : String) : Path
    Path.home
  rescue KeyError
    raise ::AWS::Error.new(
      "Can't locate `~/.aws/` — `HOME` is not set. Either export `HOME`, " \
      "or override the specific path via `#{override_env_var}`."
    )
  end

  # The config file names profiles `[profile <name>]`, except `[default]`.
  # The credentials file uses bare `[<name>]` throughout.
  def config_section_name(profile : String) : String
    profile == "default" ? "default" : "profile #{profile}"
  end

  # A profile's settings merged from both files (both may contribute to
  # one profile), or `nil` when neither has it.
  def load_profile(profile : String) : Hash(String, String)?
    config_section = load_ini_section(config_file_path, config_section_name(profile))
    # botocore and Go also accept `[profile default]`.
    if config_section.nil? && profile == "default"
      config_section = load_ini_section(config_file_path, "profile default")
    end
    credentials_section = load_ini_section(credentials_file_path, profile)

    return if config_section.nil? && credentials_section.nil?
    # The credentials file wins on overlap.
    merged = config_section || {} of String => String
    credentials_section.try &.each { |k, v| merged[k] = v }
    merged
  end

  # One section of an INI file, as a copy: callers (`load_profile`'s
  # merge among them) mutate it, which must not reach the cache.
  private def load_ini_section(path : String | Path, section : String) : Hash(String, String)?
    parsed_sections(path).try(&.[section]?).try(&.dup)
  end

  # Returns every section of `path`, parsing only when the cached
  # entry is absent or its filesystem stamp no longer matches.
  private def parsed_sections(path : String | Path) : Hash(String, Hash(String, String))?
    key = path.to_s
    info = ::File.info?(key)
    # A directory resolves to nil rather than failing in `File.open`.
    return unless info && info.file?
    stamp = {info.modification_time, info.size}

    @@cache_mutex.synchronize do
      cached = @@cache[key]?
      return cached.sections if cached && cached.stamp == stamp

      sections = ::File.open(key) { |file| ::AWS::SharedConfigParser.parse(file, key) }
      @@cache[key] = CachedFile.new(stamp: stamp, sections: sections)
      sections
    end
  rescue ::File::NotFoundError
    # Deleted between the stat and the open.
    nil
  end

  # A config-file section by literal name, e.g. `sso-session <name>`.
  def load_config_section(section : String) : Hash(String, String)?
    load_ini_section(config_file_path, section)
  end
end
