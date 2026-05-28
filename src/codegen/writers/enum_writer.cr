class AWS::Codegen::Render::Enum
  def to_s(io : IO) : Nil
    io << %(require "../core/macros/aws_enum"\n\n)
    io << "module AWS::" << @module_name << "\n"
    io << Doc.format_with_deprecation(@deprecated, @documentation, indent: "  ")
    # The absolute path is for converter references (avoids enum-vs-Converters
    # shadowing); the bare name is for the `enum` declaration itself.
    io << "  ::AWS::Core.define_aws_enum(::AWS::" << @module_name << "::" << @shape_name << ", " << @shape_name << ",\n"
    @members.each do |member, value, doc, deprecated|
      # `Doc.plain` omits the `# ` prefix; the macro adds it. Deprecation goes
      # into the doc text because enum-variant annotations aren't reachable
      # from the macro expansion.
      doc_text = Doc.plain(doc)
      if dep_note = Render::Naming.deprecated_doc(deprecated)
        doc_text = doc_text.empty? ? dep_note : "#{dep_note}\n\n#{doc_text}"
      end
      doc_literal = doc_text.empty? ? %("") : doc_text.inspect
      io << "    {" << member << ", " << value.inspect << ", " << doc_literal << "},\n"
    end
    io << "  )\n"
    io << "end\n"
  end
end
