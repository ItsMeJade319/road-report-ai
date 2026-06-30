module ApplicationHelper
  def render_markdown(text)
    renderer = Redcarpet::Render::HTML.new(hard_wrap: true, filter_html: true)
    markdown = Redcarpet::Markdown.new(renderer, autolink: true, tables: true, fenced_code_blocks: true, strikethrough: true)
    markdown.render(text.to_s).html_safe
  end

  def incident_badge_class(type)
    case type
    when "traffic_jam"   then "bg-yellow-100 text-yellow-800"
    when "accident"      then "bg-red-100 text-red-800"
    when "road_closure"  then "bg-purple-100 text-purple-800"
    when "flooding"      then "bg-blue-100 text-blue-800"
    else                      "bg-gray-100 text-gray-700"
    end
  end
end
