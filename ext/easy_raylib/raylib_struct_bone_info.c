#include "easy_raylib.h"

VALUE mRaylib_cBoneInfo;

ID erl_BoneInfo_keyword_ids[2];

static VALUE erl_BoneInfo_set_name(VALUE self, VALUE newvalue);
static VALUE erl_BoneInfo_set_parent(VALUE self, VALUE newvalue);

class_writer_func erl_BoneInfo_writer_func[] = {
    erl_BoneInfo_set_name,
    erl_BoneInfo_set_parent
};

const rb_data_type_t erl_BoneInfo_type = {
    .wrap_struct_name = "BoneInfo",
    .function = {
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_BONE_INFO
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_BoneInfo_wraponly_type = {
    .wrap_struct_name = "BoneInfoWrapOnly",
    .parent = &erl_BoneInfo_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(BoneInfo);

bool has_BoneInfo_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_name_id)
        && rb_respond_to(obj, erl_parent_id);
}

static VALUE erl_BoneInfo_initialize(int argc, VALUE *argv, VALUE self)
{
    BoneInfo *pself = VALUE2BoneInfo(self);

    VALUE kwargs[2];
    VALUE name = Qnil;
    VALUE parent = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "02:", &name, &parent, &opt);

    if ((parent == Qnil)) {
        if (!NIL_P(name)) {
            VALUE in = name;
            if (has_BoneInfo_getters(in)) {
                name   = rb_funcall(in, erl_name_id, 0);
                parent = rb_funcall(in, erl_parent_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError, "array is too short - expected 2 entries (name, parent)");
                }

                name   = rb_ary_entry(in, 0);
                parent = rb_ary_entry(in, 1);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with BoneInfo getters (name, parent) or 2 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_BoneInfo_keyword_ids, 0, 2, kwargs);
        if (kwargs[0] != Qundef) { name   = kwargs[0]; }
        if (kwargs[1] != Qundef) { parent = kwargs[1]; }
    }

    if (name != Qnil) {
        erl_BoneInfo_set_name(self, name);
    }

    if (parent == Qnil) {
        pself->parent = 0;
    } else {
        pself->parent = NUM2INT(parent);
    }

    return self;
}

static VALUE erl_BoneInfo_get_name(VALUE self)
{
    BoneInfo *b = VALUE2BoneInfo(self);

    char buf[33];
    memcpy(buf, b->name, 32);
    buf[32] = '\0';
    return rb_str_new_cstr(buf);
}

static VALUE erl_BoneInfo_get_parent(VALUE self)
{
    BoneInfo *b = VALUE2BoneInfo(self);
    return INT2NUM(b->parent);
}

static VALUE erl_BoneInfo_set_name(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    BoneInfo *b = VALUE2BoneInfo(self);
    char *str = StringValueCStr(newvalue);
    snprintf(b->name, sizeof(b->name)/sizeof(b->name[0]), "%s", str);
    return rb_str_new_cstr(b->name);;
}

static VALUE erl_BoneInfo_set_parent(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    BoneInfo *b = VALUE2BoneInfo(self);
    b->parent = NUM2INT(newvalue);
    return INT2NUM(b->parent);
}

void Init_easy_raylib_raylib_struct_bone_info(void)
{
    erl_BoneInfo_keyword_ids[0] = erl_name_id;
    erl_BoneInfo_keyword_ids[1] = erl_parent_id;

    CLASS_TMPL_BASIC_DEFS(BoneInfo);

    rb_define_method(mRaylib_cBoneInfo, "initialize",  erl_BoneInfo_initialize, -1);

    rb_define_method(mRaylib_cBoneInfo, "name",  erl_BoneInfo_get_name, 0);
    rb_define_method(mRaylib_cBoneInfo, "parent",  erl_BoneInfo_get_parent, 0);

    rb_define_method(mRaylib_cBoneInfo, "name=", erl_BoneInfo_set_name, 1);
    rb_define_method(mRaylib_cBoneInfo, "parent=", erl_BoneInfo_set_parent, 1);
}
