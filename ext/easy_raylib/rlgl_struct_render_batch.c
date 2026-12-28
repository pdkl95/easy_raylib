#include "easy_raylib.h"

VALUE mRaylib_crlRenderBatch;

#define RLRENDER_BATCH_FIELDS 6
ID erl_rlRenderBatch_keyword_ids[RLRENDER_BATCH_FIELDS];

static VALUE erl_rlRenderBatch_set_bufferCount(VALUE self, VALUE newvalue);
static VALUE erl_rlRenderBatch_set_currentBuffer(VALUE self, VALUE newvalue);
static VALUE erl_rlRenderBatch_set_vertexBuffer(VALUE self, VALUE newvalue);
static VALUE erl_rlRenderBatch_set_draws(VALUE self, VALUE newvalue);
static VALUE erl_rlRenderBatch_set_drawCounter(VALUE self, VALUE newvalue);
static VALUE erl_rlRenderBatch_set_currentDepth(VALUE self, VALUE newvalue);

class_writer_func erl_rlRenderBatch_writer_func[] = {
    erl_rlRenderBatch_set_bufferCount,
    erl_rlRenderBatch_set_currentBuffer,
    erl_rlRenderBatch_set_vertexBuffer,
    erl_rlRenderBatch_set_draws,
    erl_rlRenderBatch_set_drawCounter,
    erl_rlRenderBatch_set_currentDepth
};

RUBY_REFERENCES(rlRenderBatchWrap_refs) = {
    RUBY_REF_EDGE(rlRenderBatchWrap, vertexBuffer),
    RUBY_REF_EDGE(rlRenderBatchWrap, draws),
    RUBY_REF_END
};

