# AudioStream (raylib)

### Class Method List

[`initialize_params`](#audiostreaminitialize_params), [`load`](#audiostreamload), [`set_buffer_size_default`](#audiostreamset_buffer_size_default), [`new`](#audiostreamnew)

### Instance Method List

[`bytesize`](#bytesize), [`channels`](#channels), [`channels=`](#channels_equals), [`copy`](#copy), [`pause`](#pause), [`play`](#play), [`playing?`](#playing_qmark), [`processed?`](#processed_qmark), [`resume`](#resume), [`sampleRate`](#samplerate), [`sampleRate=`](#samplerate_equals), [`sampleSize`](#samplesize), [`sampleSize=`](#samplesize_equals), [`set`](#set), [`set_pan`](#set_pan), [`set_pitch`](#set_pitch), [`set_volume`](#set_volume), [`stop`](#stop), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `AudioStream.initialize_params`

```ruby
AudioStream.initialize_params
```



Returns `[:sampleRate, :sampleSize, :channels]`


### `AudioStream.load`

```ruby
AudioStream.load(sampleRate, sampleSize, channels)
```



Alternative to [`LoadAudioStream(sampleRate, sampleSize, channels)`](/functions/raylib/raudio.html#loadaudiostream)

Load audio stream (to stream raw audio pcm data)


### `AudioStream.set_buffer_size_default`

```ruby
AudioStream.set_buffer_size_default(size)
```



Alternative to [`SetAudioStreamBufferSizeDefault(size)`](/functions/raylib/raudio.html#setaudiostreambuffersizedefault)

Default size for new audio streams


### `AudioStream.new`

```ruby
AudioStream.new()
AudioStream.new(sampleRate, sampleSize, channels)
AudioStream.new([sampleRate, sampleSize, channels])
AudioStream.new(sampleRate: UnsignedInteger, sampleSize: UnsignedInteger, channels: UnsignedInteger)
```



Create a new `AudioStream`



## Instance Methods

### `#bytesize`

```ruby
audiostream.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#channels`

```ruby
audiostream.channels
```



Get field `channels` of `struct AudioStream`

Number of channels (1-mono, 2-stereo, ...)


### `#channels=` {#channels_equals}

```ruby
audiostream.channels = new_value
```



Set field `channels` of `struct AudioStream` to `new_value`

Number of channels (1-mono, 2-stereo, ...)


### `#copy`

```ruby
audiostream.copy( other_object_with_AudioStream_getters )
```



Calls `#sampleRate`, `#sampleSize`, `#channels` on the given object and writes the returned values to the corresponding attribute on self.


### `#pause`

```ruby
audiostream.pause
```



Alternative to [`PauseAudioStream(stream)`](/functions/raylib/raudio.html#pauseaudiostream)

Pause audio stream


### `#play`

```ruby
audiostream.play
```



Alternative to [`PlayAudioStream(stream)`](/functions/raylib/raudio.html#playaudiostream)

Play audio stream


### `#playing?` {#playing_qmark}

```ruby
audiostream.playing?
```



Alternative to [`IsAudioStreamPlaying(stream)`](/functions/raylib/raudio.html#isaudiostreamplaying)

Check if audio stream is playing


### `#processed?` {#processed_qmark}

```ruby
audiostream.processed?
```



Alternative to [`IsAudioStreamProcessed(stream)`](/functions/raylib/raudio.html#isaudiostreamprocessed)

Check if any audio stream buffers requires refill


### `#resume`

```ruby
audiostream.resume
```



Alternative to [`ResumeAudioStream(stream)`](/functions/raylib/raudio.html#resumeaudiostream)

Resume audio stream


### `#sampleRate`

```ruby
audiostream.sampleRate
```



Get field `sampleRate` of `struct AudioStream`

Frequency (samples per second)


### `#sampleRate=` {#samplerate_equals}

```ruby
audiostream.sampleRate = new_value
```



Set field `sampleRate` of `struct AudioStream` to `new_value`

Frequency (samples per second)


### `#sampleSize`

```ruby
audiostream.sampleSize
```



Get field `sampleSize` of `struct AudioStream`

Bit depth (bits per sample): 8, 16, 32 (24 not supported)


### `#sampleSize=` {#samplesize_equals}

```ruby
audiostream.sampleSize = new_value
```



Set field `sampleSize` of `struct AudioStream` to `new_value`

Bit depth (bits per sample): 8, 16, 32 (24 not supported)


### `#set`

```ruby
audiostream.set()
```



Writes the given args to self, similar to `.new`


### `#set_pan`

```ruby
audiostream.set_pan(pan)
```



Alternative to [`SetAudioStreamPan(stream, pan)`](/functions/raylib/raudio.html#setaudiostreampan)

Set pan for audio stream (-1.0 left, 0.0 center, 1.0 right)


### `#set_pitch`

```ruby
audiostream.set_pitch(pitch)
```



Alternative to [`SetAudioStreamPitch(stream, pitch)`](/functions/raylib/raudio.html#setaudiostreampitch)

Set pitch for audio stream (1.0 is base level)


### `#set_volume`

```ruby
audiostream.set_volume(volume)
```



Alternative to [`SetAudioStreamVolume(stream, volume)`](/functions/raylib/raudio.html#setaudiostreamvolume)

Set volume for audio stream (1.0 is max level)


### `#stop`

```ruby
audiostream.stop
```



Alternative to [`StopAudioStream(stream)`](/functions/raylib/raudio.html#stopaudiostream)

Stop audio stream


### `#unload!` {#unload_bang}

```ruby
audiostream.unload!
```



Alternative to [`UnloadAudioStream(stream)`](/functions/raylib/raudio.html#unloadaudiostream)

Unload audio stream and free memory


### `#valid?` {#valid_qmark}

```ruby
audiostream.valid?
```



Alternative to [`IsAudioStreamValid(stream)`](/functions/raylib/raudio.html#isaudiostreamvalid)

Check if an audio stream is valid (buffers initialized)

