# Unimplemented Demos

## core

### core_custom_frame_control.c

Requires building raylib with `SUPPORT_CUSTOM_FRAME_CONTROL`,
which is not an exposed build flag in this gem's
[extconf.rb](../ext/easy_raylib/extconf.rb). This _might_
become an exposed build flag in the future, but for now assume
it's not a current goal of easy_raylib.

### core_screen_recording.c

Uses `msf_gif.h` to record frames into the GIF format. This is a C
header library that would require a large amount of time & effort to
either port into ruby or wrap in an extension.

Rewriting the demo to use an existing gem (ruby-libgd? rmagick?) is
probably a better idea.

### core_window_web.c

Demo intended for PLATFORM_WEB, which is not a supported platform.

## audio

### audio_stream_callback.c

Requires `SetAudioStreamCallback` - see
[unsupported audio callbacks](unsupported_functions.md#audio-callbacks).

### audio_stream_effects.c

Requires `AttachAudioStreamProcessor` - see
[unsupported audio callbacks](unsupported_functions.md#audio-callbacks).

### audio_mixed_processor.c

Requires `AttachAudioMixedProcessor` - see
[unsupported audio callbacks](unsupported_functions.md#audio-callbacks).

### audio_spectrum_visualizer.c

My CPU cannot handle this. Maybe computing an FFT in pure ruby isn't
realistic? At some point I may try to see if there is an FFT gem that wraps
[fftw](http://www.fftw.org/) or similar.

## raygui

### custom_*.c

- `custom_file_dialog.c`
- `custom_input_box.c`
- `custom_sliders.c`

These examples Uses several variables and functions that are not publicly
exported by raygui. They expect to be compiled in the same compilation
unit as `raygui.h` with `RAYGUI_IMPLEMENTATION` defined.

Also, porting `gui_window_file_dialog.h` to ruby would be a __lot__ of work.

### property_list.c

Way too much work to port all of `dm_property_list.h` to ruby.
Maybe sometime in the future?

### scroll_panel.c

Original seems to be broken?

### standalone.c

Not relevant.

### style_selector.c

Redundant. See the style selector in [`controls_test_suite.rb`](/examples/raygui/controls_test_suite.rb)
