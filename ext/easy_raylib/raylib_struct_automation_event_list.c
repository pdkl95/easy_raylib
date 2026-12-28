#include "easy_raylib.h"

VALUE mRaylib_cAutomationEventList;


ID erl_AutomationEventList_keyword_ids[3];

static VALUE erl_AutomationEventList_set_capacity(VALUE self, VALUE newvalue);
static VALUE erl_AutomationEventList_set_count(VALUE self, VALUE newvalue);
static VALUE erl_AutomationEventList_set_events(VALUE self, VALUE newvalue);

class_writer_func erl_AutomationEventList_writer_func[] = {
    erl_AutomationEventList_set_capacity,
    erl_AutomationEventList_set_count,
    erl_AutomationEventList_set_events
};

RUBY_REFERENCES(AutomationEventListWrap_refs) = {
    RUBY_REF_EDGE(AutomationEventListWrap, events),
    RUBY_REF_END
};

const rb_data_type_t erl_AutomationEventList_type = {
    .wrap_struct_name = "AutomationEventList",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(AutomationEventListWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

VALUE CArray_AutomationEvent_custom_wrap(AutomationEvent **pointer, int *count, VALUE self)
{
    carray ref = {
        .type = CARRAY_TYPE_AUTOMATION_EVENT,
        .flags = (CARRAY_FLAG_DISABLE_VALUE_CACHE |
                  CARRAY_FLAG_DATA_IS_INDIRECT |
                  CARRAY_FLAG_COUNT_IS_SIGNED_INDIRECT),
        .element_size = sizeof(AutomationEvent),
        .data_indirect = (void **)pointer,
        .count_signed_indirect = count,
        .count_multiplier = 1,
        .indirect_obj_ref = self
    };
    return carray2VALUE(ref);
}

static void AutomationEventList_setup_internal_object_refs(AutomationEventListWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->events, CArray_AutomationEvent_custom_wrap(&wrap->event_list.events,
                                                                         (int *)&wrap->event_list.count, self));
}

CLASS_TMPL_WRAP_FUNCTIONS(AutomationEventList, event_list);

bool has_AutomationEventList_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_capacity_id)
        && rb_respond_to(obj, erl_count_id)
        && rb_respond_to(obj, erl_events_id);
}

static VALUE erl_AutomationEventList_initialize(int argc, VALUE *argv, VALUE self)
{
    AutomationEventListWrap *wrap = VALUE2AutomationEventListWrap(self);
    AutomationEventList *pself = &wrap->event_list;

    VALUE kwargs[3];
    VALUE capacity = Qnil;
    VALUE count = Qnil;
    VALUE events = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &capacity, &count, &events, &opt);

    if ((count == Qnil) && (events == Qnil)) {
        if (!NIL_P(capacity)) {
            VALUE in = capacity;
            if (has_AutomationEventList_getters(in)) {
                capacity = rb_funcall(in, erl_capacity_id, 0);
                count    = rb_funcall(in, erl_count_id,    0);
                events   = rb_funcall(in, erl_events_id,   0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (capacity, count, events)");
                }

                capacity = rb_ary_entry(in, 0);
                count    = rb_ary_entry(in, 1);
                events   = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with AutomationEventList getters (capacity, count, events) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_AutomationEventList_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { capacity = kwargs[0]; }
        if (kwargs[1] != Qundef) { count    = kwargs[1]; }
        if (kwargs[2] != Qundef) { events   = kwargs[2]; }
    }

    if (capacity == Qnil) {
        pself->capacity = 0;
    } else {
        pself->capacity = NUM2UINT(capacity);
    }

    if (count == Qnil) {
        pself->count = 0;
    } else {
        pself->count = NUM2UINT(count);
    }

    if (events != Qnil) {
        erl_AutomationEventList_set_events(self, events);
    }

    return self;
}

static VALUE erl_AutomationEventList_get_capacity(VALUE self)
{
    AutomationEventList *el = VALUE2AutomationEventList(self);
    return UINT2NUM((unsigned int)el->capacity);
}

static VALUE erl_AutomationEventList_get_count(VALUE self)
{
    AutomationEventList *el = VALUE2AutomationEventList(self);
    return UINT2NUM((unsigned int)el->count);
}

static VALUE erl_AutomationEventList_get_events(VALUE self)
{
    AutomationEventListWrap *wrap = VALUE2AutomationEventListWrap(self);
    return wrap->events;
}

static VALUE erl_AutomationEventList_set_capacity(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AutomationEventList *el = VALUE2AutomationEventList(self);
    el->capacity = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)el->capacity);
}

static VALUE erl_AutomationEventList_set_count(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AutomationEventList *el = VALUE2AutomationEventList(self);
    el->count = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)el->count);
}

static VALUE erl_AutomationEventList_set_events(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AutomationEventListWrap *wrap = VALUE2AutomationEventListWrap(self);
    RB_OBJ_WRITE(self, &wrap->events, CArray_AutomationEvent_assign_pointer(newvalue,
                                                                            &wrap->event_list.events,
                                                                            1,
                                                                            CARRAY_TYPE_AUTOMATION_EVENT,
                                                                            self));
    return wrap->events;
}

void Init_easy_raylib_raylib_struct_automation_event_list(void)
{
    erl_AutomationEventList_keyword_ids[0] = erl_capacity_id;
    erl_AutomationEventList_keyword_ids[1] = erl_count_id;
    erl_AutomationEventList_keyword_ids[2] = erl_events_id;

    CLASS_TMPL_BASIC_DEFS(AutomationEventList);

    rb_define_method(mRaylib_cAutomationEventList, "initialize",  erl_AutomationEventList_initialize, -1);

    rb_define_method(mRaylib_cAutomationEventList, "capacity",  erl_AutomationEventList_get_capacity, 0);
    rb_define_method(mRaylib_cAutomationEventList, "count",  erl_AutomationEventList_get_count, 0);
    rb_define_method(mRaylib_cAutomationEventList, "events",  erl_AutomationEventList_get_events, 0);

    rb_define_method(mRaylib_cAutomationEventList, "capacity=", erl_AutomationEventList_set_capacity, 1);
    rb_define_method(mRaylib_cAutomationEventList, "count=", erl_AutomationEventList_set_count, 1);
    rb_define_method(mRaylib_cAutomationEventList, "events=", erl_AutomationEventList_set_events, 1);
}
