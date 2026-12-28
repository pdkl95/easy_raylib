#include "easy_raylib.h"

VALUE mRaylib_cMusic;

#ifdef SUPPORT_MUSIC_CTX_FIELDS
#define MUSIC_ARG_COUNT 5
#else
#define MUSIC_ARG_COUNT 3
#endif

ID erl_Music_keyword_ids[MUSIC_ARG_COUNT];

static VALUE erl_Music_set_stream(VALUE self, VALUE newvalue);
static VALUE erl_Music_set_frameCount(VALUE self, VALUE newvalue);
static VALUE erl_Music_set_looping(VALUE self, VALUE newvalue);
#ifdef SUPPORT_MUSIC_CTX_FIELDS
static VALUE erl_Music_set_ctxType(VALUE self, VALUE newvalue);
static VALUE erl_Music_set_ctxData(VALUE self, VALUE newvalue);
#endif

class_writer_func erl_Music_writer_func[] = {
    erl_Music_set_stream,
    erl_Music_set_frameCount,
    erl_Music_set_looping,
#ifdef SUPPORT_MUSIC_CTX_FIELDS
    erl_Music_set_ctxType,
    erl_Music_set_ctxData
#endif
};

RUBY_REFERENCES(MusicWrap_refs) = {
    RUBY_REF_EDGE(MusicWrap, stream),
    RUBY_REF_END
};

const rb_data_type_t erl_Music_type = {
    .wrap_struct_name = "Music",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(MusicWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Music_setup_internal_object_refs(MusicWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->stream, AudioStreamWrapVALUE(&wrap->music.stream));
}

CLASS_TMPL_WRAP_FUNCTIONS(Music, music);

bool has_Music_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_stream_id)
        && rb_respond_to(obj, erl_frameCount_id)
#ifdef SUPPORT_MUSIC_CTX_FIELDS
        && rb_respond_to(obj, erl_ctxType_id)
        && rb_respond_to(obj, erl_ctxData_id)
#endif
        && rb_respond_to(obj, erl_looping_id);
}

