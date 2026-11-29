# frozen_string_literal: true

require "tmpdir"
require "advent_tools/day_generator"

RSpec.describe AdventTools::DayGenerator do
  let(:root) { Dir.mktmpdir }

  after { FileUtils.remove_entry(root) }

  def generator(day: 2, slug: "rate_limiter")
    described_class.new(day:, slug:, root:)
  end

  describe "#call" do
    it "creates a zero-padded day folder with lib, spec and README" do
      dir = generator.call

      expect(dir).to eq(File.join(root, "days/02_rate_limiter"))
      expect(Dir.glob("**/*", base: dir)).to include("README.md", "lib/rate_limiter.rb", "spec/rate_limiter_spec.rb")
    end

    it "fills in the module name and slug" do
      dir = generator.call

      expect(File.read(File.join(dir, "lib/rate_limiter.rb"))).to include("module RateLimiter")
      expect(File.read(File.join(dir, "spec/rate_limiter_spec.rb"))).to include('require "rate_limiter"')
    end

    it "refuses to overwrite an existing day" do
      generator.call

      expect { generator.call }.to raise_error(described_class::Error, /already exists/)
    end
  end

  describe "validation" do
    it "accepts a day given as a string" do
      expect(generator(day: "07").day).to eq(7)
    end

    it "rejects days outside December" do
      expect { generator(day: 32) }.to raise_error(described_class::Error, /1\.\.31/)
    end

    it "rejects non-numeric days" do
      expect { generator(day: "two") }.to raise_error(described_class::Error, /must be a number/)
    end

    it "rejects slugs that are not snake_case" do
      expect { generator(slug: "Rate-Limiter") }.to raise_error(described_class::Error, /snake_case/)
    end
  end
end
