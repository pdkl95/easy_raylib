#include "easy_raylib.h"

VALUE mRaylib_cFont;

ID erl_Font_keyword_ids[6];

static VALUE erl_Font_set_baseSize(VALUE self, VALUE newvalue);
static VALUE erl_Font_set_glyphCount(VALUE self, VALUE newvalue);
static VALUE erl_Font_set_glyphPadding(VALUE self, VALUE newvalue);
static VALUE erl_Font_set_texture(VALUE self, VALUE newvalue);
static VALUE erl_Font_set_recs(VALUE self, VALUE newvalue);
static VALUE erl_Font_set_glyphs(VALUE self, VALUE newvalue);

class_writer_func erl_Font_writer_func[] = {
    erl_Font_set_baseSize,
    erl_Font_set_glyphCount,
    erl_Font_set_glyphPadding,
    erl_Font_set_texture,
    erl_Font_set_recs,
    erl_Font_set_glyphs,
};

RUBY_REFERENCES(FontWrap_refs) = {
    RUBY_REF_EDGE(FontWrap, texture),
    RUBY_REF_EDGE(FontWrap, recs),
    RUBY_REF_EDGE(FontWrap, glyphs),
    RUBY_REF_END
};

const rb_data_type_t erl_Font_type = {
    .wrap_struct_name = "Font",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(FontWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Font_setup_internal_object_refs(FontWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->texture, Texture2DWrapVALUE(&wrap->font.texture));
    RB_OBJ_WRITE(self, &wrap->recs,    CArray_Rectangle_wrap_indirect_count_indirect(&wrap->font.recs,   &wrap->font.glyphCount, self));
    RB_OBJ_WRITE(self, &wrap->glyphs,  CArray_GlyphInfo_wrap_indirect_count_indirect(&wrap->font.glyphs, &wrap->font.glyphCount, self));
}

CLASS_TMPL_WRAP_FUNCTIONS(Font, font);

bool has_Font_getters(VALUE obj)
{
    return rb_respond_to(obj, erl_baseSize_id)
        && rb_respond_to(obj, erl_glyphCount_id)
        && rb_respond_to(obj, erl_glyphPadding_id)
        && rb_respond_to(obj, erl_texture_id)
        && rb_respond_to(obj, erl_recs_id)
        && rb_respond_to(obj, erl_glyphs_id);
}

static VALUE erl_Font_initialize(int argc, VALUE *argv, VALUE self)
{
    Font *pself = VALUE2Font(self);

    VALUE kwargs[6];
    VALUE baseSize = Qnil;
    VALUE glyphCount = Qnil;
    VALUE glyphPadding = Qnil;
    VALUE texture = Qnil;
    VALUE recs = Qnil;
    VALUE glyphs = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "06:", &baseSize, &glyphCount, &glyphPadding, &texture, &recs, &glyphs, &opt);

    if ((glyphCount == Qnil) && (glyphPadding == Qnil) && (texture == Qnil) && (recs == Qnil) && (glyphs = Qnil)) {
        if (!NIL_P(baseSize)) {
            VALUE in = baseSize;
            if (has_Font_getters(in)) {
                baseSize     = rb_funcall(in, erl_baseSize_id, 0);
                glyphCount   = rb_funcall(in, erl_glyphCount_id, 0);
                glyphPadding = rb_funcall(in, erl_glyphPadding_id, 0);
                texture      = rb_funcall(in, erl_texture_id, 0);
                recs         = rb_funcall(in, erl_recs_id, 0);
                glyphs       = rb_funcall(in, erl_glyphs_id, 0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < 6) {
                    rb_raise(rb_eArgError, "array is too short - expected 6 entries (baseSize, glyphCount, glyphPadding, textures, recs, glyphs)");
                }

                baseSize     = rb_ary_entry(in, 0);
                glyphCount   = rb_ary_entry(in, 1);
                glyphPadding = rb_ary_entry(in, 2);
                texture      = rb_ary_entry(in, 3);
                recs         = rb_ary_entry(in, 4);
                glyphs       = rb_ary_entry(in, 5);
            } else {
                rb_raise(rb_eTypeError, "expected a 6-element array, an object with Font getters (baseSize, glyphCount, glyphPadding, textures, recs, glyphs) or 6 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Font_keyword_ids, 0, 6, kwargs);
        if (kwargs[0] != Qundef) { baseSize     = kwargs[0]; }
        if (kwargs[1] != Qundef) { glyphCount   = kwargs[1]; }
        if (kwargs[2] != Qundef) { glyphPadding = kwargs[2]; }
        if (kwargs[3] != Qundef) { texture      = kwargs[3]; }
        if (kwargs[4] != Qundef) { recs         = kwargs[4]; }
        if (kwargs[5] != Qundef) { glyphs       = kwargs[5]; }
    }

    if (baseSize == Qnil) {
        pself->baseSize = 0;
    } else {
        pself->baseSize = NUM2INT(baseSize);
    }

    if (glyphCount == Qnil) {
        pself->glyphCount = 0;
    } else {
        pself->glyphCount = NUM2INT(glyphCount);
    }

    if (glyphPadding == Qnil) {
        pself->glyphPadding = 0;
    } else {
        pself->glyphPadding = NUM2INT(glyphPadding);
    }

    if (texture != Qnil) {
        erl_Font_set_texture(self, texture);
    }

    if (recs != Qnil) {
        erl_Font_set_recs(self, recs);
    }

    if (glyphs != Qnil) {
        erl_Font_set_glyphs(self, glyphs);
    }

    return self;
}

Font copy_Font(Font in)
{
    Font out = in;
    size_t recs_size   = in.glyphCount * sizeof(Rectangle);
    size_t glyphs_size = in.glyphCount * sizeof(GlyphInfo);
    out.recs   =  ERL_MALLOC(recs_size);
    out.glyphs =  ERL_MALLOC(glyphs_size);
    memcpy(out.recs, in.recs, recs_size);
    memcpy(out.glyphs, in.glyphs, glyphs_size);
    return out;
}

static VALUE erl_Font_get_baseSize(VALUE self)
{
    Font *f = VALUE2Font(self);
    return INT2NUM(f->baseSize);
}

static VALUE erl_Font_get_glyphCount(VALUE self)
{
    Font *f = VALUE2Font(self);
    return INT2NUM(f->glyphCount);
}

static VALUE erl_Font_get_glyphPadding(VALUE self)
{
    Font *f = VALUE2Font(self);
    return INT2NUM(f->glyphPadding);
}

static VALUE erl_Font_get_texture(VALUE self)
{
    FontWrap *wrap = VALUE2FontWrap(self);
    return wrap->texture;
}

static VALUE erl_Font_set_baseSize(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Font *f = VALUE2Font(self);
    f->baseSize = NUM2INT(newvalue);
    return INT2NUM(f->baseSize);
}

static VALUE erl_Font_set_glyphCount(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Font *f = VALUE2Font(self);
    f->glyphCount = NUM2INT(newvalue);
    return INT2NUM(f->glyphCount);
}

static VALUE erl_Font_set_glyphPadding(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    Font *f = VALUE2Font(self);
    f->glyphPadding = NUM2INT(newvalue);
    return INT2NUM(f->glyphPadding);
}

static VALUE erl_Font_set_texture(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    FontWrap *wrap = VALUE2FontWrap(self);
    Texture2D *tex = VALUE2Texture2D(newvalue);
    wrap->font.texture = *tex;
    return wrap->texture;
}

static VALUE erl_Font_get_recs(VALUE self)
{
    FontWrap *wrap = VALUE2FontWrap(self);
    return wrap->recs;
}

static VALUE erl_Font_set_recs(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    FontWrap *wrap = VALUE2FontWrap(self);
    RB_OBJ_WRITE(self, &wrap->recs, CArray_Rectangle_assign_pointer(newvalue, &wrap->font.recs, 1, CARRAY_TYPE_RECTANGLE, self));
    return wrap->recs;
}

static VALUE erl_Font_get_glyphs(VALUE self)
{
    FontWrap *wrap = VALUE2FontWrap(self);
    return wrap->glyphs;
}

static VALUE erl_Font_set_glyphs(VALUE self, VALUE newvalue)
{
    erl_check_frozen(self);
    FontWrap *wrap = VALUE2FontWrap(self);
    RB_OBJ_WRITE(self, &wrap->glyphs, CArray_GlyphInfo_assign_pointer(newvalue, &wrap->font.glyphs, 1, CARRAY_TYPE_GLYPH_INFO, self));
    return wrap->glyphs;
}

static VALUE erl_Font_valid_qmark(VALUE self)
{
    Font *f = VALUE2Font(self);
    if (IsFontValid(*f)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Font_unload_bang(VALUE self)
{
    erl_check_frozen(self);
    Font *f = VALUE2Font(self);
    UnloadFont(*f);
    return Qnil;
}

static VALUE erl_Font_measure_text(VALUE self, VALUE text, VALUE fontSize, VALUE spacing)
{
    Font *f = VALUE2Font(self);
    return Vector22VALUE(MeasureTextEx(*f,
                                       StringValueCStr(text),
                                       (float)NUM2DBL(fontSize),
                                       (float)NUM2DBL(spacing)));
}

static VALUE erl_Font_get_glyph_index(VALUE self, VALUE codepoint)
{
    Font *f = VALUE2Font(self);
    return INT2NUM(GetGlyphIndex(*f, NUM2INT(codepoint)));
}

static VALUE erl_Font_get_glyph_info(VALUE self, VALUE codepoint)
{
    Font *f = VALUE2Font(self);
    return GlyphInfo2VALUE(GetGlyphInfo(*f, NUM2INT(codepoint)));
}

static VALUE erl_Font_get_glyph_atlas_rec(VALUE self, VALUE codepoint)
{
    Font *f = VALUE2Font(self);
    return Rectangle2VALUE(GetGlyphAtlasRec(*f, NUM2INT(codepoint)));
}

static VALUE erl_Font_class_load(VALUE klass, VALUE filename)
{
    return Font2VALUE(LoadFont(StringValueCStr(filename)));
}

static VALUE erl_Font_class_load_from_image(VALUE klass, VALUE image, VALUE key, VALUE firstChar)
{
    Image *img = VALUE2Image(image);
    Color *ckey = VALUE2Color(key);
    return Font2VALUE(LoadFontFromImage(*img, *ckey, NUM2INT(firstChar)));
}

void Init_easy_raylib_raylib_struct_font(void)
{
    erl_Font_keyword_ids[0] = erl_baseSize_id;
    erl_Font_keyword_ids[1] = erl_glyphCount_id;
    erl_Font_keyword_ids[2] = erl_glyphPadding_id;
    erl_Font_keyword_ids[3] = erl_texture_id;
    erl_Font_keyword_ids[4] = erl_recs_id;
    erl_Font_keyword_ids[5] = erl_glyphs_id;

    CLASS_TMPL_BASIC_DEFS(Font);

    rb_define_singleton_method(mRaylib_cFont, "load", erl_Font_class_load, 1);
    //rb_define_singleton_method(mRaylib_cFont, "load_ex", erl_Font_class_load_ex, 4);
    rb_define_singleton_method(mRaylib_cFont, "load_from_image", erl_Font_class_load_from_image, 3);
    //rb_define_singleton_method(mRaylib_cFont, "load_from_memory", erl_Font_class_load_from_memory, 6);

    rb_define_method(mRaylib_cFont, "initialize",  erl_Font_initialize, -1);

    rb_define_method(mRaylib_cFont, "baseSize",  erl_Font_get_baseSize, 0);
    rb_define_method(mRaylib_cFont, "glyphCount",  erl_Font_get_glyphCount, 0);
    rb_define_method(mRaylib_cFont, "glyphPadding",  erl_Font_get_glyphPadding, 0);
    rb_define_method(mRaylib_cFont, "texture",  erl_Font_get_texture, 0);
    rb_define_method(mRaylib_cFont, "glyphs",  erl_Font_get_glyphs, 0);
    rb_define_method(mRaylib_cFont, "recs",  erl_Font_get_recs, 0);

    rb_define_method(mRaylib_cFont, "baseSize=", erl_Font_set_baseSize, 1);
    rb_define_method(mRaylib_cFont, "glyphCount=", erl_Font_set_glyphCount, 1);
    rb_define_method(mRaylib_cFont, "glyphPadding=", erl_Font_set_glyphPadding, 1);
    rb_define_method(mRaylib_cFont, "texture=", erl_Font_set_texture, 1);
    rb_define_method(mRaylib_cFont, "glyphs=",  erl_Font_set_glyphs, 1);
    rb_define_method(mRaylib_cFont, "recs=",  erl_Font_set_recs, 1);

    rb_define_method(mRaylib_cFont, "valid?",  erl_Font_valid_qmark, 0);
    rb_define_method(mRaylib_cFont, "unload!",  erl_Font_unload_bang, 0);

    rb_define_method(mRaylib_cFont, "measure_text",  erl_Font_measure_text, 3);
    //rb_define_method(mRaylib_cFont, "measure_text_codepoints",  erl_Font_measure_text_codepoints, 4);
    rb_define_method(mRaylib_cFont, "get_glyph_index",  erl_Font_get_glyph_index, 1);
    rb_define_method(mRaylib_cFont, "get_glyph_info",  erl_Font_get_glyph_info, 1);
    rb_define_method(mRaylib_cFont, "get_glyph_atlas_rec",  erl_Font_get_glyph_atlas_rec, 1);
}
