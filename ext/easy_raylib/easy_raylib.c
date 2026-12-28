#include "easy_raylib.h"

VALUE mRaylib;
VALUE mRaylib_mConfig;
VALUE mEasyRaylib;

VALUE mRaylib_eError;
VALUE mRaylib_eExpectedCArrayError;

char INT_OR_STR_TO_CHAR(VALUE obj)
{
    switch (TYPE(obj)) {
    case T_FIXNUM:
        return FIX2INT(obj);

    case T_STRING:
        long len = 1;
        char *str = rb_str_subpos(obj, 0, &len);
        if (str && len > 0) {
            return str[0];
        } else {
            rb_raise(rb_eArgError, "Expected a 1-char String or Integer, but was given: %+"PRIsVALUE, obj);
        }

    default:
        rb_raise(rb_eArgError, "Expected a 1-char String or Integer, but was given: %+"PRIsVALUE, obj);
    }
}

void Init_easy_raylib_options(void);
void Init_easy_raylib_common_id_cache(void);
void Init_easy_raylib_data_pointer(void);
void Init_easy_raylib_mutable_types(void);
void Init_easy_raylib_raylib_constants(void);
void Init_easy_raylib_rlgl_constants(void);
void Init_easy_raylib_c_array_types(void);
void Init_easy_raylib_module_audio(void);
void Init_easy_raylib_module_core(void);
void Init_easy_raylib_module_models(void);
void Init_easy_raylib_module_shapes(void);
void Init_easy_raylib_module_text(void);
void Init_easy_raylib_module_textures(void);
void Init_easy_raylib_module_camera(void);

void Init_easy_raylib_rlgl_functions_opengl(void);
void Init_easy_raylib_rlgl_functions_rlgl(void);

#ifdef BUILD_RAYGUI
void Init_easy_raylib_raygui_constants(void);
void Init_easy_raylib_raygui_controls(void);
void Init_easy_raylib_raygui_functions(void);
void Init_easy_raylib_raygui_impl(void);
#endif

#ifdef BUILD_PHYSAC
void Init_easy_raylib_physac_functions(void);
#endif

RUBY_FUNC_EXPORTED void
Init_easy_raylib(void)
{
    mRaylib = rb_define_module("Raylib");
    mRaylib_mConfig = rb_define_module_under(mRaylib, "Config");
    mEasyRaylib = rb_define_module("EasyRaylib");

    mRaylib_eError = rb_define_class_under(mRaylib, "Error", rb_eStandardError);
    mRaylib_eExpectedCArrayError = rb_define_class_under(mRaylib, "ExpectedCArrayError", mRaylib_eError);

    Init_easy_raylib_options();
    Init_easy_raylib_common_id_cache();

#ifdef DEBUG_UTIL
    Init_easy_raylib_debug_util();
#endif /*DEBUG_UTIL*/

    Init_easy_raylib_data_pointer();
    Init_easy_raylib_mutable_types();

    Init_easy_raylib_raylib_constants();
    Init_easy_raylib_rlgl_constants();

    Init_easy_raylib_raymath_structs();
    Init_easy_raylib_raylib_structs();
    Init_easy_raylib_rlgl_structs();
#ifdef BUILD_PHYSAC
    rb_define_const(mRaylib, "BUILD_PHYSAC", Qtrue);
    Init_easy_raylib_physac_structs();
#else
    rb_define_const(mRaylib, "BUILD_PHYSAC", Qfalse);
#endif

    Init_easy_raylib_module_core();
    Init_easy_raylib_module_audio();
    Init_easy_raylib_module_models();
    Init_easy_raylib_module_shapes();
    Init_easy_raylib_module_text();
    Init_easy_raylib_module_textures();
    Init_easy_raylib_module_camera();

    Init_easy_raylib_rlgl_functions_opengl();
    Init_easy_raylib_rlgl_functions_rlgl();

#ifdef BUILD_RAYGUI
    rb_define_const(mRaylib, "BUILD_RAYGUI", Qtrue);

    Init_easy_raylib_raygui_constants();
    Init_easy_raylib_raygui_controls();
    Init_easy_raylib_raygui_functions();
    Init_easy_raylib_raygui_impl();
#else
    rb_define_const(mRaylib, "BUILD_RAYGUI", Qfalse);
#endif

#ifdef BUILD_PHYSAC
    Init_easy_raylib_physac_functions();
#endif

    Init_easy_raylib_c_array_types();
}
