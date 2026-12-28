# raylib Functions

## raudio

### `InitAudioDevice`

<div class="lang_hdr">

```ruby
Raylib.InitAudioDevice()
```

```c
void InitAudioDevice();
```

</div>



Initialize audio device and context


### `CloseAudioDevice`

<div class="lang_hdr">

```ruby
Raylib.CloseAudioDevice()
```

```c
void CloseAudioDevice();
```

</div>



Close the audio device and context


### `IsAudioDeviceReady`

<div class="lang_hdr">

```ruby
Raylib.IsAudioDeviceReady()
```

```c
bool IsAudioDeviceReady();
```

</div>



Check if audio device has been initialized successfully


### `SetMasterVolume`

<div class="lang_hdr">

```ruby
Raylib.SetMasterVolume(volume)
```

```c
void SetMasterVolume(float volume);
```

</div>



Set master volume (listener)


### `GetMasterVolume`

<div class="lang_hdr">

```ruby
Raylib.GetMasterVolume()
```

```c
float GetMasterVolume();
```

</div>



Get master volume (listener)


### `LoadWave`

<div class="lang_hdr">

```ruby
Raylib.LoadWave(fileName)
```

```c
Wave LoadWave(const char * fileName);
```

</div>



Load wave data from file


### `LoadWaveFromMemory`

<div class="lang_hdr">

```ruby
Raylib.LoadWaveFromMemory(fileType, fileData, dataSize)
```

```c
Wave LoadWaveFromMemory(const char * fileType, const unsigned char * fileData, int dataSize);
```

</div>



Load wave from memory buffer, fileType refers to extension: i.e. '.wav'


### `IsWaveValid`

<div class="lang_hdr">

```ruby
Raylib.IsWaveValid(wave)
```

```c
bool IsWaveValid(Wave wave);
```

</div>



Check if wave data is valid (data loaded and parameters)


### `LoadSound`

<div class="lang_hdr">

```ruby
Raylib.LoadSound(fileName)
```

```c
Sound LoadSound(const char * fileName);
```

</div>



Load sound from file


### `LoadSoundFromWave`

<div class="lang_hdr">

```ruby
Raylib.LoadSoundFromWave(wave)
```

```c
Sound LoadSoundFromWave(Wave wave);
```

</div>



Load sound from wave data


### `LoadSoundAlias`

<div class="lang_hdr">

```ruby
Raylib.LoadSoundAlias(source)
```

```c
Sound LoadSoundAlias(Sound source);
```

</div>



Load sound alias, new sound that shares the same sample data as the source sound, does not own the sound data


### `IsSoundValid`

<div class="lang_hdr">

```ruby
Raylib.IsSoundValid(sound)
```

```c
bool IsSoundValid(Sound sound);
```

</div>



Check if sound is valid (data loaded and buffers initialized)


### `UpdateSound`

<div class="lang_hdr">

```ruby
Raylib.UpdateSound(sound, data, frameCount)
```

```c
void UpdateSound(Sound sound, const void * data, int frameCount);
```

</div>



Update sound buffer with new data (default data format: 32 bit float, stereo)


### `UnloadWave`

<div class="lang_hdr">

```ruby
Raylib.UnloadWave(wave)
```

```c
void UnloadWave(Wave wave);
```

</div>



Unload wave data


### `UnloadSound`

<div class="lang_hdr">

```ruby
Raylib.UnloadSound(sound)
```

```c
void UnloadSound(Sound sound);
```

</div>



Unload sound


### `UnloadSoundAlias`

<div class="lang_hdr">

```ruby
Raylib.UnloadSoundAlias(alias)
```

```c
void UnloadSoundAlias(Sound alias);
```

</div>



Unload sound alias (does not deallocate sample data)


### `ExportWave`

<div class="lang_hdr">

```ruby
Raylib.ExportWave(wave, fileName)
```

```c
bool ExportWave(Wave wave, const char * fileName);
```

</div>



Export wave data to file, returns true on success


### `ExportWaveAsCode`

<div class="lang_hdr">

```ruby
Raylib.ExportWaveAsCode(wave, fileName)
```

```c
bool ExportWaveAsCode(Wave wave, const char * fileName);
```

</div>



Export wave sample data to code (.h), returns true on success


### `PlaySound`

<div class="lang_hdr">

```ruby
Raylib.PlaySound(sound)
```

```c
void PlaySound(Sound sound);
```

</div>



Play a sound


### `StopSound`

<div class="lang_hdr">

```ruby
Raylib.StopSound(sound)
```

```c
void StopSound(Sound sound);
```

</div>



Stop playing a sound


### `PauseSound`

<div class="lang_hdr">

```ruby
Raylib.PauseSound(sound)
```

```c
void PauseSound(Sound sound);
```

</div>



Pause a sound


### `ResumeSound`

<div class="lang_hdr">

