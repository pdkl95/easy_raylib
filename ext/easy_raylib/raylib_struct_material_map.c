#include "easy_raylib.h"

VALUE mRaylib_cMaterialMap;

ID erl_MaterialMap_keyword_ids[3];

static VALUE erl_MaterialMap_set_texture(VALUE self, VALUE newvalue);
static VALUE erl_MaterialMap_set_color(VALUE self, VALUE newvalue);
static VALUE erl_MaterialMap_set_value(VALUE self, VALUE newvalue);

class_writer_func erl_MaterialMap_writer_func[] = {
    erl_MaterialMap_set_texture,
    erl_MaterialMap_set_color,
    erl_MaterialMap_set_value,
};

RUBY_REFERENCES(MaterialMapWrap_refs) = {
    RUBY_REF_EDGE(MaterialMapWrap, texture),
    RUBY_REF_EDGE(MaterialMapWrap, color),
    RUBY_REF_END
};

void erl_MaterialMap_free(void *ptr)
{
    MaterialMapWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->map);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_MaterialMap_type = {
    .wrap_struct_name = "MaterialMap",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MaterialMapWrap_refs),
        .dfree = erl_MaterialMap_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_MaterialMap_wraponly_type = {
    .wrap_struct_name = "MaterialMapWrapOnly",
    .parent = &erl_MaterialMap_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MaterialMapWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void MaterialMap_setup_internal_object_refs(MaterialMapWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->texture, Texture2DWrapVALUE(&wrap->map->texture));
    RB_OBJ_WRITE(self, &wrap->color,   ColorWrapVALUE(&wrap->map->color));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(MaterialMap, map);

bool has_MaterialMap_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_texture_id)
        && rb_respond_to(obj, erl_color_id)
        && rb_respond_to(obj, erl_value_id);
}

static VALUE erl_MaterialMap_set_texture(VALUE self, VALUE newvalue);
static VALUE erl_MaterialMap_set_color(VALUE self, VALUE newvalue);

static VALUE erl_MaterialMap_initialize(int argc, VALUE *argv, VALUE self)
{
    MaterialMap *pself = VALUE2MaterialMap(self);

    VALUE kwargs[3];
    VALUE texture = Qnil;
    VALUE color = Qnil;
    VALUE value = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &texture, &color, &value, &opt);

    if ((color == Qnil) && (value == Qnil)) {
        if (!NIL_P(texture)) {
            VALUE in = texture;
            if (has_MaterialMap_getters(in)) {
                texture = rb_funcall(in, erl_texture_id, 0);
                color   = rb_funcall(in, erl_color_id, 0);
                value   = rb_funcall(in, erl_value_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (texture, color, value)");
                }

                texture = rb_ary_entry(in, 0);
                color   = rb_ary_entry(in, 1);
                value   = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with MaterialMap getters (texture, color, value) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_MaterialMap_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { texture = kwargs[0]; }
        if (kwargs[1] != Qundef) { color   = kwargs[1]; }
        if (kwargs[2] != Qundef) { value   = kwargs[2]; }
    }

    if (texture != Qnil) {
        erl_MaterialMap_set_texture(self, texture);
    }

    if (color != Qnil) {
        erl_MaterialMap_set_color(self, color);
    }

    if (value == Qnil) {
        pself->value = 0;
    } else {
        pself->value = (float)NUM2DBL(value);
    }

    return self;
}

static VALUE erl_MaterialMap_get_texture(VALUE self)
{
    MaterialMapWrap *wrap = VALUE2MaterialMapWrap(self);
    return wrap->texture;
}

static VALUE erl_MaterialMap_get_color(VALUE self)
{
    MaterialMapWrap *wrap = VALUE2MaterialMapWrap(self);
    return wrap->color;
}

static VALUE erl_MaterialMap_get_value(VALUE self)
{
    MaterialMap *m = VALUE2MaterialMap(self);
    return DBL2NUM((double)m->value);
}

static VALUE erl_MaterialMap_set_texture(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MaterialMapWrap *wrap = VALUE2MaterialMapWrap(self);
    Texture2D *tex = VALUE2Texture2D(newvalue);
    wrap->map->texture = *tex;
    return wrap->texture;
}

static VALUE erl_MaterialMap_set_color(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MaterialMapWrap *wrap = VALUE2MaterialMapWrap(self);
    Color *c = VALUE2Color(newvalue);
    wrap->map->color = *c;
    return wrap->color;
}

static VALUE erl_MaterialMap_set_value(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MaterialMap *m = VALUE2MaterialMap(self);
    m->value = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)m->value);
}

void Init_easy_raylib_raylib_struct_material_map(void)
{
    erl_MaterialMap_keyword_ids[0] = erl_texture_id;
    erl_MaterialMap_keyword_ids[1] = erl_color_id;
    erl_MaterialMap_keyword_ids[2] = erl_value_id;

    CLASS_TMPL_BASIC_DEFS(MaterialMap);

    rb_define_method(mRaylib_cMaterialMap, "texture",  erl_MaterialMap_get_texture, 0);
    rb_define_method(mRaylib_cMaterialMap, "color",  erl_MaterialMap_get_color, 0);
    rb_define_method(mRaylib_cMaterialMap, "value",  erl_MaterialMap_get_value, 0);

    rb_define_method(mRaylib_cMaterialMap, "texture=", erl_MaterialMap_set_texture, 1);
    rb_define_method(mRaylib_cMaterialMap, "color=", erl_MaterialMap_set_color, 1);
    rb_define_method(mRaylib_cMaterialMap, "value=", erl_MaterialMap_set_value, 1);
}
