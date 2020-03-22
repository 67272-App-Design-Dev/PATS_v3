source 'https://rubygems.org'

ruby '3.4.7'

gem 'rails', '8.1.1'
gem 'sqlite3', '~> 2.0'
gem 'puma', '~> 6.0'
gem 'propshaft'
gem 'importmap-rails'
gem 'turbo-rails'
gem 'stimulus-rails'
gem 'dartsass-rails'
gem 'jbuilder', '~> 2.12'
gem 'bcrypt', '~> 3.1'

# CSS & JS frameworks
gem 'materialize-sass', '0.100.2.1'
gem 'jquery-rails'
gem 'jquery-ui-rails'

# App-specific gems
gem 'chronic', '~> 0.10'
gem 'simple_form', '~> 5.3'
gem 'cancancan', '~> 3.6'
gem 'validates_timeliness', git: "https://github.com/adzap/validates_timeliness"
gem 'time_date_helpers', '0.0.2'
gem 'carrierwave', '~> 3.0'
gem 'will_paginate', '~> 4.0'

gem 'mime-types', '~> 3.4'

group :development, :test do
  gem 'debug', platforms: [:mri, :mingw, :x64_mingw]
  gem 'capybara', '~> 3.40'
  gem 'selenium-webdriver', '~> 4.0'
  gem 'better_errors'
  gem 'binding_of_caller'
  gem 'hirb'
  gem 'faker', '~> 3.4'
  gem 'populator', '1.0.0'
  gem 'factory_bot_rails', '~> 6.0'
  gem 'simplecov', '~> 0.22'
  gem 'shoulda-context', '~> 2.0'
  gem 'shoulda-matchers', '~> 6.0'
  gem 'minitest', '~> 5.25'
  gem 'minitest-rails', '~> 8.0'
  gem 'minitest-reporters', '~> 1.7'
  gem 'rails-controller-testing', '~> 1.0'
  gem 'cucumber-rails', '~> 3.0', require: false
  gem 'database_cleaner'
  gem 'launchy'
  gem 'letter_opener'
end

group :development do
  gem 'web-console', '~> 4.0'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]
