require "mkmf"
require 'etc'

DEFAULT_PLATFORM = :glfw
DEFAULT_GRAPHICS = :opengl33

platform_os = case Etc.uname[:sysname]
              when /linux/i  then :linux
              when /darwin/i then :osx
              when /freebsd|openbsd|netbsd|dragonfly/i then :bsd
              else
                raise "Unsupported platform: \"#{Etc.uname[:sysname]}\""
              end

EMBEDDABLE_STRUCTS = {
  'AutomationEvent' => 'EMBED_AUTOMATION_EVENT',
  'BoneInfo'        => 'EMBED_BONE_INFO',
  'Color'           => 'EMBED_COLOR',
  'Quaternion'      => 'EMBED_RAYMATH_QUATERNION',
  'Rectangle'       => 'EMBED_RECTANGLE',
  'Vector2'         => 'EMBED_RAYMATH_VECTOR2',
  'Vector3'         => 'EMBED_RAYMATH_VECTOR3',
  'Vector4'         => 'EMBED_RAYMATH_VECTOR4'
}

DEFAULT_EMBEDDED_STRUCTS = [
  'Rectangle',
  'Vector2',
  'Vector3'
]

RAYLIB_COMPILE_OPTIONS = {
  # --enable-{key} => [ C-#define-name, enabled-bu-default ]

  'Development Tools' => nil,

  'opengl-debug-context' => ['RLGL_ENABLE_OPENGL_DEBUG_CONTEXT', false],
  'show-gl-details-info' => ['RLGL_SHOW_GL_DETAILS_INFO',        false],

  'Hardware Compatibility Options' => nil,

  'gpu-skinning'    => ['SUPPORT_GPU_SKINNING',    true],
  'quads-draw-mode' => ['SUPPORT_QUADS_DRAW_MODE', true],

  'Image Loading Formats' => nil,

  'fileformat-png'  => ['SUPPORT_FILEFORMAT_PMG',  true],
  'fileformat-gif'  => ['SUPPORT_FILEFORMAT_GIF',  true],
  'fileformat-bmp'  => ['SUPPORT_FILEFORMAT_BMP',  true],
  'fileformat-tga'  => ['SUPPORT_FILEFORMAT_TGA',  false],
  'fileformat-qoi'  => ['SUPPORT_FILEFORMAT_QOI',  true],
  'fileformat-pep'  => ['SUPPORT_FILEFORMAT_PEP',  false],
  'fileformat-psd'  => ['SUPPORT_FILEFORMAT_PSD',  false],
  'fileformat-jpg'  => ['SUPPORT_FILEFORMAT_JPG',  true],
  'fileformat-dds'  => ['SUPPORT_FILEFORMAT_DDS',  true],
  'fileformat-hdr'  => ['SUPPORT_FILEFORMAT_HDR',  true],
  'fileformat-pic'  => ['SUPPORT_FILEFORMAT_PIC',  false],
  'fileformat-pnm'  => ['SUPPORT_FILEFORMAT_PNM',  false],
  'fileformat-ktx'  => ['SUPPORT_FILEFORMAT_KTX',  false],
  'fileformat-astc' => ['SUPPORT_FILEFORMAT_ASTC', false],
  'fileformat-pkm'  => ['SUPPORT_FILEFORMAT_PKM',  false],
  'fileformat-pvr'  => ['SUPPORT_FILEFORMAT_PVR',  false],

  'Font Loading Formats' => nil,

  'fileformat-ttf'  => ['SUPPORT_FILEFORMAT_TTF',  true],
  'fileformat-fnt'  => ['SUPPORT_FILEFORMAT_FNT',  true],
  'fileformat-bdf'  => ['SUPPORT_FILEFORMAT_BDF',  false],

  'Model Loading Formats' => nil,

  'fileformat-obj'  => ['SUPPORT_FILEFORMAT_OBJ',  true],
  'fileformat-mtl'  => ['SUPPORT_FILEFORMAT_MTL',  true],
  'fileformat-gltf' => ['SUPPORT_FILEFORMAT_GLTF', true],
  'fileformat-vox'  => ['SUPPORT_FILEFORMAT_VOX',  true],
  'fileformat-m3d'  => ['SUPPORT_FILEFORMAT_M3D',  true],

  'Audio Loading Formats' => nil,

  'fileformat-wav'  => ['SUPPORT_FILEFORMAT_WAV',  true],
  'fileformat-ogg'  => ['SUPPORT_FILEFORMAT_OGG',  true],
  'fileformat-mp3'  => ['SUPPORT_FILEFORMAT_MP3',  true],
  'fileformat-qoa'  => ['SUPPORT_FILEFORMAT_QOA',  true],
  'fileformat-flac' => ['SUPPORT_FILEFORMAT_FLAC', true],
  'fileformat-xm'   => ['SUPPORT_FILEFORMAT_XM',   true],
  'fileformat-mod'  => ['SUPPORT_FILEFORMAT_MOD',  true]
}

