#ifndef EASY_RAYLIB_RAYLIB_STRUCT_RENDER_TEXTURE2D_H
#define EASY_RAYLIB_RAYLIB_STRUCT_RENDER_TEXTURE2D_H

extern VALUE mRaylib_cRenderTexture2D;
extern const rb_data_type_t erl_RenderTexture2D_type;

typedef struct RenderTexture2DWrap {
    RenderTexture2D *rt;
    VALUE texture;
    VALUE depth;
} RenderTexture2DWrap;

static inline RenderTexture2DWrap *VALUE2RenderTexture2DWrap(VALUE target)
{
    RenderTexture2DWrap *wrap;
    TypedData_Get_Struct(target,
                         RenderTexture2DWrap,
                         &erl_RenderTexture2D_type,
                         wrap);
    return wrap;
}

static inline RenderTexture2D *VALUE2RenderTexture2D(VALUE target)
{
    RenderTexture2DWrap *wrap = VALUE2RenderTexture2DWrap(target);
    return wrap->rt;
}

VALUE RenderTexture2D2VALUE(RenderTexture2D target);

void Init_easy_raylib_raylib_struct_render_texture2d(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_RENDER_TEXTURE2D_H*/
