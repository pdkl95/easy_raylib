#ifndef EASY_RAYLIB_RAYLIB_STRUCT_COLORHSV_H
#define EASY_RAYLIB_RAYLIB_STRUCT_COLORHSV_H

extern VALUE mRaylib_cColorHSV;
extern const rb_data_type_t erl_ColorHSV_type;
extern const rb_data_type_t erl_ColorHSV_wraponly_type;

typedef struct ColorHSV {
    float h;
    float s;
    float v;
} ColorHSV;

static inline Vector3 ColorHSV2Vector3(ColorHSV c)
{
    Vector3 v = {
        .x = c.h,
        .y = c.s,
        .z = c.v
    };
    return v;
}

static inline ColorHSV Vector32ColorHSV(Vector3 v)
{
    ColorHSV c = {
        .h = v.x,
        .s = v.y,
        .v = v.z
    };
    return c;
}

static inline ColorHSV *VALUE2ColorHSV(VALUE color)
{
    ColorHSV *c;
    TypedData_Get_Struct(color,
                         ColorHSV,
                         &erl_ColorHSV_type,
                         c);
    return c;
}

static inline VALUE ColorHSVWrapVALUE(ColorHSV *color)
{
    return TypedData_Wrap_Struct(mRaylib_cColorHSV, &erl_ColorHSV_wraponly_type, color);
}

VALUE ColorHSV2VALUE(ColorHSV color);

void Init_easy_raylib_raylib_struct_color_hsv(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_COLORHSV_H*/
