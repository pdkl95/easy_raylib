#ifndef EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_VERTEX_DATA_H
#define EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_VERTEX_DATA_H

extern VALUE mRaylib_cPhysicsVertexData;
extern const rb_data_type_t erl_PhysicsVertexData_type;

typedef struct PhysicsVertexDataWrap {
    PhysicsVertexData *physics_vertex_data;
    VALUE positions;
    VALUE normals;
} PhysicsVertexDataWrap;

static inline PhysicsVertexDataWrap *VALUE2PhysicsVertexDataWrap(VALUE vert_data)
{
    PhysicsVertexDataWrap *wrap;
    TypedData_Get_Struct(vert_data,
                         PhysicsVertexDataWrap,
                         &erl_PhysicsVertexData_type,
                         wrap);
    return wrap;
}

static inline PhysicsVertexData *VALUE2PhysicsVertexData(VALUE vert_data)
{
    PhysicsVertexDataWrap *wrap = VALUE2PhysicsVertexDataWrap(vert_data);
    return wrap->physics_vertex_data;
}

VALUE PhysicsVertexDataWrapVALUE(PhysicsVertexData *vert_data);

VALUE PhysicsVertexData2VALUE(PhysicsVertexData vert_data);

void Init_easy_raylib_physac_struct_physics_vertex_data(void);

#endif /*EASY_RAYLIB_PHYSAC_STRUCT_PHYSICS_VERTEX_DATA_H*/
