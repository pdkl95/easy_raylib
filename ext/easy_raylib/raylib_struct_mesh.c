#include "easy_raylib.h"

#ifndef MAX_MESH_VERTEX_BUFFERS
#if SUPPORT_GPU_SKINNING
    #define MAX_MESH_VERTEX_BUFFERS 9
#else
    #define MAX_MESH_VERTEX_BUFFERS 7
#endif
#endif

VALUE mRaylib_cMesh;

#define MESH_KEYWORD_COUNT 16
ID erl_Mesh_keyword_ids[MESH_KEYWORD_COUNT];

static VALUE erl_Mesh_set_vertexCount(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_triangleCount(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_vertices(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_texcoords(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_texcoords2(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_normals(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_tangents(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_colors(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_indices(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_boneCount(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_boneIndices(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_boneWeights(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_animVertices(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_animNormals(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_vaoId(VALUE self, VALUE newvalue);
static VALUE erl_Mesh_set_vboId(VALUE self, VALUE newvalue);

class_writer_func erl_Mesh_writer_func[] = {
    erl_Mesh_set_vertexCount,
    erl_Mesh_set_triangleCount,
    erl_Mesh_set_vertices,
    erl_Mesh_set_texcoords,
    erl_Mesh_set_texcoords2,
    erl_Mesh_set_normals,
    erl_Mesh_set_tangents,
    erl_Mesh_set_colors,
    erl_Mesh_set_indices,
    erl_Mesh_set_boneCount,
    erl_Mesh_set_boneIndices,
    erl_Mesh_set_boneWeights,
    erl_Mesh_set_animVertices,
    erl_Mesh_set_animNormals,
    erl_Mesh_set_vaoId,
    erl_Mesh_set_vboId
};

RUBY_REFERENCES(MeshWrap_refs) = {
    RUBY_REF_EDGE(MeshWrap, vertices),
    RUBY_REF_EDGE(MeshWrap, texcoords),
    RUBY_REF_EDGE(MeshWrap, texcoords2),
    RUBY_REF_EDGE(MeshWrap, normals),
    RUBY_REF_EDGE(MeshWrap, tangents),
    RUBY_REF_EDGE(MeshWrap, colors),
    RUBY_REF_EDGE(MeshWrap, indices),
    RUBY_REF_EDGE(MeshWrap, boneIndices),
    RUBY_REF_EDGE(MeshWrap, boneWeights),
    RUBY_REF_EDGE(MeshWrap, animVertices),
    RUBY_REF_EDGE(MeshWrap, animNormals),
    RUBY_REF_EDGE(MeshWrap, vboId),
    RUBY_REF_END
};

static void erl_Mesh_free(void *ptr)
{
    MeshWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->mesh);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_Mesh_type = {
    .wrap_struct_name = "Mesh",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MeshWrap_refs),
        .dfree = erl_Mesh_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_Mesh_wraponly_type = {
    .wrap_struct_name = "MeshWrapOnly",
    .parent = &erl_Mesh_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MeshWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Mesh_setup_internal_object_refs(MeshWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->vertices,     CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->vertices, &wrap->mesh->vertexCount, 3, self));
    RB_OBJ_WRITE(self, &wrap->texcoords,    CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->texcoords, &wrap->mesh->vertexCount, 2, self));
    RB_OBJ_WRITE(self, &wrap->texcoords2,   CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->texcoords2, &wrap->mesh->vertexCount, 2, self));
    RB_OBJ_WRITE(self, &wrap->normals,      CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->normals, &wrap->mesh->vertexCount, 3, self));
    RB_OBJ_WRITE(self, &wrap->tangents,     CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->tangents, &wrap->mesh->vertexCount, 4, self));
    RB_OBJ_WRITE(self, &wrap->colors,       CArray_UnsignedChar_wrap_indirect_count_indirect_mult(&wrap->mesh->colors, &wrap->mesh->vertexCount, 4, self));
    RB_OBJ_WRITE(self, &wrap->indices,      CArray_UnsignedShort_wrap_indirect_count_indirect_mult(&wrap->mesh->indices, &wrap->mesh->vertexCount, 3, self));
    RB_OBJ_WRITE(self, &wrap->boneIndices,  CArray_UnsignedChar_wrap_indirect_count_indirect_mult(&wrap->mesh->boneIndices, &wrap->mesh->vertexCount, 4, self));
    RB_OBJ_WRITE(self, &wrap->boneWeights,  CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->boneWeights, &wrap->mesh->vertexCount, 4, self));
    RB_OBJ_WRITE(self, &wrap->animVertices, CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->animVertices, &wrap->mesh->vertexCount, 3, self));
    RB_OBJ_WRITE(self, &wrap->animNormals,  CArray_Float_wrap_indirect_count_indirect_mult(&wrap->mesh->animNormals, &wrap->mesh->vertexCount, 3, self));
    RB_OBJ_WRITE(self, &wrap->vboId,        CArray_UnsignedInt_wrap_indirect(&wrap->mesh->vboId, MAX_MESH_VERTEX_BUFFERS, self));
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(Mesh, mesh);

bool has_Mesh_getters(VALUE obj)
{
    for (int i=0; i<MESH_KEYWORD_COUNT; i++) {
        if (!rb_respond_to(obj, erl_Mesh_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static inline void check_init_array_maxlen(int length)
{
    if (length > MESH_KEYWORD_COUNT) {
        rb_raise(rb_eArgError, "To many args (max == %d)", MESH_KEYWORD_COUNT);
    }
}

static void init_args(VALUE self, MeshWrap *wrap, int argc, VALUE *argv)
{
    Mesh *pself = wrap->mesh;

    for (int i=0; i<argc; i++) {
        VALUE arg = argv[i];
        //printf("init_arg[%d]: ", i); fflush(stdout); rb_p(arg);

        switch (i) {
        case 0: // vertexCount
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->vertexCount = 0;
            } else {
                pself->vertexCount = NUM2INT(arg);
            }
            break;

        case 1: // triangleCount
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->triangleCount = 0;
            } else {
                pself->triangleCount = NUM2INT(arg);
            }
            break;

        case 2: // vertices
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_vertices(self, arg);
            }
            break;

        case 3: // texcoords
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_texcoords(self, arg);
            }
            break;

        case 4: // texcoords2
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_texcoords(self, arg);
            }
            break;

        case 5: // normals
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_normals(self, arg);
            }
            break;

        case 6: // tangents
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_tangents(self, arg);
            }
            break;

        case 7: // colors
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_colors(self, arg);
            }
            break;

        case 8: // indices
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_indices(self, arg);
            }
            break;

        case 9: // boneCount
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->boneCount = 0;
            } else {
                pself->boneCount = NUM2INT(arg);
            }
            break;

        case 10: // boneIndices
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_boneIndices(self, arg);
            }
            break;

        case 11: // boneWeights
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_boneWeights(self, arg);
            }
            break;

        case 12: // animVertices
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_animVertices(self, arg);
            }
            break;

        case 13: // animNormals
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_animNormals(self, arg);
            }
            break;

        case 14: // vaoId
            if (RB_NIL_OR_UNDEF_P(arg)) {
                pself->vaoId = 0;
            } else {
                pself->vaoId = NUM2UINT(arg);
            }
            break;

        case 15: // vboId
            if (!RB_NIL_OR_UNDEF_P(arg)) {
                erl_Mesh_set_vboId(self, arg);
            }
            break;
        }
    }
}

