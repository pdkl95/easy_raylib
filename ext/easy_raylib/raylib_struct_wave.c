#include "easy_raylib.h"

VALUE mRaylib_cWave;

ID erl_Wave_keyword_ids[4];

static VALUE erl_Wave_set_frameCount(VALUE self, VALUE newvalue);
static VALUE erl_Wave_set_sampleRate(VALUE self, VALUE newvalue);
static VALUE erl_Wave_set_sampleSize(VALUE self, VALUE newvalue);
static VALUE erl_Wave_set_channels(VALUE self, VALUE newvalue);

class_writer_func erl_Wave_writer_func[] = {
    erl_Wave_set_frameCount,
    erl_Wave_set_sampleRate,
    erl_Wave_set_sampleSize,
    erl_Wave_set_channels
};

RUBY_REFERENCES(Wave_refs) = {
    RUBY_REF_END
};
const rb_data_type_t erl_Wave_type = {
    .wrap_struct_name = "Wave",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(Wave_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

CLASS_TMPL_BASIC_FUNCTIONS(Wave);

bool has_Wave_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_frameCount_id)
        && rb_respond_to(obj, erl_sampleRate_id)
        && rb_respond_to(obj, erl_sampleSize_id)
        && rb_respond_to(obj, erl_channels_id);
}

