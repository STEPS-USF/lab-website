source 'https://rubygems.org'

gem 'jekyll', '~> 4.4'

group :jekyll_plugins do
  # Keep these above the al-folio gems: the theme patches jekyll-cache-bust when it loads.
  gem 'jekyll-cache-bust'
  gem 'jekyll-link-attributes'      # opens external links in a new tab
  gem 'jekyll-regex-replace'
  gem 'jekyll-scholar', '~> 7.3'    # BibTeX -> publications
  gem 'jekyll-sitemap'

  # al-folio theme. Versions are pinned to the al-folio v1.2 release.
  gem 'al_folio_core', '= 1.0.15'
  gem 'al_citations', '= 1.0.1'     # used by the publication layout
end

gem 'al_folio_upgrade', '= 1.0.3'   # `bundle exec al-folio upgrade overrides audit`
