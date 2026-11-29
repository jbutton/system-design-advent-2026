# frozen_string_literal: true

require "fileutils"

module AdventTools
  # Scaffolds days/NN_slug/ from templates/day/.
  #
  # Template paths and contents may use three placeholders:
  #   __DAY__    -> zero-padded day number ("02")
  #   __SLUG__   -> snake_case slug ("rate_limiter")
  #   __MODULE__ -> CamelCase module name ("RateLimiter")
  # A trailing ".tt" is stripped so templates are ignored by RuboCop and RSpec.
  class DayGenerator
    class Error < StandardError; end

    TEMPLATE_DIR = File.expand_path("../../templates/day", __dir__)
    SLUG_FORMAT = /\A[a-z][a-z0-9_]*\z/
    DAYS = (1..31)

    attr_reader :day, :slug

    def initialize(day:, slug:, root:, template_dir: TEMPLATE_DIR)
      @day = parse_day(day)
      @slug = parse_slug(slug)
      @root = root
      @template_dir = template_dir
    end

    def call
      raise Error, "#{target_dir} already exists" if Dir.exist?(target_dir)

      template_files.each { |relative| copy(relative) }
      target_dir
    end

    def target_dir
      File.join(@root, "days", "#{padded_day}_#{slug}")
    end

    def module_name
      slug.split("_").map(&:capitalize).join
    end

    private

    def parse_day(value)
      number = Integer(value.to_s, 10)
      raise Error, "day must be in #{DAYS}, got #{number}" unless DAYS.cover?(number)

      number
    rescue ArgumentError
      raise Error, "day must be a number, got #{value.inspect}"
    end

    def parse_slug(value)
      value = value.to_s
      raise Error, "slug must be snake_case, got #{value.inspect}" unless value.match?(SLUG_FORMAT)

      value
    end

    def padded_day
      format("%02d", day)
    end

    def template_files
      Dir.glob("**/*", File::FNM_DOTMATCH, base: @template_dir)
         .reject { |relative| File.directory?(File.join(@template_dir, relative)) }
    end

    def copy(relative)
      destination = File.join(target_dir, render(relative).delete_suffix(".tt"))
      FileUtils.mkdir_p(File.dirname(destination))
      File.write(destination, render(File.read(File.join(@template_dir, relative))))
    end

    def render(text)
      text.gsub("__DAY__", padded_day).gsub("__SLUG__", slug).gsub("__MODULE__", module_name)
    end
  end
end
