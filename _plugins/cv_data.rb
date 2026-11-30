# Reads cv.yaml into site.data["cv"], so the page's structured data uses the CV's own facts
Jekyll::Hooks.register :site, :post_read do |site|
  site.data["cv"] = SafeYAML.load_file(File.join(site.source, "cv.yaml"))
end
