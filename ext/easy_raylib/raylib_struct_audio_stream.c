#include "easy_raylib.h"

VALUE mRaylib_cAudioStream;

ID erl_AudioStream_keyword_ids[3];

static VALUE erl_AudioStream_set_sampleRate(VALUE self, VALUE newvalue);
static VALUE erl_AudioStream_set_sampleSize(VALUE self, VALUE newvalue);
static VALUE erl_AudioStream_set_channels(VALUE self, VALUE newvalue);

class_writer_func erl_AudioStream_writer_func[] = {
    erl_AudioStream_set_sampleRate,
    erl_AudioStream_set_sampleSize,
    erl_AudioStream_set_channels,
};

const rb_data_type_t erl_AudioStream_type = {
    .wrap_struct_name = "AudioStream",
    .function = {
        .dmark = 0,
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_AudioStream_wraponly_type = {
    .wrap_struct_name = "AudioStreamWrapOnly",
    .parent = &erl_AudioStream_type,
    .function = {
        .dmark = 0,
        .dfree = 0,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_WB_PROTECTED
};


CLASS_TMPL_BASIC_FUNCTIONS(AudioStream);

bool has_AudioStream_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_sampleRate_id)
        && rb_respond_to(obj, erl_sampleSize_id)
        && rb_respond_to(obj, erl_channels_id);
}


static VALUE erl_AudioStream_initialize(int argc, VALUE *argv, VALUE self)
{
    AudioStream *pself = VALUE2AudioStream(self);

    VALUE kwargs[3];
    VALUE sampleRate = Qnil;
    VALUE sampleSize = Qnil;
    VALUE channels = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "03:", &sampleRate, &sampleSize, &channels, &opt);

    if ((sampleSize == Qnil) && (channels == Qnil)) {
        if (!NIL_P(sampleRate)) {
            VALUE in = sampleRate;
            if (has_AudioStream_getters(in)) {
                sampleRate = rb_funcall(in, erl_sampleRate_id, 0);
                sampleSize = rb_funcall(in, erl_sampleSize_id, 0);
                channels   = rb_funcall(in, erl_channels_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                int len = RARRAY_LEN(in);
                if (len > 0) { sampleRate = rb_ary_entry(in, 0); }
                if (len > 1) { sampleSize = rb_ary_entry(in, 1); }
                if (len > 0) { channels   = rb_ary_entry(in, 2); }
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with AudioStream getters (sampleRate, sampleSize, channels) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_AudioStream_keyword_ids, 0, 3, kwargs);
        if (kwargs[0] != Qundef) { sampleRate = kwargs[0]; }
        if (kwargs[1] != Qundef) { sampleSize = kwargs[1]; }
        if (kwargs[2] != Qundef) { channels   = kwargs[2]; }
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

static VALUE erl_AudioStream_get_sampleRate(VALUE self)
{
    AudioStream *s = VALUE2AudioStream(self);
    return UINT2NUM((unsigned int)s->sampleRate);
}

static VALUE erl_AudioStream_get_sampleSize(VALUE self)
{
    AudioStream *s = VALUE2AudioStream(self);
    return UINT2NUM((unsigned int)s->sampleSize);
}

static VALUE erl_AudioStream_get_channels(VALUE self)
{
    AudioStream *s = VALUE2AudioStream(self);
    return UINT2NUM((unsigned int)s->channels);
}

static VALUE erl_AudioStream_set_sampleRate(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AudioStream *s = VALUE2AudioStream(self);
    s->sampleRate = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)s->sampleRate);
}

static VALUE erl_AudioStream_set_sampleSize(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AudioStream *s = VALUE2AudioStream(self);
    s->sampleSize = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)s->sampleSize);
}

static VALUE erl_AudioStream_set_channels(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    AudioStream *s = VALUE2AudioStream(self);
    s->channels = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)s->channels);
}

