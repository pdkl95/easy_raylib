#include "easy_raylib.h"

VALUE mRaylib_cTransform;

ID erl_Transform_keyword_ids[3];

static VALUE erl_Transform_set_translation(VALUE self, VALUE newvalue);
static VALUE erl_Transform_set_rotation(VALUE self, VALUE newvalue);
static VALUE erl_Transform_set_scale(VALUE self, VALUE newvalue);

class_writer_func erl_Transform_writer_func[] = {
    erl_Transform_set_translation,
    erl_Transform_set_rotation,
    erl_Transform_set_scale
};

RUBY_REFERENCES(TransformWrap_refs) = {
    RUBY_REF_EDGE(TransformWrap, translation),
    RUBY_REF_EDGE(TransformWrap, rotation),
    RUBY_REF_EDGE(TransformWrap, scale),
    RUBY_REF_END
};

static void erl_Transform_free(void *ptr)
{
    TransformWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->transform);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_Transform_type = {
    .wrap_struct_name = "Transform",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(TransformWrap_refs),
        .dfree = erl_Transform_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_Transform_wraponly_type = {
    .wrap_struct_name = "TransformWrapOnly",
    .parent = &erl_Transform_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(TransformWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Transform_setup_internal_object_refs(TransformWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->translation, Vector3WrapVALUE(&wrap->transform->translation));
    RB_OBJ_WRITE(self, &wrap->rotation,    QuaternionWrapVALUE(&wrap->transform->rotation));
    RB_OBJ_WRITE(self, &wrap->scale,       Vector3WrapVALUE(&wrap->transform->scale));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(Transform, transform);

bool has_Transform_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_Transform_keyword_ids[0])
        && rb_respond_to(obj, erl_Transform_keyword_ids[1])
        && rb_respond_to(obj, erl_Transform_keyword_ids[2]);
}


static VALUE erl_Transform_initialize(int argc, VALUE *argv, VALUE self)
{
    TransformWrap *wrap = VALUE2TransformWrap(self);
    Transform *pself = wrap->transform;

    VALUE kwargs[3];
    VALUE translation = Qnil;
    VALUE rotation = Qnil;
    VALUE scale = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &translation, &rotation, &scale, &opt);

    if ((rotation == Qnil) && (scale == Qnil)) {
        if (!NIL_P(translation)) {
            VALUE in = translation;
            if (has_Transform_getters(in)) {
                translation = rb_funcall(in, erl_Transform_keyword_ids[0], 0);
                rotation    = rb_funcall(in, erl_Transform_keyword_ids[1], 0);
                scale       = rb_funcall(in, erl_Transform_keyword_ids[2], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (for translation/Vector3, rotation/Quaternion, scale/Vector3)");
                }

                translation = rb_ary_entry(in, 0);
                rotation    = rb_ary_entry(in, 1);
                scale       = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with Camera2D getters (translation, rotation, scale) or 3 (optionally keyword) args (translation/Vector3, rotation/Quaternion, scale/Vector3)");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Transform_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { translation = kwargs[0]; }
        if (kwargs[1] != Qundef) { rotation    = kwargs[1]; }
        if (kwargs[2] != Qundef) { scale       = kwargs[2]; }
    }

    if (translation == Qnil) {
        pself->translation.x = 0.0f;
        pself->translation.y = 0.0f;
        pself->translation.z = 0.0f;
    } else {
        Vector3 *ptranslation = VALUE2Vector3(translation);
        pself->translation = *ptranslation;
    }

    if (rotation == Qnil) {
        pself->rotation.x = 0.0f;
        pself->rotation.y = 0.0f;
        pself->rotation.z = 0.0f;
        pself->rotation.w = 0.0f;
    } else {
        Quaternion *protation = VALUE2Quaternion(rotation);
        pself->rotation = *protation;
    }

    if (scale == Qnil) {
        pself->scale.x = 0.0f;
        pself->scale.y = 0.0f;
        pself->scale.z = 0.0f;
    } else {
        Vector3 *pscale = VALUE2Vector3(scale);
        pself->scale = *pscale;
    }

    return self;
}

static VALUE erl_Transform_get_translation(VALUE self)
{
    TransformWrap *wrap = VALUE2TransformWrap(self);
    return wrap->translation;
}

static VALUE erl_Transform_get_rotation(VALUE self)
{
    TransformWrap *wrap = VALUE2TransformWrap(self);
    return wrap->rotation;
}

static VALUE erl_Transform_get_scale(VALUE self)
{
    TransformWrap *wrap = VALUE2TransformWrap(self);
    return wrap->scale;
}

static VALUE erl_Transform_set_translation(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    TransformWrap *wrap = VALUE2TransformWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->transform->translation = *v;
    return wrap->translation;
}

static VALUE erl_Transform_set_rotation(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    TransformWrap *wrap = VALUE2TransformWrap(self);
    Quaternion *v = VALUE2Quaternion(newvalue);
    wrap->transform->rotation = *v;
    return wrap->rotation;
}

static VALUE erl_Transform_set_scale(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    TransformWrap *wrap = VALUE2TransformWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->transform->scale = *v;
    return wrap->scale;
}

void Init_easy_raylib_raylib_struct_transform(void)
{
    CONST_ID(erl_Transform_keyword_ids[0], "translation");
    CONST_ID(erl_Transform_keyword_ids[1], "rotation");
    CONST_ID(erl_Transform_keyword_ids[2], "scale");

    CLASS_TMPL_BASIC_DEFS(Transform);

    rb_define_method(mRaylib_cTransform, "initialize", erl_Transform_initialize, -1);

    rb_define_method(mRaylib_cTransform, "translation",  erl_Transform_get_translation, 0);
    rb_define_method(mRaylib_cTransform, "rotation",  erl_Transform_get_rotation, 0);
    rb_define_method(mRaylib_cTransform, "scale",  erl_Transform_get_scale, 0);

    rb_define_method(mRaylib_cTransform, "translation=", erl_Transform_set_translation, 1);
    rb_define_method(mRaylib_cTransform, "rotation=", erl_Transform_set_rotation, 1);
    rb_define_method(mRaylib_cTransform, "scale=", erl_Transform_set_scale, 1);
}