max_opt_name_len = RAYLIB_COMPILE_OPTIONS.keys.reject do |k|
  RAYLIB_COMPILE_OPTIONS[k].nil?
end.map(&:length).max

raylib_opt_width = max_opt_name_len + '--disable-'.length + 2
raylib_opt_help = RAYLIB_COMPILE_OPTIONS.each_pair.map do |name,arr|
  if arr.nil?
    "\n    #{name}\n"
  else
    cdef_name, enabled_by_default = *arr
    prefix = if enabled_by_default
               "--disable-#{name}"
             else
               " --enable-#{name}"
             end.ljust(raylib_opt_width)
    desc = if enabled_by_default
             "Disables #{cdef_name}\t(default: ON)"
           else
             "Enables #{cdef_name}\t(default: OFF)"
           end
    "    #{prefix}#{desc}"
  end
end.join("\n")

HELP_MESSAGE = <<~HELP
  USAGE: #{$PROGRAM_NAME} [options]

  RAYLIB PLATFORM OPTIONS

    --enable-glfw
    --enable-sdl
    --enable-rgfw
    --enable-memory

  RAYLIB GRAPHICS API

    --enable-opengl11       OpenGL 1.1
    --enable-opengl21       OpenGL 2.1
    --enable-opengl33       OpenGL 3.3
    --enable-opengl43       OpenGL 4.3
    --enable-opengles2      OpenGL ES2
    --enable-software       Software (CPU-only) rendering

    Note: Some [platform, graphics API] combinations
          are not supported.

  OVERRIDE OS DETECTION

    OS detected as: #{platform_os}

    --force-linux
    --force-osx
    --force-bsd

  RAYLIB FEATURES

#{raylib_opt_help}

  RAYGUI FEATURES

    --disable-raygui-icons-baking
                            Baking icons into a font atlas is on by default.
                            This option disable baking. Raygui's description:
                              "On gui font loading from style file, append
                               the icons to font atlas image, so icons can
                               be drawn along the text as a texture,
                               instead of using shapes to draw them"

  EXTENSIONS

    --disable-raygui        Remove the raygui immediate-mode GUI.
    --disable-physac        Remove the Physac physics engine.

  OTHER OPTIONS

    --embed-structs=LIST    Enable the TypedData flag RUBY_TYPED_EMBEDDED
                            for the LISTed classes. LIST should be a
                            comma-separated list of class names.
                            Embedding a struct directly into a ruby
                            object removes a memory allocation at
                            the cost of more memory pressure on
                            ruby's garbage collector. Changing this
                            list has an unpredictable effect on 
                            performance!

                            Default:
                            #{DEFAULT_EMBEDDED_STRUCTS.join(',')}

                            Allowed classes:
                            #{EMBEDDABLE_STRUCTS.keys.join(',')}

    --disable-check-frozen  Disables calls to rb_check_frozen() that
                            prevents changing an object that is frozen.
                            Removing those checks hypothetically might
                            result in a minor speed boost in *some*
                            situations. This option is dangerous!
                            Don't use it!

    --disable-silent-rules  Verbose build output

    --enable-debug-util     Include extra C functions that were useful
                            during development and debugging. Unless
                            you are writing/fixing C arrays-of-structs,
                            you do *NOT* need this and should leave
                            it disabled.

    --enable-debug          Build in debug mode. (forces -O0)

    --help                  Print this help text.

HELP

def show_help
  print HELP_MESSAGE
  exit! 1
end

raylib_dir = File.join($srcdir, 'raylib')

def notemsg(msg)
  message "NOTE: #{msg}\n"
end

def warnmsg(msg)
  message "WARNING: #{msg}\n"
end

def enable_feature(name, cdefine, default = nil)
  defstr   = "-D#{cdefine}"
  undefstr = "-U#{cdefine}"

  ret = enable_config(name)
  if ret.nil?
    ret = default
  end
  if ret
    message "Feature #{cdefine} is enabled\n"
    $defs.push(defstr) unless $defs.include? defstr
  else
    message "Feature #{cdefine} is disabled\n"
    $defs.push(undefstr) unless $defs.include? undefstr
  end

  if $defs.include?(defstr) && $defs.include?(undefstr)
    raise "Both #{defstr} and #{undefstr} cannot be defined at the same time"
  end

  ret
