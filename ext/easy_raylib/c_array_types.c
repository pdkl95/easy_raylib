#include "easy_raylib.h"

VALUE mRaylib_cCArray_class_map;

VALUE mRaylib_cCArray;
VALUE mRaylib_cCArray_cInt;
VALUE mRaylib_cCArray_cShort;
VALUE mRaylib_cCArray_cFloat;
VALUE mRaylib_cCArray_cUnsignedChar;
VALUE mRaylib_cCArray_cUnsignedShort;
VALUE mRaylib_cCArray_cUnsignedInt;
VALUE mRaylib_cCArray_cRectangle;
VALUE mRaylib_cCArray_cVector2;
VALUE mRaylib_cCArray_cVector3;
VALUE mRaylib_cCArray_cVector4;
VALUE mRaylib_cCArray_cMatrix;
VALUE mRaylib_cCArray_cQuaternion;
VALUE mRaylib_cCArray_cColor;
VALUE mRaylib_cCArray_cImage;
VALUE mRaylib_cCArray_cGlyphInfo;
VALUE mRaylib_cCArray_cBoneInfo;
VALUE mRaylib_cCArray_cMesh;
VALUE mRaylib_cCArray_cMaterial;
VALUE mRaylib_cCArray_cMaterialMap;
VALUE mRaylib_cCArray_cModelAnimation;
VALUE mRaylib_cCArray_cTransform;
VALUE mRaylib_cCArray_cAutomationEvent;
VALUE mRaylib_cCArray_crlVertexBuffer;
VALUE mRaylib_cCArray_crlDrawCall;

int mRaylib_cCArray_cInt_size             = sizeof(int);
int mRaylib_cCArray_cShort_size           = sizeof(short);
int mRaylib_cCArray_cFloat_size           = sizeof(float);
int mRaylib_cCArray_cUnsignedChar_size    = sizeof(unsigned char);
int mRaylib_cCArray_cUnsignedShort_size   = sizeof(unsigned short);
int mRaylib_cCArray_cUnsignedInt_size     = sizeof(unsigned int);
int mRaylib_cCArray_cRectangle_size       = sizeof(Rectangle);
int mRaylib_cCArray_cVector2_size         = sizeof(Vector2);
int mRaylib_cCArray_cVector3_size         = sizeof(Vector3);
int mRaylib_cCArray_cVector4_size         = sizeof(Vector4);
int mRaylib_cCArray_cMatrix_size          = sizeof(Matrix);
int mRaylib_cCArray_cQuaternion_size      = sizeof(Quaternion);
int mRaylib_cCArray_cColor_size           = sizeof(Color);
int mRaylib_cCArray_cImage_size           = sizeof(Image);
int mRaylib_cCArray_cGlyphInfo_size       = sizeof(GlyphInfo);
int mRaylib_cCArray_cBoneInfo_size        = sizeof(BoneInfo);
int mRaylib_cCArray_cMesh_size            = sizeof(Mesh);
int mRaylib_cCArray_cMaterial_size        = sizeof(Material);
int mRaylib_cCArray_cMaterialMap_size     = sizeof(MaterialMap);
int mRaylib_cCArray_cModelAnimation_size  = sizeof(ModelAnimation);
int mRaylib_cCArray_cTransform_size       = sizeof(Transform);
int mRaylib_cCArray_cAutomationEvent_size = sizeof(AutomationEvent);
int mRaylib_cCArray_crlVertexBuffer_size  = sizeof(rlVertexBuffer);
int mRaylib_cCArray_crlDrawCall_size      = sizeof(rlDrawCall);

VALUE carray_class(carray_type type)
{
    switch (type) {
    case CARRAY_TYPE_VOID:             return mRaylib_cCArray_cVoid;
    case CARRAY_TYPE_INT:              return mRaylib_cCArray_cInt;
    case CARRAY_TYPE_SHORT:            return mRaylib_cCArray_cShort;
    case CARRAY_TYPE_FLOAT:            return mRaylib_cCArray_cFloat;
    case CARRAY_TYPE_UNSIGNED_CHAR:    return mRaylib_cCArray_cUnsignedChar;
    case CARRAY_TYPE_UNSIGNED_SHORT:   return mRaylib_cCArray_cUnsignedShort;
    case CARRAY_TYPE_UNSIGNED_INT:     return mRaylib_cCArray_cUnsignedInt;
    case CARRAY_TYPE_RECTANGLE:        return mRaylib_cCArray_cRectangle;
    case CARRAY_TYPE_VECTOR2:          return mRaylib_cCArray_cVector2;
    case CARRAY_TYPE_VECTOR3:          return mRaylib_cCArray_cVector3;
    case CARRAY_TYPE_VECTOR4:          return mRaylib_cCArray_cVector4;
    case CARRAY_TYPE_MATRIX:           return mRaylib_cCArray_cMatrix;
    case CARRAY_TYPE_QUATERNION:       return mRaylib_cCArray_cQuaternion;
    case CARRAY_TYPE_COLOR:            return mRaylib_cCArray_cColor;
    case CARRAY_TYPE_IMAGE:            return mRaylib_cCArray_cImage;
    case CARRAY_TYPE_GLYPH_INFO:       return mRaylib_cCArray_cGlyphInfo;
    case CARRAY_TYPE_BONE_INFO:        return mRaylib_cCArray_cBoneInfo;
    case CARRAY_TYPE_MESH:             return mRaylib_cCArray_cMesh;
    case CARRAY_TYPE_MATERIAL:         return mRaylib_cCArray_cMaterial;
    case CARRAY_TYPE_MATERIAL_MAP:     return mRaylib_cCArray_cMaterialMap;
    case CARRAY_TYPE_MODEL_ANIMATION:  return mRaylib_cCArray_cModelAnimation;
    case CARRAY_TYPE_TRANSFORM:        return mRaylib_cCArray_cTransform;
    case CARRAY_TYPE_AUTOMATION_EVENT: return mRaylib_cCArray_cAutomationEvent;
    case CARRAY_TYPE_RL_VERTEX_BUFFER: return mRaylib_cCArray_crlVertexBuffer;
    case CARRAY_TYPE_RL_DRAW_CALL:     return mRaylib_cCArray_crlDrawCall;
    default:
        return mRaylib_cCArray;
    };
}

const char *carray_class_name(carray_type type)
{
    switch (type) {
    case CARRAY_TYPE_VOID:             return "Void";
    case CARRAY_TYPE_INT:              return "Int";
    case CARRAY_TYPE_SHORT:            return "Short";
    case CARRAY_TYPE_FLOAT:            return "Float";
    case CARRAY_TYPE_UNSIGNED_CHAR:    return "UnsignedChar";
    case CARRAY_TYPE_UNSIGNED_SHORT:   return "UnsignedShort";
    case CARRAY_TYPE_UNSIGNED_INT:     return "UnsignedInt";
    case CARRAY_TYPE_RECTANGLE:        return "Rectangle";
    case CARRAY_TYPE_VECTOR2:          return "Vector2";
    case CARRAY_TYPE_VECTOR3:          return "Vector3";
    case CARRAY_TYPE_VECTOR4:          return "Vector4";
    case CARRAY_TYPE_MATRIX:           return "Matrix";
    case CARRAY_TYPE_QUATERNION:       return "Quaternion";
    case CARRAY_TYPE_COLOR:            return "Color";
    case CARRAY_TYPE_IMAGE:            return "Image";
    case CARRAY_TYPE_GLYPH_INFO:       return "GlyphInfo";
    case CARRAY_TYPE_BONE_INFO:        return "BoneInfo";
    case CARRAY_TYPE_MESH:             return "Mesh";
    case CARRAY_TYPE_MATERIAL:         return "Material";
    case CARRAY_TYPE_MATERIAL_MAP:     return "MaterialMap";
    case CARRAY_TYPE_MODEL_ANIMATION:  return "ModelAnimation";
    case CARRAY_TYPE_TRANSFORM:        return "Transform";
    case CARRAY_TYPE_AUTOMATION_EVENT: return "AutomationEvent";
    case CARRAY_TYPE_RL_VERTEX_BUFFER: return "RLVertexBuffer";
    case CARRAY_TYPE_RL_DRAW_CALL:     return "RLDrawCall";
    default:
        return "(invalid carray_type)";
    };
}

