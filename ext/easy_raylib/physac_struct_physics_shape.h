#ifndef EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_SHAPE_H
#define EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_SHAPE_H

extern VALUE mRaylib_cPhysicsShape;
extern const rb_data_type_t erl_PhysicsShape_type;

typedef struct PhysicsShapeWrap {
    PhysicsShape *physics_shape;
    VALUE body;
    VALUE vertexData;
    VALUE transform;
} PhysicsShapeWrap;

static inline PhysicsShapeWrap *VALUE2PhysicsShapeWrap(VALUE shape)
{
    PhysicsShapeWrap *wrap;
    TypedData_Get_Struct(shape,
                         PhysicsShapeWrap,
                         &erl_PhysicsShape_type,
                         wrap);
    return wrap;
}

static inline PhysicsShape *VALUE2PhysicsShape(VALUE shape)
{
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(shape);
    return wrap->physics_shape;
}

VALUE PhysicsShapeWrapVALUE(PhysicsShape *shape);

VALUE PhysicsShape2VALUE(PhysicsShape shape);

void Init_easy_raylib_physac_struct_physics_shape(void);

#endif /*EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_SHAPE_H*/
