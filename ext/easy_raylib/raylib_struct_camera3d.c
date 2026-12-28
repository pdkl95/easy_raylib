#include "easy_raylib.h"

VALUE mRaylib_cCamera3D;

ID erl_Camera3D_keyword_ids[5];

static VALUE erl_Camera3D_set_position(VALUE self, VALUE newvalue);
static VALUE erl_Camera3D_set_target(VALUE self, VALUE newvalue);
static VALUE erl_Camera3D_set_up(VALUE self, VALUE newvalue);
static VALUE erl_Camera3D_set_fovy(VALUE self, VALUE newvalue);
static VALUE erl_Camera3D_set_projection(VALUE self, VALUE newvalue);

class_writer_func erl_Camera3D_writer_func[] = {
    erl_Camera3D_set_position,
    erl_Camera3D_set_target,
    erl_Camera3D_set_up,
    erl_Camera3D_set_fovy,
    erl_Camera3D_set_projection
};

RUBY_REFERENCES(Camera3DWrap_refs) = {
    RUBY_REF_EDGE(Camera3DWrap, position),
    RUBY_REF_EDGE(Camera3DWrap, target),
    RUBY_REF_EDGE(Camera3DWrap, up),
    RUBY_REF_END
};

const rb_data_type_t erl_Camera3D_type = {
    .wrap_struct_name = "Camera3D",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(Camera3DWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};


static void Camera3D_setup_internal_object_refs(Camera3DWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->position, Vector3WrapVALUE(&wrap->camera.position));
    RB_OBJ_WRITE(self, &wrap->target,   Vector3WrapVALUE(&wrap->camera.target));
    RB_OBJ_WRITE(self, &wrap->up,       Vector3WrapVALUE(&wrap->camera.up));
}

CLASS_TMPL_WRAP_FUNCTIONS(Camera3D, camera);

bool has_Camera3D_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_Camera3D_keyword_ids[0])
        && rb_respond_to(obj, erl_Camera3D_keyword_ids[1])
        && rb_respond_to(obj, erl_Camera3D_keyword_ids[2])
        && rb_respond_to(obj, erl_Camera3D_keyword_ids[3])
        && rb_respond_to(obj, erl_Camera3D_keyword_ids[4]);
}

