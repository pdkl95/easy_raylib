#ifndef EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_BODY_DATA_H
#define EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_BODY_DATA_H

extern VALUE mRaylib_cPhysicsBodyData;
extern const rb_data_type_t erl_PhysicsBodyData_type;

typedef struct PhysicsBodyDataWrap {
    PhysicsBodyData *physics_body_data;
    VALUE position;
    VALUE velocity;
    VALUE force;
    VALUE shape;
} PhysicsBodyDataWrap;

static inline PhysicsBodyDataWrap *VALUE2PhysicsBodyDataWrap(VALUE body_data)
{
    PhysicsBodyDataWrap *wrap;
    TypedData_Get_Struct(body_data,
                         PhysicsBodyDataWrap,
                         &erl_PhysicsBodyData_type,
                         wrap);
    return wrap;
}

static inline PhysicsBodyData *VALUE2PhysicsBodyData(VALUE body_data)
{
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(body_data);
    return wrap->physics_body_data;
}

VALUE PhysicsBodyDataWrapVALUE(PhysicsBodyData *body_data);

VALUE PhysicsBodyData2VALUE(PhysicsBodyData body_data);

void Init_easy_raylib_physac_struct_physics_body_data(void);

#endif /*EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_BODY_DATA_H*/
