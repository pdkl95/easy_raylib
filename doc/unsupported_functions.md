# Unsupported Functions

## raylib

### How‽

How would this be implemented? 

If yoy really need this and can point me toward how this should
be implemented in ruby, feel free to submit an issue.

- `GetWindowHandle`

### Memory Management

These are not relevant when ruby's garbage-collected is managing
memory. When calling MemFree is required (usually through an Unload
function call), easy_raylib handles this. The Load function generally
copies the buffer into a ruby-GC-managed object, and then calls
Unload/MemFree immediatrly.

- `MemAlloc`
- `MemRealloc`
- `MemFree`

### Audio Callbacks

Unfortunately, asynchronous callbacks are a problem in ruby.

- `SetAudioStreamCallback`
- `AttachAudioStreamProcessor`
- `DetachAudioStreamProcessor`
- `AttachAudioMixedProcessor`
- `DetachAudioMixedProcessor`

The VM is mostly single threaded, with almost all code runing
in the VM running _de facto_ serialized into a single thread
that is protected by the Global VM Lock (GVL). Implementing
an asynchronous audio callback that will be handled by ruby code
would probably require:

1. Creating a ruby-managed thread that that will run external
   the ruby VM that isn't bound by the GVL (and therefor
   *must not* call into _any_ ruby code or touch the VM
   in any way. (using `rb_thread_call_without_gvl()`)

2. Receive the actual audio callback in the independant thread.

3. Use `rb_thread_call_with_gvl()` to re-acquire the GVL.
   This will _block_ for an unknown amount of time, waiting
   for the GVL to be released.

4. Eventually the ruby function is called and returns,
   the GVL is released, and only then can the result be
   e.g. written to the currently playing audio buffer.

Not only is this complex to implement (adding threads
to a program usually implies debuging race conditions and
[heisenbugs](http://www.catb.org/jargon/html/H/heisenbug.html)),
an audio callback would be continuously fighting with the main
ruby thread for GVL.

### Music Context Fields

In `struct Music`

- `ctxType`
- `ctxData`

These fields are internal to raylib. `ctxType` is just an arbitrary
number; `enum MusicContextType` is local to raudio.c, and `ctxData` is
just a bare pointer without a length.

### UTF-8

Implementing these in a way that attempts to keep the raylib API would
be difficult. Instead, just use ruby's execelent suppot for
manipulating UTF-8 string. For example:
`String#codepoints`. `String#chars`, _etc_.

- `GetCodepointNext`
- `GetCodepointPrevious`

Also, see [lib/raylib/text.rb](../lib/raylib/text.rb), where some
text-related functions are implemented in ruby.

### Arbitrary Pointer R/W

These involve reading/writing an unknown length of memory at an bytes
at an arbitrary pointer. Where should the pointer (and alignment) come from?

- `GetPixelColor`
- `SetPixelColor`

## rlgl

### Conflicts With Project Goal

The primary goal of the easy_raylib gem is to be... easy. A custom
extension loader and raw function pointers to OpenGL functions
are far too complicated for this project (if they could even be
realistically implemented at all).

- `rlLoadExtensions`
- `rlGetProcAddress`

### What Is A State Pointer?

- `rlEnableStatePointer`
- `rlDisableStatePointer`

### Required Output Buffer

The C function requires an outout buffer that is passed by reference.
For the SSBO output, this buffer could be almost any arbitrary struct
(e.g. std430). Possibly easier with the experimental IO::Buffer?

- `rlReadShaderBuffer`

## raygui

_None_

## physac

_None_
