#ifndef EASY_RAYLIB_RAYLIB_STRUCT_COLOR_H
#define EASY_RAYLIB_RAYLIB_STRUCT_COLOR_H

extern VALUE mRaylib_cColor;
extern const rb_data_type_t erl_Color_type;
extern const rb_data_type_t erl_Color_wraponly_type;

extern VALUE mRaylib_cColorHSV;

static inline VALUE try_coerce_VALUE_to_Color(VALUE obj)
{
    if (rb_obj_is_kind_of(obj, mRaylib_cColorHSV)) {
        return rb_funcall(obj, erl_to_rgb_id, 0);
    } else {
        return obj;
    }
}

static inline Color *VALUE2Color(VALUE color)
{
    color = try_coerce_VALUE_to_Color(color);

    Color *c;
    TypedData_Get_Struct(color,
                         Color,
                         &erl_Color_type,
                         c);
    return c;
}

static inline VALUE ColorWrapVALUE(Color *color)
{
    return TypedData_Wrap_Struct(mRaylib_cColor, &erl_Color_wraponly_type, color);
}

VALUE Color2VALUE(Color color);

void Init_easy_raylib_raylib_struct_color(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_COLOR_H*/
