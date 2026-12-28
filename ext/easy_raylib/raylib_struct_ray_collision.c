#include "easy_raylib.h"

VALUE mRaylib_cRayCollision;

ID erl_RayCollision_keyword_ids[4];

static VALUE erl_RayCollision_set_hit(VALUE self, VALUE newvalue);
static VALUE erl_RayCollision_set_distance(VALUE self, VALUE newvalue);
static VALUE erl_RayCollision_set_point(VALUE self, VALUE newvalue);
static VALUE erl_RayCollision_set_normal(VALUE self, VALUE newvalue);

class_writer_func erl_RayCollision_writer_func[] = {
    erl_RayCollision_set_hit,
    erl_RayCollision_set_distance,
    erl_RayCollision_set_point,
    erl_RayCollision_set_normal
};

RUBY_REFERENCES(RayCollisionWrap_refs) = {
    RUBY_REF_EDGE(RayCollisionWrap, point),
    RUBY_REF_EDGE(RayCollisionWrap, normal),
    RUBY_REF_END
};

const rb_data_type_t erl_RayCollision_type = {
    .wrap_struct_name = "RayCollision",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(RayCollisionWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

static void RayCollision_setup_internal_object_refs(RayCollisionWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->point,  Vector3WrapVALUE(&wrap->collision.point));
    RB_OBJ_WRITE(self, &wrap->normal, Vector3WrapVALUE(&wrap->collision.normal));
}

CLASS_TMPL_WRAP_FUNCTIONS(RayCollision, collision);

bool has_RayCollision_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_hit_id)
        && rb_respond_to(obj, erl_distance_id)
        && rb_respond_to(obj, erl_point_id)
        && rb_respond_to(obj, erl_normal_id);
}

static VALUE erl_RayCollision_initialize(int argc, VALUE *argv, VALUE self)
{
    RayCollision *pself = VALUE2RayCollision(self);

    VALUE kwargs[4];
    VALUE hit = Qnil;
    VALUE distance = Qnil;
    VALUE point = Qnil;
    VALUE normal = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &hit, &distance, &point, &normal, &opt);

    if ((distance == Qnil) && (point == Qnil) && (normal == Qnil)) {
        if (!NIL_P(hit)) {
            VALUE in = hit;
            if (has_RayCollision_getters(in)) {
                hit      = rb_funcall(in, erl_hit_id, 0);
                distance = rb_funcall(in, erl_distance_id, 0);
                point    = rb_funcall(in, erl_point_id, 0);
                normal   = rb_funcall(in, erl_normal_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 entries (hit, distance, point, normal)");
                }

                hit      = rb_ary_entry(in, 0);
                distance = rb_ary_entry(in, 1);
                point    = rb_ary_entry(in, 2);
                normal   = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with RayCollision getters (hit, distance, point, normal) or 4 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_RayCollision_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { hit      = kwargs[0]; }
        if (kwargs[1] != Qundef) { distance = kwargs[1]; }
        if (kwargs[2] != Qundef) { point    = kwargs[2]; }
        if (kwargs[3] != Qundef) { normal   = kwargs[3]; }
    }

    pself->hit = RTEST(hit);

    if (distance == Qnil) {
        pself->distance = 0.0f;
    } else {
        pself->distance = (float)NUM2DBL(distance);
    }

    if (point != Qnil) {
        erl_RayCollision_set_point(self, point);
    }

    if (normal != Qnil) {
        erl_RayCollision_set_normal(self, normal);
    }

    return self;
}

static VALUE erl_RayCollision_get_hit(VALUE self)
{
    RayCollision *r = VALUE2RayCollision(self);
    if (r->hit) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_RayCollision_get_distance(VALUE self)
{
    RayCollision *r = VALUE2RayCollision(self);
    return DBL2NUM((double)r->distance);
}

static VALUE erl_RayCollision_get_point(VALUE self)
{
    RayCollisionWrap *wrap = VALUE2RayCollisionWrap(self);
    return wrap->point;
}

static VALUE erl_RayCollision_get_normal(VALUE self)
{
    RayCollisionWrap *wrap = VALUE2RayCollisionWrap(self);
    return wrap->normal;
}

static VALUE erl_RayCollision_set_hit(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RayCollision *r = VALUE2RayCollision(self);
    if (RTEST(newvalue)) {
        r->hit = true;
        return Qtrue;
    } else {
        r->hit = false;
        return Qfalse;
    }
}

static VALUE erl_RayCollision_set_distance(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RayCollision *r = VALUE2RayCollision(self);
    r->distance = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)r->distance);
}

static VALUE erl_RayCollision_set_point(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RayCollisionWrap *wrap = VALUE2RayCollisionWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->collision.point = *v;
    return wrap->point;
}

static VALUE erl_RayCollision_set_normal(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    RayCollisionWrap *wrap = VALUE2RayCollisionWrap(self);
    Vector3 *v = VALUE2Vector3(newvalue);
    wrap->collision.normal = *v;
    return wrap->normal;
}

void Init_easy_raylib_raylib_struct_ray_collision(void)
{
    erl_RayCollision_keyword_ids[0] = erl_hit_id;
    erl_RayCollision_keyword_ids[1] = erl_distance_id;
    erl_RayCollision_keyword_ids[2] = erl_point_id;
    erl_RayCollision_keyword_ids[3] = erl_normal_id;

    CLASS_TMPL_BASIC_DEFS(RayCollision);

    rb_define_method(mRaylib_cRayCollision, "hit", erl_RayCollision_get_hit, 0);
    rb_define_method(mRaylib_cRayCollision, "distance", erl_RayCollision_get_distance, 0);
    rb_define_method(mRaylib_cRayCollision, "point", erl_RayCollision_get_point, 0);
    rb_define_method(mRaylib_cRayCollision, "normal", erl_RayCollision_get_normal, 0);

    rb_define_method(mRaylib_cRayCollision, "hit=", erl_RayCollision_set_hit, 1);
    rb_define_method(mRaylib_cRayCollision, "distance=", erl_RayCollision_set_distance, 1);
    rb_define_method(mRaylib_cRayCollision, "point=", erl_RayCollision_set_point, 1);
    rb_define_method(mRaylib_cRayCollision, "normal=", erl_RayCollision_set_normal, 1);
}