static void init_from_array(VALUE self, MeshWrap *wrap, VALUE array)
{
    VALUE args[MESH_KEYWORD_COUNT];
    int len = rb_array_len(array);
    check_init_array_maxlen(len);
    for (int i=0; i<len; i++) {
        args[i] = rb_ary_entry(array, i);
    }
    init_args(self, wrap, len, args);
}

static VALUE erl_Mesh_initialize(int argc, VALUE *argv, VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);

    VALUE splat = Qnil;
    VALUE opt = Qnil;
    VALUE args[MESH_KEYWORD_COUNT] = {0};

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

            for (int i=0; i<MESH_KEYWORD_COUNT; i++) {
                if (rb_respond_to(first, erl_Mesh_keyword_ids[i])) {
                    args[argcount++] = rb_funcall(first, erl_Mesh_keyword_ids[i], 0);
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
        int numkwargs = rb_get_kwargs(opt, erl_Mesh_keyword_ids, 0, MESH_KEYWORD_COUNT, args);
        init_args(self, wrap, numkwargs, args);
    }

    return self;
}

static VALUE erl_Mesh_get_vertexCount(VALUE self)
{
    Mesh *m = VALUE2Mesh(self);
    return INT2NUM(m->vertexCount);
}

static VALUE erl_Mesh_get_triangleCount(VALUE self)
{
    Mesh *m = VALUE2Mesh(self);
    return INT2NUM(m->triangleCount);
}