const rb_data_type_t erl_rlRenderBatch_type = {
    .wrap_struct_name = "RLRenderBatch",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(rlRenderBatchWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

static void rlRenderBatch_setup_internal_object_refs(rlRenderBatchWrap *wrap, VALUE self)
{
    wrap->vertexBuffer = CArray_rlVertexBuffer_wrap_indirect_count_indirect(&wrap->render_batch.vertexBuffer,  &wrap->render_batch.bufferCount, self);
    wrap->draws = CArray_rlDrawCall_wrap_indirect(&wrap->render_batch.draws, RL_DEFAULT_BATCH_DRAWCALLS, self);
}

CLASS_TMPL_WRAP_FUNCTIONS(rlRenderBatch, render_batch);

bool has_rlRenderBatch_getters(VALUE obj)
{
    for (int i=0; i<RLRENDER_BATCH_FIELDS; i++) {
        if (!rb_respond_to(obj, erl_rlRenderBatch_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static VALUE erl_rlRenderBatch_initialize(int argc, VALUE *argv, VALUE self)
{
    rlRenderBatchWrap *wrap = VALUE2rlRenderBatchWrap(self);
    rlRenderBatch *pself = &wrap->render_batch;

    VALUE kwargs[RLRENDER_BATCH_FIELDS];
    VALUE bufferCount = Qnil;
    VALUE currentBuffer = Qnil;
    VALUE vertexBuffer = Qnil;
    VALUE draws = Qnil;
    VALUE drawCounter = Qnil;
    VALUE currentDepth = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "09:", &bufferCount, &currentBuffer, &vertexBuffer, &draws, &drawCounter, &currentDepth, &opt);

    if ((currentBuffer == Qnil) && (vertexBuffer == Qnil) && (draws == Qnil) && (drawCounter == Qnil) && (currentDepth == Qnil)) {
        if (!NIL_P(bufferCount)) {
            VALUE in = bufferCount;
            if (has_rlRenderBatch_getters(in)) {
                bufferCount   = rb_funcall(in, erl_rlRenderBatch_keyword_ids[0], 0);
                currentBuffer = rb_funcall(in, erl_rlRenderBatch_keyword_ids[1], 0);
                vertexBuffer  = rb_funcall(in, erl_rlRenderBatch_keyword_ids[2], 0);
                draws         = rb_funcall(in, erl_rlRenderBatch_keyword_ids[3], 0);
                drawCounter   = rb_funcall(in, erl_rlRenderBatch_keyword_ids[4], 0);
                currentDepth  = rb_funcall(in, erl_rlRenderBatch_keyword_ids[5], 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < RLRENDER_BATCH_FIELDS) {
                    rb_raise(rb_eArgError, "array is too short - expected 6 entries (bufferCount, currentBuffer, vertexBuffer, draws, drawCounter, currentDepth)");
                }

                bufferCount   = rb_ary_entry(in, 0);
                currentBuffer = rb_ary_entry(in, 1);
                vertexBuffer  = rb_ary_entry(in, 2);
                draws         = rb_ary_entry(in, 3);
                drawCounter   = rb_ary_entry(in, 4);
                currentDepth  = rb_ary_entry(in, 5);
            } else {
                rb_raise(rb_eTypeError, "expected a 6-element array, an object with RLRenderBatch getters (bufferCount, currentBuffer, vertexBuffer, draws, drawCounter, currentDepth) or 6 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_rlRenderBatch_keyword_ids, 0, RLRENDER_BATCH_FIELDS, kwargs);
        if (kwargs[0] != Qundef) { bufferCount   = kwargs[0]; }
        if (kwargs[1] != Qundef) { currentBuffer = kwargs[1]; }
        if (kwargs[2] != Qundef) { vertexBuffer  = kwargs[2]; }
        if (kwargs[3] != Qundef) { draws         = kwargs[3]; }
        if (kwargs[4] != Qundef) { drawCounter   = kwargs[4]; }
        if (kwargs[5] != Qundef) { currentDepth  = kwargs[5]; }
    }

    if (bufferCount == Qnil) {
        pself->bufferCount = 0;
    } else {
        pself->bufferCount = NUM2INT(bufferCount);
    }

    if (currentBuffer == Qnil) {
        pself->currentBuffer = 0;
    } else {
        pself->currentBuffer = NUM2INT(currentBuffer);
    }

    if (vertexBuffer != Qnil) {
        erl_rlRenderBatch_set_vertexBuffer(self, vertexBuffer);
    }

    if (draws == Qnil) {
        erl_rlRenderBatch_set_draws(self, draws);
    }

    if (drawCounter == Qnil) {
        pself->drawCounter = 0;
    } else {
        pself->drawCounter = NUM2INT(drawCounter);
    }

    if (currentDepth == Qnil) {
        pself->currentDepth = 0;
    } else {
        pself->currentDepth = (float)NUM2DBL(currentDepth);
    }

    return self;
}

static VALUE erl_rlRenderBatch_get_bufferCount(VALUE self)
{
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    return INT2NUM(rb->bufferCount);
}

static VALUE erl_rlRenderBatch_get_currentBuffer(VALUE self)
{
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    return INT2NUM(rb->currentBuffer);
}

static VALUE erl_rlRenderBatch_get_vertexBuffer(VALUE self)
{
    rlRenderBatchWrap *wrap = VALUE2rlRenderBatchWrap(self);
    return wrap->vertexBuffer;
}

static VALUE erl_rlRenderBatch_get_draws(VALUE self)
{
    rlRenderBatchWrap *wrap = VALUE2rlRenderBatchWrap(self);
    return wrap->draws;
}

static VALUE erl_rlRenderBatch_get_drawCounter(VALUE self)
{
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    return INT2NUM(rb->drawCounter);
}

static VALUE erl_rlRenderBatch_get_currentDepth(VALUE self)
{
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    return DBL2NUM((double)rb->currentDepth);
}

static VALUE erl_rlRenderBatch_set_bufferCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    rb->bufferCount = NUM2UINT(newvalue);
    return INT2NUM(rb->bufferCount);
}

static VALUE erl_rlRenderBatch_set_currentBuffer(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    rb->currentBuffer = NUM2INT(newvalue);
    return INT2NUM(rb->currentBuffer);
}

static VALUE erl_rlRenderBatch_set_vertexBuffer(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlRenderBatchWrap *wrap = VALUE2rlRenderBatchWrap(self);
    wrap->vertexBuffer = CArray_rlVertexBuffer_assign_pointer(newvalue, &wrap->render_batch.vertexBuffer, 1, CARRAY_TYPE_RL_VERTEX_BUFFER, self);
    return wrap->vertexBuffer;
}

static VALUE erl_rlRenderBatch_set_draws(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlRenderBatchWrap *wrap = VALUE2rlRenderBatchWrap(self);
    wrap->draws = CArray_rlDrawCall_assign_pointer(newvalue, &wrap->render_batch.draws, 1, CARRAY_TYPE_RL_DRAW_CALL, self);
    return wrap->draws;
}

static VALUE erl_rlRenderBatch_set_drawCounter(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    rb->drawCounter = NUM2INT(newvalue);
    return INT2NUM(rb->drawCounter);
}

static VALUE erl_rlRenderBatch_set_currentDepth(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    rlRenderBatch *rb = VALUE2rlRenderBatch(self);
    rb->currentDepth = (float)NUM2DBL(newvalue);
    return DBL2NUM((double)rb->currentDepth);
}

void Init_easy_raylib_rlgl_struct_render_batch(void)
{
    erl_rlRenderBatch_keyword_ids[0] = erl_bufferCount_id;
    erl_rlRenderBatch_keyword_ids[1] = erl_currentBuffer_id;
    erl_rlRenderBatch_keyword_ids[2] = erl_vertexBuffer_id;
    erl_rlRenderBatch_keyword_ids[3] = erl_draws_id;
    erl_rlRenderBatch_keyword_ids[4] = erl_drawCounter_id;
    erl_rlRenderBatch_keyword_ids[5] = erl_currentDepth_id;

    CLASS_TMPL_def_class_with_name(rlRenderBatch, RLRenderBatch);
    CLASS_TNPL_def_alloc(rlRenderBatch);
    CLASS_TMPL_def_initialize_copy(rlRenderBatch);

    rb_define_method(mRaylib_crlRenderBatch, "bufferCount",    erl_rlRenderBatch_get_bufferCount,   0);
    rb_define_method(mRaylib_crlRenderBatch, "currentBuffer",  erl_rlRenderBatch_get_currentBuffer, 0);
    rb_define_method(mRaylib_crlRenderBatch, "vertexBuffer",   erl_rlRenderBatch_get_vertexBuffer,  0);
    rb_define_method(mRaylib_crlRenderBatch, "draws",          erl_rlRenderBatch_get_draws,         0);
    rb_define_method(mRaylib_crlRenderBatch, "drawCounter",    erl_rlRenderBatch_get_drawCounter,   0);
    rb_define_method(mRaylib_crlRenderBatch, "currentDepth",   erl_rlRenderBatch_get_currentDepth,  0);

    rb_define_method(mRaylib_crlRenderBatch, "bufferCount=",   erl_rlRenderBatch_set_bufferCount,   1);
    rb_define_method(mRaylib_crlRenderBatch, "currentBuffer=", erl_rlRenderBatch_set_currentBuffer, 1);
    rb_define_method(mRaylib_crlRenderBatch, "vertexBuffer=",  erl_rlRenderBatch_set_vertexBuffer,  1);
    rb_define_method(mRaylib_crlRenderBatch, "draws=",         erl_rlRenderBatch_set_draws,         1);
    rb_define_method(mRaylib_crlRenderBatch, "drawCounter=",   erl_rlRenderBatch_set_drawCounter,   1);
    rb_define_method(mRaylib_crlRenderBatch, "currentDepth=",  erl_rlRenderBatch_set_currentDepth,  1);
}
