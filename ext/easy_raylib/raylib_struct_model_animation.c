#include "easy_raylib.h"

VALUE mRaylib_cModelAnimation;

ID erl_ModelAnimation_keyword_ids[4];

static VALUE erl_ModelAnimation_set_name(VALUE self, VALUE newvalue);
#if 0
static VALUE erl_ModelAnimation_set_boneCount(VALUE self, VALUE newvalue);
static VALUE erl_ModelAnimation_set_keyframeCount(VALUE self, VALUE newvalue);
static VALUE erl_ModelAnimation_set_keyframePoses(VALUE self, VALUE newvalue);
#endif

class_writer_func erl_ModelAnimation_writer_func[] = {
    erl_ModelAnimation_set_name,
#if 0
    erl_ModelAnimation_set_boneCount,
    erl_ModelAnimation_set_keyframeCount,
    erl_ModelAnimation_set_keyframePoses
#endif
};

RUBY_REFERENCES(ModelAnimation_refs) = {
    RUBY_REF_EDGE(ModelAnimationWrap, keyframePoses),
    RUBY_REF_END
};

void erl_ModelAnimation_free(void *ptr)
{
    ModelAnimationWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->anim);
    ERL_SAFEFREE(wrap);
}

const rb_data_type_t erl_ModelAnimation_type = {
    .wrap_struct_name = "ModelAnimation",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ModelAnimation_refs),
        .dfree = &erl_ModelAnimation_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_ModelAnimation_wraponly_type = {
    .wrap_struct_name = "ModelAnimationWrapOnly",
    .parent = &erl_ModelAnimation_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ModelAnimation_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void ModelAnimation_setup_internal_object_refs(ModelAnimationWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->keyframePoses, ModelAnimPosePtrWrapVALUE(&wrap->anim->keyframePoses, wrap->anim));
}

CLASS_TMPL_WRAP_PTR_CREATE_STRUCT(ModelAnimation, anim);
CLASS_TMPL_WRAP_PTR_ctype2VALUE(ModelAnimation, anim);
CLASS_TMPL_WRAP_PTR_ctypeWrapVALUE(ModelAnimation, anim);
CLASS_TMPL_WRAP_PTR_BYTESIZE(ModelAnimation, anim);
CLASS_TMPL_WRAP_PTR_GET_POINTER_INFO(ModelAnimation, anim);

static VALUE erl_ModelAnimation_get_name(VALUE self)
{
    ModelAnimation *a = VALUE2ModelAnimation(self);
    return rb_str_new_cstr(a->name);
}

static VALUE erl_ModelAnimation_get_boneCount(VALUE self)
{
    ModelAnimation *a = VALUE2ModelAnimation(self);
    return INT2NUM(a->boneCount);
}

static VALUE erl_ModelAnimation_get_keyframeCount(VALUE self)
{
    ModelAnimation *a = VALUE2ModelAnimation(self);
    return INT2NUM(a->keyframeCount);
}

static VALUE erl_ModelAnimation_get_keyframePoses(VALUE self)
{
    ModelAnimationWrap *wrap = VALUE2ModelAnimationWrap(self);
    return wrap->keyframePoses;
}

static VALUE erl_ModelAnimation_set_name(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelAnimation *a = VALUE2ModelAnimation(self);
    char *str = StringValueCStr(newvalue);
    snprintf(a->name, sizeof(a->name)/sizeof(a->name[0]), "%s", str);
    return rb_str_new_cstr(a->name);
}

#if 0
static VALUE erl_ModelAnimation_set_boneCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelAnimation *a = VALUE2ModelAnimation(self);
    a->boneCount = NUM2INT(newvalue);
    return INT2NUM(a->boneCount);
}

static VALUE erl_ModelAnimation_set_keyframeCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelAnimation *a = VALUE2ModelAnimation(self);
    a->keyframeCount = NUM2INT(newvalue);
    return INT2NUM(a->keyframeCount);
}

static VALUE erl_ModelAnimation_set_keyframePoses(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelAnimationWrap *wrap = VALUE2ModelAnimationWrap(self);

    return Qnil;
}
#endif

