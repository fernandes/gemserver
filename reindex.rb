#!/usr/bin/env ruby
# Script to reindex all gems in the geminabox data directory

require "bundler/setup"
require "geminabox"

# Set the data directory
Geminabox.data = File.expand_path("./data", __dir__)

puts "Reindexing gems in #{Geminabox.data}..."

# Create indexer and regenerate all indexes
indexer = Gem::Indexer.new(Geminabox.data, build_legacy: false)
indexer.generate_index

puts "Reindexing complete!"
puts "Generated index files:"
Dir.glob(File.join(Geminabox.data, "specs.*.gz")).sort.each do |file|
  puts "  - #{File.basename(file)}"
end
