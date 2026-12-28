# Sound (raylib)

### Class Method List

[`initialize_params`](#soundinitialize_params), [`load`](#soundload), [`load_alias`](#soundload_alias), [`load_from_wave`](#soundload_from_wave), [`new`](#soundnew)

### Instance Method List

[`bytesize`](#bytesize), [`copy`](#copy), [`frameCount`](#framecount), [`frameCount=`](#framecount_equals), [`set`](#set), [`stream`](#stream), [`stream=`](#stream_equals), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `Sound.initialize_params`

```ruby
Sound.initialize_params
```



Returns `[:stream, :frameCount]`


### `Sound.load`

```ruby
Sound.load(filename)
```



Alternative to [`LoadSound(fileName)`](/functions/raylib/raudio.html#loadsound)

Load sound from file


### `Sound.load_alias`

```ruby
Sound.load_alias(other_sound)
```



Alternative to [`LoadSoundAlias(source)`](/functions/raylib/raudio.html#loadsoundalias)

Load sound alias, new sound that shares the same sample data as the source sound, does not own the sound data


### `Sound.load_from_wave`

```ruby
Sound.load_from_wave(wave)
```



Alternative to [`LoadSoundFromWave(wave)`](/functions/raylib/raudio.html#loadsoundfromwave)

Load sound from wave data


### `Sound.new`

```ruby
Sound.new()
Sound.new(stream, frameCount)
Sound.new([stream, frameCount])
Sound.new(stream: AudioStream, frameCount: UnsignedInteger)
```



Create a new `Sound`



## Instance Methods

### `#bytesize`

```ruby
sound.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
sound.copy( other_object_with_Sound_getters )
```



Calls `#stream`, `#frameCount` on the given object and writes the returned values to the corresponding attribute on self.


### `#frameCount`

```ruby
sound.frameCount
```



Get field `frameCount` of `struct Sound`

Total number of frames (considering channels)


### `#frameCount=` {#framecount_equals}

```ruby
sound.frameCount = new_value
```



Set field `frameCount` of `struct Sound` to `new_value`

Total number of frames (considering channels)


### `#set`

```ruby
sound.set()
```



Writes the given args to self, similar to `.new`


### `#stream`

```ruby
sound.stream
```



Get field `stream` of `struct Sound`

Audio stream


### `#stream=` {#stream_equals}

```ruby
sound.stream = new_value
```



Set field `stream` of `struct Sound` to `new_value`

Audio stream


### `#unload!` {#unload_bang}

```ruby
sound.unload!
```



Alternative to [`UnloadSound(sound)`](/functions/raylib/raudio.html#unloadsound)

Unload sound


### `#valid?` {#valid_qmark}

```ruby
sound.valid?
```



Alternative to [`IsSoundValid(sound)`](/functions/raylib/raudio.html#issoundvalid)

Check if sound is valid (data loaded and buffers initialized)