static VALUE erl_ModelAnimation_valid_qmark(VALUE self, VALUE model)
{
    ModelAnimation *panim = VALUE2ModelAnimation(self);
    Model *pmodel = VALUE2Model(model);
    if (IsModelAnimationValid(*pmodel, *panim)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_ModelAnimation_unload_bang(int argc, VALUE *argv, VALUE klass)
{
    if ((argc < 1) || (argc > 2)) {
        rb_raise(rb_eArgError, "wrong number of args (expected 1 or 2)");        
    }

    VALUE animations = argv[0];

    erl_check_frozen(animations);

    if (TYPE(animations) == T_ARRAY) {
        int count = 0;
        ModelAnimation *panims = erl_gather_ModelAnimation_array(animations, &count);
        if (argc > 1) {
            int given_count = NUM2INT(argv[1]);
            if (count > given_count) {
                count = given_count;
            }
        }
        UnloadModelAnimations(panims, count);
    } else {
        ModelAnimation *panim = VALUE2ModelAnimation(animations);
        UnloadModelAnimations(panim, 1);
    }
    return Qnil;
}

void data_free_UnloadModelAnimations(struct carray *arr)
{
    UnloadModelAnimations(arr->data, ModelAnimation_carray_get_count(arr));
}

static VALUE erl_ModelAnimation_class_load(int argc, VALUE *argv, VALUE klass)
{
    int count = 0;
    ModelAnimation *anim = NULL;

    switch (argc) {
    case 1:
        anim = LoadModelAnimations(StringValueCStr(argv[0]), &count);
        break;

    case 2:
        count = GET_MutableInteger(argv[1]);
        anim = LoadModelAnimations(StringValueCStr(argv[0]), &count);
        SET_MutableInteger(argv[1], count);
        break;

    default:
        rb_raise(rb_eArgError, "wrong number of args (expected 1 or 2)");
    }

    if (anim) {
        return CArray_ModelAnimation_acquire_with_free_func(anim, count, data_free_UnloadModelAnimations);
    } else {
        return Qnil;
    }
}

void Init_easy_raylib_raylib_struct_model_animation(void)
{
    erl_ModelAnimation_keyword_ids[0] = erl_name_id;
    erl_ModelAnimation_keyword_ids[1] = erl_boneCount_id;
    erl_ModelAnimation_keyword_ids[2] = erl_keyframeCount_id;
    erl_ModelAnimation_keyword_ids[3] = erl_keyframePoses_id;

    CLASS_TMPL_def_class(ModelAnimation);
    CLASS_TMPL_def_bytesize(ModelAnimation);

    rb_undef_alloc_func(mRaylib_cModelAnimation);

    rb_define_singleton_method(mRaylib_cModelAnimation, "load", erl_ModelAnimation_class_load, -1);

    rb_define_method(mRaylib_cModelAnimation, "name",  erl_ModelAnimation_get_name, 0);
    rb_define_method(mRaylib_cModelAnimation, "boneCount",  erl_ModelAnimation_get_boneCount, 0);
    rb_define_method(mRaylib_cModelAnimation, "keyframeCount",  erl_ModelAnimation_get_keyframeCount, 0);
    rb_define_method(mRaylib_cModelAnimation, "keyframePoses",  erl_ModelAnimation_get_keyframePoses, 0);

    rb_define_method(mRaylib_cModelAnimation, "name=", erl_ModelAnimation_set_name, 1);
#if 0
    rb_define_method(mRaylib_cModelAnimation, "boneCount=",  erl_ModelAnimation_set_boneCount, 1);
    rb_define_method(mRaylib_cModelAnimation, "keyframeCount=",  erl_ModelAnimation_set_keyframeCount, 1);
    rb_define_method(mRaylib_cModelAnimation, "keyframePoses=",  erl_ModelAnimation_set_keyframePoses, 1);
#endif

    rb_define_method(mRaylib_cModelAnimation, "valid?", erl_ModelAnimation_valid_qmark, 1);
    rb_define_method(mRaylib_cModelAnimation, "unload!", erl_ModelAnimation_unload_bang, -1);
}
