#ifndef EASY_RAYLIB_RAYLIB_STRUCT_AUDIO_STREAM_H
#define EASY_RAYLIB_RAYLIB_STRUCT_AUDIO_STREAM_H

extern VALUE mRaylib_cAudioStream;
extern const rb_data_type_t erl_AudioStream_type;
extern const rb_data_type_t erl_AudioStream_wraponly_type;

static inline AudioStream *VALUE2AudioStream(VALUE audio_stream)
{
    AudioStream *as;
    TypedData_Get_Struct(audio_stream,
                         AudioStream,
                         &erl_AudioStream_type,
                         as);
    return as;
}

static inline VALUE AudioStreamWrapVALUE(AudioStream *stream)
{
    return TypedData_Wrap_Struct(mRaylib_cAudioStream, &erl_AudioStream_wraponly_type, stream);
}

VALUE AudioStream2VALUE(AudioStream audio_stream);

void Init_easy_raylib_raylib_struct_audio_stream(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_AUDIO_STREAM_H*/