static VALUE erl_Camera3D_initialize(int argc, VALUE *argv, VALUE self)
{
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    Camera3D *pself = &wrap->camera;

    VALUE kwargs[5];
    VALUE position = Qnil;
    VALUE target = Qnil;
    VALUE up = Qnil;
    VALUE fovy = Qnil;
    VALUE projection = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "05:", &position, &target, &up, &fovy, &projection, &opt);

    if ((target == Qnil) && (up == Qnil) && (fovy == Qnil) && (projection == Qnil)) {
        if (!NIL_P(position)) {
            VALUE in = position;
            if (has_Camera3D_getters(in)) {
                position   = rb_funcall(in, erl_Camera3D_keyword_ids[0], 0);
                target     = rb_funcall(in, erl_Camera3D_keyword_ids[1], 0);
                up         = rb_funcall(in, erl_Camera3D_keyword_ids[2], 0);
                fovy       = rb_funcall(in, erl_Camera3D_keyword_ids[3], 0);
                projection = rb_funcall(in, erl_Camera3D_keyword_ids[4], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 5) {
                    rb_raise(rb_eArgError, "array is too short - expected 5 Vector3/Numeric entries (for position, target, up, fovy, projection)");
                }

                position   = rb_ary_entry(in, 0);
                target     = rb_ary_entry(in, 1);
                up         = rb_ary_entry(in, 2);
                fovy       = rb_ary_entry(in, 3);
                projection = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with Camera2D getters (position, target, up, fovy, projection) or 5 Vector3/Numeric (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Camera3D_keyword_ids, 0, 5, kwargs);
        if (kwargs[0] != Qundef) { position   = kwargs[0]; }
        if (kwargs[1] != Qundef) { target     = kwargs[1]; }
        if (kwargs[2] != Qundef) { up         = kwargs[2]; }
        if (kwargs[3] != Qundef) { fovy       = kwargs[3]; }
        if (kwargs[4] != Qundef) { projection = kwargs[4]; }
    }

    if (position == Qnil) {
        pself->position.x = 0.0f;
        pself->position.y = 0.0f;
        pself->position.z = 0.0f;
    } else {
        Vector3 *pposition = VALUE2Vector3(position);
        pself->position = *pposition;
    }

    if (target == Qnil) {
        pself->target.x = 0.0f;
        pself->target.y = 0.0f;
        pself->target.z = 0.0f;
    } else {
        Vector3 *ptarget = VALUE2Vector3(target);
        pself->target = *ptarget;
    }

    if (up == Qnil) {
        pself->up.x = 0.0f;
        pself->up.y = 0.0f;
        pself->up.z = 0.0f;
    } else {
        Vector3 *pup = VALUE2Vector3(up);
        pself->up = *pup;
    }

    if (fovy == Qnil) {
        pself->fovy = 0.0f;
    } else {
        pself->fovy = (float)NUM2DBL(fovy);
    }

    if (projection == Qnil) {
        pself->projection = CAMERA_CUSTOM;
    } else {
        pself->projection = NUM2INT(projection);
    }

    return self;
}

static VALUE erl_Camera3D_get_position(VALUE self)
{
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    return wrap->position;
}

static VALUE erl_Camera3D_get_target(VALUE self)
{
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    return wrap->target;
}

static VALUE erl_Camera3D_get_up(VALUE self)
{
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    return wrap->up;
}

static VALUE erl_Camera3D_get_fovy(VALUE self)
{
    Camera3D *c = VALUE2Camera3D(self);
    return DBL2NUM((double)c->fovy);
}

static VALUE erl_Camera3D_get_projection(VALUE self)
{
    Camera3D *c = VALUE2Camera3D(self);
    return INT2FIX(c->projection);
}

static VALUE erl_Camera3D_set_position(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->camera.position = *v;
    return newvalue;
}

static VALUE erl_Camera3D_set_target(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->camera.target = *v;
    return newvalue;
}

static VALUE erl_Camera3D_set_up(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera3DWrap *wrap = VALUE2Camera3DWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->camera.up = *v;
    return newvalue;
}

static VALUE erl_Camera3D_set_fovy(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera3D *c = VALUE2Camera3D(self);
    c->fovy = (float)NUM2DBL(newvalue);;
    return newvalue;
}

static VALUE erl_Camera3D_set_projection(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Camera3D *c = VALUE2Camera3D(self);
    c->projection = FIX2INT(newvalue);
    return newvalue;
}

static VALUE erl_Camera3D_get_matrix(VALUE self)
{
    Camera3D *c = VALUE2Camera3D(self);
    return Matrix2VALUE(GetCameraMatrix(*c));
}

static VALUE erl_Camera3D_world_to_screen(VALUE self, VALUE position)
{
    Camera3D *c = VALUE2Camera3D(self);
    Vector3 *vposition = VALUE2Vector3(position);
    return Vector22VALUE(GetWorldToScreen(*vposition, *c));
}

static VALUE erl_Camera3D_world_to_screen_ex(VALUE self, VALUE position, VALUE width, VALUE height)
{
    Camera3D *c = VALUE2Camera3D(self);
    Vector3 *vposition = VALUE2Vector3(position);
    return Vector22VALUE(GetWorldToScreenEx(*vposition, *c, NUM2INT(width), NUM2INT(height)));
}

static VALUE erl_Camera3D_update(VALUE self, VALUE mode)
{
    erl_check_frozen(self);
    Camera3D *c = VALUE2Camera3D(self);
    UpdateCamera(c, NUM2INT(mode));
    return self;
}

static VALUE erl_Camera3D_update_pro(VALUE self, VALUE movement, VALUE rotation, VALUE zoom)
{
    erl_check_frozen(self);
    Camera3D *c = VALUE2Camera3D(self);
    Vector3 *vmovement = VALUE2Vector3(movement);
    Vector3 *vrotation = VALUE2Vector3(rotation);
    UpdateCameraPro(c, *vmovement, *vrotation, (float)NUM2DBL(zoom));
    return self;
}

void Init_easy_raylib_raylib_struct_camera3d(void)
{
    CONST_ID(erl_Camera3D_keyword_ids[0], "position");
    CONST_ID(erl_Camera3D_keyword_ids[1], "target");
    CONST_ID(erl_Camera3D_keyword_ids[2], "up");
    CONST_ID(erl_Camera3D_keyword_ids[3], "fovy");
    CONST_ID(erl_Camera3D_keyword_ids[4], "projection");

    CLASS_TMPL_BASIC_DEFS(Camera3D);

    rb_define_method(mRaylib_cCamera3D, "initialize", erl_Camera3D_initialize, -1);

    rb_define_method(mRaylib_cCamera3D, "position", erl_Camera3D_get_position, 0);
    rb_define_method(mRaylib_cCamera3D, "target", erl_Camera3D_get_target, 0);
    rb_define_method(mRaylib_cCamera3D, "up",  erl_Camera3D_get_up, 0);
    rb_define_method(mRaylib_cCamera3D, "fovy",  erl_Camera3D_get_fovy, 0);
    rb_define_method(mRaylib_cCamera3D, "projection",  erl_Camera3D_get_projection, 0);

    rb_define_method(mRaylib_cCamera3D, "position=", erl_Camera3D_set_position, 1);
    rb_define_method(mRaylib_cCamera3D, "target=", erl_Camera3D_set_target, 1);
    rb_define_method(mRaylib_cCamera3D, "up=", erl_Camera3D_set_up, 1);
    rb_define_method(mRaylib_cCamera3D, "fovy=", erl_Camera3D_set_fovy, 1);
    rb_define_method(mRaylib_cCamera3D, "projection=", erl_Camera3D_set_projection, 1);

    rb_define_method(mRaylib_cCamera3D, "get_matrix", erl_Camera3D_get_matrix, 0);

    rb_define_method(mRaylib_cCamera3D, "world_to_screen", erl_Camera3D_world_to_screen, 1);
    rb_define_method(mRaylib_cCamera3D, "world_to_screen_ex", erl_Camera3D_world_to_screen_ex, 3);

    rb_define_method(mRaylib_cCamera3D, "update", erl_Camera3D_update, 1);
    rb_define_method(mRaylib_cCamera3D, "update_pro", erl_Camera3D_update_pro, 3);
}