end

show_help if arg_config("--help")

$debug_util   = enable_feature 'debug-util', 'DEBUG_UTIL'
$debug_build  = enable_feature 'debug', 'DEBUG_BUILD'
$build_raygui = enable_feature 'raygui', 'BUILD_RAYGUI', true
$build_physac = enable_feature 'physac', 'BUILD_PHYSAC', true
$check_frozen = enable_feature 'check-frozen', 'BUILD_CHECK_FROZEN', true
$raygui_icons_baking = enable_feature 'raygui-icons-baking', 'BUILD_RAYGUI_ICONS_BAKING', true

platform_os = if arg_config("--force-linux")
                if platform_os != :linux
                  message "Forcing OS from #{platform_os} to Linux"
                end
                :linux
              elsif arg_config("--force-osx")
                if platform_os != :osx
                  message "Forcing OS from #{platform_os} to OSX"
                end
                :osx
              elsif arg_config("--force-bsd")
                if platform_os != :bsd
                  message "Forcing OS from #{platform_os} to BSD"
                end
                :bsd
              else
                platform_os
              end

platform = if enable_config('glfw')
             :glfw
           elsif enable_config('sdl')
             :sdl
           elsif enable_config('rgfw')
             :rgfw
           elsif enable_config('memory')
             :memory
           else
             notemsg "Using default raylib platform \"#{DEFAULT_PLATFORM}\""
             DEFAULT_PLATFORM
           end

ALL_GRAPHICS_API = [
  :opengl11,
  :opengl21,
  :opengl33,
  :opengl43,
  :opengles2,
  :software
]

def get_graphics_api(platform, default, allowed)
  ALL_GRAPHICS_API.each do |api|
    if enable_config(api.to_s)
      if allowed.include?(api)
        return api
      else
        warnmsg "Raylib platform \"#{platform}\" does not supprt graphics API \"#{api}\""
      end
    end
  end

  notemsg "Using default graphics API \"#{default}\""
  default
end

graphics = case platform
           when :glfw
             get_graphics_api platform, DEFAULT_GRAPHICS, ALL_GRAPHICS_API
           when :sdl
             get_graphics_api platform, :opengl33, [ :opengl33 ]
           when :rgfw
             get_graphics_api platform, DEFAULT_GRAPHICS, ALL_GRAPHICS_API
           when :memory
             get_graphics_api platform, :software, [ :software ]
           else
             raise "Unknown raylib platform #{platform.inspect}"
           end

platform_def = case platform
               when :glfw   then 'PLATFORM_DESKTOP_GLFW'
               when :sdl    then 'PLATFORM_DESKTOP_SDL'
               when :rgfw   then 'PLATFORM_DESKTOP_RGFW'
               when :memory then 'PLATFORM_DESKTOP_MEMORY'
               else
                 raise "Unknown raylib platform #{platform.inspect}"
               end

graphics_def = case graphics
               when :opengl11  then 'GRAPHICS_API_OPENGL_11'
               when :opengl21  then 'GRAPHICS_API_OPENGL_21'
               when :opengl33  then 'GRAPHICS_API_OPENGL_33'
               when :opengl43  then 'GRAPHICS_API_OPENGL_43'
               when :opengles2 then 'GRAPHICS_API_OPENGL_ES2'
               when :software  then 'GRAPHICS_API_OPENGL_SOFTWARE'
               else
                 raise "Unknown raylib graphics api #{graphics.inspect}"
               end


message "Building raylib platform RAYLIB_DESKTOP_PLATFORM=\"#{platform}\"\n"
message "Building raylib graphics RAYLIB_GRAPHICS_API=\"#{graphics}\"\n"

RAYLIB_COMPILE_OPTIONS.keys.each do |name|
  cfg = enable_config(name)
  unless cfg.nil?
    cdef_name = RAYLIB_COMPILE_OPTIONS[name][0]
    if cfg
      message "raylib compile-time option #{cdef_name} is ON\n"
    else
      message "raylib compile-time option #{cdef_name} is OFF\n"
    end
    RAYLIB_COMPILE_OPTIONS[name][1] = cfg
  end
end

embed_structs = arg_config('--embed-structs', DEFAULT_EMBEDDED_STRUCTS.join(','))
if embed_structs
  embed_structs.split(',').each do |name|
    if EMBEDDABLE_STRUCTS.has_key?(name)
      message "Embedding struct: #{name}\n"
      $defs.push "-D#{EMBEDDABLE_STRUCTS[name]}"
    else
      raise "#{name.inspoect} is not an embeddable class. Valid values: #{EMBEDDABLE_STRUCTS.join(',')}"
    end
  end
