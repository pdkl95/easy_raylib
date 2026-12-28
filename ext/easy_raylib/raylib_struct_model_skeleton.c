#include "easy_raylib.h"

VALUE mRaylib_cModelSkeleton;

ID erl_ModelSkeleton_keyword_ids[3];

#if 0
static VALUE erl_ModelSkeleton_set_boneCount(VALUE self, VALUE newvalue);
static VALUE erl_ModelSkeleton_set_bones(VALUE self, VALUE newvalue);
static VALUE erl_ModelSkeleton_set_bindPose(VALUE self, VALUE newvalue);
#endif

class_writer_func erl_ModelSkeleton_writer_func[] = {
#if 0
    erl_ModelSkeleton_set_boneCount,
    erl_ModelSkeleton_set_bones,
    erl_ModelSkeleton_set_bindPose
#endif
};

RUBY_REFERENCES(ModelSkeletonWrap_refs) = {
    RUBY_REF_EDGE(ModelSkeletonWrap, bones),
    RUBY_REF_EDGE(ModelSkeletonWrap, bindPose),
    RUBY_REF_END
};

const rb_data_type_t erl_ModelSkeleton_type = {
    .wrap_struct_name = "ModelSkeleton",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ModelSkeletonWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_ModelSkeleton_wraponly_type = {
    .wrap_struct_name = "ModelSkeletonWrapOnly",
    .parent = &erl_ModelSkeleton_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ModelSkeletonWrap_refs),
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void ModelSkeleton_setup_internal_object_refs(ModelSkeletonWrap *wrap, VALUE self)
{
    ModelSkeleton *s = wrap->skel;
    RB_OBJ_WRITE(self, &wrap->bones,    CArray_BoneInfo_wrap_indirect_count_unsigned_indirect(&s->bones, &s->boneCount, self));
    RB_OBJ_WRITE(self, &wrap->bindPose, CArray_Transform_wrap_indirect_count_unsigned_indirect(&s->bindPose, &s->boneCount, self));
}

CLASS_TMPL_WRAP_PTR_CREATE_STRUCT(ModelSkeleton, skel);
CLASS_TMPL_WRAP_PTR_ctype2VALUE(ModelSkeleton, skel);
CLASS_TMPL_WRAP_PTR_ctypeWrapVALUE(ModelSkeleton, skel);
CLASS_TMPL_WRAP_PTR_BYTESIZE(ModelSkeleton, skel);
CLASS_TMPL_WRAP_PTR_GET_POINTER_INFO(ModelSkeleton, skel);

static VALUE erl_ModelSkeleton_get_boneCount(VALUE self)
{
    ModelSkeleton *s = VALUE2ModelSkeleton(self);
    return INT2NUM(s->boneCount);
}

static VALUE erl_ModelSkeleton_get_bones(VALUE self)
{
    ModelSkeletonWrap *wrap = VALUE2ModelSkeletonWrap(self);
    return wrap->bones;
}

static VALUE erl_ModelSkeleton_get_bindPose(VALUE self)
{
    ModelSkeletonWrap *wrap = VALUE2ModelSkeletonWrap(self);
    return wrap->bindPose;
}

#if 0
static VALUE erl_ModelSkeleton_set_boneCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelSkeleton *s = VALUE2ModelSkeleton(self);
    s->boneCount = NUM2INT(newvalue);
    return INT2NUM(s->boneCount);
}

static VALUE erl_ModelSkeleton_set_bones(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelSkeletonWrap *wrap = VALUE2ModelSkeletonWrap(self);
    RB_OBJ_WRITE(self, &wrap->bones, CArray_BoneInfo_assign_pointer(newvalue, &wrap->skel->bones, 1, CARRAY_TYPE_UNSIGNED_CHAR, self));
    return wrap->bones;
}

static VALUE erl_ModelSkeleton_set_bindPose(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ModelSkeletonWrap *wrap = VALUE2ModelSkeletonWrap(self);
    rb_raise(rb_eNotImpError, "FIXME: implement this!");
    return wrap->bindPose;
}
#endif

void Init_easy_raylib_raylib_struct_model_skeleton(void)
{
    erl_ModelSkeleton_keyword_ids[0] = erl_boneCount_id;
    erl_ModelSkeleton_keyword_ids[1] = erl_bones_id;
    erl_ModelSkeleton_keyword_ids[2] = erl_bindPose_id;

    //CLASS_TMPL_BASIC_DEFS(ModelSkeleton);
    CLASS_TMPL_def_class(ModelSkeleton);
    CLASS_TMPL_def_bytesize(ModelSkeleton);

    rb_undef_alloc_func(mRaylib_cModelSkeleton);

    rb_define_method(mRaylib_cModelSkeleton, "boneCount",  erl_ModelSkeleton_get_boneCount, 0);
    rb_define_method(mRaylib_cModelSkeleton, "bones",  erl_ModelSkeleton_get_bones, 0);
    rb_define_method(mRaylib_cModelSkeleton, "bindPose",  erl_ModelSkeleton_get_bindPose, 0);

#if 0
    rb_define_method(mRaylib_cModelSkeleton, "boneCount=",  erl_ModelSkeleton_set_boneCount, 1);
    rb_define_method(mRaylib_cModelSkeleton, "bones=",  erl_ModelSkeleton_set_bones, 1);
    rb_define_method(mRaylib_cModelSkeleton, "bindPose=",  erl_ModelSkeleton_set_bindPose, 1);
#endif
}
