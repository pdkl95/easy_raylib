#ifndef CLASS_TEMPLATES_H
#define CLASS_TEMPLATES_H

/***************************************************************
 * basic function registration
 */

#define CLASS_TMPL_def_class_with_name(class_type, class_name)     \
    mRaylib_c##class_type = rb_define_class_under(mRaylib,         \
                                                     #class_name,  \
                                                     rb_cObject);  \
    add_class_get_pointer_info_function(mRaylib_c##class_type,     \
                                        erl_##class_type##_get_pointer_info);

#define CLASS_TMPL_def_class(class_type)                           \
    CLASS_TMPL_def_class_with_name(class_type, class_type);

#define CLASS_TNPL_def_alloc(class_type)            \
    rb_define_alloc_func(mRaylib_c##class_type,     \
                         erl_##class_type##_alloc);

#define CLASS_TMPL_def_initialize_copy(class_type)       \
    rb_define_method(mRaylib_c##class_type,              \
                     "initialize_copy",                  \
                     erl_##class_type##_initialize_copy, \
                     1);

#define CLASS_TMPL_def_bytesize(class_type)              \
    rb_define_method(mRaylib_c##class_type,              \
                     "bytesize",                         \
                     erl_##class_type##_bytesize,        \
                     0);

#define CLASS_TMPL_def_set(class_type)          \
    rb_define_method(mRaylib_c##class_type,     \
                     "set",                     \
                     erl_##class_type##_set,    \
                     -1);

#define CLASS_TMPL_def_copy(class_type)         \
    rb_define_method(mRaylib_c##class_type,     \
                     "copy",                    \
                     erl_##class_type##_copy,   \
                     1);

#define CLASS_TMPL_def_class_initialize_params(class_type) \
    rb_define_singleton_method(mRaylib_c##class_type,      \
                               "initialize_params",        \
                               erl_##class_type##_class_initialize_params, \
                               0);

#define CLASS_TMPL_BASIC_DEFS(class_type)       \
    CLASS_TMPL_def_class(class_type);           \
    CLASS_TNPL_def_alloc(class_type);           \
    CLASS_TMPL_def_initialize_copy(class_type); \
    CLASS_TMPL_def_bytesize(class_type);        \
    CLASS_TMPL_def_set(class_type);             \
    CLASS_TMPL_def_copy(class_type);            \
    CLASS_TMPL_def_class_initialize_params(class_type);


/***************************************************************
 * Basic function definitions
 */

#define CLASS_TMPL_ALLOC_WITH_TYPE(class_type, struct_type) \
    static VALUE erl_##class_type##_alloc(VALUE klass)      \
    {                                                       \
        class_type *pstruct;                                \
        VALUE obj = TypedData_Make_Struct(                  \
            klass,                                          \
            struct_type,                                    \
            &erl_##class_type##_type,                       \
            pstruct);                                       \
        return obj;                                         \
    }

#define CLASS_TMPL_ALLOC(class_type) \
    CLASS_TMPL_ALLOC_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_ctype2VALUE_WITH_TYPE(class_type, struct_type) \
    VALUE class_type##2VALUE(class_type orig_struct)              \
    {                                                             \
        class_type *pstruct;                                      \
        VALUE obj = TypedData_Make_Struct(                        \
            mRaylib_c##class_type,                             \
            struct_type,                                          \
            &erl_##class_type##_type,                             \
            pstruct);                                             \
        *pstruct = orig_struct;                                   \
        return obj;                                               \
    }

#define CLASS_TMPL_ctype2VALUE(class_type) \
    CLASS_TMPL_ctype2VALUE_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_INITIALIZE_COPY(class_type)        \
    static VALUE erl_##class_type##_initialize_copy(  \
        VALUE self,                                   \
        VALUE orig)                                   \
    {                                                 \
        class_type *vself = VALUE2##class_type(self); \
        class_type *vorig = VALUE2##class_type(orig); \
        *vself = *vorig;                              \
        return self;                                  \
    }

#define CLASS_TMPL_BYTESIZE_WITH_TYPE(class_type, struct_type)  \
    static VALUE erl_##class_type##_bytesize(VALUE self)        \
    {                                                           \
        return SIZET2NUM(sizeof(struct_type));                  \
    }

#define CLASS_TMPL_BYTESIZE(class_type)  \
    CLASS_TMPL_BYTESIZE_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_GET_POINTER_INFO_WITH_TYPE(class_type, struct_type) \
    static bool erl_##class_type##_get_pointer_info(                   \
        VALUE obj,                                                     \
        struct_data_pointer_info *info)                                \
    {                                                                  \
        class_type *pobj = VALUE2##class_type(obj);                    \
        if (pobj) {                                                    \
            info->pointer = (void *)pobj;                              \
            info->size = sizeof(struct_type);                          \
            return true;                                               \
        } else {                                                       \
            return false;                                              \
        }                                                              \
    }

