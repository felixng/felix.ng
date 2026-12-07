require 'date'

# Publishes the newest entry in now/ at /now/.
#
# Every update is its own dated file in now/ (e.g. now/07122026.md), edited in
# Pages CMS under "Now updates". The entry with the latest `date` (dd/mm/yyyy)
# is also rendered at /now/; each entry stays available at /now/<filename>.
# Entries with `published: false` are skipped by Jekyll before this runs.
module Jekyll
  class NowLatestGenerator < Generator
    safe true
    priority :low

    DIR = 'now'.freeze

    def generate(site)
      entries = site.pages.select do |page|
        page.dir == "/#{DIR}/" && page.name != 'index.html' && page.name != 'index.md'
      end
      return if entries.empty?

      latest = entries.max_by { |page| [parse_date(page.data['date']), page.name] }

      copy = Page.new(site, site.source, DIR, latest.name)
      copy.data['permalink'] = "/#{DIR}/"
      site.pages << copy
    end

    private

    def parse_date(value)
      case value
      when Date, Time then value.to_date
      when String
        begin
          Date.strptime(value.strip, '%d/%m/%Y')
        rescue ArgumentError
          Date.parse(value) rescue Date.new(0)
        end
      else Date.new(0)
      end
    end
  end
end
