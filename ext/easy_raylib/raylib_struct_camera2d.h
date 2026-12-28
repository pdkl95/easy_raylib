#ifndef EASY_RAYLIB_RAYLIB_STRUCT_CAMERA2D_H
#define EASY_RAYLIB_RAYLIB_STRUCT_CAMERA2D_H

extern VALUE mRaylib_cCamera2D;
extern const rb_data_type_t erl_Camera2D_type;

typedef struct Camera2DWrap {
    Camera2D camera;
    VALUE offset;
    VALUE target;
} Camera2DWrap;


static inline Camera2DWrap *VALUE2Camera2DWrap(VALUE target)
{
    Camera2DWrap *wrap;
    TypedData_Get_Struct(target,
                         Camera2DWrap,
                         &erl_Camera2D_type,
                         wrap);
    return wrap;
}

static inline Camera2D *VALUE2Camera2D(VALUE target)
{
    Camera2DWrap *wrap = VALUE2Camera2DWrap(target);
    return &wrap->camera;
}

VALUE Camera2D2VALUE(Camera2D camera);

void Init_easy_raylib_raylib_struct_camera2d(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_CAMERA2D_H*/