```ruby
Raylib.ResumeSound(sound)
```

```c
void ResumeSound(Sound sound);
```

</div>



Resume a paused sound


### `IsSoundPlaying`

<div class="lang_hdr">

```ruby
Raylib.IsSoundPlaying(sound)
```

```c
bool IsSoundPlaying(Sound sound);
```

</div>



Check if sound is currently playing


### `SetSoundVolume`

<div class="lang_hdr">

```ruby
Raylib.SetSoundVolume(sound, volume)
```

```c
void SetSoundVolume(Sound sound, float volume);
```

</div>



Set volume for a sound (1.0 is max level)


### `SetSoundPitch`

<div class="lang_hdr">

```ruby
Raylib.SetSoundPitch(sound, pitch)
```

```c
void SetSoundPitch(Sound sound, float pitch);
```

</div>



Set pitch for a sound (1.0 is base level)


### `SetSoundPan`

<div class="lang_hdr">

```ruby
Raylib.SetSoundPan(sound, pan)
```

```c
void SetSoundPan(Sound sound, float pan);
```

</div>



Set pan for a sound (-1.0 left, 0.0 center, 1.0 right)


### `WaveCopy`

<div class="lang_hdr">

```ruby
Raylib.WaveCopy(wave)
```

```c
Wave WaveCopy(Wave wave);
```

</div>



Copy a wave to a new wave


### `WaveCrop`

<div class="lang_hdr">

```ruby
Raylib.WaveCrop(wave, initFrame, finalFrame)
```

```c
void WaveCrop(Wave * wave, int initFrame, int finalFrame);
```

</div>



Crop a wave to defined frames range


### `WaveFormat`

<div class="lang_hdr">

```ruby
Raylib.WaveFormat(wave, sampleRate, sampleSize, channels)
```

```c
void WaveFormat(Wave * wave, int sampleRate, int sampleSize, int channels);
```

</div>



Convert wave data to desired format


### `LoadWaveSamples`

<div class="lang_hdr">

```ruby
Raylib.LoadWaveSamples(wave)
```

```c
float * LoadWaveSamples(Wave wave);
```

</div>



Load samples data from wave as a 32bit float data array


### `UnloadWaveSamples`

<div class="lang_hdr">

```ruby
Raylib.UnloadWaveSamples(samples)
```

```c
void UnloadWaveSamples(float * samples);
```

</div>



Unload samples data loaded with LoadWaveSamples()


### `LoadMusicStream`

<div class="lang_hdr">

```ruby
Raylib.LoadMusicStream(fileName)
```

```c
Music LoadMusicStream(const char * fileName);
```

</div>



Load music stream from file


### `LoadMusicStreamFromMemory`

<div class="lang_hdr">

```ruby
Raylib.LoadMusicStreamFromMemory(fileType, data, dataSize)
```

```c
Music LoadMusicStreamFromMemory(const char * fileType, const unsigned char * data, int dataSize);
```

</div>



Load music stream from data


### `IsMusicValid`

<div class="lang_hdr">

```ruby
Raylib.IsMusicValid(music)
```

```c
bool IsMusicValid(Music music);
```

</div>



Check if music stream is valid (context and buffers initialized)


### `UnloadMusicStream`

<div class="lang_hdr">

```ruby
Raylib.UnloadMusicStream(music)
```

```c
void UnloadMusicStream(Music music);
```

</div>



Unload music stream


### `PlayMusicStream`

<div class="lang_hdr">

```ruby
Raylib.PlayMusicStream(music)
```

```c
void PlayMusicStream(Music music);
```

</div>



Start music playing


### `IsMusicStreamPlaying`

<div class="lang_hdr">

```ruby
Raylib.IsMusicStreamPlaying(music)
```

```c
bool IsMusicStreamPlaying(Music music);
```

</div>



Check if music is playing


### `UpdateMusicStream`

<div class="lang_hdr">

```ruby
Raylib.UpdateMusicStream(music)
```

```c
void UpdateMusicStream(Music music);
```

</div>



Update buffers for music streaming


### `StopMusicStream`

<div class="lang_hdr">

```ruby
Raylib.StopMusicStream(music)
```

```c
void StopMusicStream(Music music);
```

</div>



Stop music playing


### `PauseMusicStream`

<div class="lang_hdr">

```ruby
Raylib.PauseMusicStream(music)
```

```c
void PauseMusicStream(Music music);
```

</div>



Pause music playing


### `ResumeMusicStream`

<div class="lang_hdr">

```ruby
Raylib.ResumeMusicStream(music)
```

```c
void ResumeMusicStream(Music music);
```

</div>



Resume playing paused music


### `SeekMusicStream`

<div class="lang_hdr">

```ruby
Raylib.SeekMusicStream(music, position)
```

```c
void SeekMusicStream(Music music, float position);
```

</div>



Seek music to a position (in seconds)


