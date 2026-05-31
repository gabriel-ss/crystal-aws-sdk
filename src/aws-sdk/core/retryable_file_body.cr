module AWS::Core
  # Read-only, path-backed request body. The file opens on first read
  # (queued bodies cost no fds) and `#size` stats the path without
  # opening it. On retry, `RetryMiddleware` uses `rebuild_for_retry` to
  # get an instance with its own fd, so an abandoned attempt never shares
  # a file position with the next one.
  #
  # A plain `File` body is also retry-safe (the retry middleware reopens
  # it by path); use this class when deferred opening or size-without-open
  # matters.
  class RetryableFileBody < IO
    getter path : String

    # `nil` until first read, and again after `#close`; the next read reopens.
    @file : File? = nil
    # Guards lazy open and close against concurrent use of one instance
    # (a leaked fd, or a reader handed an fd another fiber closed).
    @open_mutex : ::Mutex = ::Mutex.new

    def initialize(@path : String)
    end

    private def file : File
      # Fast path: a non-nil `@file` was fully opened.
      cached = @file
      return cached if cached
      @open_mutex.synchronize do
        @file ||= File.new(@path, "rb")
      end
    end

    def read(slice : Bytes) : Int32
      file.read(slice)
    end

    def write(slice : Bytes) : Nil
      raise ::IO::Error.new("AWS::Core::RetryableFileBody is read-only")
    end

    def close : Nil
      @open_mutex.synchronize do
        @file.try &.close
        @file = nil
      end
    end

    def pos : Int64
      file.pos
    end

    def pos=(value) : Int64
      file.pos = value.to_i64
    end

    # File size via `File.info`, without opening the file.
    def size : Int64
      ::File.info(@path).size
    end

    def rewind : self
      file.rewind
      self
    end

    # An independent, unopened instance for the same path.
    def rebuild_for_retry : RetryableFileBody
      RetryableFileBody.new(@path)
    end
  end
end
