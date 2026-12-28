# frozen_string_literal: true

require_relative "lib/easy_raylib/version"

Gem::Specification.new do |spec|
  spec.name = "easy_raylib"
  spec.version = EasyRaylib::VERSION
  spec.authors = ["Brent Sanders"]
  spec.email = ["pdkl95@gmail.com"]

  spec.license = 'Zlib'

  spec.summary = "Raylib bindings without any dependencies."
  spec.description = "Raylib bindings without any dependencies. Raylib is built from included source."
  spec.homepage = "https://github.com/pdkl95/easy_raylib"
  spec.required_ruby_version = "~> 4.0.2"
  spec.metadata["source_code_uri"] = "https://github.com/pdkl95/easy_raylib"

  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore test/])
    end
  end
  spec.require_paths = ["lib"]
  spec.extensions = ["ext/easy_raylib/extconf.rb"]

  spec.requirements << "raylib's requirements for your environment"

  # try to disable RDoc as much as possible
  # (documentation is handled elsewhere)
  spec.rdoc_options << '--exclude' << 'lib'
end