#define CLASS_TMPL_GET_POINTER_INFO(class_type) \
    CLASS_TMPL_GET_POINTER_INFO_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_SET_WITH_TYPE(class_type, struct_type)                  \
    static VALUE erl_##class_type##_set(int argc, VALUE *argv, VALUE self) \
    {                                                                      \
        int num_ids = NUM_ELEMENTS(erl_##class_type##_keyword_ids);        \
        if (argc > num_ids) {                                              \
            rb_raise(rb_eArgError, "too many args (max %d)", num_ids);     \
        }                                                                  \
        for (int i=0; i<num_ids; i++) {                                    \
            class_writer_func f = erl_##class_type##_writer_func[i];       \
            f(self, argv[i]);                                              \
        }                                                                  \
        return self;                                                       \
    }

#define CLASS_TMPL_SET(class_type) \
    CLASS_TMPL_SET_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_COPY_WITH_TYPE(class_type, struct_type) \
    static VALUE erl_##class_type##_copy(VALUE self, VALUE other) \
    {                                                      \
        int num_ids = NUM_ELEMENTS(erl_##class_type##_keyword_ids); \
        for (int i=0; i<num_ids; i++) {                    \
            VALUE tmp = rb_funcall(other, erl_##class_type##_keyword_ids[i], 0); \
            class_writer_func f = erl_##class_type##_writer_func[i]; \
            f(self, tmp);                                  \
        }                                                  \
        return other;                                      \
    }

#define CLASS_TMPL_COPY(class_type) \
    CLASS_TMPL_COPY_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_CLASS_INIT_PARAMS_WITH_TYPE(class_type, struct_type) \
    static VALUE erl_##class_type##_class_initialize_params(VALUE self) \
    {                                                                   \
        int num_ids = NUM_ELEMENTS(erl_##class_type##_keyword_ids);     \
        VALUE list = rb_ary_new_capa(num_ids);                          \
        for (int i=0; i<num_ids; i++) {                                 \
            ID kwid = erl_##class_type##_keyword_ids[i];                \
            VALUE idsym = rb_id2sym(kwid);                              \
            rb_ary_store(list, i, idsym);                               \
        }                                                               \
        return list;                                                    \
    }

#define CLASS_TMPL_CLASS_INIT_PARAMS(class_type) \
    CLASS_TMPL_CLASS_INIT_PARAMS_WITH_TYPE(class_type, class_type)

#define CLASS_TMPL_BASIC_FUNCTIONS(class_type) \
    CLASS_TMPL_ALLOC(class_type);              \
    CLASS_TMPL_ctype2VALUE(class_type);        \
    CLASS_TMPL_INITIALIZE_COPY(class_type);    \
    CLASS_TMPL_BYTESIZE(class_type);           \
    CLASS_TMPL_GET_POINTER_INFO(class_type);   \
    CLASS_TMPL_SET(class_type);                \
    CLASS_TMPL_COPY(class_type);               \
    CLASS_TMPL_CLASS_INIT_PARAMS(class_type);


/***************************************************************
 * wrapped-struct function definitions
 */

#define CLASS_TMPL_WRAP_ALLOC(class_type, struct_field)     \
    static VALUE erl_##class_type##_alloc(VALUE klass)      \
    {                                                       \
        class_type##Wrap *wrap;                             \
        VALUE obj = TypedData_Make_Struct(                  \
            klass,                                          \
            class_type##Wrap,                               \
            &erl_##class_type##_type,                       \
            wrap);                                          \
        class_type##_setup_internal_object_refs(wrap, obj); \
        return obj;                                         \
    }

#define CLASS_TMPL_WRAP_ctype2VALUE(class_type, struct_field) \
    VALUE class_type##2VALUE(class_type orig_struct)          \
    {                                                         \
        class_type##Wrap *wrap;                               \
        VALUE obj = TypedData_Make_Struct(                    \
            mRaylib_c##class_type,                            \
            class_type##Wrap,                                 \
            &erl_##class_type##_type,                         \
            wrap);                                            \
        wrap->struct_field = orig_struct;                     \
        class_type##_setup_internal_object_refs(wrap, obj);   \
        return obj;                                           \
    }

#define CLASS_TMPL_WRAP_INITIALIZE_COPY(class_type, struct_field)     \
    static VALUE erl_##class_type##_initialize_copy(                  \
        VALUE self,                                                   \
        VALUE orig)                                                   \
    {                                                                 \
        class_type##Wrap *wrap_self = VALUE2##class_type##Wrap(self); \
        class_type##Wrap *wrap_orig = VALUE2##class_type##Wrap(orig); \
        wrap_self->struct_field = wrap_orig->struct_field;            \
        class_type##_setup_internal_object_refs(wrap_self, self);     \
        return self;                                                  \
    }

#define CLASS_TMPL_WRAP_BYTESIZE(class_type, struct_field)  \
    static VALUE erl_##class_type##_bytesize(VALUE self)    \
    {                                                       \
        return SIZET2NUM(sizeof(class_type));               \
    }

#define CLASS_TMPL_WRAP_GET_POINTER_INFO(class_type, struct_field) \
    static bool erl_##class_type##_get_pointer_info(                    \
        VALUE obj,                                                      \
        struct_data_pointer_info *info)                                 \
    {                                                                   \
        class_type##Wrap *wrap_obj = VALUE2##class_type##Wrap(obj);     \
        if (wrap_obj) {                                                 \
            info->pointer = (void *)(&(wrap_obj->struct_field));        \
            info->size = sizeof(class_type);                            \
            return true;                                                \
        } else {                                                        \
            return false;                                               \
        }                                                               \
    }

#define CLASS_TMPL_WRAP_FUNCTIONS(class_type, struct_field)      \
    CLASS_TMPL_WRAP_ALLOC(class_type, struct_field);             \
    CLASS_TMPL_WRAP_ctype2VALUE(class_type, struct_field);       \
    CLASS_TMPL_WRAP_INITIALIZE_COPY(class_type, struct_field);   \
    CLASS_TMPL_WRAP_BYTESIZE(class_type, struct_field);          \
    CLASS_TMPL_WRAP_GET_POINTER_INFO(class_type, struct_field);  \
    CLASS_TMPL_SET(class_type);                                  \
    CLASS_TMPL_COPY(class_type);                                 \
    CLASS_TMPL_CLASS_INIT_PARAMS(class_type);


/***************************************************************
 * wrapped-pointer-to-struct function definitions
 */

#define CLASS_TMPL_WRAP_PTR_CREATE_STRUCT(class_type, struct_field) \
    static void class_type##_create_struct(                         \
        class_type##Wrap *wrap,                                     \
        class_type *content)                                        \
    {                                                               \
        class_type *p = ERL_CALLOC(1, sizeof(class_type));          \
        if (content) {                                              \
            memcpy(p, content, sizeof(class_type));                 \
        }                                                           \
        wrap->struct_field = p;                                     \
    }

#define CLASS_TMPL_WRAP_PTR_ALLOC(class_type, struct_field) \
    static VALUE erl_##class_type##_alloc(VALUE klass)      \
    {                                                       \
        class_type##Wrap *wrap;                             \
        VALUE obj = TypedData_Make_Struct(                  \
            klass,                                          \
            class_type##Wrap,                               \
            &erl_##class_type##_type,                       \
            wrap);                                          \
        class_type##_create_struct(wrap, NULL);             \
        class_type##_setup_internal_object_refs(wrap, obj); \
        return obj;                                         \
    }

#define CLASS_TMPL_WRAP_PTR_ctype2VALUE(class_type, struct_field) \
    VALUE class_type##2VALUE(class_type orig_struct)              \
    {                                                             \
        class_type##Wrap *wrap;                                   \
        VALUE obj = TypedData_Make_Struct(                        \
            mRaylib_c##class_type,                                \
            class_type##Wrap,                                     \
            &erl_##class_type##_type,                             \
            wrap);                                                \
        class_type##_create_struct(wrap, &orig_struct);           \
        class_type##_setup_internal_object_refs(wrap, obj);       \
        return obj;                                               \
    }

#define CLASS_TMPL_WRAP_PTR_ctypeWrapVALUE(class_type, struct_field) \
    VALUE class_type##WrapVALUE(class_type *orig_struct)             \
    {                                                                \
        class_type##Wrap *wrap;                                      \
        VALUE obj = TypedData_Make_Struct(                           \
            mRaylib_c##class_type,                                   \
            class_type##Wrap,                                        \
            &erl_##class_type##_wraponly_type,                       \
            wrap);                                                   \
        wrap->struct_field = orig_struct;                            \
        class_type##_setup_internal_object_refs(wrap, obj);          \
        return obj;                                                  \
    }

#define CLASS_TMPL_WRAP_PTR_INITIALIZE_COPY(class_type, struct_field)   \
    static VALUE erl_##class_type##_initialize_copy(                    \
        VALUE self,                                                     \
        VALUE orig)                                                     \
    {                                                                   \
        class_type##Wrap *wrap_self = VALUE2##class_type##Wrap(self);   \
        class_type##Wrap *wrap_orig = VALUE2##class_type##Wrap(orig);   \
        class_type##_create_struct(wrap_self, wrap_orig->struct_field); \
        class_type##_setup_internal_object_refs(wrap_self, self);       \
        return self;                                                    \
    }

