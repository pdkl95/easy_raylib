#!/usr/bin/env ruby

EASY_RAYLIB_DIR = File.expand_path('../..', __FILE__)

DEPEND = File.join(EASY_RAYLIB_DIR, 'ext', 'easy_raylib', 'depend')

orig = File.read(DEPEND)
orig.gsub! "\\\n", ''
orig.gsub! "  ", ' '

class Rule
  def initialize(line)
    fields = line.split(' ')
    @target = fields.first
    @deps = fields[1..-1]

    @deps.delete_if do |path|
      path.start_with? '/'
    end
  end

  def to_s
    "#{@target} #{@deps.join(' ')}"
  end
end

rules = orig.lines.map do |line|
  Rule.new(line)
end

puts rules.join("\n")
#puts rules.first

