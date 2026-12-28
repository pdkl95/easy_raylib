#include "easy_raylib.h"

VALUE mRaylib_cRenderTexture2D;

ID erl_RenderTexture2D_keyword_ids[3];

static VALUE erl_RenderTexture2D_set_id(VALUE self, VALUE newvalue);
static VALUE erl_RenderTexture2D_set_texture(VALUE self, VALUE newvalue);
static VALUE erl_RenderTexture2D_set_depth(VALUE self, VALUE newvalue);

class_writer_func erl_RenderTexture2D_writer_func[] = {
    erl_RenderTexture2D_set_id,
    erl_RenderTexture2D_set_texture,
    erl_RenderTexture2D_set_depth
};

RUBY_REFERENCES(RenderTexture2DWrap_refs) = {
    RUBY_REF_EDGE(RenderTexture2DWrap, texture),
    RUBY_REF_EDGE(RenderTexture2DWrap, depth),
    RUBY_REF_END
};

const rb_data_type_t erl_RenderTexture2D_type = {
    .wrap_struct_name = "RenderTexture2D",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(RenderTexture2DWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void RenderTexture2D_setup_internal_object_refs(RenderTexture2DWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->texture, Texture2DWrapVALUE(&wrap->rt->texture));
    RB_OBJ_WRITE(self, &wrap->depth,   Texture2DWrapVALUE(&wrap->rt->depth));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS_NO_WrapVALUE(RenderTexture2D, rt);

bool has_RenderTexture2D_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_id_id)
        && rb_respond_to(obj, erl_texture_id)
        && rb_respond_to(obj, erl_depth_id);
}

static VALUE erl_RenderTexture2D_initialize(int argc, VALUE *argv, VALUE self)
{
    RenderTexture2D *pself = VALUE2RenderTexture2D(self);

    VALUE kwargs[3];
    VALUE id = Qnil;
    VALUE texture = Qnil;
    VALUE depth = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &id, &texture, &depth, &opt);

    if ((texture == Qnil) && (depth == Qnil)) {
        if (!NIL_P(id)) {
            VALUE in = id;
            if (has_RenderTexture2D_getters(in)) {
                id      = rb_funcall(in, erl_id_id, 0);
                texture = rb_funcall(in, erl_texture_id, 0);
                depth   = rb_funcall(in, erl_depth_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (id, texture, depth)");
                }

                id      = rb_ary_entry(in, 0);
                texture = rb_ary_entry(in, 1);
                depth   = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with RenderTexture2D getters (id, texture, depth) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_RenderTexture2D_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { id      = kwargs[0]; }
        if (kwargs[1] != Qundef) { texture = kwargs[1]; }
        if (kwargs[2] != Qundef) { depth   = kwargs[2]; }
    }

    if (id == Qnil) {
        pself->id = 0;
    } else {
        pself->id = NUM2UINT(id);
    }

    if (texture != Qnil) {
        erl_RenderTexture2D_set_texture(self, texture);
    }

    if (depth != Qnil) {
        erl_RenderTexture2D_set_depth(self, depth);
    }

    return self;
}

static VALUE erl_RenderTexture2D_get_id(VALUE self)
{
    RenderTexture2D *rt = VALUE2RenderTexture2D(self);
    return UINT2NUM((unsigned int)rt->id);
}

static VALUE erl_RenderTexture2D_get_texture(VALUE self)
{
    RenderTexture2DWrap *wrap = VALUE2RenderTexture2DWrap(self);
    return wrap->texture;
}

static VALUE erl_RenderTexture2D_get_depth(VALUE self)
{
    RenderTexture2DWrap *wrap = VALUE2RenderTexture2DWrap(self);
    return wrap->depth;
}

static VALUE erl_RenderTexture2D_set_id(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RenderTexture2D *rt = VALUE2RenderTexture2D(self);
    rt->id = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)rt->id);
}

static VALUE erl_RenderTexture2D_set_texture(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RenderTexture2DWrap *wrap = VALUE2RenderTexture2DWrap(self);
    Texture *tex = VALUE2Texture2D(newvalue);
    wrap->rt->texture = *tex;
    return wrap->texture;
}

static VALUE erl_RenderTexture2D_set_depth(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RenderTexture2DWrap *wrap = VALUE2RenderTexture2DWrap(self);
    Texture *tex = VALUE2Texture2D(newvalue);
    wrap->rt->depth = *tex;
    return wrap->depth;
}

static VALUE erl_RenderTexture2D_valid_qmark(VALUE self)
{
    RenderTexture2D *rt = VALUE2RenderTexture2D(self);
    if (IsRenderTextureValid(*rt)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_RenderTexture2D_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    RenderTexture2D *rt = VALUE2RenderTexture2D(self);
    UnloadRenderTexture(*rt);
    return Qnil;
}

static VALUE erl_RenderTexture2D_class_load(VALUE klass, VALUE width, VALUE height)
{
    return RenderTexture2D2VALUE(LoadRenderTexture(NUM2INT(width), NUM2INT(height)));
}

void Init_easy_raylib_raylib_struct_render_texture2d(void)
{
    erl_RenderTexture2D_keyword_ids[0] = erl_id_id;
    erl_RenderTexture2D_keyword_ids[1] = erl_texture_id;
    erl_RenderTexture2D_keyword_ids[2] = erl_depth_id;

    CLASS_TMPL_BASIC_DEFS(RenderTexture2D);

    rb_define_singleton_method(mRaylib_cRenderTexture2D, "load", erl_RenderTexture2D_class_load, 2);

    rb_define_method(mRaylib_cRenderTexture2D, "initialize", erl_RenderTexture2D_initialize, -1);

    rb_define_method(mRaylib_cRenderTexture2D, "id", erl_RenderTexture2D_get_id, 0);
    rb_define_method(mRaylib_cRenderTexture2D, "texture", erl_RenderTexture2D_get_texture, 0);
    rb_define_method(mRaylib_cRenderTexture2D, "depth", erl_RenderTexture2D_get_depth, 0);

    rb_define_method(mRaylib_cRenderTexture2D, "id=", erl_RenderTexture2D_set_id, 1);
    rb_define_method(mRaylib_cRenderTexture2D, "texture=", erl_RenderTexture2D_set_texture, 1);
    rb_define_method(mRaylib_cRenderTexture2D, "depth=", erl_RenderTexture2D_set_depth, 1);

    rb_define_method(mRaylib_cRenderTexture2D, "valid?", erl_RenderTexture2D_valid_qmark, 0);
    rb_define_method(mRaylib_cRenderTexture2D, "unload!", erl_RenderTexture2D_unload_bang, 0);
}