static const char *carray_type_string(carray_type type)
{
    switch (type) {
    case CARRAY_TYPE_VOID:             return "CARRAY_TYPE_VOID";
    case CARRAY_TYPE_INT:              return "CARRAY_TYPE_INT";
    case CARRAY_TYPE_SHORT:            return "CARRAY_TYPE_SHORT";
    case CARRAY_TYPE_FLOAT:            return "CARRAY_TYPE_FLOAT";
    case CARRAY_TYPE_UNSIGNED_CHAR:    return "CARRAY_TYPE_UNSIGNED_CHAR";
    case CARRAY_TYPE_UNSIGNED_SHORT:   return "CARRAY_TYPE_UNSIGNED_SHORT";
    case CARRAY_TYPE_UNSIGNED_INT:     return "CARRAY_TYPE_UNSIGNED_INT";
    case CARRAY_TYPE_RECTANGLE:        return "CARRAY_TYPE_RECTANGLE";
    case CARRAY_TYPE_VECTOR2:          return "CARRAY_TYPE_VECTOR2";
    case CARRAY_TYPE_VECTOR3:          return "CARRAY_TYPE_VECTOR3";
    case CARRAY_TYPE_VECTOR4:          return "CARRAY_TYPE_VECTOR4";
    case CARRAY_TYPE_MATRIX:           return "CARRAY_TYPE_MATRIX";
    case CARRAY_TYPE_QUATERNION:       return "CARRAY_TYPE_QUATERNION";
    case CARRAY_TYPE_COLOR:            return "CARRAY_TYPE_COLOR";
    case CARRAY_TYPE_IMAGE:            return "CARRAY_TYPE_IMAGE";
    case CARRAY_TYPE_GLYPH_INFO:       return "CARRAY_TYPE_GLYPH_INFO";
    case CARRAY_TYPE_BONE_INFO:        return "CARRAY_TYPE_BONE_INFO";
    case CARRAY_TYPE_MESH:             return "CARRAY_TYPE_MESH";
    case CARRAY_TYPE_MATERIAL:         return "CARRAY_TYPE_MATERIAL";
    case CARRAY_TYPE_MATERIAL_MAP:     return "CARRAY_TYPE_MATERIAL_MAP";
    case CARRAY_TYPE_MODEL_ANIMATION:  return "CARRAY_TYPE_MODEL_ANIMATION";
    case CARRAY_TYPE_TRANSFORM:        return "CARRAY_TYPE_TRANSFORM";
    case CARRAY_TYPE_AUTOMATION_EVENT: return "CARRAY_TYPE_AUTOMATION_EVENT";
    case CARRAY_TYPE_RL_VERTEX_BUFFER: return "CARRAY_TYPE_RL_VERTEX_BUFFER";
    case CARRAY_TYPE_RL_DRAW_CALL:     return "CARRAY_TYPE_RL_DRAW_CALL";
    default:
        return "(invalid carray_type)";
    };
}

#include "c_array_flags_util.c"

void print_carray(carray *arr)
{
    printf("carray<%p> =\n", arr);
    printf("                    type = %s\n", carray_type_string(arr->type));
    printf("                   flags = %s\n", carray_flags_short_string(arr->flags));
    printf("            element_size = %ld\n", arr->element_size);
    if (carray_is_data_indirect(arr)) {
        printf("               **data_indirect = %p\n", arr->data_indirect);
    } else {
        printf("                   *data = %p\n", arr->data);
    }
    printf("        data_buffer_size = %ld\n", arr->data_buffer_size);
    if (carray_is_free_data_required(arr)) {
        printf("               data_free = %p\n", arr->data_free);
    }
    if (carray_is_count_signed_indirect(arr)) {
        printf("  *count_signed_indirect = %p\n", arr->count_signed_indirect);
    } else if (carray_is_count_unsigned_indirect(arr)) {
        printf("*count_unsigned_indirect = %p\n", arr->count_unsigned_indirect);
    } else {
        printf("                   count = %d\n", arr->count);
    }
    printf("        count_multiplier = %d\n", arr->count_multiplier);
    if (carray_vc_skip(arr)) {
        printf("                 *valies = <DISABLED>\n");
    } else {
        printf("                 *valies = %p\n", arr->values);
        printf("      values_buffer_size = %ld\n", arr->values_buffer_size);
    }
    printf(";\n");
    fflush(stdout);
}

#define get_count(x) carray_get_count(x)
#define get_count_no_mult(x) carray_get_count_no_mult(x)
#define get_pointer(x) carray_get_pointer(x)
#define get_array_size(x) carray_get_array_size(x)

static inline bool use_value_cache(carray *arr)
{
#if 0
    return ((arr->values != NULL) && (!carray_vc_skip(arr)));
#else
    return false;
#endif
}

static inline bool any_indirect(carray *arr)
{
    return (carray_is_data_indirect(arr) ||
            carray_is_count_signed_indirect(arr) ||
            carray_is_count_unsigned_indirect(arr));
}

static void carray_mark(void *ptr)
{
    carray *arr = ptr;

    if (!carray_is_data_valid(arr)) {
        // already freed
        return;
    }

    if (use_value_cache(arr)) {
        int count = get_count(arr);

        for (int i=0; i<count; i++) {
            if (arr->values[i] != Qnil) {
                rb_gc_mark(arr->values[i]);
            }
        }
    }

    if (any_indirect(arr)) {
        if (NIL_P(arr->indirect_obj_ref)) {
            rb_fatal("Trying to GC mark a CArray::%s, but arr->indirect_ref_obj is nil, which should never happen",
                     carray_class_name(arr->type));
        }
        rb_gc_mark(arr->indirect_obj_ref);
    }
}

void carray_free_data(void *ptr)
{
    carray *arr = ptr;
    //plog("carray_free_data(%s, "PSTRUCT") arr->data = "PSTRUCT, carray_class_name(arr->type), ptr, arr->data);
    if (!carray_is_data_valid(arr)) {
        // already freed
        //plog("free called on invalid data at "PSTRUCT, arr);
        return;
    }

    if (!carray_is_free_data_required(arr)) {
        // nothing to do
        return;
    }

    if (!carray_is_data_indirect(arr)) {
        if (arr->data) {
            if (arr->data_free) {
                arr->data_free(arr);
            } else {
                ERL_SAFEFREE(arr->data);
            }
        }
    }

    ERL_SAFEFREE(arr->values);

    carray_clear_data_valid(arr);
}

static void carray_free(void *ptr)
{
    carray_free_data(ptr);
    ERL_FREE(ptr);
}

static size_t carray_size(const void *ptr)
{
    carray *arr = ptr;
    return arr->values_buffer_size + arr->data_buffer_size + sizeof(carray);
}

