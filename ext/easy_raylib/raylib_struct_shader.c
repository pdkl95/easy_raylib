#include "easy_raylib.h"

VALUE mRaylib_cShader;

ID erl_Shader_keyword_ids[2];

static VALUE erl_Shader_set_id(VALUE self, VALUE newvalue);
static VALUE erl_Shader_set_locs(VALUE self, VALUE newvalue);

class_writer_func erl_Shader_writer_func[] = {
    erl_Shader_set_id,
    erl_Shader_set_locs
};

RUBY_REFERENCES(ShaderWrap_refs) = {
    RUBY_REF_EDGE(ShaderWrap, locs),
    RUBY_REF_END
};

static void erl_Shader_free(void *ptr)
{
    ShaderWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->shader);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_Shader_type = {
    .wrap_struct_name = "Shader",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ShaderWrap_refs),
        .dfree = erl_Shader_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_Shader_wraponly_type = {
    .wrap_struct_name = "ShaderWrapOnly",
    .parent = &erl_Shader_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ShaderWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Shader_setup_internal_object_refs(ShaderWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->locs, CArray_Int_wrap_indirect(&wrap->shader->locs, RL_MAX_SHADER_LOCATIONS, self));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(Shader, shader);

bool has_Shader_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_id_id)
        && rb_respond_to(obj, erl_locs_id);
}

static VALUE erl_Shader_initialize(int argc, VALUE *argv, VALUE self)
{
    ShaderWrap *wrap = VALUE2ShaderWrap(self);
    Shader *pself = wrap->shader;

    VALUE kwargs[2];
    VALUE id = Qnil;
    VALUE locs = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "02:", &id, &locs, &opt);

    if ((locs == Qnil)) {
        if (!NIL_P(id)) {
            VALUE in = id;
            if (has_Shader_getters(in)) {
                id   = rb_funcall(in, erl_id_id, 0);
                locs = rb_funcall(in, erl_locs_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError, "array is too short - expected 2 entries (id, locs)");
                }

                id   = rb_ary_entry(in, 0);
                locs = rb_ary_entry(in, 1);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with Shader getters (id, locs) or 2 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Shader_keyword_ids, 0, 2, kwargs);
        if (kwargs[0] != Qundef) { id   = kwargs[0]; }
        if (kwargs[1] != Qundef) { locs = kwargs[1]; }
    }

    if (id == Qnil) {
        pself->id = 0;
    } else {
        pself->id = NUM2UINT(id);
    }

    if (locs != Qnil) {
        erl_Shader_set_locs(self, locs);
    }

    return self;
}

static VALUE erl_Shader_get_locs(VALUE self)
{
    ShaderWrap *wrap = VALUE2ShaderWrap(self);
    return wrap->locs;
}

static VALUE erl_Shader_get_id(VALUE self)
{
    Shader *s = VALUE2Shader(self);
    return UINT2NUM((unsigned int)s->id);
}

static VALUE erl_Shader_set_id(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Shader *s = VALUE2Shader(self);
    s->id = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)s->id);
}

static VALUE erl_Shader_set_locs(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    ShaderWrap *wrap = VALUE2ShaderWrap(self);
    RB_OBJ_WRITE(self, &wrap->locs, CArray_Int_assign_pointer(newvalue, &wrap->shader->locs, 1, CARRAY_TYPE_INT, self));
    return wrap->locs;
}

static VALUE erl_Shader_valid_qmark(VALUE self)
{
    Shader *s = VALUE2Shader(self);
    if (IsShaderValid(*s)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Shader_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Shader *s = VALUE2Shader(self);
    UnloadShader(*s);
    return self;
}

static VALUE erl_Shader_get_location(VALUE self, VALUE uniformName)
{
    Shader *s = VALUE2Shader(self);
    return INT2NUM(GetShaderLocation(*s, StringValueCStr(uniformName)));
}

static VALUE erl_Shader_get_location_attrib(VALUE self, VALUE attribName)
{
    Shader *s = VALUE2Shader(self);
    return INT2NUM(GetShaderLocationAttrib(*s, StringValueCStr(attribName)));
}

static VALUE erl_Shader_class_load(VALUE klass, VALUE vsFileName, VALUE fsFileName)
{
    return Shader2VALUE(LoadShader(StringValueCStrOrNULL(vsFileName),
                                   StringValueCStrOrNULL(fsFileName)));
}

static VALUE erl_Shader_class_load_from_memory(VALUE klass, VALUE vsCode, VALUE fsCode)
{
    return Shader2VALUE(LoadShaderFromMemory(StringValueCStrOrNULL(vsCode),
                                             StringValueCStrOrNULL(fsCode)));
}


static VALUE erl_Shader_set_uniform(VALUE self, VALUE locIndex, VALUE value, VALUE uniformType)
{
    Shader *pself = VALUE2Shader(self);
    int loc = FIX2INT(locIndex);
    int type = NUM2INT(uniformType);
    void *pvalue = get_uniform_pointer(value, uniformType);
    SetShaderValue(*pself, loc, pvalue, type);
    return self;
}

void Init_easy_raylib_raylib_struct_shader(void)
{
    erl_Shader_keyword_ids[0] = erl_id_id;
    erl_Shader_keyword_ids[1] = erl_locs_id;

    CLASS_TMPL_BASIC_DEFS(Shader);

    rb_define_method(mRaylib_cShader, "initialize",  erl_Shader_initialize, -1);

    rb_define_singleton_method(mRaylib_cShader, "load", erl_Shader_class_load, 2);
    rb_define_singleton_method(mRaylib_cShader, "load_from_memory", erl_Shader_class_load_from_memory, 2);

    rb_define_method(mRaylib_cShader, "id",  erl_Shader_get_id, 0);
    rb_define_method(mRaylib_cShader, "locs",  erl_Shader_get_locs, 0);

    rb_define_method(mRaylib_cShader, "id=", erl_Shader_set_id, 1);
    rb_define_method(mRaylib_cShader, "locs=", erl_Shader_set_locs, 1);

    rb_define_method(mRaylib_cShader, "valid?",  erl_Shader_valid_qmark, 0);
    rb_define_method(mRaylib_cShader, "unload!",  erl_Shader_unload_bang, 0);

    rb_define_method(mRaylib_cShader, "get_location",  erl_Shader_get_location, 1);
    rb_define_method(mRaylib_cShader, "get_location_attrib",  erl_Shader_get_location_attrib, 1);

    rb_define_method(mRaylib_cShader, "set_uniform",  erl_Shader_set_uniform, 3);
}
