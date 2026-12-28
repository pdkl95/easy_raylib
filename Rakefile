# frozen_string_literal: true

require 'tempfile'
require "bundler/gem_tasks"
require "rake/extensiontask"

task build: :compile

GEMSPEC = Gem::Specification.load("easy_raylib.gemspec")

Gem::PackageTask.new(GEMSPEC) do |pkg|
end

Rake::ExtensionTask.new("easy_raylib", GEMSPEC) do |ext|
  ext.ext_dir = 'ext/easy_raylib'
  ext.lib_dir = "lib/easy_raylib"
  ext.source_pattern = '*.{h,c}'
end

##########################################################################
# Built Source

TOP_SRCDIR = File.expand_path('..', __FILE__)

EXT_SRC_DIR = File.join(TOP_SRCDIR, 'ext', 'easy_raylib')

BUILT_SRC_FROM_M4 = {
  "#{EXT_SRC_DIR}/raylib_constants_ifdef.c" => "#{EXT_SRC_DIR}/raylib_constants_ifdef.m4"
}

M4 = if ENV.has_key?('M4')
       ENV['M4']
     else
       'm4'
     end
 
desc 'Recreates source files that are built from M4 templates'
task :rebuild_source_from_m4 do
  BUILT_SRC_FROM_M4.each_pair do |outfile,in_m4|
    sh "#{M4} -s #{in_m4} > #{outfile}"
  end
end

##########################################################################
# Documentation

DOC_DIR = File.join(TOP_SRCDIR, 'doc')
DOC_HTML_DIR = File.join(DOC_DIR, 'html')

README_MD = File.join(TOP_SRCDIR, "README.md")
README_HTML = File.join(DOC_HTML_DIR, "README.html")

PANDOC = if ENV.has_key?('PANDOC')
           ENV['PANDOC']
         else
           'pandoc'
         end

PANDOC_MD2HTML_FILTER = File.join(TOP_SRCDIR, 'doc', 'pandoc_filter_md_to_html.lua')
PANDOC_PREFIX_PATH_FILTER = File.join(TOP_SRCDIR, 'doc', 'pandoc_prefix_path.lua')
PANDOC_HL_THEME   = File.join(TOP_SRCDIR, 'doc', 'solarizeddark-modified.theme')
PANDOC_TEMPLATE   = File.join(TOP_SRCDIR, 'doc', 'pandoc-html5.template')
PANDOC_DEFAULTS_YAML = <<EOF
from: gfm+bracketed_spans+implicit_header_references+alerts+attributes
toc: false
html-math-method:
  method: mathml
variables:
  pagetitle: "TITLE_TEXT"
RETURN_TO_INDEX_VARIABLE
EOF

PANDOC_OPTS = [
  '--embed-resources=false',
  '--standalone',
  '--template', PANDOC_TEMPLATE,
  '--section-divs=true',
  "--syntax-highlighting=#{PANDOC_HL_THEME}",
  "--lua-filter=#{PANDOC_MD2HTML_FILTER}",
  "--lua-filter=#{PANDOC_PREFIX_PATH_FILTER}",
  '-t', 'html5'
]

PANDOC_DEPS = [
  PANDOC_HL_THEME,
  PANDOC_MD2HTML_FILTER,
  PANDOC_PREFIX_PATH_FILTER,
  PANDOC_TEMPLATE
]

def build_html_from_md(t)
  title = `head -n 1 #{t.source} | cut -c 3-`.chomp

  index_html_abs = File.expand_path(File.join(DOC_HTML_DIR, 'index.html'), TOP_SRCDIR)
  index_rel_from_root = index_html_abs.delete_prefix(DOC_HTML_DIR + '/')

  target_html_abs = t.name
  target_rel_from_root = target_html_abs.delete_prefix(DOC_HTML_DIR + '/')

  index_path = Pathname.new(index_rel_from_root)
  index_href = index_path.relative_path_from(File.dirname(target_rel_from_root)).to_s

  doc_root_path = Pathname.new(File.dirname(index_rel_from_root))
  doc_root = doc_root_path.relative_path_from(File.dirname(target_rel_from_root)).to_s

  index_href_var = case File.basename(t.name)
                   when 'index.html'
                     ""
                   else
                     "  returntoindexhref: \"#{index_href}\""
                   end

  defaultsyaml = PANDOC_DEFAULTS_YAML.sub('TITLE_TEXT', title).sub('RETURN_TO_INDEX_VARIABLE', index_href_var.to_s)

  Tempfile.create(['pandoc-defaults', '.yaml']) do |tf|
    tf.write(defaultsyaml)
    tf.rewind

    sh PANDOC, *PANDOC_OPTS, "--defaults=#{tf.path}", "--metadata=pathToProjectRoot:#{doc_root}", '-o', t.name, t.source
  end
end

def html_list_from_md_list(md_list)
  md_list.map do |md_file|
    path = Pathname.new(md_file)
    rel_name = path.relative_path_from('doc').to_s
    no_ext_name = rel_name.delete_suffix('.md')
    html_file = File.join(DOC_HTML_DIR, "#{no_ext_name}.html")
    yield md_file, html_file if block_given?
    html_file
  end
end

directory DOC_HTML_DIR

namespace :doc do
  class_list = FileList["doc/class/*/*.md"]
  func_list  = FileList["doc/functions/*/*.md"]
  const_list = FileList["doc/constants/*.md"]

  namespace :html do
    notes_list = FileList["doc/*.md"]
    md_list = notes_list + class_list + func_list + const_list

    html_list = html_list_from_md_list(md_list) do |md_file,html_file|
      file html_file => ([md_file, DOC_HTML_DIR] + PANDOC_DEPS) do |t|
        build_html_from_md(t)
      end
    end

    html_list << README_HTML

    file README_HTML => ([README_MD, DOC_HTML_DIR] + PANDOC_DEPS) do |t|
      build_html_from_md(t)
    end

    desc 'renders HTML documentation from the Markdown source'
    task build: html_list

    desc 'expunges all generated HTML'
    task :clean do
      Rake::Cleaner.cleanup_files(html_list)
    end
  end

  # these are intentionally undescribed
  namespace :md do
    task :generate do
      sh 'dev_scripts/generate_class_docs.rb'
    end

    task :destroy do
      built_md_list = class_list + func_list + const_list
      html_from_built_md = html_list_from_md_list(built_md_list)
      icon_sheet = 'doc/html/icon_sheet.png'
      target_files = html_from_built_md + built_md_list + [icon_sheet]
      Rake::Cleaner.cleanup_files(target_files)

    end
    
    task rebuild: ['destroy', 'generate']
  end

  task clean:   ['html:clean']
  task clobber: ['html:clean', 'md:destroy']
  task rebuild: ['html:clean', 'md:rebuild', 'html:build']
end

##########################################################################

task default: ['compile']

