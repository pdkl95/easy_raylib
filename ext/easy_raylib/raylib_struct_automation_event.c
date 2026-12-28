#include "easy_raylib.h"

VALUE mRaylib_cAutomationEvent;

ID erl_AutomationEvent_keyword_ids[3];

static VALUE erl_AutomationEvent_set_frame(VALUE self, VALUE newvalue);
static VALUE erl_AutomationEvent_set_type(VALUE self, VALUE newvalue);
static VALUE erl_AutomationEvent_set_params(VALUE self, VALUE newvalue);

class_writer_func erl_AutomationEvent_writer_func[] = {
    erl_AutomationEvent_set_frame,
    erl_AutomationEvent_set_type,
    erl_AutomationEvent_set_params,
};

const rb_data_type_t erl_AutomationEvent_type = {
    .wrap_struct_name = "AutomationEvent",
    .function = {
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
#ifdef EMBED_AUTOMATION_EVENT
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED | RUBY_TYPED_EMBEDDABLE,
#else
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
#endif
};

const rb_data_type_t erl_AutomationEvent_wraponly_type = {
    .wrap_struct_name = "AutomationEventWraponly",
    .parent = &erl_AutomationEvent_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = 0
};

CLASS_TMPL_BASIC_FUNCTIONS(AutomationEvent);

bool has_AutomationEvent_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_frame_id)
        && rb_respond_to(obj, erl_type_id)
        && rb_respond_to(obj, erl_params_id);
}

static VALUE erl_AutomationEvent_initialize(int argc, VALUE *argv, VALUE self)
{
    AutomationEvent *pself = VALUE2AutomationEvent(self);

    VALUE kwargs[3];
    VALUE frame = Qnil;
    VALUE type = Qnil;
    VALUE params = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &frame, &type, &params, &opt);

    if ((type == Qnil) && (params == Qnil)) {
        if (!NIL_P(frame)) {
            VALUE in = frame;
            if (has_AutomationEvent_getters(in)) {
                frame  = rb_funcall(in, erl_frame_id,  0);
                type   = rb_funcall(in, erl_type_id,   0);
                params = rb_funcall(in, erl_params_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (frame, type, params)");
                }

                frame  = rb_ary_entry(in, 0);
                type   = rb_ary_entry(in, 1);
                params = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with AutomationEvent getters (frame, type, params) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_AutomationEvent_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { frame  = kwargs[0]; }
        if (kwargs[1] != Qundef) { type   = kwargs[1]; }
        if (kwargs[2] != Qundef) { params = kwargs[2]; }
    }

    if (frame == Qnil) {
        pself->frame = 0;
    } else {
        pself->frame = NUM2UINT(frame);
    }

    if (type == Qnil) {
        pself->type = 0;
    } else {
        pself->type = NUM2UINT(type);
    }

    if (params != Qnil) {
        erl_AutomationEvent_set_params(self, params);
    }

    return self;
}

static VALUE erl_AutomationEvent_get_frame(VALUE self)
{
    AutomationEvent *e = VALUE2AutomationEvent(self);
    return UINT2NUM((unsigned int)e->frame);
}

static VALUE erl_AutomationEvent_get_type(VALUE self)
{
    AutomationEvent *e = VALUE2AutomationEvent(self);
    return UINT2NUM((unsigned int)e->type);
}

static VALUE erl_AutomationEvent_get_params(VALUE self)
{
    AutomationEvent *e = VALUE2AutomationEvent(self);
    VALUE arr = rb_ary_new_capa(4);
    for (int i=0; i<4; i++) {
        VALUE item = INT2FIX(e->params[i]);
        rb_ary_store(arr, i, item);
    }
    return arr;
}

static VALUE erl_AutomationEvent_set_frame(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AutomationEvent *e = VALUE2AutomationEvent(self);
    e->frame = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)e->frame);
}

static VALUE erl_AutomationEvent_set_type(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AutomationEvent *e = VALUE2AutomationEvent(self);
    e->type = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)e->type);
}

static VALUE erl_AutomationEvent_set_params(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AutomationEvent *event = VALUE2AutomationEvent(self);

    int num_params = NUM_ELEMENTS(event->params);
    int pcount = 0;
    float *p = erl_gather_float_array(newvalue, &pcount);
    pcount = clamp_int(pcount, 0, num_params);

    for (int i=0; i<pcount; i++) {
        event->params[i] = p[i];
    }

    return newvalue;
}

void Init_easy_raylib_raylib_struct_automation_event(void)
{
    erl_AutomationEvent_keyword_ids[0] = erl_frame_id;
    erl_AutomationEvent_keyword_ids[1] = erl_type_id;
    erl_AutomationEvent_keyword_ids[2] = erl_params_id;

    CLASS_TMPL_BASIC_DEFS(AutomationEvent);

    rb_define_method(mRaylib_cAutomationEvent, "initialize",  erl_AutomationEvent_initialize, -1);

    rb_define_method(mRaylib_cAutomationEvent, "frame",  erl_AutomationEvent_get_frame, 0);
    rb_define_method(mRaylib_cAutomationEvent, "type",  erl_AutomationEvent_get_type, 0);
    rb_define_method(mRaylib_cAutomationEvent, "params",  erl_AutomationEvent_get_params, 0);

    rb_define_method(mRaylib_cAutomationEvent, "frame=", erl_AutomationEvent_set_frame, 1);
    rb_define_method(mRaylib_cAutomationEvent, "type=", erl_AutomationEvent_set_type, 1);
    rb_define_method(mRaylib_cAutomationEvent, "params=", erl_AutomationEvent_set_params, 1);
}
