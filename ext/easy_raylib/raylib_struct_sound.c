#include "easy_raylib.h"

VALUE mRaylib_cSound;
VALUE mRaylib_cSoundAlias;

ID erl_Sound_keyword_ids[2];

static VALUE erl_Sound_set_stream(VALUE self, VALUE newvalue);
static VALUE erl_Sound_set_frameCount(VALUE self, VALUE newvalue);

class_writer_func erl_Sound_writer_func[] = {
    erl_Sound_set_stream,
    erl_Sound_set_frameCount
};

RUBY_REFERENCES(SoundWrap_refs) = {
    RUBY_REF_EDGE(SoundWrap, stream),
    RUBY_REF_END
};

const rb_data_type_t erl_Sound_type = {
    .wrap_struct_name = "Sound",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(SoundWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

const rb_data_type_t erl_SoundAlias_type = {
    .wrap_struct_name = "SoundAlias",
//    .parent = &erl_Sound_type,
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(SoundWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Sound_setup_internal_object_refs(SoundWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->stream, AudioStreamWrapVALUE(&wrap->sound.stream));
}

CLASS_TMPL_WRAP_FUNCTIONS(Sound, sound);

VALUE SoundAlias2VALUE(Sound sound)
{
    SoundWrap *wrap;
    VALUE obj = TypedData_Make_Struct(mRaylib_cSoundAlias,
                                      SoundWrap,
                                      &erl_SoundAlias_type,
                                      wrap);
    Sound_setup_internal_object_refs(wrap, obj);
    return obj;
}

bool has_Sound_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_stream_id)
        && rb_respond_to(obj, erl_frameCount_id);
}

static VALUE erl_Sound_set_stream(VALUE self, VALUE newvalue);

static VALUE erl_Sound_initialize(int argc, VALUE *argv, VALUE self)
{
    Sound *pself = VALUE2Sound(self);

    VALUE kwargs[2];
    VALUE stream = Qnil;
    VALUE frameCount = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "02:", &stream, &frameCount, &opt);

    if ((frameCount == Qnil)) {
        if (!NIL_P(stream)) {
            VALUE in = stream;
            if (has_Sound_getters(in)) {
                stream     = rb_funcall(in, erl_stream_id, 0);
                frameCount = rb_funcall(in, erl_frameCount_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 2) {
                    rb_raise(rb_eArgError, "array is too short - expected 2 entries (stream, frameCount)");
                }

                stream     = rb_ary_entry(in, 0);
                frameCount = rb_ary_entry(in, 1);
            } else {
                rb_raise(rb_eTypeError, "expected a 2-element array, an object with Sound getters (stream, frameCount) or 2 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Sound_keyword_ids, 0, 2, kwargs);
        if (kwargs[0] != Qundef) { stream     = kwargs[0]; }
        if (kwargs[1] != Qundef) { frameCount = kwargs[1]; }
    }

    if (stream != Qnil) {
        erl_Sound_set_stream(self, stream);
    }

    if (frameCount == Qnil) {
        pself->frameCount = 0;
    } else {
        pself->frameCount = NUM2INT(frameCount);
    }

    return self;
}

static VALUE erl_Sound_get_stream(VALUE self)
{
    SoundWrap *wrap = VALUE2SoundWrap(self);
    return wrap->stream;
}

static VALUE erl_Sound_get_frameCount(VALUE self)
{
    Sound *s = VALUE2Sound(self);
    return UINT2NUM((unsigned int)s->frameCount);
}

static VALUE erl_Sound_set_stream(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    SoundWrap *wrap = VALUE2SoundWrap(self);
    AudioStream *as = VALUE2AudioStream(newvalue);
    wrap->sound.stream = *as;
    return wrap->stream;
}

static VALUE erl_Sound_set_frameCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    s->frameCount = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)s->frameCount);
}

static VALUE erl_Sound_valid_qmark(VALUE self)
{
    Sound *s = VALUE2Sound(self);
    if (IsSoundValid(*s)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Sound_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    UnloadSound(*s);
    return self;
}

static VALUE erl_SoundAlias_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    UnloadSoundAlias(*s);
    return self;
}