#define CLASS_TMPL_WRAP_PTR_BYTESIZE(class_type, struct_fiels)  \
    static VALUE erl_##class_type##_bytesize(VALUE self)        \
    {                                                           \
        return SIZET2NUM(sizeof(class_type));                   \
    }

#define CLASS_TMPL_WRAP_PTR_GET_POINTER_INFO(class_type, struct_field)  \
    static bool erl_##class_type##_get_pointer_info(                    \
        VALUE obj,                                                      \
        struct_data_pointer_info *info)                                 \
    {                                                                   \
        class_type##Wrap *wrap_obj = VALUE2##class_type##Wrap(obj);     \
        if (wrap_obj) {                                                 \
            info->pointer = (void *)wrap_obj->struct_field;             \
            info->size = sizeof(class_type);                            \
            return true;                                                \
        } else {                                                        \
            return false;                                               \
        }                                                               \
    }

#define CLASS_TMPL_WRAP_PTR_FUNCTIONS(class_type, struct_field)      \
    CLASS_TMPL_WRAP_PTR_CREATE_STRUCT(class_type, struct_field);     \
    CLASS_TMPL_WRAP_PTR_ALLOC(class_type, struct_field);             \
    CLASS_TMPL_WRAP_PTR_ctype2VALUE(class_type, struct_field);       \
    CLASS_TMPL_WRAP_PTR_ctypeWrapVALUE(class_type, struct_field);    \
    CLASS_TMPL_WRAP_PTR_INITIALIZE_COPY(class_type, struct_field);   \
    CLASS_TMPL_WRAP_PTR_BYTESIZE(class_type, struct_field);          \
    CLASS_TMPL_WRAP_PTR_GET_POINTER_INFO(class_type, struct_field);  \
    CLASS_TMPL_SET(class_type);                                      \
    CLASS_TMPL_COPY(class_type);                                     \
    CLASS_TMPL_CLASS_INIT_PARAMS(class_type);

#define CLASS_TMPL_WRAP_PTR_FUNCTIONS_NO_WrapVALUE(class_type, struct_field) \
    CLASS_TMPL_WRAP_PTR_CREATE_STRUCT(class_type, struct_field);     \
    CLASS_TMPL_WRAP_PTR_ALLOC(class_type, struct_field);             \
    CLASS_TMPL_WRAP_PTR_ctype2VALUE(class_type, struct_field);       \
    CLASS_TMPL_WRAP_PTR_INITIALIZE_COPY(class_type, struct_field);   \
    CLASS_TMPL_WRAP_PTR_BYTESIZE(class_type, struct_field);          \
    CLASS_TMPL_WRAP_PTR_GET_POINTER_INFO(class_type, struct_field);  \
    CLASS_TMPL_SET(class_type);                                      \
    CLASS_TMPL_COPY(class_type);                                     \
    CLASS_TMPL_CLASS_INIT_PARAMS(class_type);


#endif /* CLASS_TEMPLATES_H */
