# Applies _data/settings.yml (edited in Pages CMS) on top of _config.yml, so
# templates keep using site.title, site.short_title and site.description.
# Blank values are ignored, so the site never ends up without a title.
Jekyll::Hooks.register :site, :post_read do |site|
  settings = site.data['settings']
  next unless settings.is_a?(Hash)

  settings.each do |key, value|
    next if value.nil? || value.to_s.strip.empty?
    site.config[key] = value
  end
end
