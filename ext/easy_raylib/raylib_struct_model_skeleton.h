#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MODEL_SKELETON_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MODEL_SKELETON_H

extern VALUE mRaylib_cModelSkeleton;
extern const rb_data_type_t erl_ModelSkeleton_type;

typedef struct NodelSkeletonWrap {
    ModelSkeleton *skel;
    VALUE bones;
    VALUE bindPose;
} ModelSkeletonWrap;

static inline ModelSkeletonWrap *VALUE2ModelSkeletonWrap(VALUE skeleton)
{
    ModelSkeletonWrap *wrap;
    TypedData_Get_Struct(skeleton,
                         ModelSkeletonWrap,
                         &erl_ModelSkeleton_type,
                         wrap);
    return wrap;
}

static inline ModelSkeleton *VALUE2ModelSkeleton(VALUE skeleton)
{
    ModelSkeletonWrap *wrap = VALUE2ModelSkeletonWrap(skeleton);
    return wrap->skel;
}

VALUE ModelSkeletonWrapVALUE(ModelSkeleton *skeleton);

VALUE ModelSkeleton2VALUE(ModelSkeleton skeleton);

void Init_easy_raylib_raylib_struct_model_skeleton(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MODEL_SKELETON_H*/
