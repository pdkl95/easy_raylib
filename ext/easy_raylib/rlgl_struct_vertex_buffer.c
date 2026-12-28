#include "easy_raylib.h"

VALUE mRaylib_crlVertexBuffer;

#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33)
# define RLVERTEX_BUFFER_FIELDS 8
#elif defined(GRAPHICS_API_OPENGL_ES2)
# define RLVERTEX_BUFFER_FIELDS 8
#else
# define RLVERTEX_BUFFER_FIELDS 7
#endif
    
ID erl_rlVertexBuffer_keyword_ids[RLVERTEX_BUFFER_FIELDS];

static VALUE erl_rlVertexBuffer_set_elementCount(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_vertices(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_texcoords(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_normals(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_colors(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_indices(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_vaoId(VALUE self, VALUE newvalue);
static VALUE erl_rlVertexBuffer_set_vboId(VALUE self, VALUE newvalue);

class_writer_func erl_rlVertexBuffer_writer_func[] = {
    erl_rlVertexBuffer_set_elementCount,
    erl_rlVertexBuffer_set_vertices,
    erl_rlVertexBuffer_set_texcoords,
    erl_rlVertexBuffer_set_normals,
    erl_rlVertexBuffer_set_colors,
    erl_rlVertexBuffer_set_indices,
    erl_rlVertexBuffer_set_vaoId,
    erl_rlVertexBuffer_set_vboId
};

RUBY_REFERENCES(rlVertexBufferWrap_refs) = {
    RUBY_REF_EDGE(rlVertexBufferWrap, vertices),
    RUBY_REF_EDGE(rlVertexBufferWrap, texcoords),
    RUBY_REF_EDGE(rlVertexBufferWrap, normals),
    RUBY_REF_EDGE(rlVertexBufferWrap, colors),
    RUBY_REF_EDGE(rlVertexBufferWrap, indices),
    RUBY_REF_EDGE(rlVertexBufferWrap, vboId),
    RUBY_REF_END
};

static void erl_rlVertexBuffer_free(void *ptr)
{
    rlVertexBufferWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->vertex_buffer);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_rlVertexBuffer_type = {
    .wrap_struct_name = "RLVertexBuffer",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(rlVertexBufferWrap_refs),
        .dfree = erl_rlVertexBuffer_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

const rb_data_type_t erl_rlVertexBuffer_wraponly_type = {
    .wrap_struct_name = "RLVertexBufferWrapOnly",
    .parent = &erl_rlVertexBuffer_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(rlVertexBufferWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

static void rlVertexBuffer_setup_internal_object_refs(rlVertexBufferWrap *wrap, VALUE self)
{
    wrap->vertices  = CArray_Float_wrap_indirect_count_indirect_mult(&wrap->vertex_buffer->vertices,  &wrap->vertex_buffer->elementCount, 12, self);
    wrap->texcoords = CArray_Float_wrap_indirect_count_indirect_mult(&wrap->vertex_buffer->texcoords, &wrap->vertex_buffer->elementCount, 8, self);
    wrap->normals   = CArray_Float_wrap_indirect_count_indirect_mult(&wrap->vertex_buffer->normals,   &wrap->vertex_buffer->elementCount, 12, self);
    wrap->colors = CArray_UnsignedChar_wrap_indirect_count_indirect_mult(&wrap->vertex_buffer->colors, &wrap->vertex_buffer->elementCount, 16, self);
#if defined(GRAPHICS_API_OPENGL_33)
    wrap->indices = CArray_UnsignedInt_wrap_indirect_count_indirect_mult(&wrap->vertex_buffer->indices, &wrap->vertex_buffer->elementCount, 6, self);
#endif
#if defined(GRAPHICS_API_OPENGL_ES2)
    wrap->indices = CArray_UnsignedShort_wrap_indirect_count_indirect_mult(&wrap->vertex_buffer->indices, &wrap->vertex_buffer->elementCount, 6, self);
#endif
    wrap->vboId = CArray_UnsignedInt_wrap_indirect((unsigned int **)&wrap->vertex_buffer->vboId, 5, self);
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(rlVertexBuffer, vertex_buffer);

bool has_rlVertexBuffer_getters(VALUE obj)
{
    for (int i=0; i<RLVERTEX_BUFFER_FIELDS; i++) {
        if (!rb_respond_to(obj, erl_rlVertexBuffer_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static VALUE erl_rlVertexBuffer_initialize(int argc, VALUE *argv, VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);

    VALUE kwargs[RLVERTEX_BUFFER_FIELDS];
    VALUE elementCount = Qnil;
    VALUE vertices = Qnil;
    VALUE texcoords = Qnil;
    VALUE normals = Qnil;
    VALUE colors = Qnil;
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
    VALUE indices = Qnil;
#endif
    VALUE vaoId = Qnil;
    VALUE vboId = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv,
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
                 "08:",
#else
                 "07:",
#endif
                 &elementCount, &vertices, &texcoords, &normals, &colors,
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
                 &indices,
#endif
                 &vaoId, &vboId, &opt);

    bool one_arg = (vertices == Qnil) && (texcoords == Qnil) && (normals == Qnil) && (colors == Qnil) && (vaoId == Qnil) && (vboId == Qnil);
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
    one_arg = one_arg && (indices == Qnil);
#endif

    if (one_arg) {
        if (!NIL_P(elementCount)) {
            VALUE in = elementCount;
            if (has_rlVertexBuffer_getters(in)) {
                int i = 0;
                elementCount = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
                vertices     = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
                texcoords    = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
                normals      = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
                colors       = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
                indices      = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
#endif
                vaoId        = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
                vboId        = rb_funcall(in, erl_rlVertexBuffer_keyword_ids[i++], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError,
                             "array is too short - expected %d entries (elementCount, vertices, texcoords, normals, colors,%s vaoId, vboId)",
                             RLVERTEX_BUFFER_FIELDS,
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
                             " indices,"
#else
                             ""
#endif
                    );
                }

                {
                    int i = 0;
                    elementCount = rb_ary_entry(in, i++);
                    vertices     = rb_ary_entry(in, i++);
                    texcoords    = rb_ary_entry(in, i++);
                    normals      = rb_ary_entry(in, i++);
                    colors       = rb_ary_entry(in, i++);
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
                    indices      = rb_ary_entry(in, i++);
#endif
                    vaoId        = rb_ary_entry(in, i++);
                    vboId        = rb_ary_entry(in, i++);
                }
            } else {
                rb_raise(rb_eTypeError,
                         "expected a %d-element array, an object with rlVertexBuffer getters (elementCount, vertices, texcoords, normals, colors,%s vaoId, vboId) or %d (optionally keyword) args",
                         RLVERTEX_BUFFER_FIELDS,
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
                         " indices,",
#else
                         "",
#endif
                         RLVERTEX_BUFFER_FIELDS);
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_rlVertexBuffer_keyword_ids, 0, 2, kwargs);
        int i = 0;
        if (kwargs[i] != Qundef) { elementCount = kwargs[i]; } ; i++;
        if (kwargs[i] != Qundef) { vertices     = kwargs[i]; } ; i++;
        if (kwargs[i] != Qundef) { texcoords    = kwargs[i]; } ; i++;
        if (kwargs[i] != Qundef) { normals      = kwargs[i]; } ; i++;
        if (kwargs[i] != Qundef) { colors       = kwargs[i]; } ; i++;
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
        if (kwargs[i] != Qundef) { indices      = kwargs[i]; } ; i++;
#endif
        if (kwargs[i] != Qundef) { vaoId        = kwargs[i]; } ; i++;
        if (kwargs[i] != Qundef) { vboId        = kwargs[i]; }
    }

    if (elementCount == Qnil) {
        wrap->vertex_buffer->elementCount = 0;
    } else {
        wrap->vertex_buffer->elementCount = NUM2INT(elementCount);
    }

    if (vertices != Qnil) {
        erl_rlVertexBuffer_set_vertices(self, vertices);
    }

    if (texcoords != Qnil) {
        erl_rlVertexBuffer_set_texcoords(self, texcoords);
    }

    if (normals != Qnil) {
        erl_rlVertexBuffer_set_normals(self, normals);
    }

    if (colors != Qnil) {
        erl_rlVertexBuffer_set_colors(self, colors);
    }

#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
    if (indices != Qnil) {
        erl_rlVertexBuffer_set_indices(self, indices);
    }
#endif

    if (vaoId == Qnil) {
        wrap->vertex_buffer->vaoId = 0;
    } else {
        wrap->vertex_buffer->vaoId = NUM2INT(vaoId);
    }

    if (vboId != Qnil) {
        erl_rlVertexBuffer_set_vboId(self, vboId);
    }

    return self;
}

static VALUE erl_rlVertexBuffer_get_elementCount(VALUE self)
{
    rlVertexBuffer *vb = VALUE2rlVertexBuffer(self);
    return INT2NUM(vb->elementCount);
}

static VALUE erl_rlVertexBuffer_get_vertices(VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    return wrap->vertices;
}

static VALUE erl_rlVertexBuffer_get_texcoords(VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    return wrap->texcoords;
}

static VALUE erl_rlVertexBuffer_get_normals(VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    return wrap->normals;
}

static VALUE erl_rlVertexBuffer_get_colors(VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    return wrap->colors;
}

#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
static VALUE erl_rlVertexBuffer_get_indices(VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    return wrap->indices;
}
#endif

static VALUE erl_rlVertexBuffer_get_vaoId(VALUE self)
{
    rlVertexBuffer *vb = VALUE2rlVertexBuffer(self);
    return UINT2NUM(vb->vaoId);
}

static VALUE erl_rlVertexBuffer_get_vboId(VALUE self)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    return wrap->vboId;
}

static VALUE erl_rlVertexBuffer_set_elementCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBuffer *vb = VALUE2rlVertexBuffer(self);
    vb->elementCount = NUM2INT(newvalue);
    return INT2NUM(vb->elementCount);
}

static VALUE erl_rlVertexBuffer_set_vertices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    wrap->vertices = CArray_Float_assign_pointer(newvalue, &wrap->vertex_buffer->vertices, 1, CARRAY_TYPE_FLOAT, self);
    return wrap->vertices;
}

static VALUE erl_rlVertexBuffer_set_texcoords(VALUE self, VALUE newvalue)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    wrap->texcoords = CArray_Float_assign_pointer(newvalue, &wrap->vertex_buffer->texcoords, 1, CARRAY_TYPE_FLOAT, self);
    return wrap->texcoords;
}

static VALUE erl_rlVertexBuffer_set_normals(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    wrap->normals = CArray_Float_assign_pointer(newvalue, &wrap->vertex_buffer->normals, 1, CARRAY_TYPE_FLOAT, self);
    return wrap->normals;
}

static VALUE erl_rlVertexBuffer_set_colors(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    wrap->colors = CArray_UnsignedChar_assign_pointer(newvalue, &wrap->vertex_buffer->colors, 1, CARRAY_TYPE_UNSIGNED_CHAR, self);
    return wrap->colors;
}
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33)
static VALUE erl_rlVertexBuffer_set_indices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    wrap->indices = CArray_UnsignedInt_assign_pointer(newvalue, &wrap->vertex_buffer->indices, 1, CARRAY_TYPE_UNSIGNED_INT, self);
    return wrap->indices;
}
#elif defined(GRAPHICS_API_OPENGL_ES2)
static VALUE erl_rlVertexBuffer_set_indices(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    wrap->indices = CArray_UnsignedShort_assign_pointer(newvalue, &wrap->vertex_buffer->indices, 1, CARRAY_TYPE_UNSIGNED_SHORT, self);
    return wrap->indices;
}
#endif
static VALUE erl_rlVertexBuffer_set_vaoId(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBuffer *vb = VALUE2rlVertexBuffer(self);
    vb->vaoId = NUM2UINT(newvalue);
    return UINT2NUM(vb->vaoId);
}

static void set_uint_pent(rlVertexBuffer *vertex_buffer, VALUE newvalue, size_t offset)
{
    char *base = (char *)vertex_buffer;
    float *pent = (float *)(base + offset);

    switch (TYPE(newvalue)) {
    case T_ARRAY:
        pent[0] = NUM2UINT(rb_ary_entry(newvalue, 0));
        pent[1] = NUM2UINT(rb_ary_entry(newvalue, 1));
        pent[2] = NUM2UINT(rb_ary_entry(newvalue, 2));
        pent[3] = NUM2UINT(rb_ary_entry(newvalue, 3));
        pent[4] = NUM2UINT(rb_ary_entry(newvalue, 4));
        return;

    case T_DATA:
        if (is_carray_UnsignedInt(newvalue)) {
            carray *arr = VALUE2UnsignedInt_carray(newvalue);
            unsigned int *p = UnsignedInt_carray_get_pointer(arr);
            pent[0] = p[0];
            pent[1] = p[1];
            pent[2] = p[2];
            pent[3] = p[3];
            pent[4] = p[4];
            return;
        }
    }

    rb_raise(rb_eTypeError, "invalid type - expected Array[Integer] or Raylib::CArray::UnsignedInt");
}

static VALUE erl_rlVertexBuffer_set_vboId(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(self);
    set_uint_pent(wrap->vertex_buffer, newvalue, offsetof(rlVertexBuffer, vboId));
    return wrap->vboId;
}

void Init_easy_raylib_rlgl_struct_vertex_buffer(void)
{
    {
        int i=0;
        erl_rlVertexBuffer_keyword_ids[i++] = erl_elementCount_id;
        erl_rlVertexBuffer_keyword_ids[i++] = erl_vertices_id;
        erl_rlVertexBuffer_keyword_ids[i++] = erl_texcoords_id;
        erl_rlVertexBuffer_keyword_ids[i++] = erl_normals_id;
        erl_rlVertexBuffer_keyword_ids[i++] = erl_colors_id;
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
        erl_rlVertexBuffer_keyword_ids[i++] = erl_indices_id;
#endif
        erl_rlVertexBuffer_keyword_ids[i++] = erl_vaoId_id;
        erl_rlVertexBuffer_keyword_ids[i++] = erl_vboId_id;
    }

    CLASS_TMPL_def_class_with_name(rlVertexBuffer, RLVertexBuffer);
    CLASS_TNPL_def_alloc(rlVertexBuffer);
    CLASS_TMPL_def_initialize_copy(rlVertexBuffer);

    rb_define_method(mRaylib_crlVertexBuffer, "initialize",  erl_rlVertexBuffer_initialize, -1);

    rb_define_method(mRaylib_crlVertexBuffer, "elementCount",  erl_rlVertexBuffer_get_elementCount, 0);
    rb_define_method(mRaylib_crlVertexBuffer, "vertices",  erl_rlVertexBuffer_get_vertices, 0);
    rb_define_method(mRaylib_crlVertexBuffer, "texcoords",  erl_rlVertexBuffer_get_texcoords, 0);
    rb_define_method(mRaylib_crlVertexBuffer, "normals",  erl_rlVertexBuffer_get_normals, 0);
    rb_define_method(mRaylib_crlVertexBuffer, "colors",  erl_rlVertexBuffer_get_colors, 0);
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
    rb_define_method(mRaylib_crlVertexBuffer, "indices",  erl_rlVertexBuffer_get_indices, 0);
#endif
    rb_define_method(mRaylib_crlVertexBuffer, "vaoId",  erl_rlVertexBuffer_get_vaoId, 0);
    rb_define_method(mRaylib_crlVertexBuffer, "vboId",  erl_rlVertexBuffer_get_vboId, 0);

    rb_define_method(mRaylib_crlVertexBuffer, "elementCount=", erl_rlVertexBuffer_set_elementCount, 1);
    rb_define_method(mRaylib_crlVertexBuffer, "vertices=",  erl_rlVertexBuffer_set_vertices, 1);
    rb_define_method(mRaylib_crlVertexBuffer, "texcoords=",  erl_rlVertexBuffer_set_texcoords, 1);
    rb_define_method(mRaylib_crlVertexBuffer, "normals=",  erl_rlVertexBuffer_set_normals, 1);
    rb_define_method(mRaylib_crlVertexBuffer, "colors=",  erl_rlVertexBuffer_set_colors, 1);
#if defined(GRAPHICS_API_OPENGL_11) || defined(GRAPHICS_API_OPENGL_33) || defined(GRAPHICS_API_OPENGL_ES2)
    rb_define_method(mRaylib_crlVertexBuffer, "indices=",  erl_rlVertexBuffer_set_indices, 1);
#endif
    rb_define_method(mRaylib_crlVertexBuffer, "vaoId=", erl_rlVertexBuffer_set_vaoId, 1);
    rb_define_method(mRaylib_crlVertexBuffer, "vboId=", erl_rlVertexBuffer_set_vboId, 1);
}
