#include "easy_raylib.h"

VALUE mRaylib_crlDrawCall;

#define RLDRAW_CALL_FIELDS 4
ID erl_rlDrawCall_keyword_ids[RLDRAW_CALL_FIELDS];

static VALUE erl_rlDrawCall_set_mode(VALUE self, VALUE newvalue);
static VALUE erl_rlDrawCall_set_vertexCount(VALUE self, VALUE newvalue);
static VALUE erl_rlDrawCall_set_vertexAlignment(VALUE self, VALUE newvalue);
static VALUE erl_rlDrawCall_set_textureId(VALUE self, VALUE newvalue);

class_writer_func erl_rlDrawCall_writer_func[] = {
    erl_rlDrawCall_set_mode,
    erl_rlDrawCall_set_vertexCount,
    erl_rlDrawCall_set_vertexAlignment,
    erl_rlDrawCall_set_textureId
};

static void erl_rlDrawCall_free(void *ptr)
{
    rlDrawCallWrap *wrap = ptr;

    ERL_SAFEFREE(wrap->draw_call);
    ERL_FREE(wrap);
}

const rb_data_type_t erl_rlDrawCall_type = {
    .wrap_struct_name = "RLDrawCall",
    .function = {
        .dmark = 0,
        .dfree = erl_rlDrawCall_free,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_rlDrawCall_wraponly_type = {
    .wrap_struct_name = "RLDrawCallWrapOnly",
    .parent = &erl_rlDrawCall_type,
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

static void rlDrawCall_setup_internal_object_refs(rlDrawCallWrap *wrap, VALUE self)
{
}

CLASS_TMPL_WRAP_PTR_FUNCTIONS(rlDrawCall, draw_call);

bool has_rlDrawCall_getters(VALUE obj)
{
    for (int i=0; i<RLDRAW_CALL_FIELDS; i++) {
        if (!rb_respond_to(obj, erl_rlDrawCall_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static VALUE erl_rlDrawCall_initialize(int argc, VALUE *argv, VALUE self)
{
    rlDrawCallWrap *wrap = VALUE2rlDrawCallWrap(self);
    rlDrawCall *pself = wrap->draw_call;

    VALUE kwargs[9];
    VALUE mode = Qnil;
    VALUE vertexCount = Qnil;
    VALUE vertexAlignment = Qnil;
    VALUE textureId = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &mode, &vertexCount, &vertexAlignment, &textureId, &opt);

    if ((vertexCount == Qnil) && (vertexAlignment == Qnil) && (textureId == Qnil)) {
        if (!NIL_P(mode)) {
            VALUE in = mode;
            if (has_rlDrawCall_getters(in)) {
                mode            = rb_funcall(in, erl_rlDrawCall_keyword_ids[0], 0);
                vertexCount     = rb_funcall(in, erl_rlDrawCall_keyword_ids[1], 0);
                vertexAlignment = rb_funcall(in, erl_rlDrawCall_keyword_ids[2], 0);
                textureId       = rb_funcall(in, erl_rlDrawCall_keyword_ids[3], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 entries (mode, vertexCount, vertexAlignment, textureId)");
                }

                mode            = rb_ary_entry(in, 0);
                vertexCount     = rb_ary_entry(in, 1);
                vertexAlignment = rb_ary_entry(in, 2);
                textureId       = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with RLDrawCall getters (mode, vertexCount, vertexAlignment, textureId) or 4 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_rlDrawCall_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { mode            = kwargs[0]; }
        if (kwargs[1] != Qundef) { vertexCount     = kwargs[1]; }
        if (kwargs[2] != Qundef) { vertexAlignment = kwargs[2]; }
        if (kwargs[3] != Qundef) { textureId       = kwargs[3]; }
    }

    if (mode == Qnil) {
        pself->mode = 0;
    } else {
        pself->mode = NUM2INT(mode);
    }

    if (vertexCount == Qnil) {
        pself->vertexCount = 0;
    } else {
        pself->vertexCount = NUM2INT(vertexCount);
    }

    if (vertexAlignment == Qnil) {
        pself->vertexAlignment = 0;
    } else {
        pself->vertexAlignment = NUM2INT(vertexAlignment);
    }

    if (textureId == Qnil) {
        pself->textureId = 0;
    } else {
        pself->textureId = NUM2UINT(textureId);
    }

    return self;
}

static VALUE erl_rlDrawCall_get_mode(VALUE self)
{
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    return INT2NUM(dc->mode);
}

static VALUE erl_rlDrawCall_get_vertexCount(VALUE self)
{
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    return INT2NUM(dc->vertexCount);
}

static VALUE erl_rlDrawCall_get_vertexAlignment(VALUE self)
{
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    return INT2NUM(dc->vertexAlignment);
}

static VALUE erl_rlDrawCall_get_textureId(VALUE self)
{
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    return UINT2NUM(dc->textureId);
}

static VALUE erl_rlDrawCall_set_mode(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    dc->mode = NUM2INT(newvalue);
    return INT2NUM(dc->mode);
}

static VALUE erl_rlDrawCall_set_vertexCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    dc->vertexCount = NUM2INT(newvalue);
    return INT2NUM(dc->vertexCount);
}

static VALUE erl_rlDrawCall_set_vertexAlignment(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    dc->vertexAlignment = NUM2INT(newvalue);
    return INT2NUM(dc->vertexAlignment);
}

static VALUE erl_rlDrawCall_set_textureId(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlDrawCall *dc = VALUE2rlDrawCall(self);
    dc->textureId = NUM2UINT(newvalue);
    return UINT2NUM(dc->textureId);
}

void Init_easy_raylib_rlgl_struct_draw_call(void)
{
    erl_rlDrawCall_keyword_ids[0] = erl_mode_id;
    erl_rlDrawCall_keyword_ids[1] = erl_vertexCount_id;
    erl_rlDrawCall_keyword_ids[2] = erl_vertexAlignment_id;
    erl_rlDrawCall_keyword_ids[3] = erl_textureId_id;

    CLASS_TMPL_def_class_with_name(rlDrawCall, RLDrawCall);
    CLASS_TNPL_def_alloc(rlDrawCall);
    CLASS_TMPL_def_initialize_copy(rlDrawCall);

    rb_define_method(mRaylib_crlDrawCall, "initialize",  erl_rlDrawCall_initialize, -1);

    rb_define_method(mRaylib_crlDrawCall, "mode",  erl_rlDrawCall_get_mode, 0);
    rb_define_method(mRaylib_crlDrawCall, "vertexCount",  erl_rlDrawCall_get_vertexCount, 0);
    rb_define_method(mRaylib_crlDrawCall, "vertexAlignment",  erl_rlDrawCall_get_vertexAlignment, 0);
    rb_define_method(mRaylib_crlDrawCall, "textureId",  erl_rlDrawCall_get_textureId, 0);

    rb_define_method(mRaylib_crlDrawCall, "mode=", erl_rlDrawCall_set_mode, 1);
    rb_define_method(mRaylib_crlDrawCall, "vertexCount=", erl_rlDrawCall_set_vertexCount, 1);
    rb_define_method(mRaylib_crlDrawCall, "vertexAlignment=", erl_rlDrawCall_set_vertexAlignment, 1);
    rb_define_method(mRaylib_crlDrawCall, "textureId=", erl_rlDrawCall_set_textureId, 1);
}
