#include "easy_raylib.h"

VALUE mRaylib_cPhysicsBodyData;

#define PHYSICS_BODY_DATA_FIELDS 19
ID erl_PhysicsBodyData_keyword_ids[PHYSICS_BODY_DATA_FIELDS];

static VALUE erl_PhysicsBodyData_set_id(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_enabled(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_position(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_velocity(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_force(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_angularVelocity(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_torque(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_orient(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_inertia(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_inverseInertia(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_mass(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_inverseMass(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_staticFriction(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_dynamicFriction(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_restitution(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_useGravity(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_isGrounded(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_freezeOrient(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsBodyData_set_shape(VALUE self, VALUE newvalue);

class_writer_func erl_PhysicsBodyData_writer_func[] = {
    erl_PhysicsBodyData_set_id,
    erl_PhysicsBodyData_set_enabled,
    erl_PhysicsBodyData_set_position,
    erl_PhysicsBodyData_set_velocity,
    erl_PhysicsBodyData_set_force,
    erl_PhysicsBodyData_set_angularVelocity,
    erl_PhysicsBodyData_set_torque,
    erl_PhysicsBodyData_set_orient,
    erl_PhysicsBodyData_set_inertia,
    erl_PhysicsBodyData_set_inverseInertia,
    erl_PhysicsBodyData_set_mass,
    erl_PhysicsBodyData_set_inverseMass,
    erl_PhysicsBodyData_set_staticFriction,
    erl_PhysicsBodyData_set_dynamicFriction,
    erl_PhysicsBodyData_set_restitution,
    erl_PhysicsBodyData_set_useGravity,
    erl_PhysicsBodyData_set_isGrounded,
    erl_PhysicsBodyData_set_freezeOrient,
    erl_PhysicsBodyData_set_shape
};

RUBY_REFERENCES(PhysicsBodyDataWrap_refs) = {
    RUBY_REF_EDGE(PhysicsBodyDataWrap, position),
    RUBY_REF_EDGE(PhysicsBodyDataWrap, velocity),
    RUBY_REF_EDGE(PhysicsBodyDataWrap, force),
    RUBY_REF_EDGE(PhysicsBodyDataWrap, shape),
    RUBY_REF_END
};

static void erl_PhysicsBodyData_free(void *ptr)
{
    PhysicsBodyDataWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->physics_body_data);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_PhysicsBodyData_type = {
    .wrap_struct_name = "PhysicsBodyData",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(PhysicsBodyDataWrap_refs),
        .dfree = erl_PhysicsBodyData_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

const rb_data_type_t erl_PhysicsBodyData_wraponly_type = {
    .wrap_struct_name = "PhysicsBodyDataWrapOnly",
    .parent = &erl_PhysicsBodyData_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(PhysicsBodyDataWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

static void PhysicsBodyData_setup_internal_object_refs(PhysicsBodyDataWrap *wrap, VALUE self)
{
    wrap->position = Vector2WrapVALUE(&wrap->physics_body_data->position);
    wrap->velocity = Vector2WrapVALUE(&wrap->physics_body_data->velocity);
    wrap->force    = Vector2WrapVALUE(&wrap->physics_body_data->force);
    wrap->shape    = PhysicsShapeWrapVALUE(&wrap->physics_body_data->shape);
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(PhysicsBodyData, physics_body_data);

bool has_PhysicsBodyData_getters(VALUE obj)
{
    for (int i=0; i<PHYSICS_BODY_DATA_FIELDS; i++) {
        if (!rb_respond_to(obj, erl_PhysicsBodyData_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static inline void check_init_array_maxlen(int length)
{
    if (length > PHYSICS_BODY_DATA_FIELDS) {
        rb_raise(rb_eArgError, "To many args (max == %d)", PHYSICS_BODY_DATA_FIELDS);
    }
}

static void init_args(VALUE self, PhysicsBodyDataWrap *wrap, int argc, VALUE *argv)
{
    PhysicsBodyData *pself = wrap->physics_body_data;

    for (int i=0; i<argc; i++) {
        VALUE arg = argv[i];
        //printf("init_arg[%d]: ", i); fflush(stdout); rb_p(arg);

        switch (i) {
        case 0: // id
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->id = 0;
            } else {
                pself->id = NUM2INT(arg);
            }
            break;

        case 1: // enabled
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                pself->enabled = RTEST(arg);
            }
            break;

        case 2: // position
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_PhysicsBodyData_set_position(self, arg);
            }
            break;

        case 3: // velocity
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_PhysicsBodyData_set_velocity(self, arg);
            }
            break;

        case 4: // force
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_PhysicsBodyData_set_force(self, arg);
            }
            break;

        case 5: // angularVelocity
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->angularVelocity = 0;
            } else {
                pself->angularVelocity = (float)NUM2DBL(arg);
            }
            break;

        case 6: // torque
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->torque = 0;
            } else {
                pself->torque = (float)NUM2DBL(arg);
            }
            break;

        case 7: // orient
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->orient = 0;
            } else {
                pself->orient = (float)NUM2DBL(arg);
            }
            break;

        case 8: // inertia
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->inertia = 0;
            } else {
                pself->inertia = (float)NUM2DBL(arg);
            }
            break;

        case 9: // inverseInertia
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->inverseInertia = 0;
            } else {
                pself->inverseInertia = (float)NUM2DBL(arg);
            }
            break;

        case 10: // mass
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->mass = 0;
            } else {
                pself->mass = (float)NUM2DBL(arg);
            }
            break;

        case 11: // inverseMass
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->inverseMass = 0;
            } else {
                pself->inverseMass = (float)NUM2DBL(arg);
            }
            break;

        case 12: // staticFrictions
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->staticFriction = 0;
            } else {
                pself->staticFriction = (float)NUM2DBL(arg);
            }
            break;

        case 13: // dynamicFriction
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->dynamicFriction = 0;
            } else {
                pself->dynamicFriction = (float)NUM2DBL(arg);
            }
            break;

        case 14: // restitution
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->restitution = 0;
            } else {
                pself->restitution = (float)NUM2DBL(arg);
            }
            break;

        case 15: // useGravity
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                pself->useGravity = RTEST(arg);
            }
            break;

        case 16: // isGrounded
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                pself->isGrounded = RTEST(arg);
            }
            break;

        case 17: // freezeOrient
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                pself->freezeOrient = RTEST(arg);
            }
            break;

        case 18: // shape
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_PhysicsBodyData_set_shape(self, arg);
            }
            break; 
       }
    }
}

static void init_from_array(VALUE self, PhysicsBodyDataWrap *wrap, VALUE array)
{
    VALUE args[PHYSICS_BODY_DATA_FIELDS];
    int len = rb_array_len(array);
    check_init_array_maxlen(len);
    for (int i=0; i<len; i++) {
        args[i] = rb_ary_entry(array, i);
    }
    init_args(self, wrap, len, args);
}

static VALUE erl_PhysicsBodyData_initialize(int argc, VALUE *argv, VALUE self)
{
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);

    VALUE splat = Qnil;
    VALUE opt = Qnil;
    VALUE args[PHYSICS_BODY_DATA_FIELDS] = {0};

    int numargs = rb_scan_args_kw(RB_SCAN_ARGS_LAST_HASH_KEYWORDS, argc, argv, "*:", &splat, &opt);
    check_init_array_maxlen(numargs);

    switch (numargs) {
    case 0:
        /* do nothing */
        break;

    case 1:
        VALUE first = rb_ary_entry(splat, 0);

        if (TYPE(first) == T_ARRAY) {
            init_from_array(self, wrap, first);

        } else {
            int argcount = 0;

            for (int i=0; i<PHYSICS_BODY_DATA_FIELDS; i++) {
                if (rb_respond_to(first, erl_PhysicsBodyData_keyword_ids[i])) {
                    args[argcount++] = rb_funcall(first, erl_PhysicsBodyData_keyword_ids[i], 0);
                }
            }

            if (argcount > 0) {
                init_args(self, wrap, argcount, args);
            } else {
                init_args(self, wrap, 1, &first);
            }
        }
        break;

    default:
        init_from_array(self, wrap, splat);
        break;
    }

    if (!NIL_P(opt)) {
        int numkwargs = rb_get_kwargs(opt, erl_PhysicsBodyData_keyword_ids, 0, PHYSICS_BODY_DATA_FIELDS, args);
        init_args(self, wrap, numkwargs, args);
    }

    return self;
}

/*******************************************************************/

static VALUE erl_PhysicsBodyData_get_id(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return UINT2NUM(bd->id);
}

static VALUE erl_PhysicsBodyData_get_enabled(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (bd->enabled) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_get_position(VALUE self)
{
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    return wrap->position;
}

static VALUE erl_PhysicsBodyData_get_velocity(VALUE self)
{
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    return wrap->velocity;
}

static VALUE erl_PhysicsBodyData_get_force(VALUE self)
{
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    return wrap->force;
}

static VALUE erl_PhysicsBodyData_get_angularVelocity(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->angularVelocity);
}

static VALUE erl_PhysicsBodyData_get_torque(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->torque);
}

static VALUE erl_PhysicsBodyData_get_orient(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->orient);
}

static VALUE erl_PhysicsBodyData_get_inertia(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->inertia);
}

static VALUE erl_PhysicsBodyData_get_inverseInertia(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->inverseInertia);
}

static VALUE erl_PhysicsBodyData_get_mass(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->mass);
}

static VALUE erl_PhysicsBodyData_get_inverseMass(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->inverseMass);
}