### `SetMusicVolume`

<div class="lang_hdr">

```ruby
Raylib.SetMusicVolume(music, volume)
```

```c
void SetMusicVolume(Music music, float volume);
```

</div>



Set volume for music (1.0 is max level)


### `SetMusicPitch`

<div class="lang_hdr">

```ruby
Raylib.SetMusicPitch(music, pitch)
```

```c
void SetMusicPitch(Music music, float pitch);
```

</div>



Set pitch for music (1.0 is base level)


### `SetMusicPan`

<div class="lang_hdr">

```ruby
Raylib.SetMusicPan(music, pan)
```

```c
void SetMusicPan(Music music, float pan);
```

</div>



Set pan for music (-1.0 left, 0.0 center, 1.0 right)


### `GetMusicTimeLength`

<div class="lang_hdr">

```ruby
Raylib.GetMusicTimeLength(music)
```

```c
float GetMusicTimeLength(Music music);
```

</div>



Get music time length (in seconds)


### `GetMusicTimePlayed`

<div class="lang_hdr">

```ruby
Raylib.GetMusicTimePlayed(music)
```

```c
float GetMusicTimePlayed(Music music);
```

</div>



Get current music time played (in seconds)


### `LoadAudioStream`

<div class="lang_hdr">

```ruby
Raylib.LoadAudioStream(sampleRate, sampleSize, channels)
```

```c
AudioStream LoadAudioStream(unsigned int sampleRate, unsigned int sampleSize, unsigned int channels);
```

</div>



Load audio stream (to stream raw audio pcm data)


### `IsAudioStreamValid`

<div class="lang_hdr">

```ruby
Raylib.IsAudioStreamValid(stream)
```

```c
bool IsAudioStreamValid(AudioStream stream);
```

</div>



Check if an audio stream is valid (buffers initialized)


### `UnloadAudioStream`

<div class="lang_hdr">

```ruby
Raylib.UnloadAudioStream(stream)
```

```c
void UnloadAudioStream(AudioStream stream);
```

</div>



Unload audio stream and free memory


### `UpdateAudioStream`

<div class="lang_hdr">

```ruby
Raylib.UpdateAudioStream(stream, data, frameCount)
```

```c
void UpdateAudioStream(AudioStream stream, const void * data, int frameCount);
```

</div>



Update audio stream buffers with data


### `IsAudioStreamProcessed`

<div class="lang_hdr">

```ruby
Raylib.IsAudioStreamProcessed(stream)
```

```c
bool IsAudioStreamProcessed(AudioStream stream);
```

</div>



Check if any audio stream buffers requires refill


### `PlayAudioStream`

<div class="lang_hdr">

```ruby
Raylib.PlayAudioStream(stream)
```

```c
void PlayAudioStream(AudioStream stream);
```

</div>



Play audio stream


### `PauseAudioStream`

<div class="lang_hdr">

```ruby
Raylib.PauseAudioStream(stream)
```

```c
void PauseAudioStream(AudioStream stream);
```

</div>



Pause audio stream


### `ResumeAudioStream`

<div class="lang_hdr">

```ruby
Raylib.ResumeAudioStream(stream)
```

```c
void ResumeAudioStream(AudioStream stream);
```

</div>



Resume audio stream


### `IsAudioStreamPlaying`

<div class="lang_hdr">

```ruby
Raylib.IsAudioStreamPlaying(stream)
```

```c
bool IsAudioStreamPlaying(AudioStream stream);
```

</div>



Check if audio stream is playing


### `StopAudioStream`

<div class="lang_hdr">

```ruby
Raylib.StopAudioStream(stream)
```

```c
void StopAudioStream(AudioStream stream);
```

</div>



Stop audio stream


### `SetAudioStreamVolume`

<div class="lang_hdr">

```ruby
Raylib.SetAudioStreamVolume(stream, volume)
```

```c
void SetAudioStreamVolume(AudioStream stream, float volume);
```

</div>



Set volume for audio stream (1.0 is max level)


### `SetAudioStreamPitch`

<div class="lang_hdr">

```ruby
Raylib.SetAudioStreamPitch(stream, pitch)
```

```c
void SetAudioStreamPitch(AudioStream stream, float pitch);
```

</div>



Set pitch for audio stream (1.0 is base level)


### `SetAudioStreamPan`

<div class="lang_hdr">

```ruby
Raylib.SetAudioStreamPan(stream, pan)
```

```c
void SetAudioStreamPan(AudioStream stream, float pan);
```

</div>



Set pan for audio stream (-1.0 left, 0.0 center, 1.0 right)


### `SetAudioStreamBufferSizeDefault`

<div class="lang_hdr">

```ruby
Raylib.SetAudioStreamBufferSizeDefault(size)
```

```c
void SetAudioStreamBufferSizeDefault(int size);
```

</div>



Default size for new audio streams

