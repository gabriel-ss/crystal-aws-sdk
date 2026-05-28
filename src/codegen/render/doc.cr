require "json"
require "./naming"

module AWS::Codegen::Render::Doc
  # Wrap column, including the `# ` prefix.
  WRAP_COLUMN = 76

  # Documentation text stripped of HTML and wrapped, without the `# ` prefix
  # (for macro arguments, where the macro adds it). Empty for nil or blank input.
  def self.plain(html : ::String?) : ::String
    return "" if html.nil?
    text = strip_html(html).strip
    return "" if text.empty?
    String.build do |io|
      paragraphs(text).each_with_index do |para, idx|
        io << "\n" if idx > 0
        wrap_paragraph(para, WRAP_COLUMN - 2).each do |line|
          io << line << "\n"
        end
      end
    end.chomp
  end

  # Writes the doc block and, when the trait is set, an `@[Deprecated(...)]`
  # line at the same indent. The caller writes the declaration next.
  def self.emit_docs_with_deprecation(io : IO, deprecated : ::JSON::Any?, documentation : ::String?, indent : ::String = "") : Nil
    io << format_with_deprecation(deprecated, documentation, indent: indent)
    if annotation_line = Render::Naming.deprecated_annotation(deprecated)
      io << indent << annotation_line << "\n"
    end
  end

  # Like `format`, with the `@deprecated` note (raw trait body) as a first
  # paragraph.
  def self.format_with_deprecation(deprecated : ::JSON::Any?, html : ::String?, indent : ::String = "") : ::String
    dep_note = Render::Naming.deprecated_doc(deprecated)
    return format(html, indent: indent) if dep_note.nil?
    doc_text = html.try { |raw| strip_html(raw).strip.presence }
    if doc_text.nil?
      format(dep_note, indent: indent)
    else
      # `format` output ends with `\n`, so this yields `<dep>\n<indent>#\n<doc>`.
      "#{format(dep_note, indent: indent)}#{indent}#\n#{format(html, indent: indent)}"
    end
  end

  # Renders Smithy `@documentation` HTML as Crystal doc comments, each line
  # prefixed with `indent`. Ends with `\n` when non-empty; empty for nil or
  # blank input.
  def self.format(html : ::String?, indent : ::String = "") : ::String
    return "" if html.nil?
    text = strip_html(html).strip
    return "" if text.empty?

    width = WRAP_COLUMN - indent.bytesize - 2
    width = 40 if width < 40
    String.build do |io|
      paragraphs(text).each_with_index do |para, idx|
        io << indent << "#\n" if idx > 0
        wrap_paragraph(para, width).each do |line|
          io << indent << "#"
          io << ' ' << line unless line.empty?
          io << "\n"
        end
      end
    end
  end

  # Splits on blank lines; a paragraph keeps its internal newlines.
  private def self.paragraphs(text : ::String) : ::Array(::String)
    out = [] of ::String
    current = ::String::Builder.new
    text.each_line do |raw|
      line = raw.rstrip
      if line.empty?
        s = current.to_s
        out << s unless s.empty?
        current = ::String::Builder.new
      else
        current << '\n' unless current.empty?
        current << line
      end
    end
    last = current.to_s
    out << last unless last.empty?
    out
  end

  private def self.wrap_paragraph(para : ::String, width : ::Int32) : ::Array(::String)
    lines = para.split('\n')
    has_bullets = lines.any?(&.starts_with?("- "))
    has_structure = lines.any? { |line| line.starts_with?("> ") || line.starts_with?("```") }
    if has_structure
      return lines
    end
    if has_bullets
      return wrap_bullets(lines, width)
    end
    wrap_text(lines.join(' '), width)
  end

  # Each bullet wraps with a 2-space hanging indent.
  private def self.wrap_bullets(lines : ::Array(::String), width : ::Int32) : ::Array(::String)
    out = [] of ::String
    lines.each do |line|
      if line.starts_with?("- ")
        body = line.sub("- ", "")
        wrapped = wrap_text(body, width - 2)
        wrapped.each_with_index do |wrapped_line, idx|
          out << (idx == 0 ? "- #{wrapped_line}" : "  #{wrapped_line}")
        end
      elsif !line.empty?
        out << line
      end
    end
    out
  end

  # Word-wraps one logical line; words longer than `width` (URLs) get their
  # own line.
  private def self.wrap_text(text : ::String, width : ::Int32) : ::Array(::String)
    out = [] of ::String
    line = ::String::Builder.new
    text.split(' ').each do |word|
      next if word.empty?
      if line.empty?
        line << word
      elsif line.bytesize + 1 + word.bytesize <= width
        line << ' ' << word
      else
        out << line.to_s
        line = ::String::Builder.new
        line << word
      end
    end
    s = line.to_s
    out << s unless s.empty?
    out
  end

  # Converts the HTML subset AWS `@documentation` uses (including docbook
  # tags) to Markdown-ish text. Unknown tags are reduced to their text.
  private def self.strip_html(html : ::String) : ::String
    s = html.dup

    # Code blocks first, so their contents survive the later tag stripping.
    s = s.gsub(/<\s*(pre|programlisting)[^>]*>(.*?)<\s*\/\s*\1\s*>/im) do |_|
      inner = $2
      "\n\n```\n#{decode_entities(strip_tags_only(inner)).strip}\n```\n\n"
    end

    s = s.gsub(/<\s*code[^>]*>(.*?)<\s*\/\s*code\s*>/im) do |_|
      inner = decode_entities(strip_tags_only($1)).strip
      inner.empty? ? "" : "`#{inner}`"
    end

    # Anchors → `[text](url)`; anchors without href keep only their text.
    s = s.gsub(/<\s*a\b[^>]*href\s*=\s*"([^"]*)"[^>]*>(.*?)<\s*\/\s*a\s*>/im) do |_|
      url = $1
      txt = decode_entities(strip_tags_only($2)).strip
      txt.empty? ? "" : "[#{txt}](#{url})"
    end
    s = s.gsub(/<\s*a\b[^>]*>(.*?)<\s*\/\s*a\s*>/im) { decode_entities(strip_tags_only($1)) }

    s = s.gsub(/<\s*(b|strong)\b[^>]*>(.*?)<\s*\/\s*\1\s*>/im) do |_|
      inner = decode_entities(strip_tags_only($2)).strip
      inner.empty? ? "" : "**#{inner}**"
    end
    s = s.gsub(/<\s*(i|em)\b[^>]*>(.*?)<\s*\/\s*\1\s*>/im) do |_|
      inner = decode_entities(strip_tags_only($2)).strip
      inner.empty? ? "" : "*#{inner}*"
    end

    # Lists → `- ` bullets, set off by blank lines.
    s = s.gsub(/<\s*ul[^>]*>(.*?)<\s*\/\s*ul\s*>/im) do |_|
      items = scan_list_items($1)
      "\n\n" + items.map { |i| "- #{i}" }.join("\n") + "\n\n"
    end
    s = s.gsub(/<\s*ol[^>]*>(.*?)<\s*\/\s*ol\s*>/im) do |_|
      items = scan_list_items($1)
      "\n\n" + items.map { |i| "- #{i}" }.join("\n") + "\n\n"
    end

    # `<note>` / `<important>` / `<warning>` → a bold label paragraph. The
    # inner text keeps its newlines: it may hold a converted list.
    s = s.gsub(/<\s*(note|important|warning)[^>]*>(.*?)<\s*\/\s*\1\s*>/im) do |_|
      kind = $1.capitalize
      inner = $2
      inner.strip.empty? ? "" : "\n\n**#{kind}:**\n\n#{inner}\n\n"
    end

    s = s.gsub(/<\s*\/?\s*(p|br|div|h[1-6])\s*\/?\s*>/i, "\n\n")

    s = s.gsub(/<[^>]+>/, "")

    s = decode_entities(s)
    collapse_blank_lines(s)
  end

  # `<li>` payloads with whitespace collapsed; nested lists are flattened.
  private def self.scan_list_items(inner : ::String) : ::Array(::String)
    items = [] of ::String
    inner.scan(/<\s*li[^>]*>(.*?)<\s*\/\s*li\s*>/im) do |match|
      txt = decode_entities(strip_tags_only(match[1])).strip
      items << collapse_whitespace(txt) unless txt.empty?
    end
    items
  end

  private def self.strip_tags_only(s : ::String) : ::String
    s.gsub(/<[^>]+>/, "")
  end

  private def self.decode_entities(s : ::String) : ::String
    s.gsub(/&(amp|lt|gt|quot|apos|nbsp|#\d+|#x[0-9a-fA-F]+);/) do |match|
      case $1
      when "amp"  then "&"
      when "lt"   then "<"
      when "gt"   then ">"
      when "quot" then "\""
      when "apos" then "'"
      when "nbsp" then " "
      else
        spec = $1
        if spec.starts_with?("#x")
          spec[2..].to_i(16).chr.to_s rescue match
        elsif spec.starts_with?("#")
          spec[1..].to_i.chr.to_s rescue match
        else
          match
        end
      end
    end
  end

  private def self.collapse_whitespace(s : ::String) : ::String
    s.gsub(/\s+/, " ").strip
  end

  private def self.collapse_blank_lines(s : ::String) : ::String
    s.gsub(/\n{3,}/, "\n\n")
  end
end
