#ifndef EASY_RAYLIB_RAYLIB_STRUCT_RECTANGLE_H
#define EASY_RAYLIB_RAYLIB_STRUCT_RECTANGLE_H

extern VALUE mRaylib_cRectangle;
extern const rb_data_type_t erl_Rectangle_type;
extern const rb_data_type_t erl_Rectangle_wraponly_type;

static inline Rectangle *VALUE2Rectangle(VALUE rectangle)
{
    Rectangle *r;
    TypedData_Get_Struct(rectangle,
                         Rectangle,
                         &erl_Rectangle_type,
                         r);
    //plog("*** VALUE2Rectangle(" PVALUE ") -> " PSTRUCT, rectangle, r);
    return r;
}

static inline VALUE RectangleWrapVALUE(Rectangle *rectangle)
{
    return TypedData_Wrap_Struct(mRaylib_cRectangle, &erl_Rectangle_wraponly_type, rectangle);
}

VALUE Rectangle2VALUE(Rectangle rectangle);

void Init_easy_raylib_raylib_struct_rectangle(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_RECTANGLE_H*/
