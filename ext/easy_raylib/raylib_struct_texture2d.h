#ifndef EASY_RAYLIB_RAYLIB_STRUCT_TEXTURE2D_H
#define EASY_RAYLIB_RAYLIB_STRUCT_TEXTURE2D_H

extern VALUE mRaylib_cTexture2D;
extern const rb_data_type_t erl_Texture2D_type;
extern const rb_data_type_t erl_Texture2D_wraponly_type;

static inline Texture2D *VALUE2Texture2D(VALUE texture)
{
    Texture2D *t;
    TypedData_Get_Struct(texture,
                         Texture2D,
                         &erl_Texture2D_type,
                         t);
    return t;
}

static inline VALUE Texture2DWrapVALUE(Texture2D *texture)
{
    return TypedData_Wrap_Struct(mRaylib_cTexture2D, &erl_Texture2D_wraponly_type, texture);
}

VALUE Texture2D2VALUE(Texture2D target);

void Init_easy_raylib_raylib_struct_texture2d(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_TEXTURE2D_H*/
