#ifndef EASY_RAYLIB_DATA_POINTER_H
#define EASY_RAYLIB_DATA_POINTER_H

typedef struct struct_data_pointer_info {
    /*
     * WARNING: .pointer is referring to memory managed by ruby's GC.
     *          Do NOT save the pointer longer than the calling function.
     *          Consider if using RB_GC_GUARD() is necessary.
     */
    void *pointer;
    int size;
} struct_data_pointer_info;

typedef bool (*get_data_pointer_info_func)(VALUE obj, struct_data_pointer_info *info);

void add_class_get_pointer_info_function(VALUE klass, get_data_pointer_info_func func);

unsigned char *get_data_pointer_from_value_with_offset(VALUE data, VALUE dataSize, int *output_size, int offset);

static inline unsigned char *get_data_pointer_from_value(VALUE data, VALUE dataSize, int *output_size)
{
    return get_data_pointer_from_value_with_offset(data, dataSize, output_size, 0);
}

static inline unsigned char *get_data_pointer_no_size_check(VALUE data, int *output_size)
{
    return get_data_pointer_from_value(data, INT2FIX(-1), output_size);
}

#if defined __has_builtin
#  if __has_builtin (__builtin_bswap32)
#    define real_byte_swap_uint32(x) __builtin_bswap32(x)
#  endif
#endif
#ifndef real_byte_swap_uint32
static inline uint32_t real_byte_swap_uint32(uint32_t x)
{
    return ( ((0xff000000 & (x)) >> 24) |
             ((0x00ff0000 & (x)) >>  8) |
             ((0x0000ff00 & (x)) <<  8) |
             ((0x000000ff & (x)) << 24) );
}
#endif

static inline void swap_byte_order_unsigned_ints(unsigned int *p, int n)
{
    for (int i=0; i<n; i++) {
        uint32_t tmp = p[i];
        p[i] = real_byte_swap_uint32(tmp);
    }
}

#endif /* EASY_RAYLIB_DATA_POINTER_H */
