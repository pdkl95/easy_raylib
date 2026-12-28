#ifndef EASY_RAYLIB_RAYLIB_STRUCT_FONT_H
#define EASY_RAYLIB_RAYLIB_STRUCT_FONT_H

extern VALUE mRaylib_cFont;
extern const rb_data_type_t erl_Font_type;

typedef struct FontWrap {
    Font font;
    VALUE texture;
    VALUE recs;
    VALUE glyphs;
} FontWrap;

static inline FontWrap *VALUE2FontWrap(VALUE font)
{
    FontWrap *wrap;
    TypedData_Get_Struct(font,
                         FontWrap,
                         &erl_Font_type,
                         wrap);
    return wrap;
}

static inline Font *VALUE2Font(VALUE font)
{
    FontWrap *wrap = VALUE2FontWrap(font);
    return &wrap->font;
}

VALUE Font2VALUE(Font font);

Font copy_Font(Font in);

void Init_easy_raylib_raylib_struct_font(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_FONT_H*/
