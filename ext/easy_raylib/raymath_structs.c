#include "easy_raylib.h"
#include "raymath_structs.h"

#define RAYMATH_STATIC_INLINE
#include "raylib/raymath.h"

/******************************
 * extrs float-only functions *
 ******************************/

VALUE erl_Clamp(VALUE self, VALUE value, VALUE min, VALUE max)
{
    float ret = Clamp((float)NUM2DBL(value),
                      (float)NUM2DBL(min),
                      (float)NUM2DBL(max));
    return DBL2NUM((double)ret);
}

VALUE erl_Lerp(VALUE self, VALUE start, VALUE end, VALUE amount)
{
    float ret = Lerp((float)NUM2DBL(start),
                     (float)NUM2DBL(end),
                     (float)NUM2DBL(amount));
    return DBL2NUM((double)ret);
}

VALUE erl_Normalize(VALUE self, VALUE value, VALUE start, VALUE end)
{
    float ret = Normalize((float)NUM2DBL(value),
                          (float)NUM2DBL(start),
                          (float)NUM2DBL(end));
    return DBL2NUM((double)ret);
}

VALUE erl_Remap(VALUE self, VALUE value, VALUE inputStart, VALUE inputEnd, VALUE outputStart, VALUE outputEnd)
{
    float ret = Remap((float)NUM2DBL(value),
                      (float)NUM2DBL(inputStart),
                      (float)NUM2DBL(inputEnd),
                      (float)NUM2DBL(outputStart),
                      (float)NUM2DBL(outputEnd));
    return DBL2NUM((double)ret);
}

VALUE erl_Wrap(VALUE self, VALUE value, VALUE min, VALUE max)
{
    float ret = Wrap((float)NUM2DBL(value),
                     (float)NUM2DBL(min),
                     (float)NUM2DBL(max));
    return DBL2NUM((double)ret);
}

VALUE erl_FloatEquals(VALUE self, VALUE x, VALUE y)
{
    float ret = FloatEquals((float)NUM2DBL(x),
                            (float)NUM2DBL(y));
    return DBL2NUM((double)ret);
}

/*************************************************************************/

void Init_easy_raylib_raymath_structs(void)
{
    Init_easy_raylib_raymath_struct_vector2();
    Init_easy_raylib_raymath_struct_vector3();
    Init_easy_raylib_raymath_struct_vector4();
    Init_easy_raylib_raymath_struct_matrix();
    Init_easy_raylib_raymath_struct_quaternion();

    /* extrs float-only functions */
    W(Clamp, 3);
    W(Lerp, 3);
    W(Normalize, 3);
    W(Remap, 5);
    W(Wrap, 3);
    W(FloatEquals, 2);
}
