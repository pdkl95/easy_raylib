#ifndef EASY_RAYLIB_RAYLIB_STRUCT_RAY_H
#define EASY_RAYLIB_RAYLIB_STRUCT_RAY_H

extern VALUE mRaylib_cRay;
extern const rb_data_type_t erl_Ray_type;

typedef struct RayWrap {
    Ray ray;
    VALUE position;
    VALUE direction;
} RayWrap;

static inline RayWrap *VALUE2RayWrap(VALUE ray)
{
    RayWrap *wrap;
    TypedData_Get_Struct(ray,
                         RayWrap,
                         &erl_Ray_type,
                         wrap);
    return wrap;
}

static inline Ray *VALUE2Ray(VALUE ray)
{
    RayWrap *wrap = VALUE2RayWrap(ray);
    return &wrap->ray;
}

VALUE Ray2VALUE(Ray ray);

void Init_easy_raylib_raylib_struct_ray(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_RAY_H*/
