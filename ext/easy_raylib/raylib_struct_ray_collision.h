#ifndef EASY_RAYLIB_RAYLIB_STRUCT_RAY_COLLISION_H
#define EASY_RAYLIB_RAYLIB_STRUCT_RAY_COLLISION_H

extern VALUE mRaylib_cRayCollision;
extern const rb_data_type_t erl_RayCollision_type;

typedef struct RayCollisionWrap {
    RayCollision collision;
    VALUE point;
    VALUE normal;
} RayCollisionWrap;

void ClearRayCollisionRefs(VALUE collision);

static inline RayCollisionWrap *VALUE2RayCollisionWrap(VALUE collision)
{
    RayCollisionWrap *wrap;
    TypedData_Get_Struct(collision,
                         RayCollisionWrap,
                         &erl_RayCollision_type,
                         wrap);
    return wrap;
}

static inline RayCollision *VALUE2RayCollision(VALUE collision)
{
    RayCollisionWrap *wrap = VALUE2RayCollisionWrap(collision);
    return &wrap->collision;
}

VALUE RayCollision2VALUE(RayCollision collision);

void Init_easy_raylib_raylib_struct_ray_collision(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_RAY_COLLISION_H*/
