#include "easy_raylib.h"

VALUE mRaylib_cModelAnimPose;

VALUE id_bracket;

void erl_ModelAnimPose_free(void *ptr)
{
    ModelAnimPoseWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->pose);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_ModelAnimPose_type = {
    .wrap_struct_name = "ModelAnimPose",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY
};

VALUE ModelAnimPoseWrapVALUE(ModelAnimPose pose, unsigned int *count)
{
    ModelAnimPoseWrap *wrap;
    VALUE obj = TypedData_Make_Struct(mRaylib_cModelAnimPose,
                                      ModelAnimPoseWrap,
                                      &erl_ModelAnimPose_type,
                                      wrap);
    wrap->pose = pose;
    wrap->count = count;
    return obj;
}

static VALUE erl_ModelAnimPose_bracket_get(VALUE self, VALUE index)
{
    ModelAnimPoseWrap *wrap = VALUE2ModelAnimPoseWrap(self);
    int i = NUM2INT(index);
    if (i < 0) {
        rb_raise(rb_eArgError, "index %d out of range (cannot be negative)", i);
    }
    if (i >= *wrap->count) {
        rb_raise(rb_eArgError, "index %d out of range (cannot be >= %d)", i, *wrap->count);
    }
    return TransformWrapVALUE(&wrap->pose[i]);
}

static VALUE erl_ModelAnimPose_get_transforms(VALUE self, VALUE index)
{
    ModelAnimPoseWrap *wrap = VALUE2ModelAnimPoseWrap(self);
    return wrap->transforms;
}

static VALUE erl_ModelAnimPose_get_count(VALUE self)
{
    ModelAnimPoseWrap *wrap = VALUE2ModelAnimPoseWrap(self);
    return INT2NUM(*wrap->count);
}

/**************************************************************************/

VALUE mRaylib_cModelAnimPosePtr;

const rb_data_type_t erl_ModelAnimPosePtr_type = {
    .wrap_struct_name = "ModelAnimPosePtr",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY
};

VALUE ModelAnimPosePtrWrapVALUE(ModelAnimPose **pose, ModelAnimation *anim)
{
    ModelAnimPosePtrWrap *wrap;
    VALUE obj = TypedData_Make_Struct(mRaylib_cModelAnimPosePtr,
                                      ModelAnimPosePtrWrap,
                                      &erl_ModelAnimPosePtr_type,
                                      wrap);
    wrap->pose = pose;
    wrap->animation = anim;
    return obj;
}

static VALUE erl_ModelAnimPosePtr_bracket_get(VALUE self, VALUE index)
{
    ModelAnimPosePtrWrap *wrap = VALUE2ModelAnimPosePtrWrap(self);
    int count = wrap->animation->keyframeCount;
    ModelAnimPose *poses = *wrap->pose;
    int i = NUM2INT(index);
    if (i < 0) {
        rb_raise(rb_eArgError, "index %d out of range (cannot be negative)", i);
    }
    if (i >= count) {
        rb_raise(rb_eArgError, "index %d out of range (cannot be >= %d)", i, count);
    }
    ModelAnimPose pose = poses[i];
    return ModelAnimPoseWrapVALUE(pose, &wrap->animation->boneCount);
}

static VALUE erl_ModelAnimPosePtr_get_animation(VALUE self)
{
    ModelAnimPosePtrWrap *wrap = VALUE2ModelAnimPosePtrWrap(self);
    if (wrap->animation) {
        return ModelAnimation2VALUE(*wrap->animation);
    } else {
        return Qnil;
    }
}

/**************************************************************************/

void Init_easy_raylib_raylib_struct_model_anim_pose(void)
{
    id_bracket = rb_intern("[]");

    mRaylib_cModelAnimPose = rb_define_class_under(mRaylib, "ModelAnimPose", rb_cObject);

    rb_undef_alloc_func(mRaylib_cModelAnimPose);

    rb_define_method(mRaylib_cModelAnimPose, "[]", erl_ModelAnimPose_bracket_get, 1);
    rb_define_method(mRaylib_cModelAnimPose, "count", erl_ModelAnimPose_get_count, 0);

    /**********************************************************************/

    mRaylib_cModelAnimPosePtr = rb_define_class_under(mRaylib, "ModelAnimPosePtr", rb_cObject);

    rb_undef_alloc_func(mRaylib_cModelAnimPosePtr);

    rb_define_method(mRaylib_cModelAnimPosePtr, "[]", erl_ModelAnimPosePtr_bracket_get, 1);
    rb_define_method(mRaylib_cModelAnimPosePtr, "animation", erl_ModelAnimPosePtr_get_animation, 0);
}
