# Reads cv.yaml into site.data["cv"], so the page's structured data uses the CV's own facts
Jekyll::Hooks.register :site, :post_read do |site|
  site.data["cv"] = SafeYAML.load_file(File.join(site.source, "cv.yaml"))
end

# A RenderCV section can contain entries directly or group them under subsections.
module RenderCVFilters
  def cv_entries(section)
    Array(section).flat_map do |entry|
      entry.is_a?(Hash) && entry.key?("entries") ? cv_entries(entry["entries"]) : [entry]
    end
  end
end

Liquid::Template.register_filter(RenderCVFilters)
