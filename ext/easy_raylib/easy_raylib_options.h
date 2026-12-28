#ifndef EASY_RAYLIB_OPTIONS_H
#define EASY_RAYLIB_OPTIONS_H

extern VALUE mEasyRaylib_mOptions;

/*
 * OPTION: warn_using_noop_unload
 *
 * When an API call ("LoadFoo()") allocates memory, that memory
 * is immediately freed by calling the UnloadFoo() function
 * after copying the data into e.g. a ruby array. Tracking the
 * buffer would be far more complicated with little benefit.
 *
 * A consequence of this is that most of the UnloadFoo() functions
 * that are just wrappers around a call to free() are now NOOPs
 * when called from ruby.
 *
 * Setting this option to true enables printing a warning message
 * whenever one of these NOOP functions is called.
 *
 * When this option is false, these functions will remain a
 * silent NOOP.
 *
 * (This option only affects printing of the warning message;
 * no other behavior is affected)
 */
#define OPT_WARN_USING_NOOP_UNLOAD_DEFAULT (false)
extern bool opt_warn_using_noop_unload;

#define WARN_NOOP_FUNC(name) do {                       \
        if (opt_warn_using_noop_unload) {               \
            printf("Calling %s() is a NOOP!\n", #name); \
        }                                               \
    } while(0)


/*
 * OPTION: warn_lost_output_without_mutable_type
 *
 * Some functions return information using
 * C-style pass-by-reference, which is incompatible
 * with ruby's value types. The workaround is wrapping
 * the value types into an object wrapper
 * (The `Raylib::Mutable*` classes). However, the original
 * value types can still be used as an _input_ parameter;
 * the output value is skipped.
 *
 * If this option is Set to true, a warning message will be
 * printed whenever an output value would be lost because a
 * passed function parameter was a plain value type
 * instead of a Mutable wrapper object.
 *
 * When this option is false, the output value will be
 * dropped silenty.
 *
 * (This option only affects printing of the warning message;
 * no other behavior is affected)
 */
#define OPT_WARN_LOST_OUTPUT_WITHOUT_MUTABLE_TYPE_DEFAULT (false)
extern bool opt_warn_lost_output_without_mutable_type;

#define WARN_OUTPUT_LOST_WITHOUT_MUTABLE_TYPE(valuetype, mutabletype) do { \
        if (opt_warn_lost_output_without_mutable_type) {                \
            printf("a pass-by-reference output value was called with the value tyoe %s, which cannot receive an output value. Use a %s instead!\n", \
                   #valuetype, #mutabletype);                           \
        }                                                               \
    } while(0)


/*
 * OPTION: transform_int_0_return_into_false
 *
 * Many raylib functions return a boolean status, or use the
 * similar pattern of returning one of a handful of pre-defined
 * status state, such as [-1=ERROR, 0=VALID_FALSE, 1=VALID_TRUE].
 * In traditional C this was implemenmted as returning an int.
 * Unfortunately, returning any int - even 0 - is truthy in 
 *
 * When this option is false, functions that return 0 or 1
 * simply return the int unchanged.
 *
 * When this option is true, ONLY functions that return
 * 0 or 1 (or maybe 2 or 3 additional enumerated states)
 * AND when their return value is the integer 0 will have
 * their returned 0:Integer trasformed into false:FalseClass,
 * which makes direct use in "if" statements work properly:
 *
 * When false:
 *         do_something() if func() != 0
 * When true:
 *         do_something() if func()
 */
#define OPT_TRANSFORM_INT_0_RETURN_INTO_FALSE_DEFAULT (true)
extern bool opt_transform_int_0_return_into_false;

/*
 * OPTION: carray_inspect_preview_length
 *
 * Number of array elements to show in the string
 * returned from CArray#inspect.
 *
 * When negative:
 *         Disable length limit - the entire CArray will be shown.
 * When 0:
 *         Disable showing the contents of the CArray.
 * When positive:
 *         Limit the array element preview to that many items.
 *
 * Default: 4
 */
#define OPT_CARRAY_INSPECT_PREVIEW_LENGTH_DEFAULT (4)
extern int opt_carray_inspect_preview_length;


#endif /* EASY_RAYLIB_OPTIONS_H */
