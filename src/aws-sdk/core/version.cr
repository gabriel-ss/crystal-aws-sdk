module AWS
  # Read from shard.yml when the application compiles.
  VERSION = {{ read_file("#{__DIR__}/../../../shard.yml").lines.find(&.starts_with?("version:")).split(":")[1].strip }}
end