static VALUE erl_Music_initialize(int argc, VALUE *argv, VALUE self)
{
    Music *pself = VALUE2Music(self);

    VALUE kwargs[MUSIC_ARG_COUNT];
    VALUE stream = Qnil;
    VALUE frameCount = Qnil;
    VALUE looping = Qnil;
#ifdef SUPPORT_MUSIC_CTX_FIELDS
    VALUE ctxType = Qnil;
    VALUE ctxData = Qnil;
#endif
    VALUE opt;

#ifdef SUPPORT_MUSIC_CTX_FIELDS
    rb_scan_args(argc, argv, "05:", &stream, &frameCount, &looping, &ctxType, &ctxData, &opt);

    if ((frameCount == Qnil) && (looping == Qnil) && (ctxType == Qnil) && (ctxData == Qnil)) {
        if (!NIL_P(stream)) {
            VALUE in = stream;
            if (has_Music_getters(in)) {
                stream     = rb_funcall(in, erl_stream_id, 0);
                frameCount = rb_funcall(in, erl_frameCount_id, 0);
                looping    = rb_funcall(in, erl_looping_id, 0);
                ctxType    = rb_funcall(in, erl_ctxType_id, 0);
                ctxData    = rb_funcall(in, erl_ctxData_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < MUSIC_ARG_COUNT) {
                    rb_raise(rb_eArgError, "array is too short - expected 5 entries (stream, frameCount, looping, ctxType, ctxData)");
                }

                stream     = rb_ary_entry(in, 0);
                frameCount = rb_ary_entry(in, 1);
                looping    = rb_ary_entry(in, 2);
                ctxType    = rb_ary_entry(in, 3);
                ctxData    = rb_ary_entry(in, 4);
            } else {
                rb_raise(rb_eTypeError, "expected a 5-element array, an object with Music getters (stream, frameCount, looping, ctxType, ctxData) or 5 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Music_keyword_ids, 0, MUSIC_ARG_COUNT, kwargs);
        if (kwargs[0] != Qundef) { stream     = kwargs[0]; }
        if (kwargs[1] != Qundef) { frameCount = kwargs[1]; }
        if (kwargs[2] != Qundef) { looping    = kwargs[2]; }
        if (kwargs[3] != Qundef) { ctxType    = kwargs[3]; }
        if (kwargs[4] != Qundef) { ctxData    = kwargs[4]; }
    }
#else
    rb_scan_args(argc, argv, "03:", &stream, &frameCount, &looping, &opt);

    if ((frameCount == Qnil) && (looping == Qnil)) {
        if (!NIL_P(stream)) {
            VALUE in = stream;
            if (has_Music_getters(in)) {
                stream     = rb_funcall(in, erl_stream_id, 0);
                frameCount = rb_funcall(in, erl_frameCount_id, 0);
                looping    = rb_funcall(in, erl_looping_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 3) {
                    rb_raise(rb_eArgError, "array is too short - expected 3 entries (stream, frameCount, looping)");
                }

                stream     = rb_ary_entry(in, 0);
                frameCount = rb_ary_entry(in, 1);
                looping    = rb_ary_entry(in, 2);
            } else {
                rb_raise(rb_eTypeError, "expected a 3-element array, an object with Music getters (stream, frameCount, looping) or 3 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Music_keyword_ids, 0, MUSIC_ARG_COUNT, kwargs);
        if (kwargs[0] != Qundef) { stream     = kwargs[0]; }
        if (kwargs[1] != Qundef) { frameCount = kwargs[1]; }
        if (kwargs[2] != Qundef) { looping    = kwargs[2]; }
    }
#endif

    if (stream != Qnil) {
        erl_Music_set_stream(self, stream);
    }

    if (frameCount == Qnil) {
        pself->frameCount = 0;
    } else {
        pself->frameCount = NUM2INT(frameCount);
    }

    if (looping != Qnil) {
        if (RTEST(looping)) {
            pself->looping = Qtrue;
        } else {
            pself->looping = Qfalse;
        }
    }

#ifdef SUPPORT_MUSIC_CTX_FIELDS
    if (ctxType == Qnil) {
        pself->ctxType = 0;
    } else {
        pself->ctxType = NUM2INT(ctxType);
    }

    if (ctxData != Qnil) {
        erl_Music_set_ctxData(self, ctxData);
    }
#endif

    return self;
}

static VALUE erl_Music_get_stream(VALUE self)
{
    MusicWrap *m = VALUE2MusicWrap(self);
    m->stream = AudioStream2VALUE(m->music.stream);
    return m->stream;
}

static VALUE erl_Music_get_frameCount(VALUE self)
{
    MusicWrap *m = VALUE2MusicWrap(self);
    return UINT2NUM((unsigned int)m->music.frameCount);
}

static VALUE erl_Music_get_looping(VALUE self)
{
    MusicWrap *m = VALUE2MusicWrap(self);
    if (m->music.looping) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

#ifdef SUPPORT_MUSIC_CTX_FIELDS
static VALUE erl_Music_get_ctxType(VALUE self)
{
    MusicWrap *m = VALUE2MusicWrap(self);
    return INT2NUM(m->music.ctxType);
}

static VALUE erl_Music_get_ctxData(VALUE self)
{
    MusicWrap *m = VALUE2MusicWrap(self);
    //m->music.ctxData
    return Qnil;
}
#endif

static VALUE erl_Music_set_stream(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MusicWrap *m = VALUE2MusicWrap(self);
    AudioStream *as = VALUE2AudioStream(newvalue);
    m->music.stream = *as;
    return m->stream;
}

static VALUE erl_Music_set_frameCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MusicWrap *m = VALUE2MusicWrap(self);
    m->music.frameCount = (unsigned int)NUM2UINT(newvalue);
    return UINT2NUM((unsigned int)m->music.frameCount);
}

static VALUE erl_Music_set_looping(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MusicWrap *m = VALUE2MusicWrap(self);
    if (RTEST(newvalue)) {
        m->music.looping = true;
        return Qtrue;
    } else {
        m->music.looping = false;
        return Qfalse;
    }
}

#ifdef SUPPORT_MUSIC_CTX_FIELDS
static VALUE erl_Music_set_ctxType(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MusicWrap *m = VALUE2MusicWrap(self);
    m->music.ctxType = NUM2INT(newvalue);
    return INT2NUM(m->music.ctxType);
}

static VALUE erl_Music_set_ctxData(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    MusicWrap *m = VALUE2MusicWrap(self);

    return newvalue;
}
#endif

static VALUE erl_Music_valid_qmark(VALUE self)
{
    Music *m = VALUE2Music(self);
    if (IsMusicValid(*m)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Music_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    UnloadMusicStream(*m);
    return self;
}

static VALUE erl_Music_class_load(VALUE klass, VALUE filename)
{
    return Music2VALUE(LoadMusicStream(StringValueCStr(filename)));
}

static VALUE erl_Music_play(VALUE self)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    PlayMusicStream(*m);
    return self;
}

static VALUE erl_Music_playing_qmark(VALUE self)
{
    Music *m = VALUE2Music(self);
    if (IsMusicStreamPlaying(*m)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Music_update(VALUE self)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    UpdateMusicStream(*m);
    return self;
}

static VALUE erl_Music_stop(VALUE self)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    StopMusicStream(*m);
    return self;
}

static VALUE erl_Music_pause(VALUE self)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    PauseMusicStream(*m);
    return self;
}

static VALUE erl_Music_resume(VALUE self)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    ResumeMusicStream(*m);
    return self;
}

static VALUE erl_Music_seek(VALUE self, VALUE position)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    SeekMusicStream(*m, (float)NUM2DBL(position));
    return self;
}

static VALUE erl_Music_set_volume(VALUE self, VALUE volume)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    SetMusicVolume(*m, (float)NUM2DBL(volume));
    return self;
}

static VALUE erl_Music_set_pitch(VALUE self, VALUE pitch)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    SetMusicPitch(*m, (float)NUM2DBL(pitch));
    return self;
}

static VALUE erl_Music_set_pan(VALUE self, VALUE pan)
{
    erl_check_frozen(self);
    Music *m = VALUE2Music(self);
    SetMusicPan(*m, (float)NUM2DBL(pan));
    return self;
}

static VALUE erl_Music_get_time_length(VALUE self)
{
    Music *m = VALUE2Music(self);
    return DBL2NUM((double)GetMusicTimeLength(*m));
}

static VALUE erl_Music_get_time_played(VALUE self)
{
    Music *m = VALUE2Music(self);
    return DBL2NUM((double)GetMusicTimePlayed(*m));
}

void Init_easy_raylib_raylib_struct_music(void)
{
    erl_Music_keyword_ids[0] = erl_stream_id;
    erl_Music_keyword_ids[1] = erl_frameCount_id;
    erl_Music_keyword_ids[2] = erl_looping_id;
#ifdef SUPPORT_MUSIC_CTX_FIELDS
    erl_Music_keyword_ids[3] = erl_ctxType_id;
    erl_Music_keyword_ids[4] = erl_ctxData_id;
#endif

    CLASS_TMPL_BASIC_DEFS(Music);

    rb_define_singleton_method(mRaylib_cMusic, "load", erl_Music_class_load, 1);

    rb_define_method(mRaylib_cMusic, "initialize",  erl_Music_initialize,    -1);

    rb_define_method(mRaylib_cMusic, "stream",      erl_Music_get_stream,     0);
    rb_define_method(mRaylib_cMusic, "frameCount",  erl_Music_get_frameCount, 0);
    rb_define_method(mRaylib_cMusic, "looping",     erl_Music_get_looping,    0);
#ifdef SUPPORT_MUSIC_CTX_FIELDS
    rb_define_method(mRaylib_cMusic, "ctxType",     erl_Music_get_ctxType,    0);
    rb_define_method(mRaylib_cMusic, "ctxData",     erl_Music_get_ctxData,    0);
#endif

    rb_define_method(mRaylib_cMusic, "stream=",     erl_Music_set_stream,     1);
    rb_define_method(mRaylib_cMusic, "frameCount=", erl_Music_set_frameCount, 1);
    rb_define_method(mRaylib_cMusic, "looping=",    erl_Music_set_looping,    1);
#ifdef SUPPORT_MUSIC_CTX_FIELDS
    rb_define_method(mRaylib_cMusic, "ctxType=",    erl_Music_set_ctxType,    1);
    rb_define_method(mRaylib_cMusic, "ctxData=",    erl_Music_set_ctxData,    1);
#endif

    rb_define_method(mRaylib_cMusic, "valid?",      erl_Music_valid_qmark, 0);
    rb_define_method(mRaylib_cMusic, "unload!",     erl_Music_unload_bang, 0);

    rb_define_method(mRaylib_cMusic, "play",        erl_Music_play, 0);
    rb_define_method(mRaylib_cMusic, "playing?",    erl_Music_playing_qmark, 0);
    rb_define_method(mRaylib_cMusic, "update",      erl_Music_update, 0);
    rb_define_method(mRaylib_cMusic, "stop",        erl_Music_stop, 0);
    rb_define_method(mRaylib_cMusic, "pause",       erl_Music_pause, 0);
    rb_define_method(mRaylib_cMusic, "resume",      erl_Music_resume, 0);
    rb_define_method(mRaylib_cMusic, "seek",        erl_Music_seek, 1);
    rb_define_method(mRaylib_cMusic, "set_volume",  erl_Music_set_volume, 1);
    rb_define_method(mRaylib_cMusic, "set_pitch",   erl_Music_set_pitch, 1);
    rb_define_method(mRaylib_cMusic, "set_pan",     erl_Music_set_pan, 1);

    rb_define_method(mRaylib_cMusic, "get_time_length", erl_Music_get_time_length, 0);
    rb_define_method(mRaylib_cMusic, "get_time_played", erl_Music_get_time_played, 0);
}