end

$defs.push "-DRAYLIB_DESKTOP_PLATFORM=\\\"#{platform}\\\""
$defs.push "-DRAYLIB_GRAPHICS_API=\\\"#{graphics}\\\""

[ "-D#{platform_def}",
  "-D#{graphics_def}"
].each do |defstr|
  $defs.push(defstr)
  $CFLAGS << " " << defstr
end


if (platform_os == :linux) && (platform == :glfw)
  append_cflags("-D_DEFAULT_SOURCE")
else
  append_cflags("-D_GNU_SOURCE")  
end

if platform == :rgfw
  append_cflags("-std=gnu99")  
else
  append_cflags("-std=c99")  
end

append_cflags("-Wno-missing-braces")
append_cflags("-Werror=pointer-arith")
append_cflags("-fno-strict-aliasing")
append_cflags("-fvisibility=hidden")

case platform
when :glfw
  append_cflags("-I#{File.join(raylib_dir, 'external/glfw/include')}")
  if platform == :bsd
    append_cflags("-I/usr/local/include -I/usr/pkg/include -I/usr/X11R7/include")
  end

when :sdl
  pkg_config("sdl2")
end

case platform_os
when :linux
  append_cflags("-fPIC")

  case platform
  when :glfw
    $CFLAGS << " " << "-D_GLFW_X11"
    append_ldflags("-lGL -lc -lm -lpthread -ldl -lrt")
    append_ldflags("-lX11")

  when :rgfw
    $CFLAGS << " " << "-DRGFW_X11 -DRGFW_UNIX"
    append_ldflags("-lm")
    append_ldflags("-lGL -lX11 -lXrandr -lXinerama -lXi -lXcursor -lpthread -ldl -lrt")
    #append_ldflags("-latomic")

  when :sdl
    append_ldflags("-lGL -lc -lm -lpthread -ldl -lrt")
    append_ldflags("-lX11")
  end

when :osx
  append_ldflags("-lm -framework OpenGL -framework Cocoa -framework IOKit -framework CoreAudio -framework CoreVideo -framework QuartzCore")

when :bsd
  append_ldflags
end

raylib_ext_src = [
  'easy_raylib.c',
  'easy_raylib_options.c',
  'raylib_constants.c',
  'rlgl_constants.c',
  'common_id_cache.c',
  'data_pointer.c',
  'gather_array.c',
  'c_array_types.c',
  'c_array_void.c',
  'mutable_types.c',
  'uniform.c',
  'raylib_module_audio.c',
  'raylib_module_core.c',
  'raylib_module_models.c',
  'raylib_module_shapes.c',
  'raylib_module_text.c',
  'raylib_module_textures.c',
  'raylib_module_camera.c',
  'raymath_structs.c',
  'raymath_struct_matrix.c',
  'raymath_struct_quaternion.c',
  'raymath_struct_vector2.c',
  'raymath_struct_vector3.c',
  'raymath_struct_vector4.c',
  'raylib_structs.c',
  'raylib_struct_audio_stream.c',
  'raylib_struct_automation_event.c',
  'raylib_struct_automation_event_list.c',
  'raylib_struct_bone_info.c',
  'raylib_struct_bounding_box.c',
  'raylib_struct_camera2d.c',
  'raylib_struct_camera3d.c',
  'raylib_struct_color.c',
  'raylib_struct_color_hsv.c',
  'raylib_struct_file_path_list.c',
  'raylib_struct_font.c',
  'raylib_struct_glyphinfo.c',
  'raylib_struct_image.c',
  'raylib_struct_material.c',
  'raylib_struct_material_map.c',
  'raylib_struct_mesh.c',
  'raylib_struct_model.c',
  'raylib_struct_model_animation.c',
  'raylib_struct_model_anim_pose.c',
  'raylib_struct_model_skeleton.c',
  'raylib_struct_music.c',
  'raylib_struct_npatchinfo.c',
  'raylib_struct_ray.c',
  'raylib_struct_ray_collision.c',
  'raylib_struct_rectangle.c',
  'raylib_struct_render_texture2d.c',
  'raylib_struct_shader.c',
  'raylib_struct_sound.c',
  'raylib_struct_transform.c',
  'raylib_struct_texture2d.c',
  'raylib_struct_vr_device_info.c',
  'raylib_struct_vr_stereo_config.c',
  'raylib_struct_wave.c',
  'rlgl_functions_opengl.c',
  'rlgl_functions_rlgl.c',
  'rlgl_struct_vertex_buffer.c',
  'rlgl_struct_draw_call.c',
  'rlgl_struct_render_batch.c',
  'rlgl_structs.c'
]

