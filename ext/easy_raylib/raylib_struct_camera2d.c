#include "easy_raylib.h"

VALUE mRaylib_cCamera2D;

ID erl_Camera2D_keyword_ids[4];

static VALUE erl_Camera2D_set_offset(VALUE self, VALUE newvalue);
static VALUE erl_Camera2D_set_target(VALUE self, VALUE newvalue);
static VALUE erl_Camera2D_set_rotation(VALUE self, VALUE newvalue);
static VALUE erl_Camera2D_set_zoom(VALUE self, VALUE newvalue);

class_writer_func erl_Camera2D_writer_func[] = {
    erl_Camera2D_set_offset,
    erl_Camera2D_set_target,
    erl_Camera2D_set_rotation,
    erl_Camera2D_set_zoom
};

RUBY_REFERENCES(Camera2DWrap_refs) = {
    RUBY_REF_EDGE(Camera2DWrap, offset),
    RUBY_REF_EDGE(Camera2DWrap, target),
    RUBY_REF_END
};

const rb_data_type_t erl_Camera2D_type = {
    .wrap_struct_name = "Camera2D",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(Camera2DWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Camera2D_setup_internal_object_refs(Camera2DWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->offset, Vector2WrapVALUE(&wrap->camera.offset));
    RB_OBJ_WRITE(self, &wrap->target, Vector2WrapVALUE(&wrap->camera.target));
}

CLASS_TMPL_WRAP_FUNCTIONS(Camera2D, camera);

bool has_Camera2D_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_Camera2D_keyword_ids[0])
        && rb_respond_to(obj, erl_Camera2D_keyword_ids[1])
        && rb_respond_to(obj, erl_Camera2D_keyword_ids[2])
        && rb_respond_to(obj, erl_Camera2D_keyword_ids[3]);
}

