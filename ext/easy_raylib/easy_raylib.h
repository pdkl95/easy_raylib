#ifndef EASY_RAYLIB_H
#define EASY_RAYLIB_H 1

#include "extconf.h"
#include "easy_raylib_memory.h"

#include "ruby.h"

#ifndef RAYLIB_H
#include "raylib/raylib.h"
#endif

#ifndef RLGL_H
#include "raylib/rlgl.h"
#endif

#ifdef BUILD_RAYGUI
#ifndef RAYGUI_H
#include "raygui/raygui.h"
#endif
#endif

#ifdef BUILD_PHYSAC
#ifndef PHYSAC_H
#include "physac/physac.h"
#endif
#endif

#ifdef BUILD_CHECK_FROZEN
#define erl_check_frozen(obj)  rb_check_frozen(obj)
#else
#define erl_check_frozen(obj)
#endif

#include <assert.h>

#define JOIN_(a,b) a##b
#define JOIN(a,b)  JOIN_(a,b)
#define WRAP_FUNC(name) JOIN(erl_,name)

#define W(name, numargs) \
    rb_define_module_function(mRaylib, #name, WRAP_FUNC(name), numargs);

#define Ci(name) \
    rb_define_const(mRaylib, #name, INT2FIX(name));

#define Cf(name) \
    rb_define_const(mRaylib, #name, DBL2NUM((double)name));

#define Cs(name) \
    rb_define_const(mRaylib, #name,  rb_str_new_static("" name "", strlen(name)));

#define Cb(name) \
    rb_define_const(mRaylib, #name, INT_TO_RB_BOOL(name));

#define INT_TO_RB_BOOL(x) ((x) ? Qtrue : Qfalse)

#define StringValueCStrOrNULL(x) (NIL_P(x) ? NULL : StringValueCStr(x))

#define OrNULL(val) \
    (NIL_P(val) ? NULL : (val))

#define NOT_IMPL(method) \
    rb_fatal("The ruby binding for %s() has not been implemented yet, Sorry!", #method);

#define NOT_IMPL_REASON(method, reason) \
    rb_fatal("The ruby binding for %s() has not been implemented yet, Sorry! (%s)", #method, reason);

#define NUM_ELEMENTS2(type,arr) (sizeof(arr)/sizeof(type))
#define NUM_ELEMENTS(arr) NUM_ELEMENTS2(arr[0],arr)

#define assert_null(x)     assert((x) == NULL)
#define assert_not_null(x) assert((x) != NULL)

#define INTZERO_P(x) ((TYPE(x) == T_FIXNUM) && (FIX2INT(x) == 0))
#define NIL_OR_INTZERO_P(x) (NIL_P(x) || INTZERO_P(x))

#define INT_OR_FALSE(x) ((((x) == 0) && opt_transform_int_0_return_into_false) ? Qfalse : INT2FIX(x))

char INT_OR_STR_TO_CHAR(VALUE obj);

static int clamp_int(int value, int min, int max)
{
    int result = (value < min) ? min : value;
    if (result > max) { result = max; }
    return result;
}

typedef VALUE (*class_writer_func)(VALUE self, VALUE newvalue);

extern VALUE mRaylib;
extern VALUE mRaylib_mConfig;
extern VALUE mEasyRaylib;

extern VALUE mRaylib_eError;
extern VALUE mRaylib_eExpectedCArrayError;

#include "easy_raylib_options.h"
#include "common_id_cache.h"
#include "convert_object_type.h"
#include "data_pointer.h"
#include "gather_array.h"
#include "c_array_types.h"
#include "raymath_structs.h"
#include "raylib_structs.h"
#include "rlgl_structs.h"
#ifdef BUILD_PHYSAC
#include "physac_structs.h"
#endif
#include "mutable_types.h"
#include "class_templates.h"
#include "uniform.h"

#ifdef DEBUG_UTIL
#include "debug_util.h"
#endif

#endif /* EASY_RAYLIB_H */