const rb_data_type_t erl_CArray_type = {
    .wrap_struct_name = "CArray",
    .function = {
        .dmark = carray_mark,
        .dfree = carray_free,
        .dsize = carray_size,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

VALUE carray2VALUE(carray arr)
{
    VALUE klass = carray_class(arr.type);
    carray *new_arr;
    VALUE obj = TypedData_Make_Struct(klass, carray, &erl_CArray_type, new_arr);
    *new_arr = arr;

    new_arr->flags |= CARRAY_FLAG_DATA_VALID;

    if (new_arr->indirect_obj_ref == 0) {
        RB_OBJ_WRITE(obj, &new_arr->indirect_obj_ref, Qnil);
    } else {
        VALUE ref = new_arr->indirect_obj_ref;
        RB_OBJ_WRITE(obj, &new_arr->indirect_obj_ref, ref);
    }

    if (!new_arr->data) {
        new_arr->data_buffer_size = 0;
    }

#if 0
    int count = get_count(&arr);

    if (!new_arr->values && !carray_vc_skip(new_arr)) {
        new_arr->values_buffer_size = sizeof(VALUE) * count;
        new_arr->values = ERL_CALLOC(count, sizeof(VALUE));
        //printf("*** ALLOC values: %p\n", new_arr->values);
        //print_carray(new_arr);

        for (int i=0; i<count; i++) {
            RB_OBJ_WRITE(obj, &(new_arr->values[i]), Qnil);
        }
    }
#endif

    return obj;
}

static VALUE longargs_CArray_to_a_subseq(VALUE self, long lbeg, long llen)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);
    if (lbeg + llen > count) {
        rb_raise(rb_eArgError, "beg (%ld) + len (%ld) > carray.length (%d)",
                 lbeg, llen, count);
    }
    VALUE ret = rb_ary_new_capa(llen);
    for (long i=0; i<llen; i++) {
        VALUE item = rb_funcall(self, erl_bracket_id, 1, LONG2FIX(i + lbeg));
        rb_ary_store(ret, i, item);
    }
    return ret;
}

VALUE empty_string;
VALUE close_bracket_string;

static VALUE erl_CArray_inspect(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);
    int len = opt_carray_inspect_preview_length;
    if (count < len) {
        len = count;
    }
    if (opt_carray_inspect_preview_length < 0) {
        len = count;
    }

    VALUE array_str = empty_string;
    char *array_suffix = "";
    char *space = " ";
    if (opt_carray_inspect_preview_length == 0) {
        space = "";
    } else if ((count == 0) || (len == 0)) {
        array_suffix = "[]";
    } else {
        VALUE array_prefix = longargs_CArray_to_a_subseq(self, 0, len);
        array_str = rb_inspect(array_prefix);
        if ((count > opt_carray_inspect_preview_length) && (opt_carray_inspect_preview_length > 0)) {
            rb_funcall(array_str, erl_delete_suffix_bang_id, 1, close_bracket_string);
            array_suffix = ", ...]";
        }
    }
    return rb_sprintf("#<Raylib::CArray::%s count=%d flags=%s%s%"PRIsVALUE"%s>",
                      carray_class_name(arr->type),
                      count,
                      carray_flags_short_string(arr->flags),
                      space,
                      array_str,
                      array_suffix);
}

static VALUE erl_CArray_to_s(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);

    return rb_sprintf("#<Raylib::CArray::%s count=%d>", carray_class_name(arr->type), count);
}

static VALUE erl_CArray_to_a(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);
    VALUE ret = rb_ary_new_capa(count);
    for (int i=0; i<count; i++) {
        VALUE item = rb_funcall(self, erl_bracket_id, 1, INT2FIX(i));
        rb_ary_store(ret, i, item);
    }
    return ret;
}

static VALUE erl_CArray_to_a_subseq(VALUE self, VALUE beg, VALUE len)
{
    long lbeg = NUM2LONG(beg);
    long llen = NUM2LONG(len);
    return longargs_CArray_to_a_subseq(self, lbeg, llen);
}

static VALUE erl_CArray_length(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);
    return INT2FIX(count);
}

static VALUE erl_CArray_count_no_mult(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count_no_mult(arr);
    return INT2FIX(count);
}

static VALUE erl_CArray_count_multiplier(VALUE self)
{
    carray *arr = VALUE2carray(self);
    return INT2FIX(arr->count_multiplier);
}

static VALUE erl_CArray_each(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);
    if (rb_block_given_p()) {
        for (int i=0; i<count; i++) {
            VALUE item = rb_funcall(self, erl_bracket_id, 1, INT2FIX(i));
            rb_yield(item);
        }
        return self;
    } else {
        return rb_funcall(self, erl_to_enum_id, 1, ID2SYM(erl_each_id));
    }
}

static VALUE erl_CArray_get_element_size(VALUE self)
{
    carray *arr = VALUE2carray(self);
    return SIZET2NUM(arr->element_size);
}

static VALUE erl_CArray_get_size(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);
    size_t size = count * arr->element_size;
    return SIZET2NUM(size);
}

static void require_matching_types(carray *arr, carray *other)
{
    if (arr->type != other->type) {
        char *arrname   = carray_class_name(arr->type);
        char *othername = carray_class_name(other->type);
        rb_raise(rb_eTypeError, "Raylib::CArray::%s does not match expected type Raylib::CArray::%s", othername, arrname);
    }
}

static void *get_pointer_check_length(carray *arr, int index, int nelem)
{
    int total = get_count(arr);
    if (index >= total) {
        rb_raise(rb_eArgError,
                 "starting index %d is larger than the number of %s elements %d",
                 index, carray_class_name(arr->type), total);
    }
    int remaining = total - index;
    if (nelem > remaining) {
        rb_raise(rb_eArgError,
                 "starting index %d + %d elements is larger than the number of %s elements %d",
                 index, nelem, carray_class_name(arr->type), total);
    }

    unsigned char *p = carray_get_pointer(arr);
    size_t offset = index * arr->element_size;
    return (void *)(p + offset);
}

static VALUE erl_CArray_copy_elements(VALUE self, VALUE src, VALUE src_index, VALUE num_elements, VALUE dst_index)
{
    carray *dst_arr = VALUE2carray(self);
    carray *src_arr = VALUE2carray(src);
    require_matching_types(dst_arr, src_arr);
    int sidx = NUM2INT(src_index);
    int didx = NUM2INT(dst_index);
    int nelem = NUM2INT(num_elements);
    unsigned char *psrc = get_pointer_check_length(src_arr, sidx, nelem);
    unsigned char *pdst = get_pointer_check_length(dst_arr, didx, nelem);
    size_t copy_size = dst_arr->element_size * nelem;
    memcpy(pdst, psrc, copy_size);
    return self;
}


static VALUE erl_CArray_to_binary_string(VALUE self)
{
    carray *arr = VALUE2carray(self);
    void *ptr = carray_get_pointer(arr);
    int size = carray_get_array_size(arr);
    return rb_str_new(ptr, size);
}

static VALUE erl_CArray_double_equals_operator(VALUE self, VALUE other)
{
    if (!is_carray(other)) {
        return Qfalse;
    }

    carray *pself  = VALUE2carray(self);
    carray *pother = VALUE2carray(other);

    if (pself->type != pother->type) {
        return Qfalse;
    }

    int count = get_count(pself);
    if (count != get_count(pother)) {
        return Qfalse;
    }

    for (int i=0; i<count; i++) {
        VALUE ival = INT2FIX(i);
        VALUE  self_item = rb_funcall( self, erl_bracket_id, 1, ival);
        VALUE other_item = rb_funcall(other, erl_bracket_id, 1, ival);
        if (!rb_equal(self_item, other_item)) {
            return Qfalse;
        }
    }

    return Qtrue;
}

