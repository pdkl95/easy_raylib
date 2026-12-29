# easy_raylib

Ruby bindings for [raylib](https://github.com/raysan5/raylib)
with _zero_ additional dependencies.

Instead of loading raylib from a `.dll`/`.dylib`/`.so`, easy_raylib
bundles a complete copy of raylib in the gem.

> [!WARNING]
> This needs a lot more testing. Use at your own risk!

## Example

```ruby
require 'raylib'

include Raylib

InitWindow(800, 600, "Basic Example")

SetTargetFPS(60)

center = Vector2.new(400, 300)

rotate = Vector3.zero
step   = Vector3.new(0.2, 1.0, 3.3)

until WindowShouldClose()
  rotate += step

  BeginDrawing() do
    ClearBackground(BLACK)

    DrawPoly(       center, 5, 200.0, rotate.x,       DARKBLUE)
    DrawPolyLinesEx(center, 5, 200.0, rotate.x, 10.0, BLUE)
    DrawPoly(       center, 4, 175.0, rotate.y,       DARKGREEN)
    DrawPolyLinesEx(center, 4, 175.0, rotate.y, 10.0, GREEN)
    DrawPoly(       center, 3, 150.0, rotate.z,       MAROON)
    DrawPolyLinesEx(center, 3, 150.0, rotate.z, 10.0, RED)
  end
end

CloseWindow()
```

## Goals

1. Both ruby and raylib have a design that lets the programmer avoid a
   lot of the complexity experienced when using C/C++ and OpenGL.
   Using raylib in ruby should allow for very easy prototyping
   and experimentation.

2. The implementation should attempt to replicate the C API so
   experience with raylib in C remains useful and to make
   porting from C easier.

3. In _addition_ to Goal 2, try to provide aliases or alternative API
   interfaces that are written in an ideomatic ruby style.

4. While there will always be a performance cost from having to translate between
   C and Ruby data types, attempt to minimize wasteful data copying and
   memory management.

5. Try to make raylib's C-style memory management abd ruby's garbage
   collector play nicely together, even if it requires more work.


## Documentation

[Notes on design, C/Ruby interop, unsupported features, and procedurally generated class documentation](https://pdkl95.github.io/easy_raylib/)

Most of the raylib
[examples](https://github.com/pdkl95/easy_raylib/tree/main/examples)
have been ported to ruby, plus a few
[new ruby examples](https://github.com/pdkl95/easy_raylib/tree/main/examples/easy_raylib).

## Installation

> [!IMPORTANT]
> The usual installation method using `gem install <gem_name>`
> does not work, because easy_raylib has not been published to rubygems.org.

### Requirements

* Ruby (MRI)
  - Tested versions: `4.0.2`, `4.0.10`
  - Should work on any `4.0.x`?
* raylib's requirements for your environment

### Building From Source (git)

First, fetch the project files and prepare the
ruby gem prerequisites.

```sh
git clone https://github.com/pdkl95/easy_raylib.git
cd easy_raylib
bundle install
```

Then, compile the extension, build the `.gem` file, and install it.

```sh
rake native gem
gem install pkg/easy_raylib-0.1.0-x86_64-linux.gem
```

Alternatively, you can cunouke in==ubly and skip the
`.gem` file. This is sufficent to run the
[examples](https://github.com/pdkl95/easy_raylib/tree/main/examples).

```sh
rake native
```

### Build Customization

raylib has various optional features that are normally configured in raylib's [`Makefile`](https://github.com/raysan5/raylib/blob/02566453880e06bec97f5b8160fa6fe1e98397ca/src/Makefile) and [`config.h`](https://github.com/raysan5/raylib/blob/02566453880e06bec97f5b8160fa6fe1e98397ca/src/config.h). easy_raylib exposes many of these options as flags that can be used when building the extension.

> [!NOTE]
> Some of the build options _disable_ a feature that is enabled by default.

#### Default Builds

The default build uses:

Build Option | Original C | Description
--- | --- | ---
`--enable-glfw` | `RAYLIB_DESKTOP_PLATFORM="glfw"` | GLFW
`--enable-opengl33` | `RAYLIB_GRAPHICS_API="opengl33"` | OpenGL 3.3

> [!WARNING]
> Platforms and graphics APIs that are not GLFW/OpenGL3.3
> have *NOT* been tested!

### Build Options (rake, building a native `.gem`)

Build options can be passed directly to rake.

```sh
rake native gem -- $BUILD_OPTIONS
```

#### Examples

Build raylib with OpenGL 4.3 (instead of the default OpenGL 3.3):

```sh
rake native gem -- --enable-opengl43
```

Build with support for Netpbm image files:

```sh
rake native gem -- --enable-fileformat-pnm
```

Build _without_ raygui and physac:

```sh
rake native gem -- --disable-raygui --disable-physac
```

### Build Options (Gemfile/bundler)

In the Gemfile:

```ruby
gem "easy_raylib", "~> 0.1.0", git: "https://github.com/pdkl95/easy_raylib.git"
```

Set build options with bundler. Bundler should use the configured
option whenever the gem is built (i.e. `bundle install`)

```sh
bundle config set --local build.easy_raylib --enable-opengl43 --disable-physac
bundle install
```

### Available Build Options

```
  RAYLIB PLATFORM OPTIONS

    --enable-glfw  (default)
    --enable-sdl
    --enable-rgfw
    --enable-memory

  RAYLIB GRAPHICS API

    --enable-opengl11       OpenGL 1.1
    --enable-opengl21       OpenGL 2.1
    --enable-opengl33       OpenGL 3.3  (default)
    --enable-opengl43       OpenGL 4.3
    --enable-opengles2      OpenGL ES2
    --enable-software       Software (CPU-only) rendering

    Note: Some [platform, graphics API] combinations
          are not supported.

  OVERRIDE OS DETECTION

    Normally auto-detected.

    --force-linux
    --force-osx
    --force-bsd

  RAYLIB FEATURES

    Development Tools

    --enable-opengl-debug-context  Enables RLGL_ENABLE_OPENGL_DEBUG_CONTEXT   (default: OFF)
    --enable-show-gl-details-info  Enables RLGL_SHOW_GL_DETAILS_INFO   (default: OFF)

    Hardware Compatibility Options

    --disable-gpu-skinning          Disables SUPPORT_GPU_SKINNING       (default: ON)
    --disable-quads-draw-mode       Disables SUPPORT_QUADS_DRAW_MODE    (default: ON)

    Image Loading Formats

    --disable-fileformat-png        Disables SUPPORT_FILEFORMAT_PMG     (default: ON)
    --disable-fileformat-gif        Disables SUPPORT_FILEFORMAT_GIF     (default: ON)
    --disable-fileformat-bmp        Disables SUPPORT_FILEFORMAT_BMP     (default: ON)
     --enable-fileformat-tga        Enables SUPPORT_FILEFORMAT_TGA      (default: OFF)
    --disable-fileformat-qoi        Disables SUPPORT_FILEFORMAT_QOI     (default: ON)
     --enable-fileformat-pep        Enables SUPPORT_FILEFORMAT_PEP      (default: OFF)
     --enable-fileformat-psd        Enables SUPPORT_FILEFORMAT_PSD      (default: OFF)
    --disable-fileformat-jpg        Disables SUPPORT_FILEFORMAT_JPG     (default: ON)
    --disable-fileformat-dds        Disables SUPPORT_FILEFORMAT_DDS     (default: ON)
    --disable-fileformat-hdr        Disables SUPPORT_FILEFORMAT_HDR     (default: ON)
     --enable-fileformat-pic        Enables SUPPORT_FILEFORMAT_PIC      (default: OFF)
     --enable-fileformat-pnm        Enables SUPPORT_FILEFORMAT_PNM      (default: OFF)
     --enable-fileformat-ktx        Enables SUPPORT_FILEFORMAT_KTX      (default: OFF)
     --enable-fileformat-astc       Enables SUPPORT_FILEFORMAT_ASTC     (default: OFF)
     --enable-fileformat-pkm        Enables SUPPORT_FILEFORMAT_PKM      (default: OFF)
     --enable-fileformat-pvr        Enables SUPPORT_FILEFORMAT_PVR      (default: OFF)

    Font Loading Formats

    --disable-fileformat-ttf        Disables SUPPORT_FILEFORMAT_TTF     (default: ON)
    --disable-fileformat-fnt        Disables SUPPORT_FILEFORMAT_FNT     (default: ON)
     --enable-fileformat-bdf        Enables SUPPORT_FILEFORMAT_BDF      (default: OFF)

    Model Loading Formats

    --disable-fileformat-obj        Disables SUPPORT_FILEFORMAT_OBJ     (default: ON)
    --disable-fileformat-mtl        Disables SUPPORT_FILEFORMAT_MTL     (default: ON)
    --disable-fileformat-gltf       Disables SUPPORT_FILEFORMAT_GLTF    (default: ON)
    --disable-fileformat-vox        Disables SUPPORT_FILEFORMAT_VOX     (default: ON)
    --disable-fileformat-m3d        Disables SUPPORT_FILEFORMAT_M3D     (default: ON)

    Audio Loading Formats

    --disable-fileformat-wav        Disables SUPPORT_FILEFORMAT_WAV     (default: ON)
    --disable-fileformat-ogg        Disables SUPPORT_FILEFORMAT_OGG     (default: ON)
    --disable-fileformat-mp3        Disables SUPPORT_FILEFORMAT_MP3     (default: ON)
    --disable-fileformat-qoa        Disables SUPPORT_FILEFORMAT_QOA     (default: ON)
    --disable-fileformat-flac       Disables SUPPORT_FILEFORMAT_FLAC    (default: ON)
    --disable-fileformat-xm         Disables SUPPORT_FILEFORMAT_XM      (default: ON)
    --disable-fileformat-mod        Disables SUPPORT_FILEFORMAT_MOD     (default: ON)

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
                            Rectangle,Vector2,Vector3

                            Allowed classes:
                            AutomationEvent,BoneInfo,Color,Quaternion,
                            Rectangle,Vector2,Vector3,Vector4

    --disable-check-frozen  Disables calls to rb_check_frozen() that
                            prevent changing an object that is frozen.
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
```

## Other Questions

### Why not FFI?

I had a lot of difficulty getting ffi to work, so I bypassed the
problem with much more work writing this gem.

### Why not publish to rubygems.org?

I might, if i can figure out how to generate usable pre-compiled
versions of the gem. Publishing it as a standard source-only gem
would result in `gem install` having to compile all of raylib and
all the .c files in this gem.

### What is the problem with making pre-compiled versions of the gem?

* I'm not sure how to do it?

* The `rake-compiler-dock` gem is not useful for me because
  my OS is very outdated (Linux 3.18, glibc-2.23) and does
  not support docker without a lot of work. I cannot easily
  change this because my old CPU (Core(TM) Quad Q9650) is
  dying from overheating.

### Why not use `IO::Buffer`?

I did not know about `IO::Buffer` when I wrote most of the extension.

In the future I will probably add support for accepting an `IO::Buffer` in any
function that accepts a [Data Pointer](https://pdkl95.github.io/easy_raylib/data_pointers.html).

## License

easy_raylib is licensed under an unmodified zlib license. See
[LICENSE](LICENSE) for details.

This license was chosen to match the license used by raylib.

The HTML documentation includes the font
"[Source Code Pro](https://github.com/adobe-fonts/source-code-pro)",
which is [licensed](doc/html/font/LICENSE.md) under the SIL Open Font
License, Version 1.1.
