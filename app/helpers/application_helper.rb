module ApplicationHelper
  def debugger_div
    return if Rails.env.production?

    render partial: "layouts/debugger"
  end

  def code_decorate(language = "erb", options = {}, &block)
    return "" unless block_given?

    begin
      code = capture(&block).strip_heredoc.strip# if code.respond_to?(:strip_heredoc)
      lexer = Rouge::Lexer.find(language) || Rouge::Lexers::PlainText.new
      formatter = Rouge::Formatters::HTML.new({
        css_class: "code",
        line_numbers: true
      }.merge(options))

      content_tag(:pre, class: "code whitespace-pre-wrap text-sm") { formatter.format(lexer.lex(code)).html_safe }
    rescue => e
      Rails.logger.error "Rouge code highlighting failed: #{e.message}"
      content_tag(:pre, capture(&block), class: "decorate-error")
    end
  end

  def drawer(view_context = ApplicationController.renderer, &)
    content = capture(&)
    view_context.render partial: "layouts/drawer", locals: { content: }
  end
end
