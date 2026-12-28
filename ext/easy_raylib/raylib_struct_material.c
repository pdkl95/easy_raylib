#include "easy_raylib.h"

#ifndef MAX_MATERIAL_MAPS
#define MAX_MATERIAL_MAPS       12
#endif

VALUE mRaylib_cMaterial;

ID erl_Material_keyword_ids[3];

static VALUE erl_Material_set_shader(VALUE self, VALUE newvalue);
static VALUE erl_Material_set_maps(VALUE self, VALUE newvalue);
static VALUE erl_Material_set_params(VALUE self, VALUE newvalue);

class_writer_func erl_Material_writer_func[] = {
    erl_Material_set_shader,
    erl_Material_set_maps,
    erl_Material_set_params
};


RUBY_REFERENCES(MaterialWrap_refs) = {
    RUBY_REF_EDGE(MaterialWrap, shader),
    RUBY_REF_EDGE(MaterialWrap, maps),
    RUBY_REF_EDGE(MaterialWrap, params),
    RUBY_REF_END
};

static void erl_Material_free(void *ptr)
{
    MaterialWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->material);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_Material_type = {
    .wrap_struct_name = "Material",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MaterialWrap_refs),
        .dfree = erl_Material_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_Material_wraponly_type = {
    .wrap_struct_name = "MaterialWrapOnly",
    .parent = &erl_Material_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MaterialWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Material_setup_internal_object_refs(MaterialWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->shader, ShaderWrapVALUE(&wrap->material->shader));
    RB_OBJ_WRITE(self, &wrap->maps, CArray_MaterialMap_wrap_indirect(&wrap->material->maps, MAX_MATERIAL_MAPS, self));
    RB_OBJ_WRITE(self, &wrap->params, CArray_Float_wrap(&(wrap->material->params[0]), 4, self));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(Material, material);

bool has_Material_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_shader_id)
        && rb_respond_to(obj, erl_maps_id)
        && rb_respond_to(obj, erl_params_id);
}