static VALUE erl_CArray_hash(VALUE self)
{
    carray *arr = VALUE2carray(self);
    int count = get_count(arr);

    st_index_t h;
    VALUE n;

    h = rb_hash_start(rb_hash(carray_class(arr->type)));
    //h = rb_hash_uint(h, (st_index_t)erl_CArray_hash);

    for (int i=0; i<count; i++) {
        VALUE item = rb_funcall(self, erl_bracket_id, 1, INT2FIX(i));
        n = rb_hash(item);
        h = rb_hash_uint(h, NUM2LONG(n));
    }
    h = rb_hash_end(h);
    return ST2FIX(h);
}

static inline bool is_derived_carray(VALUE obj)
{
    if (!is_carray(obj)) {
        return false;
    }
    carray *arr = VALUE2carray(obj);
    return carray_is_derived_from_carray(arr);
}

static VALUE get_non_derived_source(VALUE obj)
{
    if (!is_carray(obj)) {
        return obj;
    }
    VALUE parent = Qnil;
    if (is_derived_carray(obj)) {
        parent = obj;
    }

    while (is_derived_carray(parent)) {
        carray *parr = VALUE2carray(parent);
        parent = parr->indirect_obj_ref;
    }

    if (!NIL_P(parent)) {
        return parent;
    } else {
        return obj;
    }
}

static VALUE erl_CArray_slice(VALUE self, VALUE offset, VALUE length)
{
    VALUE src = get_non_derived_source(self);
    carray *arr = VALUE2carray(self);

    int ioffset = NUM2INT(offset);
    int ilength = NUM2INT(length);
    if (ioffset < 0) {
        rb_raise(rb_eArgError, "offset cannot be negative");
    }
    if (ilength < 0) {
        rb_raise(rb_eArgError, "length cannot be negative");
    }
    int count = get_count(arr);
    if ((ioffset + ilength) > count) {
        rb_raise(rb_eArgError, "Requested offset (%d) + length (%d) is larger than the available buffer elements (%d)", ioffset, ilength, count);
    }

    unsigned char *p = get_pointer(arr);
    p += ioffset * arr->element_size;

    carray newarr = {
        .type = arr->type,
        .flags = CARRAY_FLAG_DERIVED_FROM_CARRAY,
        .element_size = arr->element_size,
        .data = (void *)p,
        .data_buffer_size = 0,
        .count = ilength,
        .count_multiplier = 1,
        .indirect_obj_ref = src
    };
    return carray2VALUE(newarr);
}

static VALUE erl_CArray_add_operator(VALUE self, VALUE offset)
{
    VALUE src = get_non_derived_source(self);
    carray *arr = VALUE2carray(src);

    int ioffset = NUM2INT(offset);
    if (ioffset < 0) {
        rb_raise(rb_eArgError, "offset cannot be negative");
    }

    int len = get_array_size(arr);
    if (ioffset > len) {
        rb_raise(rb_eArgError, "Requested offset (%d) is larger than the available buffer elements (%d)", ioffset, len);
    }

    int newlen = len - ioffset;
    int newcount = newlen / (arr->element_size * arr->count_multiplier);

    unsigned char *p = get_pointer(arr);
    p += ioffset;

    carray newarr = {
        .type = arr->type,
        .flags = CARRAY_FLAG_DERIVED_FROM_CARRAY,
        .element_size = arr->element_size,
        .data = (void *)p,
        .data_buffer_size = 0,
        .count = newcount,
        .count_multiplier = arr->count_multiplier,
        .indirect_obj_ref = src
    };
    return carray2VALUE(newarr);
}

static VALUE erl_CArray_memory_owner(VALUE self)
{
    carray *arr = VALUE2carray(self);
    return arr->indirect_obj_ref;
}

void carray_nullify(carray *arr)
{
    memset(arr, 0, sizeof(carray));
}