static VALUE erl_Camera2D_initialize(int argc, VALUE *argv, VALUE self)
{
    Camera2DWrap *wrap = VALUE2Camera2DWrap(self);
    Camera2D *pself = &wrap->camera;

    VALUE kwargs[4];
    VALUE offset = Qnil;
    VALUE target = Qnil;
    VALUE rotation = Qnil;
    VALUE zoom = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &offset, &target, &rotation, &zoom, &opt);

    if ((target == Qnil) && (rotation == Qnil) && (zoom == Qnil)) {
        if (!NIL_P(offset)) {
            VALUE in = offset;
            if (has_Camera2D_getters(in)) {
                offset    = rb_funcall(in, erl_Camera2D_keyword_ids[0], 0);
                target    = rb_funcall(in, erl_Camera2D_keyword_ids[1], 0);
                rotation  = rb_funcall(in, erl_Camera2D_keyword_ids[2], 0);
                zoom      = rb_funcall(in, erl_Camera2D_keyword_ids[3], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 Vector2/Numeric entries (for offset, target, rotation, zoom)");
                }

                offset   = rb_ary_entry(in, 0);
                target   = rb_ary_entry(in, 1);
                rotation = rb_ary_entry(in, 2);
                zoom     = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Camera2D getters (offset, target, rotation, zoom) or 4 Vector2/Numeric (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Camera2D_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { offset   = kwargs[0]; }
        if (kwargs[1] != Qundef) { target   = kwargs[1]; }
        if (kwargs[2] != Qundef) { rotation = kwargs[2]; }
        if (kwargs[3] != Qundef) { zoom     = kwargs[3]; }
    }

    if (offset == Qnil) {
        pself->offset.x = 0.0f;
        pself->offset.y = 0.0f;
    } else {
        Vector2 *poffset = VALUE2Vector2(offset);
        pself->offset = *poffset;
    }
    
    if (target == Qnil) {
        pself->target.x = 0.0f;
        pself->target.y = 0.0f;
    } else {
        Vector2 *ptarget = VALUE2Vector2(target);
        pself->target = *ptarget;
    }

    if (rotation == Qnil) {
        pself->rotation = 0.0f;
    } else {
        pself->rotation = (float)NUM2DBL(rotation);
    }

    if (zoom == Qnil) {
        pself->zoom = 0.0f;
    } else {
        pself->zoom = (float)NUM2DBL(zoom);
    }

    return self;
}

static VALUE erl_Camera2D_get_offset(VALUE self)
{
    Camera2DWrap *wrap = VALUE2Camera2DWrap(self);
    return wrap->offset;
}

static VALUE erl_Camera2D_get_target(VALUE self)
{
    Camera2DWrap *wrap = VALUE2Camera2DWrap(self);
    return wrap->target;
}

static VALUE erl_Camera2D_get_rotation(VALUE self)
{
    Camera2D *c = VALUE2Camera2D(self);
    return DBL2NUM((double)c->rotation);
}

static VALUE erl_Camera2D_get_zoom(VALUE self)
{
    Camera2D *c = VALUE2Camera2D(self);
    return DBL2NUM((double)c->zoom);
}

static VALUE erl_Camera2D_set_offset(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera2DWrap *wrap = VALUE2Camera2DWrap(self);
    Vector2 *v = VALUE2Vector2(newvalue);
    wrap->camera.offset = *v;
    return wrap->offset;
}

static VALUE erl_Camera2D_set_target(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera2DWrap *wrap = VALUE2Camera2DWrap(self);
    Vector2 *v = VALUE2Vector2(newvalue);
    wrap->camera.target = *v;
    return wrap->target;
}

static VALUE erl_Camera2D_set_rotation(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera2D *c = VALUE2Camera2D(self);
    float v = (float)NUM2DBL(newvalue);
    c->rotation = v;
    return newvalue;
}

static VALUE erl_Camera2D_set_zoom(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera2D *c = VALUE2Camera2D(self);
    float v = (float)NUM2DBL(newvalue);
    c->zoom = v;
    return DBL2NUM((double)c->zoom);
}

static VALUE erl_Camera2D_world_to_screen_2d(VALUE self, VALUE position)
{
    Camera2D *c = VALUE2Camera2D(self);
    Vector2 *vposition = VALUE2Vector2(position);
    return Vector22VALUE(GetWorldToScreen2D(*vposition, *c));
}

static VALUE erl_Camera2D_screen_to_world_2d(VALUE self, VALUE position)
{
    Camera2D *c = VALUE2Camera2D(self);
    Vector2 *vposition = VALUE2Vector2(position);
    return Vector22VALUE(GetScreenToWorld2D(*vposition, *c));
}

static VALUE erl_Camera2D_get_matrix_2d(VALUE self)
{
    Camera2D *c = VALUE2Camera2D(self);
    return Matrix2VALUE(GetCameraMatrix2D(*c));
}

static VALUE erl_Camera2D_screen_to_world_ray(VALUE self, VALUE position)
{
    Camera3D *c = VALUE2Camera3D(self);
    Vector2 *vposition = VALUE2Vector2(position);
    return Ray2VALUE(GetScreenToWorldRay(*vposition, *c));
}

static VALUE erl_Camera2D_screen_to_world_ray_ex(VALUE self, VALUE position, VALUE width, VALUE height)
{
    Camera3D *c = VALUE2Camera3D(self);
    Vector2 *vposition = VALUE2Vector2(position);
    return Ray2VALUE(GetScreenToWorldRayEx(*vposition, *c, NUM2INT(width), NUM2INT(height)));
}

void Init_easy_raylib_raylib_struct_camera2d(void)
{
    CONST_ID(erl_Camera2D_keyword_ids[0], "offset");
    CONST_ID(erl_Camera2D_keyword_ids[1], "target");
    CONST_ID(erl_Camera2D_keyword_ids[2], "rotation");
    CONST_ID(erl_Camera2D_keyword_ids[3], "zoom");

    CLASS_TMPL_BASIC_DEFS(Camera2D);

    rb_define_method(mRaylib_cCamera2D, "initialize", erl_Camera2D_initialize, -1);

    rb_define_method(mRaylib_cCamera2D, "offset",  erl_Camera2D_get_offset, 0);
    rb_define_method(mRaylib_cCamera2D, "target",  erl_Camera2D_get_target, 0);
    rb_define_method(mRaylib_cCamera2D, "rotation",  erl_Camera2D_get_rotation, 0);
    rb_define_method(mRaylib_cCamera2D, "zoom",  erl_Camera2D_get_zoom, 0);

    rb_define_method(mRaylib_cCamera2D, "offset=", erl_Camera2D_set_offset, 1);
    rb_define_method(mRaylib_cCamera2D, "target=", erl_Camera2D_set_target, 1);
    rb_define_method(mRaylib_cCamera2D, "rotation=", erl_Camera2D_set_rotation, 1);
    rb_define_method(mRaylib_cCamera2D, "zoom=", erl_Camera2D_set_zoom, 1);

    rb_define_method(mRaylib_cCamera2D, "get_matrix_2d", erl_Camera2D_get_matrix_2d, 0);

    rb_define_method(mRaylib_cCamera2D, "world_to_screen_2d", erl_Camera2D_world_to_screen_2d, 1);
    rb_define_method(mRaylib_cCamera2D, "screen_to_world_2d", erl_Camera2D_screen_to_world_2d, 1);


    rb_define_method(mRaylib_cCamera2D, "screen_to_world_ray", erl_Camera2D_screen_to_world_ray, 1);
    rb_define_method(mRaylib_cCamera2D, "screen_to_world_ray_ex", erl_Camera2D_screen_to_world_ray_ex, 3);
}