static VALUE erl_Material_initialize(int argc, VALUE *argv, VALUE self)
{
    VALUE kwargs[3];
    VALUE shader = Qnil;
    VALUE maps = Qnil;
    VALUE params = Qundef;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &shader, &maps, &params, &opt);

    if ((maps == Qnil) && (params == Qnil)) {
        if (!NIL_P(shader)) {
            VALUE in = shader;
            if (has_Material_getters(in)) {
                shader = rb_funcall(in, erl_shader_id, 0);
                maps   = rb_funcall(in, erl_maps_id, 0);
                params = rb_funcall(in, erl_params_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (shader, maps, params)");
                }

                shader = rb_ary_entry(in, 0);
                maps   = rb_ary_entry(in, 1);
                params = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with Material getters (shader, maps, params) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Material_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { shader = kwargs[0]; }
        if (kwargs[1] != Qundef) { maps   = kwargs[1]; }
        if (kwargs[2] != Qundef) { params = kwargs[2]; }
    }

    if (shader != Qnil) {
        erl_Material_set_shader(self, shader);
    }

    if (maps != Qnil) {
        erl_Material_set_maps(self, maps);
    }

    if (params != Qundef) {
        erl_Material_set_params(self, params);
    }

    return self;
}

static VALUE erl_Material_get_maps(VALUE self)
{
    MaterialWrap *wrap = VALUE2MaterialWrap(self);
    return wrap->maps;
}

static VALUE erl_Material_get_shader(VALUE self)
{
    MaterialWrap *wrap = VALUE2MaterialWrap(self);
    return wrap->shader;
}

static VALUE erl_Material_get_params(VALUE self)
{
    MaterialWrap *wrap = VALUE2MaterialWrap(self);
    return wrap->params;
}

static VALUE erl_Material_set_maps(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MaterialWrap *wrap = VALUE2MaterialWrap(self);
    if (NIL_P(newvalue)) {
        wrap->material->maps = NULL;
        RB_OBJ_WRITE(self, &wrap->maps, Qnil);
    } else {
        VALUE maps = CArray_MaterialMap_create(newvalue);
        carray *map_arr = VALUE2MaterialMap_carray(maps);
        wrap->material->maps = MaterialMap_carray_get_pointer(map_arr);
        RB_OBJ_WRITE(self, &wrap->maps, maps);
    }
    return wrap->maps;
}

static VALUE erl_Material_set_shader(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MaterialWrap *wrap = VALUE2MaterialWrap(self);
    if (NIL_P(newvalue)) {
        memset(&wrap->material->shader, 0, sizeof(Shader));
        RB_OBJ_WRITE(self, &wrap->shader, Qnil);
    } else {
        Shader *shader = VALUE2Shader(newvalue);
        wrap->material->shader = *shader;
        RB_OBJ_WRITE(self, &wrap->shader, ShaderWrapVALUE(&wrap->material->shader));
    }
    return wrap->shader;
}

static VALUE erl_Material_set_params(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MaterialWrap *wrap = VALUE2MaterialWrap(self);

    int num_params = NUM_ELEMENTS(wrap->material->params);
    int pcount = 0;
    float *p = erl_gather_float_array(newvalue, &pcount);
    pcount = clamp_int(pcount, 0, num_params);

    for (int i=0; i<pcount; i++) {
        wrap->material->params[i] = p[i];
    }

    return wrap->params;
}

static VALUE erl_Material_valid_qmark(VALUE self)
{
    Material *m = VALUE2Material(self);
    if (IsMaterialValid(*m)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Material_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Material *m = VALUE2Material(self);
    UnloadMaterial(*m);
    return self;
}

static VALUE erl_Material_set_texture(VALUE self, VALUE mapType, VALUE texture)
{
    erl_check_frozen(self);
    Material *m = VALUE2Material(self);
    Texture *tex = VALUE2Texture2D(texture);
    SetMaterialTexture(m, NUM2INT(mapType), *tex);
    return self;
}

static VALUE erl_Material_class_load(VALUE klass, VALUE filename, VALUE materialCount)
{
    int mcount = GET_MutableInteger(materialCount);
    Material *ret = LoadMaterials(StringValueCStr(filename), &mcount);
    SET_MutableInteger(materialCount, mcount);
    return Material2VALUE(*ret);
}

static VALUE erl_Material_class_load_default(VALUE klass)
{
    return Material2VALUE(LoadMaterialDefault());
}

void Init_easy_raylib_raylib_struct_material(void)
{
    erl_Material_keyword_ids[0] = erl_shader_id;
    erl_Material_keyword_ids[1] = erl_maps_id;
    erl_Material_keyword_ids[2] = erl_params_id;

    CLASS_TMPL_BASIC_DEFS(Material);

    rb_define_singleton_method(mRaylib_cMaterial, "load", erl_Material_class_load, 2);
    rb_define_singleton_method(mRaylib_cMaterial, "load_default", erl_Material_class_load_default, 0);

    rb_define_method(mRaylib_cMaterial, "initialize",  erl_Material_initialize, -1);

    rb_define_method(mRaylib_cMaterial, "maps",  erl_Material_get_maps, 0);
    rb_define_method(mRaylib_cMaterial, "shader",  erl_Material_get_shader, 0);
    rb_define_method(mRaylib_cMaterial, "params",  erl_Material_get_params, 0);

    rb_define_method(mRaylib_cMaterial, "maps=", erl_Material_set_maps, 1);
    rb_define_method(mRaylib_cMaterial, "shader=", erl_Material_set_shader, 1);
    rb_define_method(mRaylib_cMaterial, "params=",  erl_Material_set_params, 1);

    rb_define_method(mRaylib_cMaterial, "valid",  erl_Material_valid_qmark, 0);
    rb_define_method(mRaylib_cMaterial, "unload!",  erl_Material_unload_bang, 0);

    rb_define_method(mRaylib_cMaterial, "set_texture",  erl_Material_set_texture, 2);
}
