# Music (raylib)

### Class Method List

[`initialize_params`](#musicinitialize_params), [`load`](#musicload), [`new`](#musicnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`frameCount`](#framecount), [`frameCount=`](#framecount_equals), [`get_time_length`](#get_time_length), [`get_time_played`](#get_time_played), [`looping`](#looping), [`looping=`](#looping_equals), [`pause`](#pause), [`play`](#play), [`playing?`](#playing_qmark), [`resume`](#resume), [`seek`](#seek), [`set`](#set), [`set_pan`](#set_pan), [`set_pitch`](#set_pitch), [`set_volume`](#set_volume), [`stop`](#stop), [`stream`](#stream), [`stream=`](#stream_equals), [`unload!`](#unload_bang), [`update`](#update), [`valid?`](#valid_qmark)

## Class Methods

### `Music.initialize_params`

```ruby
Music.initialize_params
```



Returns `[:stream, :frameCount, :looping]`


### `Music.load`

```ruby
Music.load(filename)
```



Alternative to [`LoadMusicStream(fileName)`](/functions/raylib/raudio.html#loadmusicstream)

Load music stream from file


### `Music.new`

```ruby
Music.new()
Music.new(stream, frameCount, looping)
Music.new([stream, frameCount, looping])
Music.new(stream: AudioStream, frameCount: UnsignedInteger, looping: bool)
```



Create a new `Music`



## Instance Methods

### `#bytesize`

```ruby
music.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
music.copy( other_object_with_Music_getters )
```



Calls `#stream`, `#frameCount`, `#looping` on the given object and writes the returned values to the corresponding attribute on self.


### `#frameCount`

```ruby
music.frameCount
```



Get field `frameCount` of `struct Music`

Total number of frames (considering channels)


### `#frameCount=` {#framecount_equals}

```ruby
music.frameCount = new_value
```



Set field `frameCount` of `struct Music` to `new_value`

Total number of frames (considering channels)


### `#get_time_length`

```ruby
music.get_time_length
```



Alternative to [`GetMusicTimeLength(music)`](/functions/raylib/raudio.html#getmusictimelength)

Get music time length (in seconds)


### `#get_time_played`

```ruby
music.get_time_played
```



Alternative to [`GetMusicTimePlayed(music)`](/functions/raylib/raudio.html#getmusictimeplayed)

Get current music time played (in seconds)


### `#looping`

```ruby
music.looping
```



Get field `looping` of `struct Music`

Music looping enable


### `#looping=` {#looping_equals}

```ruby
music.looping = new_value
```



Set field `looping` of `struct Music` to `new_value`

Music looping enable


### `#pause`

```ruby
music.pause
```



Alternative to [`PauseMusicStream(music)`](/functions/raylib/raudio.html#pausemusicstream)

Pause music playing


### `#play`

```ruby
music.play
```



Alternative to [`PlayMusicStream(music)`](/functions/raylib/raudio.html#playmusicstream)

Start music playing


### `#playing?` {#playing_qmark}

```ruby
music.playing?
```



Alternative to [`IsMusicStreamPlaying(music)`](/functions/raylib/raudio.html#ismusicstreamplaying)

Check if music is playing


### `#resume`

```ruby
music.resume
```



Alternative to [`ResumeMusicStream(music)`](/functions/raylib/raudio.html#resumemusicstream)

Resume playing paused music


### `#seek`

```ruby
music.seek(position)
```



Alternative to [`SeekMusicStream(music, position)`](/functions/raylib/raudio.html#seekmusicstream)

Seek music to a position (in seconds)


### `#set`

```ruby
music.set()
```



Writes the given args to self, similar to `.new`


### `#set_pan`

```ruby
music.set_pan(pan)
```



Alternative to [`SetMusicPan(music, pan)`](/functions/raylib/raudio.html#setmusicpan)

Set pan for music (-1.0 left, 0.0 center, 1.0 right)


### `#set_pitch`

```ruby
music.set_pitch(pitch)
```



Alternative to [`SetMusicPitch(music, pitch)`](/functions/raylib/raudio.html#setmusicpitch)

Set pitch for music (1.0 is base level)


### `#set_volume`

```ruby
music.set_volume(volume)
```



Alternative to [`SetMusicVolume(music, volume)`](/functions/raylib/raudio.html#setmusicvolume)

Set volume for music (1.0 is max level)


### `#stop`

```ruby
music.stop
```



Alternative to [`StopMusicStream(music)`](/functions/raylib/raudio.html#stopmusicstream)

Stop music playing


### `#stream`

```ruby
music.stream
```



Get field `stream` of `struct Music`

Audio stream


### `#stream=` {#stream_equals}

```ruby
music.stream = new_value
```



Set field `stream` of `struct Music` to `new_value`

Audio stream


### `#unload!` {#unload_bang}

```ruby
music.unload!
```



Alternative to [`UnloadMusicStream(music)`](/functions/raylib/raudio.html#unloadmusicstream)

Unload music stream


### `#update`

```ruby
music.update
```



Alternative to [`UpdateMusicStream(music)`](/functions/raylib/raudio.html#updatemusicstream)

Update buffers for music streaming


### `#valid?` {#valid_qmark}

```ruby
music.valid?
```



Alternative to [`IsMusicValid(music)`](/functions/raylib/raudio.html#ismusicvalid)

Check if music stream is valid (context and buffers initialized)