raygui_ext_src = [
  'raygui_controls.c',
  'raygui_constants.c',
  'raygui_impl.c',
  'raygui_functions.c'
]

physac_ext_src = [
  'physac_impl.c',
  'physac_functions.c',
  'physac_struct_matrix_2x2.c',
  'physac_struct_physics_vertex_data.c',
  'physac_struct_physics_shape.c',
  'physac_struct_physics_body_data.c',
  'physac_structs.c'
]

raylib_src = [
  'raudio.c',
  'rcore.c',
  'rmodels.c',
  'rshapes.c',
  'rtext.c',
  'rtextures.c'
]

platform_src = []
case platform
when :glfw
  platform_src << 'rglfw.c'
end

src_groups = {
  raylib_ext: raylib_ext_src,
  raylib_lib: raylib_src + platform_src
}

src_groups[:raygui_ext] = raygui_ext_src if $build_raygui
src_groups[:physac_ext] = physac_ext_src if $build_physac


$srcs = raylib_src + platform_src + raylib_ext_src
$srcs.concat raygui_ext_src if $build_raygui
$srcs.concat physac_ext_src if $build_physac
$srcs << 'debug_util.c'     if $debug_util

$VPATH << raylib_dir
#$VPATH << File.join(raylib_dir, "platforms")

$warnflags << ' -Wno-missing-braces'
$warnflags << ' -Wno-unused-function'
$warnflags << ' -Wno-unused-parameter'
$warnflags << ' -Wno-sign-compare'
$warnflags << ' -Wno-undef'
$warnflags << ' -Wno-suggest-attribute=format'
$warnflags << ' -Wno-suggest-attribute=noreturn'
$warnflags << ' -Wno-old-style-definition'
$warnflags << ' -Wno-discarded-qualifiers'

if $debug_build
  debug_info_mode = '-g -D_DEBUG';
  debug_opt_mode = '-O0'
  #debug_opt_mode = '-Og'

  append_cflags(debug_info_mode)
  message "Forcing #{debug_opt_mode} to prevent optimization\n"
  MakeMakefile::CONFIG['optflags'].gsub! /-O\S?/, debug_opt_mode
  unless MakeMakefile::CONFIG['optflags'].include? debug_opt_mode
    MakeMakefile::CONFIG['optflags'] << " #{debug_opt_mode}"
  end 
end

CONFIG_HEADER_FILENAME = "easy_raylib_config.h"

File.open(CONFIG_HEADER_FILENAME, "w") do |conf|
  conf.puts <<EOF
#ifndef EASY_RAYLIB_CONFIG_H
#define EASY_RAYLIB_CONFIG_H

/* This file was generated by extconf.rb on #{Time.now} */

/* WARNING: Edits to this file WILL BE LOST
            the next time extconf.rb runs! */
EOF

  RAYLIB_COMPILE_OPTIONS.each_pair do |name,arr|
    if arr.nil?
      conf.puts "\n/* #{name} */\n"
    else
      cdef_name, enabled = *arr
      conf.puts "#define #{cdef_name} #{enabled ? 1 : 0}"
    end
  end

  if enable_config('embedded-vectors')
    conf
  else
  end

  conf.puts "\n#endif /* EASY_RAYLIB_CONFIG_H */"
end

create_header("extconf.h")
create_makefile("easy_raylib/easy_raylib")

# append extra Makefile recipes
File.open("Makefile", "a") do |mf|
  mf.puts
  mf.puts "###"
  mf.puts "### Extra rules added by easy_raylib's extconf.rb"
  mf.puts "###"
  mf.puts

  # clean up our generated config header
  mf.puts "DISTCLEANFILES += #{CONFIG_HEADER_FILENAME} "
  mf.puts

  # per-src_group "make clean"
  src_groups.each_pair do |name, srcs|
    objs = srcs.map do |src|
      src.sub(/\.c\z/, '.o')
    end

    var = name.upcase
    cleanname = name.to_s.gsub('_', '-')

    mf.puts "#{var} = #{objs.join(' ')}"
    mf.puts "clean-#{cleanname}:"
    mf.puts "\t-$(Q)$(RM) $(#{var})"
  end

  # bundled clean rule for everything in this ext
  # (ignores rebuilding raylib itself to save compile time)
  mf.puts "clean-ext-only: clean-raylib-ext clean-raygui-ext"

  mf.puts
end

# Pin the default value for V
if ENV['V'] == '1' || arg_config("--disable-silent-rules")
  system("sed -i -e 's/^V = 0/V = 1/' Makefile")
end
