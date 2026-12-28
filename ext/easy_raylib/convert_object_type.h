#ifndef EASY_RAYLIB_CONVERT_OBJECT_TYPE_H
#define EASY_RAYLIB_CONVERT_OBJECT_TYPE_H

static inline VALUE convert_to_array(VALUE obj)
{
    if (rb_respond_to(obj, erl_to_a_id)) {
        return rb_funcall(obj, erl_to_a_id, 0);
    } else if (rb_respond_to(obj, erl_to_ary_id)) {
        return rb_funcall(obj, erl_to_ary_id, 0);
    } else {
        return Qnil;
    }
}

static inline VALUE convert_to_int(VALUE obj)
{
    if (rb_respond_to(obj, erl_to_i_id)) {
        return rb_funcall(obj, erl_to_i_id, 0);
    } else if (rb_respond_to(obj, erl_to_int_id)) {
        return rb_funcall(obj, erl_to_int_id, 0);
    } else {
        return Qnil;
    }
}

static inline VALUE convert_to_array_or_int_or_self(VALUE obj)
{
    VALUE newobj = convert_to_array(obj);
    if (!NIL_P(newobj)) {
        return newobj;
    }

    newobj = convert_to_int(obj);
    if (!NIL_P(newobj)) {
        return newobj;
    }

    return obj;
}

#endif /* EASY_RAYLIB_CONVERT_OBJECT_TYPE_H */