#define defarraytypector(name, ctype, enumtype, encfunc, decfunc)       \
    VALUE CArray_##name##_wrap_indirect_count_indirect(ctype **pointer, int *count, VALUE parent) \
    {                                                                   \
        if (!pointer || (!*pointer) || !count) { return Qnil; }         \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = (CARRAY_FLAG_DATA_IS_INDIRECT |                    \
                      CARRAY_FLAG_COUNT_IS_SIGNED_INDIRECT),            \
            .element_size = sizeof(ctype),                              \
            .data_indirect = (void **)pointer,                          \
            .count_signed_indirect = count,                             \
            .count_multiplier = 1,                                      \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap_indirect_count_indirect_mult(ctype **pointer, int *count, int mult, VALUE parent) \
    {                                                                   \
        if (!pointer || (!*pointer) || !count) { return Qnil; }         \
        carray ref = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = (CARRAY_FLAG_DATA_IS_INDIRECT |                    \
                      CARRAY_FLAG_COUNT_IS_SIGNED_INDIRECT),            \
            .element_size = sizeof(ctype),                              \
            .data_indirect = (void **)pointer,                          \
            .count_signed_indirect = count,                             \
            .count_multiplier = mult,                                   \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(ref);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap_indirect_count_unsigned_indirect(ctype **pointer, unsigned int *count, VALUE parent) \
    {                                                                   \
        if (!pointer || (!*pointer) || !count) { return Qnil; }         \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = (CARRAY_FLAG_DATA_IS_INDIRECT |                    \
                      CARRAY_FLAG_COUNT_IS_UNSIGNED_INDIRECT),          \
            .element_size = sizeof(ctype),                              \
            .data_indirect = (void **)pointer,                          \
            .count_unsigned_indirect = count,                           \
            .count_multiplier = 1,                                      \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap_indirect_count_unsigned_indirect_mult(ctype **pointer, unsigned int *count, int mult, VALUE parent) \
    {                                                                   \
        if (!pointer || (!*pointer) || !count) { return Qnil; }         \
        carray ref = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = (CARRAY_FLAG_DATA_IS_INDIRECT |                    \
                      CARRAY_FLAG_COUNT_IS_UNSIGNED_INDIRECT),          \
            .element_size = sizeof(ctype),                              \
            .data_indirect = (void **)pointer,                          \
            .count_unsigned_indirect = count,                           \
            .count_multiplier = mult,                                   \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(ref);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap_indirect(ctype **pointer, int count, VALUE parent) \
    {                                                                   \
        if (!pointer || (!*pointer)) { return Qnil; }                   \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = CARRAY_FLAG_DATA_IS_INDIRECT,                      \
            .element_size = sizeof(ctype),                              \
            .data_indirect = (void **)pointer,                          \
            .count = count,                                             \
            .count_multiplier = 1,                                      \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap_indirect_mult(ctype **pointer, int count, int mult, VALUE parent) \
    {                                                                   \
        if (!pointer || (!*pointer)) { return Qnil; }                   \
        carray ref = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = CARRAY_FLAG_DATA_IS_INDIRECT,                      \
            .element_size = sizeof(ctype),                              \
            .data_indirect = (void **)pointer,                          \
            .count = count,                                             \
            .count_multiplier = mult,                                   \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(ref);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap(ctype *pointer, int count, VALUE parent) \
    {                                                                   \
        if (!pointer) { return Qnil; }                                  \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = 0,                                                 \
            .element_size = sizeof(ctype),                              \
            .data = pointer,                                            \
            .count = count,                                             \
            .count_multiplier = 1,                                      \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_wrap_mult(ctype *pointer, int count, int mult, VALUE parent) \
    {                                                                   \
        if (!pointer) { return Qnil; }                                  \
        carray ref = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = 0,                                                 \
            .element_size = sizeof(ctype),                              \
            .data = pointer,                                            \
            .count = count,                                             \
            .count_multiplier = mult,                                   \
            .indirect_obj_ref = parent                                  \
        };                                                              \
        return carray2VALUE(ref);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_acquire(ctype *data, int count)               \
    {                                                                   \
        if (!data) { return Qnil; }                                     \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = CARRAY_FLAG_FREE_DATA_REQUIRED,                    \
            .element_size = sizeof(ctype),                              \
            .data = (void *)data,                                       \
            .data_buffer_size = count * sizeof(ctype),                  \
            .count = count,                                             \
            .count_multiplier = 1                                       \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_acquire_with_free_func(ctype *data, int count, carray_data_free_func data_free) \
    {                                                                   \
        if (!data) { return Qnil; }                                     \
        carray ref = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = CARRAY_FLAG_FREE_DATA_REQUIRED,                    \
            .element_size = sizeof(ctype),                              \
            .data = (void *)data,                                       \
            .data_buffer_size = count * sizeof(ctype),                  \
            .data_free = data_free,                                     \
            .count = count,                                             \
            .count_multiplier = 1,                                      \
        };                                                              \
        return carray2VALUE(ref);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_copy(ctype *pointer, int count)               \
    {                                                                   \
        if (!pointer) { return Qnil; }                                  \
        size_t size = count * sizeof(ctype);                            \
        ctype *data = ERL_MALLOC(size);                                 \
        memcpy(data, pointer, size);                                    \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = CARRAY_FLAG_FREE_DATA_REQUIRED,                    \
            .element_size = sizeof(ctype),                              \
            .data = (void *)data,                                       \
            .data_buffer_size = size,                                   \
            .count = count,                                             \
            .count_multiplier = 1                                       \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_copy_with_free_func(ctype *pointer, int count, carray_data_free_func data_free) \
    {                                                                   \
        if (!pointer) { return Qnil; }                                  \
        size_t size = count * sizeof(ctype);                            \
        ctype *data = ERL_MALLOC(size);                                 \
        memcpy(data, pointer, size);                                    \
        carray arr = {                                                  \
            .type = CARRAY_TYPE_##enumtype,                             \
            .flags = CARRAY_FLAG_FREE_DATA_REQUIRED,                    \
            .element_size = sizeof(ctype),                              \
            .data = data,                                               \
            .data_buffer_size = count * sizeof(ctype),                  \
            .count = count,                                             \
            .count_multiplier = 1                                       \
        };                                                              \
        return carray2VALUE(arr);                                       \
    }


#define defarraytype_assign_pointer(name, ctype, enumtype, encfunc, decfunc) \
    VALUE CArray_##name##_assign_pointer(VALUE newvalue, ctype **pointer, int mult, carray_type type, VALUE parent) \
    {                                                                   \
        if (NIL_P(newvalue)) {                                          \
            return Qnil;                                                \
        } else {                                                        \
            carray *arr = VALUE2carray_type(newvalue, type);            \
            ERL_SAFEFREE(*pointer);                                     \
                                                                        \
            ctype *arr_p  = carray_get_pointer(arr);                    \
            int arr_total_count = carray_get_count(arr);                \
            *pointer = arr_p;                                           \
                                                                        \
            carray newarr = {                                           \
                .type = arr->type,                                      \
                .flags = CARRAY_FLAG_DATA_IS_INDIRECT,                  \
                .element_size = arr->element_size,                      \
                .data_indirect = (void **)pointer,                      \
                .count = arr_total_count / mult,                        \
                .count_multiplier = mult,                               \
                .indirect_obj_ref = parent                              \
            };                                                          \
                                                                        \
            /*for (int i=0; i<arr_total_count; i++) {*/                 \
            /*    arr->values[i] = Qnil;*/                              \
            /*}*/                                                       \
                                                                        \
            arr->flags = CARRAY_FLAG_DATA_IS_INDIRECT;                  \
            arr->data_indirect = newarr.data_indirect;                  \
            arr->data_buffer_size = 0;                                  \
            arr->count = newarr.count;                                  \
            arr->count_multiplier = newarr.count_multiplier;            \
                                                                        \
            VALUE ret = carray2VALUE(newarr);                           \
            RB_OBJ_WRITE(newvalue, &arr->indirect_obj_ref, ret);        \
            return ret;                                                 \
        }                                                               \
    }

#define defarraytype_assign_pointer_ptr(name, ctype, enumtype, encfunc, decfunc) \
    VALUE CArray_##name##_assign_pointer(VALUE newvalue, ctype **pointer, int mult, carray_type type, VALUE parent) \
    {                                                                   \
        if (NIL_P(newvalue)) {                                          \
            ERL_SAFEFREE(*pointer);                                     \
            *pointer = NULL;                                            \
            return Qnil;                                                \
        } else {                                                        \
            carray *arr = VALUE2carray_type(newvalue, type);            \
            ERL_SAFEFREE(*pointer);                                     \
                                                                        \
            ctype *arr_p  = carray_get_pointer(arr);                    \
            int arr_total_count = carray_get_count(arr);                \
            *pointer = arr_p;                                           \
                                                                        \
            carray newarr = {                                           \
                .type = arr->type,                                      \
                .flags = CARRAY_FLAG_DATA_IS_INDIRECT,                  \
                .element_size = arr->element_size,                      \
                .data_indirect = (void **)pointer,                      \
                .count = arr_total_count / mult,                        \
                .count_multiplier = mult,                               \
                .indirect_obj_ref = parent                              \
            };                                                          \
                                                                        \
                                                                        \
            arr->flags = CARRAY_FLAG_DATA_IS_INDIRECT;                  \
            arr->data_indirect = newarr.data_indirect;                  \
            arr->data_buffer_size = 0;                                  \
            arr->count = newarr.count;                                  \
            arr->count_multiplier = newarr.count_multiplier;            \
                                                                        \
            VALUE ret = carray2VALUE(newarr);                           \
            RB_OBJ_WRITE(newvalue, &arr->indirect_obj_ref, ret);        \
            return ret;                                                 \
        }                                                               \
    }

#define defarraytype_value2type(name, ctype, enumtype, encfunc, decfunc) \
    carray *VALUE2##name##_carray(VALUE obj)                            \
    {                                                                   \
        carray *arr = VALUE2carray(obj);                                \
        if (arr->type != CARRAY_TYPE_##enumtype) {                      \
            rb_raise(rb_eTypeError,                                     \
                     "Expected Raylib::CArray::" #name);                \
        }                                                               \
        return arr;                                                     \
    }

#define defarraytype_value2type_with_array_conversion(name, ctype, enumtype, encfunc, decfunc) \
    carray *VALUE2##name##_carray(VALUE obj)                            \
    {                                                                   \
        if (TYPE(obj) == T_ARRAY) {                                     \
            obj =  rb_funcall(mRaylib_cCArray_c##name,                  \
                              erl_create_from_array_id,                 \
                              1,                                        \
                              obj);                                     \
        }                                                               \
        carray *arr = VALUE2carray(obj);                                \
        if (arr->type != CARRAY_TYPE_##enumtype) {                      \
            rb_raise(rb_eTypeError,                                     \
                     "Expected Raylib::Carray::" #name);                \
        }                                                               \
        return arr;                                                     \
    }

#define defarraytype_get(name, ctype, enumtype, encfunc, decfunc)       \
    static VALUE erl_CArray_##name##_bracket_operator_get(VALUE self, VALUE index) \
    {                                                                   \
        carray *arr = VALUE2carray(self);                               \
        int count = get_count(arr);                                     \
        int i = NUM2INT(index);                                         \
        if (i < 0) {                                                    \
            rb_raise(rb_eArgError, "index out of range (%d < 0)", i);   \
        }                                                               \
        if (i >= count) {                                               \
            rb_raise(rb_eArgError, "index out of range (%d >= %d)", i, count); \
        }                                                               \
                                                                        \
        ctype *p = get_pointer(arr);                                    \
        if (use_value_cache(arr)) {                                     \
            if (arr->values[i] == Qnil) {                               \
                RB_OBJ_WRITE(self, &(arr->values[i]), encfunc(p[i]));   \
            }                                                           \
            return arr->values[i];                                      \
        } else {                                                        \
            return encfunc(p[i]);                                       \
        }                                                               \
    }

#define defarraytype_get_ptr(name, ctype, enumtype, encfunc, decfunc)   \
    static VALUE erl_CArray_##name##_bracket_operator_get(VALUE self, VALUE index) \
    {                                                                   \
        carray *arr = VALUE2carray(self);                               \
        int count = get_count(arr);                                     \
        int i = NUM2INT(index);                                         \
        if (i < 0) {                                                    \
            rb_raise(rb_eArgError, "index out of range (%d < 0)", i);   \
        }                                                               \
        if (i >= count) {                                               \
            rb_raise(rb_eArgError, "index out of range (%d >= %d)", i, count); \
        }                                                               \
                                                                        \
        ctype *p = get_pointer(arr);                                    \
        if (use_value_cache(arr)) {                                     \
            if (arr->values[i] == Qnil) {                               \
                RB_OBJ_WRITE(self,&(arr->values[i]), encfunc(&(p[i]))); \
            }                                                           \
            return arr->values[i];                                      \
        } else {                                                        \
            return encfunc(&(p[i]));                                    \
        }                                                               \
    }

#define defarraytype_set(name, ctype, enumtype, encfunc, decfunc)       \
    VALUE CArray_##name##_bracket_operator_set(VALUE self, VALUE index, VALUE newvalue) \
    {                                                                   \
        carray *arr = VALUE2carray(self);                               \
        int count = get_count(arr);                                     \
        int i = NUM2INT(index);                                         \
        if (i < 0) {                                                    \
            rb_raise(rb_eArgError, "index out of range (%d < 0)", i);   \
        }                                                               \
        if (i >= count) {                                               \
            rb_raise(rb_eArgError, "index out of range (%d >= %d)", i, count); \
        }                                                               \
        ctype nv = decfunc(newvalue);                                   \
        ctype *p = get_pointer(arr);                                    \
        p[i] = nv;                                                      \
        if (use_value_cache(arr)) {                                     \
            RB_OBJ_WRITE(self, &(arr->values[i]), encfunc(p[i]));       \
            return arr->values[i];                                      \
        } else {                                                        \
            return encfunc(p[i]);                                       \
        }                                                               \
    }

#define defarraytype_set_ptr(name, ctype, enumtype, encfunc, decfunc)   \
    VALUE CArray_##name##_bracket_operator_set(VALUE self, VALUE index, VALUE newvalue) \
    {                                                                   \
        carray *arr = VALUE2carray(self);                               \
        int count = get_count(arr);                                     \
        int i = NUM2INT(index);                                         \
        if (i < 0) {                                                    \
            rb_raise(rb_eArgError, "index out of range (%d < 0)", i);   \
        }                                                               \
        if (i >= count) {                                               \
            rb_raise(rb_eArgError, "index out of range (%d >= %d)", i, count); \
        }                                                               \
        ctype *nv = decfunc(newvalue);                                  \
        ctype *p = get_pointer(arr);                                    \
        p[i] = *nv;                                                     \
        if (use_value_cache(arr)) {                                     \
            RB_OBJ_WRITE(self,&(arr->values[i]), encfunc(&(p[i])));     \
            return arr->values[i];                                      \
        } else {                                                        \
            return encfunc(&(p[i]));                                    \
        }                                                               \
    }

#define defarraytype_class_create(name, ctype, enumtype, encfunc, decfunc)  \
    static VALUE erl_CArray_##name##_class_create(VALUE klass, VALUE param) \
    {                                                                   \
        if (is_carray_##name(param)) {                                  \
            return param;                                               \
        }                                                               \
                                                                        \
        param = convert_to_array_or_int_or_self(param);                 \
                                                                        \
        switch (TYPE(param)) {                                          \
        case T_FIXNUM:                                                  \
            return erl_CArray_##name##_class_create_with_length(klass, param); \
                                                                        \
        case T_ARRAY:                                                   \
            return CArray_##name##_class_create_from_array(klass, param); \
                                                                        \
        case T_STRING:                                                  \
            return erl_CArray_##name##_class_create_from_binary_string(klass, param); \
                                                                        \
        default:                                                        \
            rb_raise(rb_eTypeError, "Expected an Integer count or Array[" #name "]"); \
        }                                                               \
    }                                                                   \
                                                                        \
    VALUE CArray_##name##_create(VALUE param)                           \
    {                                                                   \
        return erl_CArray_##name##_class_create(mRaylib_cCArray_c##name, param); \
    }

#define defarraytype_class_create_with_length(name, ctype, enumtype, encfunc, decfunc) \
    static VALUE erl_CArray_##name##_class_create_with_length(VALUE klass, VALUE element_count) \
    {                                                                   \
        int count = NUM2INT(element_count);                             \
        ctype *p = ERL_CALLOC(count, sizeof(ctype));                    \
        VALUE ret = CArray_##name##_acquire(p, count);                  \
        if (rb_block_given_p()) {                                       \
            for (int i=0; i<count; i++) {                               \
                VALUE ival = INT2NUM(i);                                \
                VALUE item = erl_CArray_##name##_bracket_operator_get(ret, ival); \
                VALUE item_edit = rb_yield_values(2, item, ival);       \
                rb_funcall(item, erl_copy_id, 1, item_edit);            \
            }                                                           \
        }                                                               \
        return ret;                                                     \
    }

#define defarraytype_class_create_from_binary_string(name, ctype, enumtype, encfunc, decfunc) \
    static VALUE erl_CArray_##name##_class_create_from_binary_string(VALUE klass, VALUE binstr) \
    {                                                                   \
        int detected_size = 0;                                          \
        unsigned char *binstrptr = get_data_pointer_from_value(binstr,  \
                                                               INT2FIX(-1), \
                                                               &detected_size); \
        long binstrlen = (long)detected_size;                           \
        if (binstrlen % sizeof(ctype) != 0) {                           \
            rb_raise(rb_eArgError,                                      \
                     "string length of %ld is not a multiple of %ld (sizeof(%s))", \
                         binstrlen, sizeof(ctype), #ctype);             \
        }                                                               \
                                                                        \
        int count = binstrlen / sizeof(ctype);;                         \
        ctype *p = ERL_CALLOC(count, sizeof(ctype));                    \
        memcpy(p, binstrptr, binstrlen);                                \
                                                                        \
        VALUE ret = CArray_##name##_acquire(p, count);                  \
        if (rb_block_given_p()) {                                       \
            for (int i=0; i<count; i++) {                               \
                VALUE ival = INT2NUM(i);                                \
                VALUE item = erl_CArray_##name##_bracket_operator_get(ret, ival); \
                VALUE item_edit = rb_yield_values(2, item, ival);       \
                rb_funcall(item, erl_copy_id, 1, item_edit);            \
            }                                                           \
        }                                                               \
        return ret;                                                     \
    }


#define defarraytype_class_valid_array(name, ctype, enumtype, encfunc, decfunc, entry_klass) \
    static VALUE erl_CArray_##name##_class_valid_array_qmark(VALUE klass, VALUE array) \
    {                                                                   \
        Check_Type(array, T_ARRAY);                                     \
        int len = RARRAY_LEN(array);                                    \
        for (int i=0; i<len; i++) {                                     \
            VALUE entry = rb_ary_entry(array, i);                       \
            if (!rb_obj_is_instance_of(entry, entry_klass)) {           \
                return Qfalse;                                          \
            }                                                           \
        }                                                               \
        return Qtrue;                                                   \
    }

#define defarraytype_class_create_from_array(name, ctype, enumtype, encfunc, decfunc, entry_klass) \
    VALUE CArray_##name##_class_create_from_array(VALUE klass, VALUE array) \
    {                                                                   \
        Check_Type(array, T_ARRAY);                                     \
        size_t len = RARRAY_LEN(array);                                 \
        if (!RTEST(erl_CArray_##name##_class_valid_array_qmark(klass, array))) { \
            if (len > 0) {                                              \
                VALUE first = rb_funcall(array, erl_first_id, 0);       \
                rb_raise(rb_eArgError,                                  \
                         "expected an Array of %"PRIsVALUE" (was given: Array of %"PRIsVALUE")", \
                         entry_klass,                                   \
                         rb_funcall(first, erl_class_id, 0));           \
            } else {                                                    \
                rb_raise(rb_eArgError,                                  \
                         "expected an Array of %"PRIsVALUE" (was given an empty Array)", \
                         entry_klass);                                  \
            }                                                           \
        }                                                               \
        ctype *data = ERL_CALLOC(len, sizeof(ctype));                   \
        for (int i=0; i<len; i++) {                                     \
            VALUE entry = rb_ary_entry(array, i);                       \
            ctype item = decfunc(entry);                                \
            memcpy(&(data[i]), &item, sizeof(ctype));                   \
        }                                                               \
        VALUE ret = CArray_##name##_acquire(data, len);                 \
        if (rb_block_given_p()) {                                       \
            for (int i=0; i<len; i++) {                                 \
                VALUE ival = INT2NUM(i);                                \
                VALUE item = erl_CArray_##name##_bracket_operator_get(ret, ival); \
                VALUE item_edit = rb_yield_values(2, item, ival);       \
                rb_funcall(item, erl_copy_id, 1, item_edit);            \
            }                                                           \
        }                                                               \
        return ret;                                                     \
    }

#define defarraytype_class_create_from_array_ptr(name, ctype, enumtype, encfunc, decfunc, entry_klass) \
    VALUE CArray_##name##_class_create_from_array(VALUE klass, VALUE array) \
    {                                                                   \
        Check_Type(array, T_ARRAY);                                     \
        size_t len = RARRAY_LEN(array);                                 \
        if (!RTEST(erl_CArray_##name##_class_valid_array_qmark(klass, array))) { \
            if (len > 0) {                                              \
                VALUE first = rb_funcall(array, erl_first_id, 0);       \
                rb_raise(rb_eArgError,                                  \
                         "expected an Array of %"PRIsVALUE" (was given: Array of %"PRIsVALUE")", \
                         entry_klass,                                   \
                         rb_funcall(first, erl_class_id, 0));           \
            } else {                                                    \
                rb_raise(rb_eArgError,                                  \
                         "expected an Array of %"PRIsVALUE" (was given an empty Array)", \
                         entry_klass);                                  \
            }                                                           \
        }                                                               \
        ctype *data = ERL_CALLOC(len, sizeof(ctype));                   \
        for (int i=0; i<len; i++) {                                     \
            VALUE entry = rb_ary_entry(array, i);                       \
            ctype *p = decfunc(entry);                                  \
            memcpy(&(data[i]), p, sizeof(ctype));                       \
        }                                                               \
        VALUE ret = CArray_##name##_acquire(data, len);                 \
        if (rb_block_given_p()) {                                       \
            for (int i=0; i<len; i++) {                                 \
                VALUE ival = INT2NUM(i);                                \
                VALUE item = erl_CArray_##name##_bracket_operator_get(ret, ival); \
                VALUE item_edit = rb_yield_values(2, item, ival);       \
                rb_funcall(item, erl_copy_id, 1, item_edit);            \
            }                                                           \
        }                                                               \
        return ret;                                                     \
    }

#define defarraytype_is_carray_type(name, ctype, enumtype, encfunc, decfunc) \
    bool is_carray_##name(VALUE obj)                                    \
    {                                                                   \
        if (!is_carray(obj)) {                                          \
            return false;                                               \
        }                                                               \
        carray *arr = VALUE2carray(obj);                                \
        return arr->type == CARRAY_TYPE_##enumtype;                     \
    }                                                                   \

#define defarraytype(name, ctype, enumtype, encfunc, decfunc, entry_klass) \
    defarraytypector(name, ctype, enumtype, encfunc, decfunc);          \
    defarraytype_get(name, ctype, enumtype, encfunc, decfunc);          \
    defarraytype_set(name, ctype, enumtype, encfunc, decfunc);          \
    defarraytype_assign_pointer(name, ctype, enumtype, encfunc, decfunc); \
    defarraytype_class_create_with_length(name, ctype, enumtype, encfunc, decfunc); \
    defarraytype_class_create_from_binary_string(name, ctype, enumtype, encfunc, decfunc); \
    defarraytype_class_valid_array(name, ctype, enumtype, encfunc, decfunc, entry_klass); \
    defarraytype_class_create_from_array(name, ctype, enumtype, encfunc, decfunc, entry_klass); \
    defarraytype_value2type_with_array_conversion(name, ctype, enumtype, encfunc, decfunc); \
    defarraytype_class_create(name, ctype, enumtype, encfunc, decfunc); \
    defarraytype_is_carray_type(name, ctype, enumtype, encfunc, decfunc);

#define defarraytype_ptr(name, enumtype, encfunc, decfunc)              \
    defarraytypector(name, name, enumtype, encfunc, decfunc);           \
    defarraytype_get_ptr(name, name, enumtype, encfunc, decfunc);       \
    defarraytype_set_ptr(name, name, enumtype, encfunc, decfunc);       \
    defarraytype_assign_pointer_ptr(name, name, enumtype, encfunc, decfunc); \
    defarraytype_class_create_with_length(name, name, enumtype, encfunc, decfunc); \
    defarraytype_class_create_from_binary_string(name, name, enumtype, encfunc, decfunc); \
    defarraytype_class_valid_array(name, name, enumtype, encfunc, decfunc, mRaylib_c##name); \
    defarraytype_class_create_from_array_ptr(name, name, enumtype, encfunc, decfunc, mRaylib_c##name); \
    defarraytype_value2type_with_array_conversion(name, name, enumtype, encfunc, decfunc); \
    defarraytype_class_create(name, name, enumtype, encfunc, decfunc); \
    defarraytype_is_carray_type(name, name, enumtype, encfunc, decfunc);

defarraytype(Int, int, INT, INT2NUM, NUM2INT, rb_cInteger);
defarraytype(Short, short, SHORT, INT2NUM, (short)NUM2INT, rb_cInteger);
defarraytype(Float, float, FLOAT, DBL2NUM, NUM2DBL, rb_cFloat);
defarraytype(UnsignedChar, unsigned char, UNSIGNED_CHAR, UINT2NUM, (unsigned char)NUM2UINT, rb_cInteger);
defarraytype(UnsignedShort, unsigned short, UNSIGNED_SHORT, UINT2NUM, (unsigned short)NUM2UINT, rb_cInteger);
defarraytype(UnsignedInt, unsigned int, UNSIGNED_INT, UINT2NUM, (unsigned int)NUM2UINT, rb_cInteger);

defarraytype_ptr(Rectangle, RECTANGLE, RectangleWrapVALUE, VALUE2Rectangle);
defarraytype_ptr(Vector2, VECTOR2, Vector2WrapVALUE, VALUE2Vector2);
defarraytype_ptr(Vector3, VECTOR3, Vector3WrapVALUE, VALUE2Vector3);
defarraytype_ptr(Vector4, VECTOR4, Vector4WrapVALUE, VALUE2Vector4);
defarraytype_ptr(Matrix, MATRIX, MatrixWrapVALUE, VALUE2Matrix);
defarraytype_ptr(Quaternion, QUATERNION, QuaternionWrapVALUE, VALUE2Quaternion);
defarraytype_ptr(Color, COLOR, ColorWrapVALUE, VALUE2Color);
defarraytype_ptr(Image, IMAGE, ImageWrapVALUE, VALUE2Image);
defarraytype_ptr(GlyphInfo, GLYPH_INFO, GlyphInfoWrapVALUE, VALUE2GlyphInfo);
defarraytype_ptr(BoneInfo, BONE_INFO, BoneInfoWrapVALUE, VALUE2BoneInfo);
defarraytype_ptr(Mesh, MESH, MeshWrapVALUE, VALUE2Mesh);
defarraytype_ptr(Material, MATERIAL, MaterialWrapVALUE, VALUE2Material);
defarraytype_ptr(MaterialMap, MATERIAL_MAP, MaterialMapWrapVALUE, VALUE2MaterialMap);
defarraytype_ptr(ModelAnimation, MODEL_ANIMATION, ModelAnimationWrapVALUE, VALUE2ModelAnimation);
defarraytype_ptr(Transform, TRANSFORM, TransformWrapVALUE, VALUE2Transform);
defarraytype_ptr(AutomationEvent, AUTOMATION_EVENT, AutomationEventWrapVALUE, VALUE2AutomationEvent);
defarraytype_ptr(rlVertexBuffer, RL_VERTEX_BUFFER, rlVertexBufferWrapVALUE, VALUE2rlVertexBuffer);
defarraytype_ptr(rlDrawCall, RL_DRAW_CALL, rlDrawCallWrapVALUE, VALUE2rlDrawCall);

void Init_easy_raylib_c_array_void(void);

void Init_easy_raylib_c_array_types(void)
{
    empty_string = rb_interned_str_cstr("");
    rb_gc_register_address(&empty_string);
    close_bracket_string = rb_interned_str_cstr("]");
    rb_gc_register_address(&close_bracket_string);

    mRaylib_cCArray = rb_define_class_under(mRaylib, "CArray", rb_cObject);

    rb_undef_alloc_func(mRaylib_cCArray);

    rb_define_method(mRaylib_cCArray, "inspect", erl_CArray_inspect, 0);
    rb_define_method(mRaylib_cCArray, "to_s", erl_CArray_to_s, 0);
    rb_define_method(mRaylib_cCArray, "to_a", erl_CArray_to_a, 0);
    rb_define_alias(mRaylib_cCArray, "to_ary", "to_a");
    rb_define_method(mRaylib_cCArray, "to_a_subseq", erl_CArray_to_a_subseq, 2);
    rb_define_method(mRaylib_cCArray, "length", erl_CArray_length, 0);
    rb_define_method(mRaylib_cCArray, "count_no_mult", erl_CArray_count_no_mult, 0);
    rb_define_method(mRaylib_cCArray, "count_multiplier", erl_CArray_count_multiplier, 0);
    rb_define_method(mRaylib_cCArray, "each", erl_CArray_each, 0);
    rb_define_method(mRaylib_cCArray, "element_size", erl_CArray_get_element_size, 0);
    rb_define_method(mRaylib_cCArray, "size", erl_CArray_get_size, 0);
    rb_define_alias(mRaylib_cCArray, "bytesize", "size");
    rb_define_method(mRaylib_cCArray, "copy_elements", erl_CArray_copy_elements, 4);
    rb_define_method(mRaylib_cCArray, "binary_string", erl_CArray_to_binary_string, 0);
    rb_define_method(mRaylib_cCArray, "==", erl_CArray_double_equals_operator, 1);
    rb_define_method(mRaylib_cCArray, "hash", erl_CArray_hash, 0);
    rb_define_method(mRaylib_cCArray, "slice", erl_CArray_slice, 2);
    rb_define_method(mRaylib_cCArray, "+", erl_CArray_add_operator, 1);
    rb_define_method(mRaylib_cCArray, "memory_owner", erl_CArray_memory_owner, 0);

    rb_include_module(mRaylib_cCArray, rb_mEnumerable);

    mRaylib_cCArray_class_map = rb_hash_new();

#define defarraytypeclass_with_class_name(name, class_name)             \
    mRaylib_cCArray_c##name = rb_define_class_under(mRaylib_cCArray, #class_name, mRaylib_cCArray); \
    rb_define_const(mRaylib_cCArray_c##name, "ELEMENT_SIZE", SIZET2NUM(mRaylib_cCArray_c##name##_size)); \
    rb_define_singleton_method(mRaylib_cCArray_c##name, "create", erl_CArray_##name##_class_create, 1); \
    rb_define_singleton_method(mRaylib_cCArray_c##name, "create_with_length", erl_CArray_##name##_class_create_with_length, 1); \
    rb_define_singleton_method(mRaylib_cCArray_c##name, "create_from_binary_string", erl_CArray_##name##_class_create_from_binary_string, 1); \
    rb_define_singleton_method(mRaylib_cCArray_c##name, "valid_array?", erl_CArray_##name##_class_valid_array_qmark, 1); \
    rb_define_singleton_method(mRaylib_cCArray_c##name, "create_from_array", CArray_##name##_class_create_from_array, 1); \
    rb_define_method(mRaylib_cCArray_c##name, "[]", erl_CArray_##name##_bracket_operator_get, 1); \
    rb_define_method(mRaylib_cCArray_c##name, "[]=", CArray_##name##_bracket_operator_set, 2);

#define defarraytypeclass(name) \
    defarraytypeclass_with_class_name(name, name);

    defarraytypeclass(Int);
    defarraytypeclass(Short);
    defarraytypeclass(Float);
    defarraytypeclass(UnsignedChar);
    defarraytypeclass(UnsignedShort);
    defarraytypeclass(UnsignedInt);

    rb_hash_aset(mRaylib_cCArray_class_map, rb_cInteger, mRaylib_cCArray_cInt);
    rb_hash_aset(mRaylib_cCArray_class_map, rb_cFloat, mRaylib_cCArray_cFloat);

#define defarraytypeclass_ptr_with_class_name(name, class_name)         \
    defarraytypeclass_with_class_name(name, class_name);                \
    rb_hash_aset(mRaylib_cCArray_class_map, mRaylib_c##name, mRaylib_cCArray_c##name);

#define defarraytypeclass_ptr(name) \
    defarraytypeclass_ptr_with_class_name(name, name);

    defarraytypeclass_ptr(Rectangle);
    defarraytypeclass_ptr(Vector2);
    defarraytypeclass_ptr(Vector3);
    defarraytypeclass_ptr(Vector4);
    defarraytypeclass_ptr(Matrix);
    defarraytypeclass_ptr(Quaternion);
    defarraytypeclass_ptr(Color);
    defarraytypeclass_ptr(Image);
    defarraytypeclass_ptr(GlyphInfo);
    defarraytypeclass_ptr(BoneInfo);
    defarraytypeclass_ptr(Mesh);
    defarraytypeclass_ptr(Material);
    defarraytypeclass_ptr(MaterialMap);
    defarraytypeclass_ptr(ModelAnimation);
    defarraytypeclass_ptr(Transform);
    defarraytypeclass_ptr(AutomationEvent);

    defarraytypeclass_ptr_with_class_name(rlVertexBuffer, RLVertexBuffer);
    defarraytypeclass_ptr_with_class_name(rlDrawCall, RLDrawCall);

    Init_easy_raylib_c_array_void();

    rb_define_const(mRaylib_cCArray, "CLASS_MAP", mRaylib_cCArray_class_map);
}
