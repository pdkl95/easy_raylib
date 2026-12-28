#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MODEL_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MODEL_H

extern VALUE mRaylib_cModel;
extern const rb_data_type_t erl_Model_type;

typedef struct ModelWrap {
    Model model;
    VALUE transform;
    VALUE meshes;
    VALUE materials;
    VALUE meshMaterial;
    VALUE skeleton;
    VALUE currentPose;
    VALUE boneMatrices;
} ModelWrap;

static inline ModelWrap *VALUE2ModelWrap(VALUE model)
{
    ModelWrap *wrap;
    TypedData_Get_Struct(model,
                         ModelWrap,
                         &erl_Model_type,
                         wrap);
    return wrap;
}

static inline Model *VALUE2Model(VALUE model)
{
    ModelWrap *wrap = VALUE2ModelWrap(model);
    return &wrap->model;
}

VALUE Model2VALUE(Model model);

void Init_easy_raylib_raylib_struct_model(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MODEL_H*/
