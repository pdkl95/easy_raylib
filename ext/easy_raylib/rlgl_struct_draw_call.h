#ifndef EASY_RAYLIB_RLGL_STRUCT_DRAW_CALL_H
#define EASY_RAYLIB_RLGL_STRUCT_DRAW_CALL_H

extern VALUE mRaylib_crlDrawCall;
extern const rb_data_type_t erl_rlDrawCall_type;

typedef struct rlDrawCallWrap {
    rlDrawCall *draw_call;
} rlDrawCallWrap;

static inline rlDrawCallWrap *VALUE2rlDrawCallWrap(VALUE draw_call)
{
    rlDrawCallWrap *wrap;
    TypedData_Get_Struct(draw_call,
                         rlDrawCallWrap,
                         &erl_rlDrawCall_type,
                         wrap);
    return wrap;
}

static inline rlDrawCall *VALUE2rlDrawCall(VALUE draw_call)
{
    rlDrawCallWrap *wrap = VALUE2rlDrawCallWrap(draw_call);
    return wrap->draw_call;
}

VALUE rlDrawCallWrapVALUE(rlDrawCall *draw_call);
VALUE rlDrawCall2VALUE(rlDrawCall draw_call);

void Init_easy_raylib_rlgl_struct_draw_call(void);

#endif /*EASY_RAYLIB_RLGL_STRUCT_DRAW_CALL_H*/
