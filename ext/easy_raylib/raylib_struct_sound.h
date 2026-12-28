#ifndef EASY_RAYLIB_RAYLIB_STRUCT_SOUND_H
#define EASY_RAYLIB_RAYLIB_STRUCT_SOUND_H

extern VALUE mRaylib_cSound;
extern VALUE mRaylib_cSoundAlias;
extern const rb_data_type_t erl_Sound_type;
extern const rb_data_type_t erl_SoundAlias_type;

typedef struct SoundWrap {
    Sound sound;
    VALUE stream;
} SoundWrap;

static inline SoundWrap *VALUE2SoundWrap(VALUE sound)
{
    SoundWrap *wrap;
    TypedData_Get_Struct(sound,
                         SoundWrap,
                         &erl_Sound_type,
                         wrap);
    return wrap;
}

static inline Sound *VALUE2Sound(VALUE map)
{
    SoundWrap *wrap = VALUE2SoundWrap(map);
    return &wrap->sound;
}

VALUE Sound2VALUE(Sound sound);

static inline SoundWrap *VALUE2SoundAliasWrap(VALUE sound)
{
    SoundWrap *wrap;
    TypedData_Get_Struct(sound,
                         SoundWrap,
                         &erl_SoundAlias_type,
                         wrap);
    return wrap;
}

static inline Sound *VALUE2SoundAliad(VALUE map)
{
    SoundWrap *wrap = VALUE2SoundAliasWrap(map);
    return &wrap->sound;
}

VALUE SoundAlias2VALUE(Sound sound);

void Init_easy_raylib_raylib_struct_sound(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_SOUND_H*/