static VALUE erl_Sound_play(VALUE self)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    PlaySound(*s);
    return self;
}

static VALUE erl_Sound_stop(VALUE self)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    StopSound(*s);
    return self;
}

static VALUE erl_Sound_pause(VALUE self)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    PauseSound(*s);
    return self;
}

static VALUE erl_Sound_resume(VALUE self)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    ResumeSound(*s);
    return self;
}

static VALUE erl_Sound_playing_qmark(VALUE self)
{
    Sound *s = VALUE2Sound(self);
    if (IsSoundPlaying(*s)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Sound_set_volume(VALUE self, VALUE volume)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    SetSoundVolume(*s, (float)NUM2DBL(volume));
    return self;
}

static VALUE erl_Sound_set_pitch(VALUE self, VALUE pitch)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    SetSoundPitch(*s, (float)NUM2DBL(pitch));
    return self;
}

static VALUE erl_Sound_set_pan(VALUE self, VALUE pan)
{
    erl_check_frozen(self);
    Sound *s = VALUE2Sound(self);
    SetSoundVolume(*s, (float)NUM2DBL(pan));
    return self;
}

static VALUE erl_Sound_class_load(VALUE klass, VALUE filename)
{
    return Sound2VALUE(LoadSound(StringValueCStr(filename)));
}

static VALUE erl_Sound_class_load_from_wave(VALUE klass, VALUE wave)
{
    Wave *w = VALUE2Wave(wave);
    return Sound2VALUE(LoadSoundFromWave(*w));
}

static VALUE erl_Sound_class_load_alias(VALUE klass, VALUE other_sound)
{
    Sound *s = VALUE2Sound(other_sound);
    return SoundAlias2VALUE(LoadSoundAlias(*s));
}

void Init_easy_raylib_raylib_struct_sound(void)
{
    erl_Sound_keyword_ids[0] = erl_stream_id;
    erl_Sound_keyword_ids[1] = erl_frameCount_id;

    CLASS_TMPL_BASIC_DEFS(Sound);

    mRaylib_cSoundAlias = rb_define_class_under(mRaylib, "SoundAlias", mRaylib_cSound);

    rb_define_singleton_method(mRaylib_cSound, "load", erl_Sound_class_load, 1);
    rb_define_singleton_method(mRaylib_cSound, "load_from_wave", erl_Sound_class_load_from_wave, 1);
    rb_define_singleton_method(mRaylib_cSound, "load_alias", erl_Sound_class_load_alias, 1);

    rb_define_method(mRaylib_cSound, "initialize",  erl_Sound_initialize, -1);

    rb_define_method(mRaylib_cSound, "stream",  erl_Sound_get_stream, 0);
    rb_define_method(mRaylib_cSound, "frameCount",  erl_Sound_get_frameCount, 0);

    rb_define_method(mRaylib_cSound, "stream=", erl_Sound_set_stream, 1);
    rb_define_method(mRaylib_cSound, "frameCount=", erl_Sound_set_frameCount, 1);

    rb_define_method(mRaylib_cSound, "valid?",  erl_Sound_valid_qmark, 0);
    rb_define_method(mRaylib_cSound, "unload!",  erl_Sound_unload_bang, 0);
    rb_define_method(mRaylib_cSoundAlias, "unload!",  erl_SoundAlias_unload_bang, 0);

    rb_define_method(mRaylib_cSoundAlias, "play",  erl_Sound_play, 0);
    rb_define_method(mRaylib_cSoundAlias, "stop",  erl_Sound_stop, 0);
    rb_define_method(mRaylib_cSoundAlias, "pause",  erl_Sound_pause, 0);
    rb_define_method(mRaylib_cSoundAlias, "resume",  erl_Sound_resume, 0);
    rb_define_method(mRaylib_cSoundAlias, "playing?",  erl_Sound_playing_qmark, 0);
    rb_define_method(mRaylib_cSoundAlias, "set_volume",  erl_Sound_set_volume, 1);
    rb_define_method(mRaylib_cSoundAlias, "set_pitch",  erl_Sound_set_pitch, 1);
    rb_define_method(mRaylib_cSoundAlias, "set_pan",  erl_Sound_set_pan, 1);
}