static VALUE erl_PhysicsBodyData_get_staticFriction(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->staticFriction);
}

static VALUE erl_PhysicsBodyData_get_dynamicFriction(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->dynamicFriction);
}

static VALUE erl_PhysicsBodyData_get_restitution(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    return DBL2NUM((double)bd->restitution);
}

static VALUE erl_PhysicsBodyData_get_useGravity(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (bd->useGravity) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_get_isGrounded(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (bd->isGrounded) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_get_freezeOrient(VALUE self)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (bd->freezeOrient) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_get_shape(VALUE self)
{
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    return wrap->shape;
}

/*******************************************************************/

static VALUE erl_PhysicsBodyData_set_id(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->id = NUM2UINT(newvalue);
    return UINT2NUM(bd->id);
}

static VALUE erl_PhysicsBodyData_set_enabled(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (RTEST(newvalue)) {
        bd->enabled = true;
        return Qtrue;
    } else {
        bd->enabled = false;
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_set_position(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    Vector2 *v = VALUE2Vector2(newvalue);
    wrap->physics_body_data->position = *v;
    return wrap->position;
}

static VALUE erl_PhysicsBodyData_set_velocity(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    Vector2 *v = VALUE2Vector2(newvalue);
    wrap->physics_body_data->velocity = *v;
    return wrap->velocity;
}

static VALUE erl_PhysicsBodyData_set_force(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    Vector2 *v = VALUE2Vector2(newvalue);
    wrap->physics_body_data->force = *v;
    return wrap->force;
}

static VALUE erl_PhysicsBodyData_set_angularVelocity(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->angularVelocity = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->angularVelocity);
}

static VALUE erl_PhysicsBodyData_set_torque(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->torque = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->torque);
}

static VALUE erl_PhysicsBodyData_set_orient(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->orient = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->orient);
}

static VALUE erl_PhysicsBodyData_set_inertia(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->inertia = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->inertia);
}