static VALUE erl_Wave_initialize(int argc, VALUE *argv, VALUE self)
{
    Wave *pself = VALUE2Wave(self);

    VALUE kwargs[4];
    VALUE frameCount = Qnil;
    VALUE sampleRate = Qnil;
    VALUE sampleSize = Qnil;
    VALUE channels = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "04:", &frameCount, &sampleRate, &sampleSize, &channels, &opt);

    if ((sampleRate == Qnil) && (sampleSize == Qnil) && (channels == Qnil)) {
        if (!NIL_P(frameCount)) {
            VALUE in = frameCount;
            if (has_Wave_getters(in)) {
                frameCount = rb_funcall(in, erl_frameCount_id, 0);
                sampleRate = rb_funcall(in, erl_sampleRate_id, 0);
                sampleSize = rb_funcall(in, erl_sampleSize_id, 0);
                channels   = rb_funcall(in, erl_channels_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 4) {
                    rb_raise(rb_eArgError, "array is too short - expected 4 entries (frameCount, sampleRate, sampleSize, channels)");
                }

                frameCount = rb_ary_entry(in, 0);
                sampleRate = rb_ary_entry(in, 1);
                sampleSize = rb_ary_entry(in, 2);
                channels   = rb_ary_entry(in, 3);
            } else {
                rb_raise(rb_eTypeError, "expected a 4-element array, an object with Wave getters (frameCount, sampleRate, sampleSize, channels) or 4 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Wave_keyword_ids, 0, 4, kwargs);
        if (kwargs[0] != Qundef) { frameCount = kwargs[0]; }
        if (kwargs[1] != Qundef) { sampleRate = kwargs[1]; }
        if (kwargs[2] != Qundef) { sampleSize = kwargs[2]; }
        if (kwargs[3] != Qundef) { channels   = kwargs[3]; }
    }

    if (frameCount == Qnil) {
        pself->frameCount = 0;
    } else {
        pself->frameCount = NUM2UINT(frameCount);
    }

    if (sampleRate == Qnil) {
        pself->sampleRate = 0;
    } else {
        pself->sampleRate = NUM2UINT(sampleRate);
    }

    if (sampleSize == Qnil) {
        pself->sampleSize = 0;
    } else {
        pself->sampleSize = NUM2UINT(sampleSize);
    }

    if (channels == Qnil) {
        pself->channels = 0;
    } else {
        pself->channels = NUM2UINT(channels);
    }

    return self;
}

static VALUE erl_Wave_get_frameCount(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    return UINT2NUM(w->frameCount);
}

static VALUE erl_Wave_get_sampleRate(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    return UINT2NUM(w->sampleRate);
}

static VALUE erl_Wave_get_sampleSize(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    return UINT2NUM(w->sampleSize);
}

static VALUE erl_Wave_get_channels(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    return UINT2NUM(w->channels);
}

static VALUE erl_Wave_set_frameCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    w->frameCount = NUM2UINT(newvalue);
    return UINT2NUM(w->frameCount);
}

static VALUE erl_Wave_set_sampleRate(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    w->sampleRate = NUM2UINT(newvalue);
    return UINT2NUM(w->sampleRate);
}

static VALUE erl_Wave_set_sampleSize(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    w->sampleSize = NUM2UINT(newvalue);
    return UINT2NUM(w->sampleSize);
}

static VALUE erl_Wave_set_channels(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    w->channels = NUM2UINT(newvalue);
    return UINT2NUM(w->channels);
}

static VALUE erl_Wave_valid_qmark(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    if (IsWaveValid(*w)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Wave_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    UnloadWave(*w);
    return Qnil;
}

static VALUE erl_Wave_export(VALUE self, VALUE fileName)
{
    Wave *w = VALUE2Wave(self);
    ExportWave(*w, StringValueCStr(fileName));
    return Qnil;
}

static VALUE erl_Wave_copy_method(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    return Wave2VALUE(WaveCopy(*w));
}

static VALUE erl_Wave_crop(VALUE self, VALUE initFrame, VALUE finalFrame)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    WaveCrop(w, NUM2INT(initFrame), NUM2INT(finalFrame));
    return self;
}

static VALUE erl_Wave_format(VALUE self, VALUE sampleRate, VALUE sampleSize, VALUE channels)
{
    erl_check_frozen(self);
    Wave *w = VALUE2Wave(self);
    WaveFormat(w, NUM2INT(sampleRate), NUM2INT(sampleSize), NUM2INT(channels));
    return self;
}

static VALUE erl_Wave_class_load(VALUE klass, VALUE filename)
{
    return Wave2VALUE(LoadWave(StringValueCStr(filename)));
}

static VALUE erl_Wave_get_data(VALUE self)
{
    Wave *w = VALUE2Wave(self);
    int count = w->frameCount * w->channels;
    switch (w->sampleSize) {
    case 8: // u8
        return CArray_UnsignedChar_wrap_indirect((unsigned char **)&(w->data), count, self);

    case 16: // s16
        return CArray_Short_wrap_indirect((short **)&(w->data), count, self);

    default: // f32
        return CArray_Float_wrap_indirect((float **)&(w->data), count, self);
    }
}

void Init_easy_raylib_raylib_struct_wave(void)
{
    erl_Wave_keyword_ids[0] = erl_frameCount_id;
    erl_Wave_keyword_ids[1] = erl_sampleRate_id;
    erl_Wave_keyword_ids[2] = erl_sampleSize_id;
    erl_Wave_keyword_ids[3] = erl_channels_id;

    CLASS_TMPL_BASIC_DEFS(Wave);

    rb_define_singleton_method(mRaylib_cWave, "load", erl_Wave_class_load, 1);

    rb_define_method(mRaylib_cWave, "initialize", erl_Wave_initialize, -1);

    rb_define_method(mRaylib_cWave, "frameCount", erl_Wave_get_frameCount, 0);
    rb_define_method(mRaylib_cWave, "sampleRate", erl_Wave_get_sampleRate, 0);
    rb_define_method(mRaylib_cWave, "sampleSize", erl_Wave_get_sampleSize, 0);
    rb_define_method(mRaylib_cWave, "channels",   erl_Wave_get_channels,   0);

    rb_define_method(mRaylib_cWave, "frameCount=", erl_Wave_set_frameCount, 1);
    rb_define_method(mRaylib_cWave, "sampleRate=", erl_Wave_set_sampleRate, 1);
    rb_define_method(mRaylib_cWave, "sampleSize=", erl_Wave_set_sampleSize, 1);
    rb_define_method(mRaylib_cWave, "channels=",   erl_Wave_set_channels,   1);

    rb_define_method(mRaylib_cWave, "valid?",  erl_Wave_valid_qmark, 0);
    rb_define_method(mRaylib_cWave, "unload!", erl_Wave_unload_bang, 0);
    rb_define_method(mRaylib_cWave, "export",  erl_Wave_export, 1);

    rb_define_method(mRaylib_cWave, "copy",  erl_Wave_copy_method, 0);
    rb_define_method(mRaylib_cWave, "crop",  erl_Wave_crop, 2);
    rb_define_method(mRaylib_cWave, "format",  erl_Wave_format, 3);

    rb_define_method(mRaylib_cWave, "data",  erl_Wave_get_data, 0);
}
