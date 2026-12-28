#include "easy_raylib.h"

VALUE mRaylib_cPhysicsVertexData;

ID erl_PhysicsVertexData_keyword_ids[3];

static VALUE erl_PhysicsVertexData_set_vertexCount(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsVertexData_set_positions(VALUE self, VALUE newvalue);
static VALUE erl_PhysicsVertexData_set_normals(VALUE self, VALUE newvalue);

class_writer_func erl_PhysicsVertexData_writer_func[] = {
    erl_PhysicsVertexData_set_vertexCount,
    erl_PhysicsVertexData_set_positions,
    erl_PhysicsVertexData_set_normals
};

RUBY_REFERENCES(PhysicsVertexDataWrap_refs) = {
    RUBY_REF_EDGE(PhysicsVertexDataWrap, positions),
    RUBY_REF_EDGE(PhysicsVertexDataWrap, normals),
    RUBY_REF_END
};

static void erl_PhysicsVertexData_free(void *ptr)
{
    PhysicsVertexDataWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->physics_vertex_data);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_PhysicsVertexData_type = {
    .wrap_struct_name = "PhysicsVertexData",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(PhysicsVertexDataWrap_refs),
        .dfree = erl_PhysicsVertexData_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

const rb_data_type_t erl_PhysicsVertexData_wraponly_type = {
    .wrap_struct_name = "PhysicsVertexDataWrapOnly",
    .parent = &erl_PhysicsVertexData_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(PhysicsVertexDataWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

static void PhysicsVertexData_setup_internal_object_refs(PhysicsVertexDataWrap *wrap, VALUE self)
{
    wrap->positions = CArray_Vector2_wrap(wrap->physics_vertex_data->positions, PHYSAC_MAX_VERTICES, self);
    wrap->normals   = CArray_Vector2_wrap(wrap->physics_vertex_data->normals,   PHYSAC_MAX_VERTICES, self);
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(PhysicsVertexData, physics_vertex_data);

bool has_PhysicsVertexData_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_vertexCount_id)
        && rb_respond_to(obj, erl_positions_id)
        && rb_respond_to(obj, erl_normals_id);
}

static VALUE erl_PhysicsVertexData_initialize(int argc, VALUE *argv, VALUE self)
{
    PhysicsVertexData *vself = VALUE2PhysicsVertexData(self);

    VALUE kwargs[4];
    VALUE vertexCount = Qnil;
    VALUE positions = Qnil;
    VALUE normals = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &vertexCount, &positions, &normals, &opt);

    if ((positions == Qnil) && (normals == Qnil)) {
        if (!NIL_P(vertexCount)) {
            VALUE in = vertexCount;
            if (has_PhysicsVertexData_getters(in)) {
                vertexCount = rb_funcall(in, erl_vertexCount_id, 0);
                positions   = rb_funcall(in, erl_positions_id, 0);
                normals     = rb_funcall(in, erl_normals_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 Numeric entries (vertexCount, positions, normals)");
                }

                vertexCount = rb_ary_entry(in, 0);
                positions   = rb_ary_entry(in, 1);
                normals     = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with PhysicsVertexData getters (vertexCount, positions, normals) or 3 Numeric (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_PhysicsVertexData_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { vertexCount = kwargs[0]; }
        if (kwargs[1] != Qundef) { positions   = kwargs[1]; }
        if (kwargs[2] != Qundef) { normals     = kwargs[2]; }
    }

    if (vertexCount == Qnil) {
        vself->vertexCount = 0;
    } else {
        vself->vertexCount = NUM2UINT(vertexCount);
    }

    if (positions != Qnil) {
        erl_PhysicsVertexData_set_positions(self, positions);
    }

    if (normals != Qnil) {
        erl_PhysicsVertexData_set_normals(self, normals);
    }

    return self;
}

static VALUE erl_PhysicsVertexData_get_vertexCount(VALUE self)
{
    PhysicsVertexData *v = VALUE2PhysicsVertexData(self);
    return UINT2NUM(v->vertexCount);
}

static VALUE erl_PhysicsVertexData_get_positions(VALUE self)
{
    PhysicsVertexDataWrap *wrap = VALUE2PhysicsVertexDataWrap(self);
    return wrap->positions;
}

static VALUE erl_PhysicsVertexData_get_normals(VALUE self)
{
    PhysicsVertexDataWrap *wrap = VALUE2PhysicsVertexDataWrap(self);
    return wrap->normals;
}

static VALUE erl_PhysicsVertexData_set_vertexCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsVertexData *v = VALUE2PhysicsVertexData(self);
    v->vertexCount = NUM2UINT(newvalue);
    return UINT2NUM(v->vertexCount);
}

static VALUE erl_PhysicsVertexData_set_positions(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsVertexDataWrap *wrap = VALUE2PhysicsVertexDataWrap(self);
    int count = PHYSAC_MAX_VERTICES;
    Vector2 *p = erl_gather_Vector2_array(newvalue, &count);
    if (count > PHYSAC_MAX_VERTICES) { count = PHYSAC_MAX_VERTICES; }
    for (int i=0; i<count; i++) {
        wrap->physics_vertex_data->positions[i] = p[i];
    }
    return wrap->positions;
}

static VALUE erl_PhysicsVertexData_set_normals(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    PhysicsVertexDataWrap *wrap = VALUE2PhysicsVertexDataWrap(self);
    int count = PHYSAC_MAX_VERTICES;
    Vector2 *p = erl_gather_Vector2_array(newvalue, &count);
    if (count > PHYSAC_MAX_VERTICES) { count = PHYSAC_MAX_VERTICES; }
    for (int i=0; i<count; i++) {
        wrap->physics_vertex_data->normals[i] = p[i];
    }
    return wrap->normals;
}

void Init_easy_raylib_physac_struct_physics_vertex_data(void)
{
    erl_PhysicsVertexData_keyword_ids[0] = erl_vertexCount_id;
    erl_PhysicsVertexData_keyword_ids[1] = erl_positions_id;
    erl_PhysicsVertexData_keyword_ids[2] = erl_normals_id;

    CLASS_TMPL_BASIC_DEFS(PhysicsVertexData);

    rb_define_method(mRaylib_cPhysicsVertexData, "initialize", erl_PhysicsVertexData_initialize, -1);

    rb_define_method(mRaylib_cPhysicsVertexData, "vertexCount", erl_PhysicsVertexData_get_vertexCount, 0);
    rb_define_method(mRaylib_cPhysicsVertexData, "positions",   erl_PhysicsVertexData_get_positions,   0);
    rb_define_method(mRaylib_cPhysicsVertexData, "normals",     erl_PhysicsVertexData_get_normals,     0);

    rb_define_method(mRaylib_cPhysicsVertexData, "vertexCount=", erl_PhysicsVertexData_set_vertexCount, 1);
    rb_define_method(mRaylib_cPhysicsVertexData, "positions=",   erl_PhysicsVertexData_set_positions,   1);
    rb_define_method(mRaylib_cPhysicsVertexData, "normals=",     erl_PhysicsVertexData_set_normals,     1);
}
