# frozen_string_literal: true

require 'fileutils'

module Ottogen
  # Mirrors the site's assets/ directory into the build output.
  #
  # The destination is cleared before each copy so that rebuilding never nests
  # assets inside a previous copy and never leaves behind files that were
  # deleted from the source.
  module Assets
    DIR = 'assets'

    def self.sync(build_dir)
      return unless Dir.exist?(DIR)

      destination = File.join(build_dir, DIR)
      FileUtils.rm_rf(destination)
      FileUtils.cp_r(DIR, destination)
    end
  end
end