static VALUE erl_Mesh_get_boneCount(VALUE self)
{
    Mesh *m = VALUE2Mesh(self);
    return INT2NUM(m->boneCount);
}

static VALUE erl_Mesh_get_vertices(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->vertices;
}

static VALUE erl_Mesh_get_texcoords(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->texcoords;
}

static VALUE erl_Mesh_get_texcoords2(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->texcoords2;
}

static VALUE erl_Mesh_get_normals(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->normals;
}

static VALUE erl_Mesh_get_tangents(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->tangents;
}

static VALUE erl_Mesh_get_colors(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->colors;
}

static VALUE erl_Mesh_get_indices(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->indices;
}

static VALUE erl_Mesh_get_boneIndices(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->boneIndices;
}

static VALUE erl_Mesh_get_boneWeights(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->boneWeights;
}

static VALUE erl_Mesh_get_animVertices(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->animVertices;
}

static VALUE erl_Mesh_get_animNormals(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->animNormals;
}

static VALUE erl_Mesh_get_vaoId(VALUE self)
{
    Mesh *mesh = VALUE2Mesh(self);
    return UINT2NUM(mesh->vaoId);
}

static VALUE erl_Mesh_get_vboId(VALUE self)
{
    MeshWrap *wrap = VALUE2MeshWrap(self);
    return wrap->vboId;
}

static VALUE erl_Mesh_set_vertexCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Mesh *m = VALUE2Mesh(self);
    m->vertexCount = NUM2INT(newvalue);
    return INT2NUM(m->vertexCount);
}

static VALUE erl_Mesh_set_triangleCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Mesh *m = VALUE2Mesh(self);
    m->triangleCount = NUM2INT(newvalue);
    return INT2NUM(m->triangleCount);
}

static VALUE erl_Mesh_set_boneCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Mesh *m = VALUE2Mesh(self);
    m->boneCount = NUM2INT(newvalue);
    return INT2NUM(m->boneCount);
}

static VALUE erl_Mesh_set_vertices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->vertices, CArray_Float_assign_pointer(newvalue, &wrap->mesh->vertices, 3, CARRAY_TYPE_FLOAT, self));
    return wrap->vertices;
}

static VALUE erl_Mesh_set_texcoords(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->texcoords, CArray_Float_assign_pointer(newvalue, &wrap->mesh->texcoords, 2, CARRAY_TYPE_FLOAT, self));
    return wrap->texcoords;
}

static VALUE erl_Mesh_set_texcoords2(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->texcoords2, CArray_Float_assign_pointer(newvalue, &wrap->mesh->texcoords2, 2, CARRAY_TYPE_FLOAT, self));
    return wrap->texcoords2;
}

static VALUE erl_Mesh_set_normals(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->normals, CArray_Float_assign_pointer(newvalue, &wrap->mesh->normals, 3, CARRAY_TYPE_FLOAT, self));
    return wrap->normals;
}

static VALUE erl_Mesh_set_tangents(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->tangents, CArray_Float_assign_pointer(newvalue, &wrap->mesh->tangents, 4, CARRAY_TYPE_FLOAT, self));
    return wrap->tangents;
}

static VALUE erl_Mesh_set_colors(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->colors, CArray_UnsignedChar_assign_pointer(newvalue, &wrap->mesh->colors, 4, CARRAY_TYPE_UNSIGNED_CHAR, self));
    return wrap->colors;
}

static VALUE erl_Mesh_set_indices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->indices, CArray_UnsignedShort_assign_pointer(newvalue, &wrap->mesh->indices, 3, CARRAY_TYPE_UNSIGNED_SHORT, self));
    return wrap->indices;
}

static VALUE erl_Mesh_set_boneIndices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->boneIndices, CArray_UnsignedChar_assign_pointer(newvalue, &wrap->mesh->boneIndices, 4, CARRAY_TYPE_UNSIGNED_CHAR, self));
    return wrap->boneIndices;
}

