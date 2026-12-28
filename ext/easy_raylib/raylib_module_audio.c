#include "easy_raylib.h"

/***************************
 * Audio device management *
 ***************************/

static VALUE erl_InitAudioDevice(VALUE self)
{
    InitAudioDevice();
    return Qnil;
}

static VALUE erl_CloseAudioDevice(VALUE self)
{
    CloseAudioDevice();
    return Qnil;
}

static VALUE erl_IsAudioDeviceReady(VALUE self)
{
    if (IsAudioDeviceReady()) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_SetMasterVolume(VALUE self, VALUE volume)
{
    SetMasterVolume((float)NUM2DBL(volume));
    return Qnil;
}

static VALUE erl_GetMasterVolume(VALUE self)
{
    float ret = GetMasterVolume();
    return DBL2NUM((double)ret);
}

/**********************
 * Wave/Sound loading *
 **********************/

static VALUE erl_LoadWave(VALUE self, VALUE fileName)
{
    Wave w = LoadWave(StringValueCStr(fileName));
    return Wave2VALUE(w);
}

static VALUE erl_LoadWaveFromMemory(VALUE self, VALUE fileType, VALUE fileData, VALUE fileSize)
{
    int dsize = 0;
    unsigned char *ptr = get_data_pointer_from_value(fileData, fileSize, &dsize);
    Wave w = LoadWaveFromMemory(StringValueCStr(fileType), ptr, dsize);
    return Wave2VALUE(w);
}

static VALUE erl_IsWaveValid(VALUE self, VALUE wave)
{
    Wave *w = VALUE2Wave(wave);
    if (IsWaveValid(*w)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_LoadSound(VALUE self, VALUE fileName)
{
    Sound s = LoadSound(StringValueCStr(fileName));
    return Sound2VALUE(s);
}

static VALUE erl_LoadSoundFromWave(VALUE self, VALUE wave)
{
    Wave *w = VALUE2Wave(wave);
    Sound s = LoadSoundFromWave(*w);
    return Sound2VALUE(s);
}

static VALUE erl_LoadSoundAlias(VALUE self, VALUE source)
{
    Sound *src = VALUE2Sound(source);
    Sound ret = LoadSoundAlias(*src);
    return Sound2VALUE(ret);
}

static VALUE erl_IsSoundValid(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    if (IsSoundValid(*s)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UpdateSound(VALUE self, VALUE sound, VALUE data, VALUE sampleCount)
{
    Check_Type(data, T_STRING);
    Sound *s = VALUE2Sound(sound);
    UpdateSound(*s, RSTRING_PTR(data), NUM2INT(sampleCount));
    return Qnil;
}

static VALUE erl_UnloadWave(VALUE self, VALUE wave)
{
    Wave *w = VALUE2Wave(wave);
    UnloadWave(*w);
    return Qnil;
}

static VALUE erl_UnloadSound(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    UnloadSound(*s);
    return Qnil;
}

static VALUE erl_UnloadSoundAlias(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    UnloadSoundAlias(*s);
    return Qnil;
}

static VALUE erl_ExportWave(VALUE self, VALUE wave, VALUE fileName)
{
    Wave *w = VALUE2Wave(wave);
    if (ExportWave(*w, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_ExportWaveAsCode(VALUE self, VALUE wave, VALUE fileName)
{
    Wave *w = VALUE2Wave(wave);
    if (ExportWaveAsCode(*w, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

/*************************
 * Wave/Sound management *
 *************************/

static VALUE erl_PlaySound(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    PlaySound(*s);
    return Qnil;
}

static VALUE erl_StopSound(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    StopSound(*s);
    return Qnil;
}

static VALUE erl_PauseSound(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    PauseSound(*s);
    return Qnil;
}

static VALUE erl_ResumeSound(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    ResumeSound(*s);
    return Qnil;
}

static VALUE erl_IsSoundPlaying(VALUE self, VALUE sound)
{
    Sound *s = VALUE2Sound(sound);
    if (IsSoundPlaying(*s)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_SetSoundVolume(VALUE self, VALUE sound, VALUE volume)
{
    Sound *s = VALUE2Sound(sound);
    SetSoundVolume(*s, (float)NUM2DBL(volume));
    return Qnil;
}

static VALUE erl_SetSoundPitch(VALUE self, VALUE sound, VALUE pitch)
{
    Sound *s = VALUE2Sound(sound);
    SetSoundPitch(*s, (float)NUM2DBL(pitch));
    return Qnil;
}

static VALUE erl_SetSoundPan(VALUE self, VALUE sound, VALUE pan)
{
    Sound *s = VALUE2Sound(sound);
    SetSoundPan(*s, (float)NUM2DBL(pan));
    return Qnil;
}

static VALUE erl_WaveCopy(VALUE self, VALUE wave)
{
    Wave *w = VALUE2Wave(wave);
    Wave ret = WaveCopy(*w);
    return Wave2VALUE(ret);
}

static VALUE erl_WaveCrop(VALUE self, VALUE wave, VALUE initFrame, VALUE finalFrame)
{
    Wave *w = VALUE2Wave(wave);
    WaveCrop(w, NUM2INT(initFrame), NUM2INT(finalFrame));
    return Qnil;
}

static VALUE erl_WaveFormat(VALUE self, VALUE wave, VALUE sampleRate, VALUE sampleSize, VALUE channels)
{
    Wave *w = VALUE2Wave(wave);
    WaveFormat(w, NUM2INT(sampleRate), NUM2INT(sampleSize), NUM2INT(channels));
    return Qnil;
}

static VALUE erl_LoadWaveSamples(VALUE self, VALUE wave)
{
    Wave *w = VALUE2Wave(wave);
    float *samples = LoadWaveSamples(*w);
    int count = w->frameCount * w->channels;
    return CArray_Float_acquire(samples, count);
}

static VALUE erl_UnloadWaveSamples(VALUE self, VALUE samples)
{
    /* do nothing - already handled in LoadWaveSamples() by passing
       free() responsibility to the CArray */
    WARN_NOOP_FUNC(UnloadWaveSamples);
    return Qnil;
}

/********************
 * Music management *
 ********************/

static VALUE erl_LoadMusicStream(VALUE self, VALUE fileName)
{
    Music m = LoadMusicStream(StringValueCStr(fileName));
    return Music2VALUE(m);
}

static VALUE erl_LoadMusicStreamFromMemory(VALUE self, VALUE fileType, VALUE data)
{
    Music m = LoadMusicStreamFromMemory(StringValueCStr(fileType),
                                        (const unsigned char *)RSTRING_PTR(data),
                                        RSTRING_LEN(data));
    return Music2VALUE(m);
}

static VALUE erl_IsMusicValid(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    if (IsMusicValid(mw->music)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UnloadMusicStream(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    UnloadMusicStream(mw->music);
    return Qnil;
}

static VALUE erl_PlayMusicStream(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    PlayMusicStream(mw->music);
    return Qnil;
}

static VALUE erl_IsMusicStreamPlaying(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    if (IsMusicStreamPlaying(mw->music)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UpdateMusicStream(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    UpdateMusicStream(mw->music);
    return Qnil;
}

static VALUE erl_StopMusicStream(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    StopMusicStream(mw->music);
    return Qnil;
}

static VALUE erl_PauseMusicStream(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    PauseMusicStream(mw->music);
    return Qnil;
}

static VALUE erl_ResumeMusicStream(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    ResumeMusicStream(mw->music);
    return Qnil;
}

static VALUE erl_SeekMusicStream(VALUE self, VALUE music, VALUE position)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    SeekMusicStream(mw->music, (float)NUM2DBL(position));
    return Qnil;
}

static VALUE erl_SetMusicVolume(VALUE self, VALUE music, VALUE volume)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    SetMusicVolume(mw->music, (float)NUM2DBL(volume));
    return Qnil;
}

static VALUE erl_SetMusicPitch(VALUE self, VALUE music, VALUE pitch)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    SetMusicPitch(mw->music, (float)NUM2DBL(pitch));
    return Qnil;
}

static VALUE erl_SetMusicPan(VALUE self, VALUE music, VALUE pan)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    SetMusicPan(mw->music, (float)NUM2DBL(pan));
    return Qnil;
}

static VALUE erl_GetMusicTimeLength(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    float ret = GetMusicTimeLength(mw->music);
    return DBL2NUM((double)ret);
}

static VALUE erl_GetMusicTimePlayed(VALUE self, VALUE music)
{
    MusicWrap *mw = VALUE2MusicWrap(music);
    float ret = GetMusicTimePlayed(mw->music);
    return DBL2NUM((double)ret);
}

/*************************
 * AudioStream management *
 **************************/

static VALUE erl_LoadAudioStream(VALUE self, VALUE sampleRate, VALUE sampleSize, VALUE channels)
{
    AudioStream ret = LoadAudioStream(NUM2UINT(sampleRate),
                                      NUM2UINT(sampleSize),
                                      NUM2UINT(channels));
    return AudioStream2VALUE(ret);
}

static VALUE erl_IsAudioStreamValid(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    if (IsAudioStreamValid(*as)) {
        return Qtrue;
    }

    return Qfalse;
}

static VALUE erl_UnloadAudioStream(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    UnloadAudioStream(*as);
    return Qnil;
}

static VALUE erl_UpdateAudioStream(VALUE self, VALUE stream, VALUE data, VALUE frameCount)
{
    AudioStream *as = VALUE2AudioStream(stream);
    int fcount = NUM2INT(frameCount);
    int pdatacount = 0;

    VALUE dataSize = INT2NUM(fcount * sizeof(float));
    float *pdata = (float *)get_data_pointer_from_value(data, dataSize, &pdatacount);
    if (pdata) {
        UpdateAudioStream(*as, pdata, fcount);
    }

    return Qnil;
}

static VALUE erl_IsAudioStreamProcessed(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    if (IsAudioStreamProcessed(*as)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_PlayAudioStream(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    PlayAudioStream(*as);
    return Qnil;
}

static VALUE erl_PauseAudioStream(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    PauseAudioStream(*as);
    return Qnil;
}

static VALUE erl_ResumeAudioStream(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    ResumeAudioStream(*as);
    return Qnil;
}

static VALUE erl_IsAudioStreamPlaying(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    if (IsAudioStreamPlaying(*as)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_StopAudioStream(VALUE self, VALUE stream)
{
    AudioStream *as = VALUE2AudioStream(stream);
    StopAudioStream(*as);
    return Qnil;
}

static VALUE erl_SetAudioStreamVolume(VALUE self, VALUE stream, VALUE volume)
{
    AudioStream *as = VALUE2AudioStream(stream);
    SetAudioStreamVolume(*as, (float)NUM2DBL(volume));
    return Qnil;
}

static VALUE erl_SetAudioStreamPitch(VALUE self, VALUE stream, VALUE pitch)
{
    AudioStream *as = VALUE2AudioStream(stream);
    SetAudioStreamPitch(*as, (float)NUM2DBL(pitch));
    return Qnil;
}

static VALUE erl_SetAudioStreamPan(VALUE self, VALUE stream, VALUE pan)
{
    AudioStream *as = VALUE2AudioStream(stream);
    SetAudioStreamPan(*as, (float)NUM2DBL(pan));
    return Qnil;
}

static VALUE erl_SetAudioStreamBufferSizeDefault(VALUE self, VALUE size)
{
    SetAudioStreamBufferSizeDefault(NUM2INT(size));
    return Qnil;
}

/**********************************/

void Init_easy_raylib_module_audio(void)
{
    /* Audio device management */
    W(InitAudioDevice, 0);
    W(CloseAudioDevice, 0);
    W(IsAudioDeviceReady, 0);
    W(SetMasterVolume, 1);
    W(GetMasterVolume, 0);

    /* Wave/Sound loading */
    W(LoadWave, 1);
    W(LoadWaveFromMemory, 3);
    W(IsWaveValid, 1);
    W(LoadSound, 1);
    W(LoadSoundFromWave, 1);
    W(LoadSoundAlias, 1);
    W(IsSoundValid, 1);
    W(UpdateSound, 3);
    W(UnloadWave, 1);
    W(UnloadSound, 1);
    W(UnloadSoundAlias, 1);
    W(ExportWave, 2);
    W(ExportWaveAsCode, 2);

    /* Wave/Sound management */
    W(PlaySound, 1);
    W(StopSound, 1);
    W(PauseSound, 1);
    W(ResumeSound, 1);
    W(IsSoundPlaying, 1);
    W(SetSoundVolume, 2);
    W(SetSoundPitch, 2);
    W(SetSoundPan, 2);
    W(WaveCopy, 1);
    W(WaveCrop, 3);
    W(WaveFormat, 4);
    W(LoadWaveSamples, 1);
    W(UnloadWaveSamples, 1);

    /* Music management */
    W(LoadMusicStream, 1);
    W(LoadMusicStreamFromMemory, 2);
    W(IsMusicValid, 1);
    W(UnloadMusicStream, 1);
    W(PlayMusicStream, 1);
    W(IsMusicStreamPlaying, 1);
    W(UpdateMusicStream, 1);
    W(StopMusicStream, 1);
    W(PauseMusicStream, 1);
    W(ResumeMusicStream, 1);
    W(SeekMusicStream, 2);
    W(SetMusicVolume, 2);
    W(SetMusicPitch, 2);
    W(SetMusicPan, 2);
    W(GetMusicTimeLength, 1);
    W(GetMusicTimePlayed, 1);

    /* AudioStream management */
    W(LoadAudioStream, 3);
    W(IsAudioStreamValid, 1);
    W(UnloadAudioStream, 1);
    W(UpdateAudioStream, 3);
    W(IsAudioStreamProcessed, 1);
    W(PlayAudioStream, 1);
    W(PauseAudioStream, 1);
    W(ResumeAudioStream, 1);
    W(IsAudioStreamPlaying, 1);
    W(StopAudioStream, 1);

    W(SetAudioStreamVolume, 2);
    W(SetAudioStreamPitch, 2);
    W(SetAudioStreamPan, 2);
    W(SetAudioStreamBufferSizeDefault, 1);
    //W(SetAudioStreamCallback, 2);

    //W(AttachAudioStreamProcessor, 2);
    //W(DetachAudioStreamProcessor, 2);

    //W(AttachAudioMixedProcessor, 1);
    //W(DetachAudioMixedProcessor, 1);
}
