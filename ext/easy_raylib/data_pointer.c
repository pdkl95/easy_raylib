#include "easy_raylib.h"
#include "data_pointer.h"

st_table *class_get_pointer_info_table = NULL;

static int class_type_compare_func(st_data_t a, st_data_t b)
{
    return a != b;
}

static st_index_t class_type_hash_func(st_data_t obj)
{
    return FIX2LONG(rb_hash((VALUE)obj));
}

struct st_hash_type class_get_pointer_info_hash_type = {
    .compare = &class_type_compare_func,
    .hash    = &class_type_hash_func
};

void add_class_get_pointer_info_function(VALUE klass, get_data_pointer_info_func func)
{
    rb_st_insert(class_get_pointer_info_table, (st_data_t)klass, (st_data_t)func);
}

static get_data_pointer_info_func find_class_get_pointer_info_function(VALUE klass)
{
    st_data_t result;
    if (rb_st_lookup(class_get_pointer_info_table, (st_data_t)klass, &result)) {
        return (get_data_pointer_info_func)result;
    } else {
        return NULL;
    }
}

static struct_data_pointer_info *get_struct_data_pointer_info(VALUE struct_obj)
{
    VALUE klass = rb_obj_class(struct_obj);

    get_data_pointer_info_func get_pointer_info = find_class_get_pointer_info_function(klass);
    if (!get_pointer_info) {
        return NULL;
    }

    static struct_data_pointer_info info = { 0 };
    if (get_pointer_info(struct_obj, &info)) {
        return &info;
    } else {
        return NULL;
    }
}

unsigned char *get_data_pointer_from_value_with_offset(VALUE data, VALUE dataSize, int *output_size, int offset)
{
    if (offset < 0) {
        rb_raise(rb_eArgError, "offset (%d) cannot be negative", offset);
    }

    unsigned char *pointer = NULL;
    int detected_size = 0;
    int requested_size = NUM2INT(dataSize);

    switch (TYPE(data)) {
    case T_STRING:
        char *charpointer;
        RSTRING_GETMEM(data, charpointer, detected_size);
        pointer = (unsigned char *)charpointer;
        break;

    case T_DATA:
        if (is_carray(data)) {
            carray *ref = VALUE2carray(data);
            detected_size = carray_get_array_size(ref);
            pointer = carray_get_pointer(ref);

        } else {
            struct_data_pointer_info *info = get_struct_data_pointer_info(data);
            if (info) {
                pointer = info->pointer;
                detected_size = info->size;

            } else {
                rb_raise(rb_eTypeError,
                         "Cannot extract a data pointer from unsupported object %+"PRIsVALUE,
                         data);
            }
        }
        break;

    default:
        rb_raise(rb_eTypeError,
                 "Cannot extract a data pointer from %+"PRIsVALUE" with ruby type %d",
                 data, TYPE(data));
    }

    if ((detected_size - offset) >= requested_size) {
        if (requested_size > -1) {
            if (output_size) {
                *output_size = requested_size;
            }
        } else {
            if (output_size) {
                *output_size = detected_size;
            }
        }
        return pointer;
    } else {
        if (offset > 0) {
            rb_raise(rb_eArgError,
                     "Requested %d bytes in dataSize, but data only had %d bytes (minus %d bytes offset)",
                     requested_size, detected_size, offset);
        } else {
            rb_raise(rb_eArgError,
                     "Requested %d bytes in dataSize, but data only had %d bytes",
                     requested_size, detected_size);
        }
    }
}

void Init_easy_raylib_data_pointer(void)
{
    class_get_pointer_info_table = rb_st_init_table(&class_get_pointer_info_hash_type);
}