static VALUE erl_Mesh_set_boneWeights(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->boneWeights, CArray_Float_assign_pointer(newvalue, &wrap->mesh->boneWeights, 4, CARRAY_TYPE_FLOAT, self));
    return wrap->boneWeights;
}

static VALUE erl_Mesh_set_animVertices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->animVertices, CArray_Float_assign_pointer(newvalue, &wrap->mesh->animVertices, 3, CARRAY_TYPE_FLOAT, self));
    return wrap->animVertices;
}

static VALUE erl_Mesh_set_animNormals(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->animNormals, CArray_Float_assign_pointer(newvalue, &wrap->mesh->animNormals, 3, CARRAY_TYPE_FLOAT, self));
    return wrap->animNormals;
}

static VALUE erl_Mesh_set_vaoId(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Mesh *m = VALUE2Mesh(self);
    m->vaoId = NUM2UINT(newvalue);
    return UINT2NUM(m->vaoId);
}

static VALUE erl_Mesh_set_vboId(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MeshWrap *wrap = VALUE2MeshWrap(self);
    RB_OBJ_WRITE(self, &wrap->vboId, CArray_UnsignedInt_assign_pointer(newvalue, &wrap->mesh->vboId, 3, CARRAY_TYPE_UNSIGNED_INT, self));
    return wrap->vboId;
}

static VALUE erl_Mesh_upload_bang(VALUE self, VALUE dynamic)
{
    erl_check_frozen(self);
    Mesh *m = VALUE2Mesh(self);
    UploadMesh(m, RTEST(dynamic));
    return self;
}

static VALUE erl_Mesh_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Mesh *m = VALUE2Mesh(self);
    UnloadMesh(*m);
    return Qnil;
}

static VALUE erl_Mesh_draw_bang(VALUE self, VALUE material, VALUE transform)
{
    Mesh *pmesh = VALUE2Mesh(self);
    Material *pmaterial = VALUE2Material(material);
    Matrix *ptransform = VALUE2Matrix(transform);
    DrawMesh(*pmesh, *pmaterial, *ptransform);
    return self;
}

static VALUE erl_Mesh_to_model(VALUE self)
{
    Mesh *m = VALUE2Mesh(self);

    return Model2VALUE(LoadModelFromMesh(*m));
}

static VALUE erl_Mesh_get_bounding_box(VALUE self)
{
    Mesh *m = VALUE2Mesh(self);
    return BoundingBox2VALUE(GetMeshBoundingBox(*m));
}

static VALUE erl_Mesh_gen_tangents_bang(VALUE self)
{
    Mesh *m = VALUE2Mesh(self);
    GenMeshTangents(m);
    return self;
}

