#ifndef EASY_RAYLIB_RAYLIB_STRUCT_GLYPHINFO_H
#define EASY_RAYLIB_RAYLIB_STRUCT_GLYPHINFO_H

extern VALUE mRaylib_cGlyphInfo;
extern const rb_data_type_t erl_GlyphInfo_type;

typedef struct GlyphInfoWrap {
    GlyphInfo *ginfo;
    VALUE image;
} GlyphInfoWrap;

static inline GlyphInfoWrap *VALUE2GlyphInfoWrap(VALUE ginfo)
{
    GlyphInfoWrap *wrap;
    TypedData_Get_Struct(ginfo,
                         GlyphInfoWrap,
                         &erl_GlyphInfo_type,
                         wrap);
    return wrap;
}

static inline GlyphInfo *VALUE2GlyphInfo(VALUE ginfo)
{
    GlyphInfoWrap *wrap = VALUE2GlyphInfoWrap(ginfo);
    return wrap->ginfo;
}

VALUE GlyphInfoWrapVALUE(GlyphInfo *ginfo);

VALUE GlyphInfo2VALUE(GlyphInfo ginfo);

void Init_easy_raylib_raylib_struct_glyphinfo(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_GLYPHINFO_H*/
