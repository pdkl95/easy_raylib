#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MESH_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MESH_H

extern VALUE mRaylib_cMesh;
extern const rb_data_type_t erl_Mesh_type;

typedef struct MeshWrap {
    Mesh *mesh;
    VALUE vertices;
    VALUE texcoords;
    VALUE texcoords2;
    VALUE normals;
    VALUE tangents;
    VALUE colors;
    VALUE indices;
    VALUE boneIndices;
    VALUE boneWeights;
    VALUE animVertices;
    VALUE animNormals;
    VALUE vboId;
} MeshWrap;

static inline MeshWrap *VALUE2MeshWrap(VALUE mesh)
{
    MeshWrap *wrap;
    TypedData_Get_Struct(mesh,
                         MeshWrap,
                         &erl_Mesh_type,
                         wrap);
    return wrap;
}

static inline Mesh *VALUE2Mesh(VALUE mesh)
{
    MeshWrap *wrap = VALUE2MeshWrap(mesh);
    return wrap->mesh;
}

VALUE MeshWrapVALUE(Mesh *mesh);

VALUE Mesh2VALUE(Mesh mesh);

void Init_easy_raylib_raylib_struct_mesh(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MESH_H*/
