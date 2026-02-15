ENV["BUNDLE_GEMFILE"] ||= File.expand_path("../Gemfile", __dir__)

require "bundler/setup" # Set up gems listed in the Gemfile.

# Stub Sprockets::Rails so gems like materialize-sass that reference it
# don't blow up when using Propshaft instead of Sprockets.
module Sprockets
  module Rails
    VERSION = "0"
    module Helper
      class AssetNotFound < StandardError; end
    end
  end
end
