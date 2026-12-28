#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MUSIC_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MUSIC_H

extern VALUE mRaylib_cMusic;
extern const rb_data_type_t erl_Music_type;

typedef struct MusicWrap {
    Music music;
    VALUE stream;
} MusicWrap;

static inline MusicWrap *VALUE2MusicWrap(VALUE music)
{
    MusicWrap *wrap;
    TypedData_Get_Struct(music,
                         MusicWrap,
                         &erl_Music_type,
                         wrap);
    return wrap;
}

static inline Music *VALUE2Music(VALUE music)
{
    MusicWrap *wrap = VALUE2MusicWrap(music);
    return &wrap->music;
}

VALUE Music2VALUE(Music music);

void Init_easy_raylib_raylib_struct_music(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MUSIC_H*/
