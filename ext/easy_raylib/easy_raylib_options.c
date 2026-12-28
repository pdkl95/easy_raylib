#include "easy_raylib.h"

VALUE mEasyRaylib_mOptions;

bool opt_warn_using_noop_unload = OPT_WARN_USING_NOOP_UNLOAD_DEFAULT;
bool opt_warn_lost_output_without_mutable_type = OPT_WARN_LOST_OUTPUT_WITHOUT_MUTABLE_TYPE_DEFAULT;
bool opt_transform_int_0_return_into_false = OPT_TRANSFORM_INT_0_RETURN_INTO_FALSE_DEFAULT;
int opt_carray_inspect_preview_length = OPT_CARRAY_INSPECT_PREVIEW_LENGTH_DEFAULT;

#define valopt(name, encfunc, decfunc)                  \
    static VALUE get_##name(VALUE self)                 \
    {                                                   \
        VALUE ret = encfunc(opt_##name);                \
        return ret;                                     \
    }                                                   \
                                                        \
    static VALUE set_##name(VALUE self, VALUE newvalue) \
    {                                                   \
        opt_##name = decfunc(newvalue);                 \
        return get_##name(self);                        \
    }

valopt(carray_inspect_preview_length, INT2NUM, NUM2INT);
//valopt(max_gather_buffer_size, SSIZET2NUM, NUM2SSIZET);
#undef valopt


#define boolopt(name)                                   \
    static VALUE get_##name(VALUE self)                 \
    {                                                   \
        if (opt_##name) {                               \
            return Qtrue;                               \
        } else {                                        \
            return Qfalse;                              \
        }                                               \
    }                                                   \
                                                        \
    static VALUE set_##name(VALUE self, VALUE newvalue) \
    {                                                   \
        if (RTEST(newvalue)) {                          \
            opt_##name = true;                          \
            return Qtrue;                               \
        } else {                                        \
            opt_##name = false;                         \
            return Qfalse;                              \
        }                                               \
    }

boolopt(warn_using_noop_unload);
boolopt(warn_lost_output_without_mutable_type);
boolopt(transform_int_0_return_into_false);
#undef boolopt

void Init_easy_raylib_options(void)
{
    mEasyRaylib_mOptions = rb_define_module_under(mEasyRaylib, "Options");

#define defopt(name) \
    rb_define_singleton_method(mEasyRaylib_mOptions, #name, get_##name, 0); \
    rb_define_singleton_method(mEasyRaylib_mOptions, #name "=", set_##name, 1);

    defopt(warn_using_noop_unload);
    defopt(warn_lost_output_without_mutable_type);
    defopt(transform_int_0_return_into_false);
    defopt(carray_inspect_preview_length);

#undef defopt
}
