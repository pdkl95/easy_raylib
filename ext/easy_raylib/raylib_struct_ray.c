#include "easy_raylib.h"

VALUE mRaylib_cRay;

ID erl_Ray_keyword_ids[2];

static VALUE erl_Ray_set_position(VALUE self, VALUE newvalue);
static VALUE erl_Ray_set_direction(VALUE self, VALUE newvalue);

class_writer_func erl_Ray_writer_func[] = {
    erl_Ray_set_position,
    erl_Ray_set_direction
};

RUBY_REFERENCES(RayWrap_refs) = {
    RUBY_REF_EDGE(RayWrap, position),
    RUBY_REF_EDGE(RayWrap, direction),
    RUBY_REF_END
};

const rb_data_type_t erl_Ray_type = {
    .wrap_struct_name = "Ray",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(RayWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Ray_setup_internal_object_refs(RayWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->position,  Vector3WrapVALUE(&wrap->ray.position));
    RB_OBJ_WRITE(self, &wrap->direction, Vector3WrapVALUE(&wrap->ray.direction));
}

CLASS_TMPL_WRAP_FUNCTIONS(Ray, ray);

bool has_Ray_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_position_id)
        && rb_respond_to(obj, erl_direction_id);
}

static VALUE erl_Ray_initialize(int argc, VALUE *argv, VALUE self)
{
    VALUE kwargs[2];
    VALUE position = Qnil;
    VALUE direction = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "02:", &position, &direction, &opt);

    if (direction == Qnil) {
        if (!NIL_P(position)) {
            VALUE in = position;
            if (has_Ray_getters(in)) {
                position  = rb_funcall(in, erl_position_id, 0);
                direction = rb_funcall(in, erl_direction_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError, "array is too short - expected 2 entries (position, direction)");
                }

                position  = rb_ary_entry(in, 0);
                direction = rb_ary_entry(in, 1);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with Ray getters (position, direction) or 2 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Ray_keyword_ids, 0, 2, kwargs);
        if (kwargs[0] != Qundef) { position  = kwargs[0]; }
        if (kwargs[1] != Qundef) { direction = kwargs[1]; }
    }

    if (position != Qnil) {
        erl_Ray_set_position(self, position);
    }

    if (direction != Qnil) {
        erl_Ray_set_direction(self, direction);
    }

    return self;
}

static VALUE erl_Ray_get_position(VALUE self)
{
    RayWrap *wrap = VALUE2RayWrap(self);
    return wrap->position;
}

static VALUE erl_Ray_get_direction(VALUE self)
{
    RayWrap *wrap = VALUE2RayWrap(self);
    return wrap->direction;
}

static VALUE erl_Ray_set_position(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RayWrap *wrap = VALUE2RayWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->ray.position = *v;
    return wrap->position;
}

static VALUE erl_Ray_set_direction(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RayWrap *wrap = VALUE2RayWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->ray.direction = *v;
    return wrap->direction;
}

static VALUE erl_Ray_check_collision_sphere(VALUE self, VALUE center, VALUE radius)
{
    Ray *rself = VALUE2Ray(self);
    Vector3 *vcenter = VALUE2Vector3(center);
    return RayCollision2VALUE(GetRayCollisionSphere(*rself, *vcenter, (float)NUM2DBL(radius)));
}

static VALUE erl_Ray_check_collision_box(VALUE self, VALUE box)
{
    Ray *rself = VALUE2Ray(self);
    BoundingBox *bb = VALUE2BoundingBox(box);
    return RayCollision2VALUE(GetRayCollisionBox(*rself, *bb));
}

static VALUE erl_Ray_check_collision_mesh(VALUE self, VALUE mesh, VALUE transform)
{
    Ray *rself = VALUE2Ray(self);
    Mesh *pmesh = VALUE2Mesh(mesh);
    Matrix *ptransform = VALUE2Matrix(transform);
    return RayCollision2VALUE(GetRayCollisionMesh(*rself, *pmesh, *ptransform));
}

static VALUE erl_Ray_check_collision_triangle(VALUE self, VALUE p1, VALUE p2, VALUE p3)
{
    Ray *rself = VALUE2Ray(self);
    Vector3 *vp1 = VALUE2Vector3(p1);
    Vector3 *vp2 = VALUE2Vector3(p2);
    Vector3 *vp3 = VALUE2Vector3(p3);
    return RayCollision2VALUE(GetRayCollisionTriangle(*rself, *vp1, *vp2, *vp3));
}

static VALUE erl_Ray_check_collision_quad(VALUE self, VALUE p1, VALUE p2, VALUE p3, VALUE p4)
{
    Ray *rself = VALUE2Ray(self);
    Vector3 *vp1 = VALUE2Vector3(p1);
    Vector3 *vp2 = VALUE2Vector3(p2);
    Vector3 *vp3 = VALUE2Vector3(p3);
    Vector3 *vp4 = VALUE2Vector3(p4);
    return RayCollision2VALUE(GetRayCollisionQuad(*rself, *vp1, *vp2, *vp3, *vp4));
}

void Init_easy_raylib_raylib_struct_ray(void)
{
    erl_Ray_keyword_ids[0] = erl_position_id;
    erl_Ray_keyword_ids[1] = erl_direction_id;

    CLASS_TMPL_BASIC_DEFS(Ray);

    rb_define_method(mRaylib_cRay, "initialize", erl_Ray_initialize, -1);

    rb_define_method(mRaylib_cRay, "position", erl_Ray_get_position, 0);
    rb_define_method(mRaylib_cRay, "direction", erl_Ray_get_direction, 0);

    rb_define_method(mRaylib_cRay, "position=", erl_Ray_set_position, 1);
    rb_define_method(mRaylib_cRay, "direction=", erl_Ray_set_direction, 1);

    rb_define_method(mRaylib_cRay, "check_collision_sphere", erl_Ray_check_collision_sphere, 2);
    rb_define_method(mRaylib_cRay, "check_collision_box", erl_Ray_check_collision_box, 1);
    rb_define_method(mRaylib_cRay, "check_collision_mesh", erl_Ray_check_collision_mesh, 2);
    rb_define_method(mRaylib_cRay, "check_collision_triangle", erl_Ray_check_collision_triangle, 3);
    rb_define_method(mRaylib_cRay, "check_collision_quad", erl_Ray_check_collision_quad, 4);
}
