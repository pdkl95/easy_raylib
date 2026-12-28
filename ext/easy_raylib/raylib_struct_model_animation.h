#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MODEL_ANIMATION_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MODEL_ANIMATION_H

extern VALUE mRaylib_cModelAnimation;
extern const rb_data_type_t erl_ModelAnimation_type;

typedef struct ModelAnimationWrap {
    ModelAnimation *anim;
    VALUE keyframePoses;
} ModelAnimationWrap;

static inline ModelAnimationWrap *VALUE2ModelAnimationWrap(VALUE animation)
{
    ModelAnimationWrap *wrap;
    TypedData_Get_Struct(animation,
                         ModelAnimationWrap,
                         &erl_ModelAnimation_type,
                         wrap);
    return wrap;
}

static inline ModelAnimation *VALUE2ModelAnimation(VALUE animation)
{
    ModelAnimationWrap *wrap = VALUE2ModelAnimationWrap(animation);
    return wrap->anim;
}

VALUE ModelAnimationWrapVALUE(ModelAnimation *animation);

VALUE ModelAnimation2VALUE(ModelAnimation animation);

void Init_easy_raylib_raylib_struct_model_animation(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MODEL_ANIMATION_H*/
