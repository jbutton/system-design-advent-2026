# frozen_string_literal: true

ROOT = File.expand_path("..", __dir__)

# Each day lives in days/NN_slug/ with its own lib/ and spec/.
# Put every day's lib/ (and the shared lib/) on the load path.
[File.join(ROOT, "lib"), *Dir[File.join(ROOT, "days/*/lib")]].each do |path|
  $LOAD_PATH.unshift(path) unless $LOAD_PATH.include?(path)
end

RSpec.configure do |config|
  config.expect_with(:rspec) { |c| c.include_chain_clauses_in_custom_matcher_descriptions = true }
  config.mock_with(:rspec) { |m| m.verify_partial_doubles = true }
  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.disable_monkey_patching!
  config.example_status_persistence_file_path = ".rspec_status"
  config.order = :random
  Kernel.srand config.seed
end
