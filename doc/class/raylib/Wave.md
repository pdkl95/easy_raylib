# Wave (raylib)

### Class Method List

[`initialize_params`](#waveinitialize_params), [`load`](#waveload), [`new`](#wavenew)

### Instance Method List

[`bytesize`](#bytesize), [`channels`](#channels), [`channels=`](#channels_equals), [`copy`](#copy), [`crop`](#crop), [`data`](#data), [`export`](#export), [`format`](#format), [`frameCount`](#framecount), [`frameCount=`](#framecount_equals), [`sampleRate`](#samplerate), [`sampleRate=`](#samplerate_equals), [`sampleSize`](#samplesize), [`sampleSize=`](#samplesize_equals), [`set`](#set), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `Wave.initialize_params`

```ruby
Wave.initialize_params
```



Returns `[:frameCount, :sampleRate, :sampleSize, :channels]`


### `Wave.load`

```ruby
Wave.load(filename)
```



Alternative to [`LoadWave(fileName)`](/functions/raylib/raudio.html#loadwave)

Load wave data from file


### `Wave.new`

```ruby
Wave.new()
Wave.new(frameCount, sampleRate, sampleSize, channels)
Wave.new([frameCount, sampleRate, sampleSize, channels])
Wave.new(frameCount: UnsignedInteger, sampleRate: UnsignedInteger, sampleSize: UnsignedInteger, channels: UnsignedInteger)
```



Create a new `Wave`



## Instance Methods

### `#bytesize`

```ruby
wave.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#channels`

```ruby
wave.channels
```



Get field `channels` of `struct Wave`

Number of channels (1-mono, 2-stereo, ...)


### `#channels=` {#channels_equals}

```ruby
wave.channels = new_value
```



Set field `channels` of `struct Wave` to `new_value`

Number of channels (1-mono, 2-stereo, ...)


### `#copy`

```ruby
wave.copy( other_object_with_Wave_getters )
```



Calls `#frameCount`, `#sampleRate`, `#sampleSize`, `#channels` on the given object and writes the returned values to the corresponding attribute on self.


### `#crop`

```ruby
wave.crop(initFrame, finalFrame)
```



Alternative to [`WaveCrop(wave, initFrame, finalFrame)`](/functions/raylib/raudio.html#wavecrop)

Crop a wave to defined frames range


### `#data`

```ruby
wave.data
```



Get field `data` of `struct Wave`

Buffer data pointer


### `#export`

```ruby
wave.export(fileName)
```



Alternative to [`ExportWave(wave, fileName)`](/functions/raylib/raudio.html#exportwave)

Export wave data to file, returns true on success


### `#format`

```ruby
wave.format(sampleRate, sampleSize, channels)
```



Alternative to [`WaveFormat(wave, sampleRate, sampleSize, channels)`](/functions/raylib/raudio.html#waveformat)

Convert wave data to desired format


### `#frameCount`

```ruby
wave.frameCount
```



Get field `frameCount` of `struct Wave`

Total number of frames (considering channels)


### `#frameCount=` {#framecount_equals}

```ruby
wave.frameCount = new_value
```



Set field `frameCount` of `struct Wave` to `new_value`

Total number of frames (considering channels)


### `#sampleRate`

```ruby
wave.sampleRate
```



Get field `sampleRate` of `struct Wave`

Frequency (samples per second)


### `#sampleRate=` {#samplerate_equals}

```ruby
wave.sampleRate = new_value
```



Set field `sampleRate` of `struct Wave` to `new_value`

Frequency (samples per second)


### `#sampleSize`

```ruby
wave.sampleSize
```



Get field `sampleSize` of `struct Wave`

Bit depth (bits per sample): 8, 16, 32 (24 not supported)


### `#sampleSize=` {#samplesize_equals}

```ruby
wave.sampleSize = new_value
```



Set field `sampleSize` of `struct Wave` to `new_value`

Bit depth (bits per sample): 8, 16, 32 (24 not supported)


### `#set`

```ruby
wave.set()
```



Writes the given args to self, similar to `.new`


### `#unload!` {#unload_bang}

```ruby
wave.unload!
```



Alternative to [`UnloadWave(wave)`](/functions/raylib/raudio.html#unloadwave)

Unload wave data


### `#valid?` {#valid_qmark}

```ruby
wave.valid?
```



Alternative to [`IsWaveValid(wave)`](/functions/raylib/raudio.html#iswavevalid)

Check if wave data is valid (data loaded and parameters)

