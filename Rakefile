# frozen_string_literal: true

require "rspec/core/rake_task"
require "rubocop/rake_task"
require_relative "lib/advent_tools/day_generator"

RSpec::Core::RakeTask.new(:spec) do |t|
  t.pattern = "{spec,days/*/spec}/**/*_spec.rb"
end

RuboCop::RakeTask.new

desc "Scaffold a new day, e.g. rake 'new[2,rate_limiter]'"
task :new, %i[day slug] do |_task, args|
  dir = AdventTools::DayGenerator.new(day: args.fetch(:day), slug: args.fetch(:slug), root: __dir__).call
  puts "Created #{dir.delete_prefix("#{__dir__}/")}"
end

task default: %i[rubocop spec]
