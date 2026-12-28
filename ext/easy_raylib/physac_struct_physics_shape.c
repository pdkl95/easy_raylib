#include "easy_raylib.h"

VALUE mRaylib_cPhysicsShape;

ID erl_PhysicsShape_keyword_ids[5];

static VALUE erl_PhysicsShape_set_type(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsShape_set_body(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsShape_set_vertexData(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsShape_set_radius(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsShape_set_transform(VALUE self, VALUE newvalue);

class_writer_func erl_PhysicsShape_writer_func[] = {
    erl_PhysicsShape_set_type,
    erl_PhysicsShape_set_body,
    erl_PhysicsShape_set_vertexData,
    erl_PhysicsShape_set_radius,
    erl_PhysicsShape_set_transform
};

RUBY_REFERENCES(PhysicsShapeWrap_refs) = {
    RUBY_REF_EDGE(PhysicsShapeWrap, body),
    RUBY_REF_EDGE(PhysicsShapeWrap, vertexData),
    RUBY_REF_EDGE(PhysicsShapeWrap, transform),
    RUBY_REF_END
};

static void erl_PhysicsShape_free(void *ptr)
{
    PhysicsShapeWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->physics_shape);
    ERL_SAFEFREE(wrap);
}

const rb_data_type_t erl_PhysicsShape_type = {
    .wrap_struct_name = "PhysicsShape",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(PhysicsShapeWrap_refs),
        .dfree = erl_PhysicsShape_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

const rb_data_type_t erl_PhysicsShape_wraponly_type = {
    .wrap_struct_name = "PhysicsShapeWrapOnly",
    .parent = &erl_PhysicsShape_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(PhysicsShapeWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

static void PhysicsShape_setup_internal_object_refs(PhysicsShapeWrap *wrap, VALUE self)
{
    wrap->body = Qnil;
    wrap->vertexData = PhysicsVertexDataWrapVALUE(&wrap->physics_shape->vertexData);
    wrap->transform = Matrix2x2WrapVALUE(&wrap->physics_shape->transform);
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(PhysicsShape, physics_shape);

bool has_PhysicsShape_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_type_id)
        && rb_respond_to(obj, erl_body_id)
        && rb_respond_to(obj, erl_vertexData_id)
        && rb_respond_to(obj, erl_radius_id)
        && rb_respond_to(obj, erl_transform_id);
}

static VALUE erl_PhysicsShape_initialize(int argc, VALUE *argv, VALUE self)
{
    PhysicsShape *vself = VALUE2PhysicsShape(self);

    VALUE kwargs[5];
    VALUE type = Qnil;
    VALUE body = Qnil;
    VALUE vertexData = Qnil;
    VALUE radius = Qnil;
    VALUE transform = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "05:", &type, &body, &vertexData, &radius, &transform, &opt);

    if ((body == Qnil) && (vertexData == Qnil) && (radius == Qnil) && (transform == Qnil)) {
        if (!NIL_P(type)) {
            VALUE in = type;
            if (has_PhysicsShape_getters(in)) {
                type       = rb_funcall(in, erl_type_id, 0);
                body       = rb_funcall(in, erl_body_id, 0);
                vertexData = rb_funcall(in, erl_vertexData_id, 0);
                radius     = rb_funcall(in, erl_radius_id, 0);
                transform  = rb_funcall(in, erl_transform_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 5) {
                    rb_raise(rb_eArgError, "array is too short - expected 5 Numeric entries (type, body, vertexData, radius, transform)");
                }

                type       = rb_ary_entry(in, 0);
                body       = rb_ary_entry(in, 1);
                vertexData = rb_ary_entry(in, 2);
                radius     = rb_ary_entry(in, 3);
                transform  = rb_ary_entry(in, 4);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with PhysicsShape getters (type, body, vertexData, radius, transform) or 5 Numeric (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_PhysicsShape_keyword_ids, 0, 5, kwargs);
        if (kwargs[0] != Qundef) { type       = kwargs[0]; }
        if (kwargs[0] != Qundef) { body       = kwargs[1]; }
        if (kwargs[0] != Qundef) { vertexData = kwargs[2]; }
        if (kwargs[1] != Qundef) { radius     = kwargs[3]; }
        if (kwargs[2] != Qundef) { transform  = kwargs[4]; }
    }

    if (type == Qnil) {
        vself->type = 0;
    } else {
        vself->type = NUM2UINT(type);
    }

    if (body != Qnil) {
        erl_PhysicsShape_set_body(self, body);
    }

    if (vertexData != Qnil) {
        erl_PhysicsShape_set_vertexData(self, vertexData);
    }

    if (radius == Qnil) {
        vself->radius = 0.0f;
    } else {
        vself->radius = (float)NUM2DBL(radius);
    }

    if (transform != Qnil) {
        erl_PhysicsShape_set_transform(self, transform);
    }

    return self;
}

static VALUE erl_PhysicsShape_get_type(VALUE self)
{
    PhysicsShape *v = VALUE2PhysicsShape(self);
    return UINT2NUM(v->type);
}

static VALUE erl_PhysicsShape_get_body(VALUE self)
{
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(self);
    if (wrap->physics_shape->body) {
        return wrap->body;
    } else {
        return Qnil;
    }
}

static VALUE erl_PhysicsShape_get_vertexData(VALUE self)
{
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(self);
    return wrap->vertexData;
}

static VALUE erl_PhysicsShape_get_radius(VALUE self)
{
    PhysicsShape *v = VALUE2PhysicsShape(self);
    return DBL2NUM((double)v->radius);
}

static VALUE erl_PhysicsShape_get_transform(VALUE self)
{
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(self);
    return wrap->transform;
}

static VALUE erl_PhysicsShape_set_type(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsShape *v = VALUE2PhysicsShape(self);
    v->type = NUM2UINT(newvalue);
    return UINT2NUM(v->type);
}

static VALUE erl_PhysicsShape_set_body(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(self);
    if (NIL_P(newvalue)) {
        wrap->physics_shape->body = NULL;
        wrap->body = Qnil;
    } else {
        PhysicsBodyDataWrap *bodywrap = VALUE2PhysicsBodyDataWrap(newvalue);
        wrap->physics_shape->body = bodywrap->physics_body_data;
        wrap->body = newvalue;
    }
    return wrap->body;
}

static VALUE erl_PhysicsShape_set_vertexData(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(self);
    PhysicsVertexData *v = VALUE2PhysicsVertexData(newvalue);
    wrap->physics_shape->vertexData = *v;
    return wrap->vertexData;
}

static VALUE erl_PhysicsShape_set_radius(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsShape *v = VALUE2PhysicsShape(self);
    v->radius = (float)NUM2DBL(newvalue);
    return DBL2NUM((float)v->radius);
}

static VALUE erl_PhysicsShape_set_transform(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsShapeWrap *wrap = VALUE2PhysicsShapeWrap(self);
    Matrix2x2 *mat = VALUE2Matrix2x2(newvalue);
    wrap->physics_shape->transform = *mat;
    return wrap->transform;
}

void Init_easy_raylib_physac_struct_physics_shape(void)
{
    erl_PhysicsShape_keyword_ids[0] = erl_type_id;
    erl_PhysicsShape_keyword_ids[1] = erl_body_id;
    erl_PhysicsShape_keyword_ids[2] = erl_vertexData_id;
    erl_PhysicsShape_keyword_ids[3] = erl_radius_id;
    erl_PhysicsShape_keyword_ids[4] = erl_transform_id;

    CLASS_TMPL_BASIC_DEFS(PhysicsShape);

    rb_define_method(mRaylib_cPhysicsShape, "initialize", erl_PhysicsShape_initialize, -1);

    rb_define_method(mRaylib_cPhysicsShape, "type",       erl_PhysicsShape_get_type,       0);
    rb_define_method(mRaylib_cPhysicsShape, "body",       erl_PhysicsShape_get_body,       0);
    rb_define_method(mRaylib_cPhysicsShape, "vertexData", erl_PhysicsShape_get_vertexData, 0);
    rb_define_method(mRaylib_cPhysicsShape, "radius",     erl_PhysicsShape_get_radius,     0);
    rb_define_method(mRaylib_cPhysicsShape, "transform",  erl_PhysicsShape_get_transform,  0);

    rb_define_method(mRaylib_cPhysicsShape, "type=",       erl_PhysicsShape_set_type,       1);
    rb_define_method(mRaylib_cPhysicsShape, "body=",       erl_PhysicsShape_set_body,       1);
    rb_define_method(mRaylib_cPhysicsShape, "vertexData=", erl_PhysicsShape_set_vertexData, 1);
    rb_define_method(mRaylib_cPhysicsShape, "radius=",     erl_PhysicsShape_set_radius,     1);
    rb_define_method(mRaylib_cPhysicsShape, "transform=",  erl_PhysicsShape_set_transform,  1);
}
