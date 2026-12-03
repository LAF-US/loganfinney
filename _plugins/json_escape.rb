# jekyll-seo-tag's seo_json_escape filter, for _includes/json-ld.html: it
# escapes the characters in the CV's text that could end the <script> early
require "jekyll-seo-tag"
Liquid::Template.register_filter(Jekyll::SeoTag::JSONFilters)