static VALUE erl_AudioStream_valid_qmark(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    if (IsAudioStreamValid(*as)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_AudioStream_unload_bang(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    UnloadAudioStream(*as);
    return Qnil;
}

static VALUE erl_AudioStream_processed_qmark(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    if (IsAudioStreamProcessed(*as)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_AudioStream_play(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    PlayAudioStream(*as);
    return self;
}

static VALUE erl_AudioStream_pause(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    PauseAudioStream(*as);
    return self;
}

static VALUE erl_AudioStream_resume(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    ResumeAudioStream(*as);
    return self;
}

static VALUE erl_AudioStream_playing_qmark(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    if (IsAudioStreamPlaying(*as)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_AudioStream_stop(VALUE self)
{
    AudioStream *as = VALUE2AudioStream(self);
    StopAudioStream(*as);
    return self;
}

static VALUE erl_AudioStream_set_volume(VALUE self, VALUE volume)
{
    AudioStream *as = VALUE2AudioStream(self);
    SetAudioStreamVolume(*as, (float)NUM2DBL(volume));
    return self;
}

static VALUE erl_AudioStream_set_pitch(VALUE self, VALUE pitch)
{
    AudioStream *as = VALUE2AudioStream(self);
    SetAudioStreamPitch(*as, (float)NUM2DBL(pitch));
    return self;
}

static VALUE erl_AudioStream_set_pan(VALUE self, VALUE pan)
{
    AudioStream *as = VALUE2AudioStream(self);
    SetAudioStreamPan(*as, (float)NUM2DBL(pan));
    return self;
}

static VALUE erl_AudioStream_class_load(VALUE klass, VALUE sampleRate, VALUE sampleSize, VALUE channels)
{
    return AudioStream2VALUE(LoadAudioStream(NUM2UINT(sampleRate),
                                             NUM2UINT(sampleSize),
                                             NUM2UINT(channels)));
}

static VALUE erl_AudioStream_class_set_buffer_size_default(VALUE klass, VALUE size)
{
    SetAudioStreamBufferSizeDefault(NUM2INT(size));
    return Qnil;
}

void Init_easy_raylib_raylib_struct_audio_stream(void)
{
    erl_AudioStream_keyword_ids[0] = erl_sampleRate_id;
    erl_AudioStream_keyword_ids[1] = erl_sampleSize_id;
    erl_AudioStream_keyword_ids[2] = erl_channels_id;

    CLASS_TMPL_BASIC_DEFS(AudioStream);

    rb_define_singleton_method(mRaylib_cAudioStream, "load", erl_AudioStream_class_load, 3);
    rb_define_singleton_method(mRaylib_cAudioStream, "set_buffer_size_default", erl_AudioStream_class_set_buffer_size_default, 1);

    rb_define_method(mRaylib_cAudioStream, "initialize", erl_AudioStream_initialize, -1);

    rb_define_method(mRaylib_cAudioStream, "sampleRate", erl_AudioStream_get_sampleRate, 0);
    rb_define_method(mRaylib_cAudioStream, "sampleSize", erl_AudioStream_get_sampleSize, 0);
    rb_define_method(mRaylib_cAudioStream, "channels",   erl_AudioStream_get_channels,   0);

    rb_define_method(mRaylib_cAudioStream, "sampleRate=", erl_AudioStream_set_sampleRate, 1);
    rb_define_method(mRaylib_cAudioStream, "sampleSize=", erl_AudioStream_set_sampleSize, 1);
    rb_define_method(mRaylib_cAudioStream, "channels=",   erl_AudioStream_set_channels,   1);

    rb_define_method(mRaylib_cAudioStream, "valid?", erl_AudioStream_valid_qmark, 0);
    rb_define_method(mRaylib_cAudioStream, "unload!", erl_AudioStream_unload_bang, 0);

    //rb_define_method(mRaylib_cAudioStream, "update", erl_AudioStream_update, 0);
    rb_define_method(mRaylib_cAudioStream, "processed?", erl_AudioStream_processed_qmark, 0);
    rb_define_method(mRaylib_cAudioStream, "play", erl_AudioStream_play, 0);
    rb_define_method(mRaylib_cAudioStream, "pause", erl_AudioStream_pause, 0);
    rb_define_method(mRaylib_cAudioStream, "resume", erl_AudioStream_resume, 0);
    rb_define_method(mRaylib_cAudioStream, "playing?", erl_AudioStream_playing_qmark, 0);
    rb_define_method(mRaylib_cAudioStream, "stop", erl_AudioStream_stop, 0);

    rb_define_method(mRaylib_cAudioStream, "set_volume", erl_AudioStream_set_volume, 1);
    rb_define_method(mRaylib_cAudioStream, "set_pitch", erl_AudioStream_set_pitch, 1);
    rb_define_method(mRaylib_cAudioStream, "set_pan", erl_AudioStream_set_pan, 1);
}
