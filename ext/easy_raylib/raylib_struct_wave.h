#ifndef EASY_RAYLIB_RAYLIB_STRUCT_WAVE_H
#define EASY_RAYLIB_RAYLIB_STRUCT_WAVE_H

extern VALUE mRaylib_cWave;
extern const rb_data_type_t erl_Wave_type;

static inline Wave *VALUE2Wave(VALUE wave)
{
    Wave *w;
    TypedData_Get_Struct(wave,
                         Wave,
                         &erl_Wave_type,
                         w);
    return w;
}

VALUE Wave2VALUE(Wave wave);

void Init_easy_raylib_raylib_struct_wave(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_WAVE_H*/
