#ifndef EASY_RAYLIB_RAYLIB_STRUCT_CAMERA3D_H
#define EASY_RAYLIB_RAYLIB_STRUCT_CAMERA3D_H

extern VALUE mRaylib_cCamera3D;
extern const rb_data_type_t erl_Camera3D_type;

typedef struct Camera3dWrap {
    Camera3D camera;
    VALUE position;
    VALUE target;
    VALUE up;
} Camera3DWrap;

static inline Camera3DWrap *VALUE2Camera3DWrap(VALUE target)
{
    Camera3DWrap *wrap;
    TypedData_Get_Struct(target,
                         Camera3DWrap,
                         &erl_Camera3D_type,
                         wrap);
    //plog("*** VALUE2Camera2D(" PVALUE ") -> " PSTRUCT, target, wrap);
    return wrap;
}

static inline Camera3D *VALUE2Camera3D(VALUE target)
{
    Camera3DWrap *wrap = VALUE2Camera3DWrap(target);
    return &wrap->camera;
}

VALUE Camera3D2VALUE(Camera3D camera);

void Init_easy_raylib_raylib_struct_camera3d(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_CAMERA3D_H*/