static VALUE erl_Mesh_export(VALUE self, VALUE fileName)
{
    Mesh *m = VALUE2Mesh(self);
    if (ExportMesh(*m, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

void Init_easy_raylib_raylib_struct_mesh(void)
{
    erl_Mesh_keyword_ids[ 0] = erl_vertexCount_id;
    erl_Mesh_keyword_ids[ 1] = erl_triangleCount_id;
    erl_Mesh_keyword_ids[ 2] = erl_vertices_id;
    erl_Mesh_keyword_ids[ 3] = erl_texcoords_id;

    erl_Mesh_keyword_ids[ 4] = erl_texcoords_id;
    erl_Mesh_keyword_ids[ 5] = erl_normals_id;
    erl_Mesh_keyword_ids[ 6] = erl_tangents_id;
    erl_Mesh_keyword_ids[ 7] = erl_colors_id;

    erl_Mesh_keyword_ids[ 8] = erl_indices_id;
    erl_Mesh_keyword_ids[ 9] = erl_boneCount_id;
    erl_Mesh_keyword_ids[10] = erl_boneIndices_id;
    erl_Mesh_keyword_ids[11] = erl_boneWeights_id;

    erl_Mesh_keyword_ids[12] = erl_animVertices_id;
    erl_Mesh_keyword_ids[13] = erl_animNormals_id;
    erl_Mesh_keyword_ids[14] = erl_vaoId_id;
    erl_Mesh_keyword_ids[15] = erl_vboId_id;

    CLASS_TMPL_BASIC_DEFS(Mesh);

    rb_define_method(mRaylib_cMesh, "initialize",  erl_Mesh_initialize, -1);

    rb_define_method(mRaylib_cMesh, "vertexCount",  erl_Mesh_get_vertexCount, 0);
    rb_define_method(mRaylib_cMesh, "triangleCount",  erl_Mesh_get_triangleCount, 0);
    rb_define_method(mRaylib_cMesh, "boneCount",  erl_Mesh_get_boneCount, 0);

    rb_define_method(mRaylib_cMesh, "vertices",  erl_Mesh_get_vertices, 0);
    rb_define_method(mRaylib_cMesh, "texcoords",  erl_Mesh_get_texcoords, 0);
    rb_define_method(mRaylib_cMesh, "texcoords2",  erl_Mesh_get_texcoords2, 0);
    rb_define_method(mRaylib_cMesh, "normals",  erl_Mesh_get_normals, 0);
    rb_define_method(mRaylib_cMesh, "tangents",  erl_Mesh_get_tangents, 0);
    rb_define_method(mRaylib_cMesh, "colors",  erl_Mesh_get_colors, 0);
    rb_define_method(mRaylib_cMesh, "indices",  erl_Mesh_get_indices, 0);
    rb_define_method(mRaylib_cMesh, "boneIndices",  erl_Mesh_get_boneIndices, 0);
    rb_define_method(mRaylib_cMesh, "boneWeights",  erl_Mesh_get_boneWeights, 0);
    rb_define_method(mRaylib_cMesh, "animVertices",  erl_Mesh_get_animVertices, 0);
    rb_define_method(mRaylib_cMesh, "animNormals",  erl_Mesh_get_animNormals, 0);
    rb_define_method(mRaylib_cMesh, "vaoId",  erl_Mesh_get_vaoId, 0);
    rb_define_method(mRaylib_cMesh, "vboId",  erl_Mesh_get_vboId, 0);

    rb_define_method(mRaylib_cMesh, "vertices=",  erl_Mesh_set_vertices, 1);
    rb_define_method(mRaylib_cMesh, "texcoords=",  erl_Mesh_set_texcoords, 1);
    rb_define_method(mRaylib_cMesh, "texcoords2=",  erl_Mesh_set_texcoords2, 1);
    rb_define_method(mRaylib_cMesh, "normals=",  erl_Mesh_set_normals, 1);
    rb_define_method(mRaylib_cMesh, "tangents=",  erl_Mesh_set_tangents, 1);
    rb_define_method(mRaylib_cMesh, "colors=",  erl_Mesh_set_colors, 1);
    rb_define_method(mRaylib_cMesh, "indices=",  erl_Mesh_set_indices, 1);
    rb_define_method(mRaylib_cMesh, "boneIndices=",  erl_Mesh_set_boneIndices, 1);
    rb_define_method(mRaylib_cMesh, "boneWeights=",  erl_Mesh_set_boneWeights, 1);
    rb_define_method(mRaylib_cMesh, "animVertices=",  erl_Mesh_set_animVertices, 1);
    rb_define_method(mRaylib_cMesh, "animNormals=",  erl_Mesh_set_animNormals, 1);
    rb_define_method(mRaylib_cMesh, "vaoId=",  erl_Mesh_set_vaoId, 1);
    rb_define_method(mRaylib_cMesh, "vboId=",  erl_Mesh_set_vboId, 1);

    rb_define_method(mRaylib_cMesh, "vertexCount=", erl_Mesh_set_vertexCount, 1);
    rb_define_method(mRaylib_cMesh, "triangleCount=", erl_Mesh_set_triangleCount, 1);
    rb_define_method(mRaylib_cMesh, "boneCount=", erl_Mesh_set_boneCount, 1);

    rb_define_method(mRaylib_cMesh, "upload!", erl_Mesh_upload_bang, 1);
    rb_define_method(mRaylib_cMesh, "unload!", erl_Mesh_unload_bang, 0);
    rb_define_method(mRaylib_cMesh, "draw!", erl_Mesh_draw_bang, 2);

    rb_define_method(mRaylib_cMesh, "to_model", erl_Mesh_to_model, 0);

    rb_define_method(mRaylib_cMesh, "get_bounding_box", erl_Mesh_get_bounding_box, 0);
    rb_define_method(mRaylib_cMesh, "gen_tangents!", erl_Mesh_gen_tangents_bang, 0);

    rb_define_method(mRaylib_cMesh, "export", erl_Mesh_export, 1);
}