static VALUE erl_PhysicsBodyData_set_inverseInertia(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->inverseInertia = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->inverseInertia);
}

static VALUE erl_PhysicsBodyData_set_mass(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->mass = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->mass);
}

static VALUE erl_PhysicsBodyData_set_inverseMass(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->inverseMass = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->inverseMass);
}

static VALUE erl_PhysicsBodyData_set_staticFriction(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->staticFriction = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->staticFriction);
}

static VALUE erl_PhysicsBodyData_set_dynamicFriction(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->dynamicFriction = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->dynamicFriction);
}

static VALUE erl_PhysicsBodyData_set_restitution(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    bd->restitution = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)bd->restitution);
}

static VALUE erl_PhysicsBodyData_set_useGravity(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (RTEST(newvalue)) {
        bd->useGravity = true;
        return Qtrue;
    } else {
        bd->useGravity = false;
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_set_isGrounded(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (RTEST(newvalue)) {
        bd->isGrounded = true;
        return Qtrue;
    } else {
        bd->isGrounded = false;
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_set_freezeOrient(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(self);
    if (RTEST(newvalue)) {
        bd->freezeOrient = true;
        return Qtrue;
    } else {
        bd->freezeOrient = false;
        return Qfalse;
    }
}

static VALUE erl_PhysicsBodyData_set_shape(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsBodyDataWrap *wrap = VALUE2PhysicsBodyDataWrap(self);
    rb_funcall(wrap->shape, erl_copy_id, 1, newvalue);
    return wrap->shape;
}

/*******************************************************************/

void Init_easy_raylib_physac_struct_physics_body_data(void)
{
    erl_PhysicsBodyData_keyword_ids[ 0] = erl_id_id;
    erl_PhysicsBodyData_keyword_ids[ 1] = erl_enabled_id;
    erl_PhysicsBodyData_keyword_ids[ 2] = erl_position_id;
    erl_PhysicsBodyData_keyword_ids[ 3] = erl_velocity_id;
    erl_PhysicsBodyData_keyword_ids[ 4] = erl_force_id;

    erl_PhysicsBodyData_keyword_ids[ 5] = erl_angularVelocity_id;
    erl_PhysicsBodyData_keyword_ids[ 6] = erl_torque_id;
    erl_PhysicsBodyData_keyword_ids[ 7] = erl_orient_id;
    erl_PhysicsBodyData_keyword_ids[ 8] = erl_inertia_id;
    erl_PhysicsBodyData_keyword_ids[ 9] = erl_inverseInertia_id;
    erl_PhysicsBodyData_keyword_ids[10] = erl_mass_id;
    erl_PhysicsBodyData_keyword_ids[11] = erl_inverseMass_id;
    erl_PhysicsBodyData_keyword_ids[12] = erl_staticFriction_id;
    erl_PhysicsBodyData_keyword_ids[13] = erl_dynamicFriction_id;
    erl_PhysicsBodyData_keyword_ids[14] = erl_restitution_id;

    erl_PhysicsBodyData_keyword_ids[15] = erl_useGravity_id;
    erl_PhysicsBodyData_keyword_ids[16] = erl_isGrounded_id;
    erl_PhysicsBodyData_keyword_ids[17] = erl_freezeOrient_id;
    erl_PhysicsBodyData_keyword_ids[18] = erl_shape_id;

    CLASS_TMPL_BASIC_DEFS(PhysicsBodyData);

    rb_define_method(mRaylib_cPhysicsBodyData, "initialize", erl_PhysicsBodyData_initialize, -1);

    rb_define_method(mRaylib_cPhysicsBodyData, "id",       erl_PhysicsBodyData_get_id,       0);
    rb_define_method(mRaylib_cPhysicsBodyData, "enabled",  erl_PhysicsBodyData_get_enabled,  0);
    rb_define_method(mRaylib_cPhysicsBodyData, "position", erl_PhysicsBodyData_get_position, 0);
    rb_define_method(mRaylib_cPhysicsBodyData, "velocity", erl_PhysicsBodyData_get_velocity, 0);
    rb_define_method(mRaylib_cPhysicsBodyData, "force",    erl_PhysicsBodyData_get_force,    0);

    rb_define_method(mRaylib_cPhysicsBodyData, "angularVelocity", erl_PhysicsBodyData_get_angularVelocity, 0);
    rb_define_method(mRaylib_cPhysicsBodyData, "torque",          erl_PhysicsBodyData_get_torque,          0);
    rb_define_method(mRaylib_cPhysicsBodyData, "orient",          erl_PhysicsBodyData_get_orient,          0);
    rb_define_method(mRaylib_cPhysicsBodyData, "inertia",         erl_PhysicsBodyData_get_inertia,         0);
    rb_define_method(mRaylib_cPhysicsBodyData, "inverseInertia",  erl_PhysicsBodyData_get_inverseInertia,  0);
    rb_define_method(mRaylib_cPhysicsBodyData, "mass",            erl_PhysicsBodyData_get_mass,            0);
    rb_define_method(mRaylib_cPhysicsBodyData, "inverseMass",     erl_PhysicsBodyData_get_inverseMass,     0);
    rb_define_method(mRaylib_cPhysicsBodyData, "staticFriction",  erl_PhysicsBodyData_get_staticFriction,  0);
    rb_define_method(mRaylib_cPhysicsBodyData, "dynamicFriction", erl_PhysicsBodyData_get_dynamicFriction, 0);
    rb_define_method(mRaylib_cPhysicsBodyData, "restitution",     erl_PhysicsBodyData_get_restitution,     0);

    rb_define_method(mRaylib_cPhysicsBodyData, "useGravity",   erl_PhysicsBodyData_get_useGravity,   0);
    rb_define_method(mRaylib_cPhysicsBodyData, "isGrounded",   erl_PhysicsBodyData_get_isGrounded,   0);
    rb_define_method(mRaylib_cPhysicsBodyData, "freezeOrient", erl_PhysicsBodyData_get_freezeOrient, 0);
    rb_define_method(mRaylib_cPhysicsBodyData, "shape",        erl_PhysicsBodyData_get_shape,        0);

    rb_define_method(mRaylib_cPhysicsBodyData, "id=",       erl_PhysicsBodyData_set_id,       1);
    rb_define_method(mRaylib_cPhysicsBodyData, "enabled=",  erl_PhysicsBodyData_set_enabled,  1);
    rb_define_method(mRaylib_cPhysicsBodyData, "position=", erl_PhysicsBodyData_set_position, 1);
    rb_define_method(mRaylib_cPhysicsBodyData, "velocity=", erl_PhysicsBodyData_set_velocity, 1);
    rb_define_method(mRaylib_cPhysicsBodyData, "force=",    erl_PhysicsBodyData_set_force,    1);

    rb_define_method(mRaylib_cPhysicsBodyData, "angularVelocity=", erl_PhysicsBodyData_set_angularVelocity, 1);
    rb_define_method(mRaylib_cPhysicsBodyData, "torque=",          erl_PhysicsBodyData_set_torque,          1);
    rb_define_method(mRaylib_cPhysicsBodyData, "orient=",          erl_PhysicsBodyData_set_orient,          1);
    rb_define_method(mRaylib_cPhysicsBodyData, "inertia=",         erl_PhysicsBodyData_set_inertia,         1);
    rb_define_method(mRaylib_cPhysicsBodyData, "inverseInertia=",  erl_PhysicsBodyData_set_inverseInertia,  1);
    rb_define_method(mRaylib_cPhysicsBodyData, "mass=",            erl_PhysicsBodyData_set_mass,            1);
    rb_define_method(mRaylib_cPhysicsBodyData, "inverseMass=",     erl_PhysicsBodyData_set_inverseMass,     1);
    rb_define_method(mRaylib_cPhysicsBodyData, "staticFriction=",  erl_PhysicsBodyData_set_staticFriction,  1);
    rb_define_method(mRaylib_cPhysicsBodyData, "dynamicFriction=", erl_PhysicsBodyData_set_dynamicFriction, 1);
    rb_define_method(mRaylib_cPhysicsBodyData, "restitution=",     erl_PhysicsBodyData_set_restitution,     1);

    rb_define_method(mRaylib_cPhysicsBodyData, "useGravity=",   erl_PhysicsBodyData_set_useGravity,   1);
    rb_define_method(mRaylib_cPhysicsBodyData, "isGrounded=",   erl_PhysicsBodyData_set_isGrounded,   1);
    rb_define_method(mRaylib_cPhysicsBodyData, "freezeOrient=", erl_PhysicsBodyData_set_freezeOrient, 1);
    rb_define_method(mRaylib_cPhysicsBodyData, "shape=",        erl_PhysicsBodyData_set_shape,        1);
}
