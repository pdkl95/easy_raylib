#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MODEL_ANIM_POSE_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MODEL_ANIM_POSE_H

extern VALUE mRaylib_cModelAnimPose;
extern VALUE mRaylib_cModelAnimPosePtr;
extern const rb_data_type_t erl_ModelAnimPose_type;
extern const rb_data_type_t erl_ModelAnimPosePtr_type;

typedef struct ModelAnimPoseWrap {
    ModelAnimPose pose;
    unsigned int *count;
    VALUE transforms;
} ModelAnimPoseWrap;

typedef struct ModelAnimPosePtrWrap {
    ModelAnimPose **pose;
    ModelAnimation *animation;
} ModelAnimPosePtrWrap;

static inline ModelAnimPoseWrap *VALUE2ModelAnimPoseWrap(VALUE pose)
{
    ModelAnimPoseWrap *wrap;
    TypedData_Get_Struct(pose,
                         ModelAnimPoseWrap,
                         &erl_ModelAnimPose_type,
                         wrap);
    return wrap;
}

static inline ModelAnimPose VALUE2ModelAnimPose(VALUE pose)
{
    ModelAnimPoseWrap *wrap = VALUE2ModelAnimPoseWrap(pose);
    return wrap->pose;
}

VALUE ModelAnimPoseWrapVALUE(ModelAnimPose pose, unsigned int *count);

static inline ModelAnimPosePtrWrap *VALUE2ModelAnimPosePtrWrap(VALUE pose_ptr)
{
    ModelAnimPosePtrWrap *wrap;
    TypedData_Get_Struct(pose_ptr,
                         ModelAnimPosePtrWrap,
                         &erl_ModelAnimPosePtr_type,
                         wrap);
    assert_not_null(wrap);
    return wrap;
}

static inline ModelAnimPose **VALUE2ModelAnimPosePtr(VALUE pose_ptr)
{
    ModelAnimPosePtrWrap *wrap = VALUE2ModelAnimPosePtrWrap(pose_ptr);
    return wrap->pose;
}

VALUE ModelAnimPosePtrWrapVALUE(ModelAnimPose **pose, ModelAnimation *anim);

void Init_easy_raylib_raylib_struct_model_anim_pose(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MODEL_ANIM_POSE_H*/
