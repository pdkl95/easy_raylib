#include "easy_raylib.h"

ID id_codepoints;

/****************
 * font loading *
 ****************/

static VALUE erl_GetFontDefault(VALUE self)
{
    Font ret = GetFontDefault();
    return Font2VALUE(ret);
}

static VALUE erl_LoadFont(VALUE self, VALUE fileName)
{
    char *name = StringValueCStr(fileName);
    Font ret = LoadFont(name);
    return Font2VALUE(ret);    
}

static const int *gather_codepoints(VALUE codepoints, int *count)
{
    int codepointCount = 0;
    int *pcodepoints = NULL;

    switch (TYPE(codepoints)) {
    case T_ARRAY:
        pcodepoints = erl_gather_int_array(codepoints,
                                           &codepointCount);
        break;

    case T_STRING:
        pcodepoints = erl_gather_int_array(rb_funcall(codepoints, id_codepoints, 0),
                                           &codepointCount);
        break;

    default:
        rb_raise(rb_eTypeError, "Expected 'codepoints' to be an Array or String");
    }

    *count = codepointCount;

    return pcodepoints;
}

static VALUE erl_LoadFontEx(VALUE self, VALUE fileName, VALUE fontSize, VALUE codepoints, VALUE codepointCount)
{
    int codepointCount_requested = NUM2INT(codepointCount);
    int codepointCount_given = 0;
    const int *pcodepoints = NULL;
    if (!NIL_OR_INTZERO_P(codepoints)) {
        pcodepoints = gather_codepoints(codepoints, &codepointCount_given);
        if (codepointCount_requested > codepointCount_given) {
            rb_raise(rb_eArgError, "requested %d codepointss in 'codepointCount', but 'codepoints' array only has %d", codepointCount_requested, codepointCount_given);            
        }
    }

    Font ret = LoadFontEx(StringValueCStr(fileName),
                          NUM2INT(fontSize),
                          pcodepoints, codepointCount_requested);
    return Font2VALUE(ret);
}

static VALUE erl_LoadFontFromImage(VALUE self, VALUE image, VALUE key, VALUE firstChar)
{
    Image *pimage = VALUE2Image(image);
    Color *pkey   = VALUE2Color(key);
    Font ret = LoadFontFromImage(*pimage, *pkey, NUM2INT(firstChar));
    return Font2VALUE(ret);
}


static VALUE erl_LoadFontFromMemory(VALUE self, VALUE fileType, VALUE fileData, VALUE fontSize, VALUE codepoints)
{
    int codepointCount = 0;
    const int *pcodepoints = gather_codepoints(codepoints, &codepointCount);

    Font ret = LoadFontFromMemory(StringValueCStr(fileType),
                                  (const unsigned char *)RSTRING_PTR(fileData), RSTRING_LEN(fileData),
                                  NUM2INT(fontSize),
                                  pcodepoints, codepointCount);
    return Font2VALUE(ret);
}

static VALUE erl_IsFontValid(VALUE self, VALUE font)
{
    Font *pfont = VALUE2Font(font);
    if (IsFontValid(*pfont)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_LoadFontData(VALUE self, VALUE fileData, VALUE fontSize, VALUE codepoints, VALUE codepointCount, VALUE type, VALUE glyphCount)
{
    int gcount = GET_MutableInteger(glyphCount);
    int ccount = NUM2INT(codepointCount);
    const int *pcodepoints = NULL;
    int tmp = 0;

    switch (TYPE(codepoints)) {
    case T_FIXNUM:
        tmp = FIX2INT(codepoints);
        if (tmp != 0) {
            rb_raise(rb_eTypeError, "only 0 is allowed for 'codepoints' as a c-style alias for NULL - ude nil or an Array[Integer] instead");
        }
        /* fallthrough */
    case T_NIL:
        /* do nothing */
        break;

    case T_ARRAY:
        pcodepoints = gather_codepoints(codepoints, &tmp);
        if (tmp >= ccount) {
            ccount = tmp;
        } else {
            rb_raise(rb_eArgError, "requested %d codepointss in 'codepointCount', but 'codepoints' array only has %d", ccount, tmp);
        }

        break;

    default:
        rb_raise(rb_eTypeError, "bad type for 'codepoints' - expected nil, 0, or Array");
    }


    GlyphInfo *glyphs = LoadFontData((const unsigned char *)RSTRING_PTR(fileData),
                                     RSTRING_LEN(fileData),
                                     FIX2INT(fontSize),
                                     pcodepoints,
                                     ccount,
                                     NUM2INT(type),
                                     &gcount);
    SET_MutableInteger(glyphCount, gcount);
    return CArray_GlyphInfo_acquire(glyphs, gcount);
}

static VALUE erl_GenImageFontAtlas(VALUE self, VALUE font, VALUE glyphCount, VALUE fontSize, VALUE padding, VALUE packMethod)
{
    Font *pfont = VALUE2Font(font);
    Image img = GenImageFontAtlas(pfont->glyphs,
                                  &pfont->recs,
                                  NUM2INT(glyphCount),
                                  NUM2INT(fontSize),
                                  NUM2INT(padding),
                                  NUM2INT(packMethod));
    return Image2VALUE(img);
}

static VALUE erl_UnloadFontData(VALUE self, VALUE font_data)
{
    /* do nothing */
    return Qnil;
}

static VALUE erl_UnloadFont(VALUE self, VALUE font)
{
    Font *f = VALUE2Font(font);
    UnloadFont(*f);
    return Qnil;
}

static VALUE erl_ExportFontAsCode(VALUE self, VALUE font, VALUE fileName)
{
    Font *f = VALUE2Font(font);
    if (ExportFontAsCode(*f, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

/****************
 * text drawing *
 ****************/

static VALUE erl_DrawFPS(VALUE self, VALUE posX, VALUE posY)
{
    DrawFPS(NUM2INT(posX), NUM2INT(posY));
    return Qnil;
}

static VALUE erl_DrawText(VALUE self, VALUE text, VALUE posX, VALUE posY, VALUE fontSize, VALUE color)
{
    Color *c = VALUE2Color(color);
    DrawText(StringValueCStr(text),
             FIX2INT(posX),
             FIX2INT(posY),
             FIX2INT(fontSize),
             *c);
    return Qnil;
}

static VALUE erl_DrawTextEx(VALUE self, VALUE font, VALUE text, VALUE position, VALUE fontSize, VALUE spacing,  VALUE tint)
{
    Color *ptint = VALUE2Color(tint);
    Vector2 *vposition = VALUE2Vector2(position);
    Font *pfont = VALUE2Font(font);
    DrawTextEx(*pfont,
               StringValueCStr(text),
               *vposition,
               FIX2INT(fontSize),
               FIX2INT(spacing),
               *ptint);
    return Qnil;
}

static VALUE erl_DrawTextPro(VALUE self, VALUE font, VALUE text, VALUE position, VALUE origin, VALUE rotation, VALUE fontSize, VALUE spacing,  VALUE tint)
{
    Color *ptint = VALUE2Color(tint);
    Vector2 *vposition = VALUE2Vector2(position);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Font *pfont = VALUE2Font(font);
    DrawTextPro(*pfont,
                StringValueCStr(text),
                *vposition,
                *vorigin,
                FIX2INT(rotation),
                FIX2INT(fontSize),
                FIX2INT(spacing),
                *ptint);
    return Qnil;
}

static VALUE erl_DrawTextCodepoint(VALUE self, VALUE font, VALUE codepoint, VALUE position, VALUE fontSize, VALUE tint)
{
    Color *ptint = VALUE2Color(tint);
    Vector2 *vposition = VALUE2Vector2(position);
    Font *pfont = VALUE2Font(font);
    DrawTextCodepoint(*pfont,
                      FIX2INT(codepoint),
                      *vposition,
                      FIX2INT(fontSize),
                      *ptint);
    return Qnil;
}

static VALUE erl_DrawTextCodepoints(VALUE self, VALUE font, VALUE codepoints, VALUE position, VALUE fontSize, VALUE spacing,  VALUE tint)
{
    int codepointCount = 0;
    const int *pcodepoints = gather_codepoints(codepoints, &codepointCount);

    Color *ptint = VALUE2Color(tint);
    Vector2 *vposition = VALUE2Vector2(position);
    Font *pfont = VALUE2Font(font);
    DrawTextCodepoints(*pfont,
                       pcodepoints,
                       codepointCount,
                       *vposition,
                       FIX2INT(fontSize),
                       FIX2INT(spacing),
                       *ptint);
    return Qnil;
}

/******************
 * text font info *
 ******************/

static VALUE erl_SetTextLineSpacing(VALUE self, VALUE spacing)
{
    SetTextLineSpacing(NUM2INT(spacing));
    return Qnil;
}

static VALUE erl_MeasureText(VALUE self, VALUE text, VALUE fontSize)
{
    int ret = MeasureText(StringValueCStr(text), NUM2INT(fontSize));
    return INT2FIX(ret);
}

static VALUE erl_MeasureTextEx(VALUE self, VALUE font, VALUE text, VALUE fontSize, VALUE spacing)
{
    Font *pfont = VALUE2Font(font);
    Vector2 ret = MeasureTextEx(*pfont, StringValueCStr(text), (float)NUM2DBL(fontSize), (float)NUM2DBL(spacing));
    return Vector22VALUE(ret);
}

static VALUE erl_MeasureTextCodepoints(VALUE self, VALUE font, VALUE codepoints, VALUE fontSize, VALUE spacing)
{
    int codepointCount = 0;
    const int *pcodepoints = gather_codepoints(codepoints, &codepointCount);

    Font *pfont = VALUE2Font(font);
    Vector2 ret = MeasureTextCodepoints(*pfont,
                                        pcodepoints,
                                        codepointCount,
                                        NUM2INT(fontSize),
                                        NUM2INT(spacing));
    return Vector22VALUE(ret);
}

static VALUE erl_GetGlyphIndex(VALUE self, VALUE font, VALUE codepoint)
{
    Font *pfont = VALUE2Font(font);
    int ret = GetGlyphIndex(*pfont, NUM2INT(codepoint));
    return INT2NUM(ret);
}

static VALUE erl_GetGlyphInfo(VALUE self, VALUE font, VALUE codepoint)
{
    Font *pfont = VALUE2Font(font);
    GlyphInfo ret = GetGlyphInfo(*pfont, NUM2INT(codepoint));
    return GlyphInfo2VALUE(ret);
}

static VALUE erl_GetGlyphAtlasRec(VALUE self, VALUE font, VALUE codepoint)
{
    Font *pfont = VALUE2Font(font);
    Rectangle ret = GetGlyphAtlasRec(*pfont, NUM2INT(codepoint));
    return Rectangle2VALUE(ret);
}

/***************************************
 * text codepoint management (unicode) *
 ***************************************/

static VALUE erl_LoadUTF8(VALUE self, VALUE codepoints)
{
    int codepointCount = 0;
    const int *pcodepoints = gather_codepoints(codepoints, &codepointCount);

    char *str = LoadUTF8(pcodepoints, codepointCount);
    VALUE ret = rb_str_new_cstr(str);
    UnloadUTF8(str);
    return ret;
}

static VALUE erl_UnloadUTF8(VALUE self, VALUE text)
{
    /* do nothing - raylib allocated memory was already freed in erl_LoadUTF8 */
    return Qnil;
}

static VALUE erl_LoadCodepoints(VALUE self, VALUE text, VALUE count)
{
    int icount = GET_MutableInteger(count);
    int *codepoints = LoadCodepoints(StringValueCStr(text), &icount);
    SET_MutableInteger(count, icount);

    VALUE ret = rb_ary_new_capa(icount);
    for (int i=0; i<icount; i++) {
        VALUE entry = INT2FIX(codepoints[i]);
        rb_ary_store(ret, i, entry);
    }
    UnloadCodepoints(codepoints);
    return ret;
}

static VALUE erl_UnloadCodepoints(VALUE self, VALUE text)
{
    /* do nothing - raylib allocated memory was already freed in erl_LoadCodepoints */
    return Qnil;
}

static VALUE erl_GetCodepointCount(VALUE self, VALUE text)
{
    int ret = GetCodepointCount(StringValueCStr(text));
    return INT2NUM(ret);
}

static VALUE erl_GetCodepoint(VALUE self, VALUE text, VALUE codepointSize)
{
    int size = GET_MutableInteger(codepointSize);
    int ret = GetCodepoint(StringValueCStr(text), &size);
    SET_MutableInteger(codepointSize, size);
    return INT2NUM(ret);
}

static VALUE erl_CodepointToUTF8(VALUE self, VALUE codepoint, VALUE utf8Size)
{
    int size = GET_MutableInteger(utf8Size);
    const char *str = CodepointToUTF8(NUM2INT(codepoint), &size);
    SET_MutableInteger(utf8Size, size);
    return rb_str_new(str, size);
}

/********************************************
 * text string management (only byte chars) *
 ********************************************/

static VALUE erl_TextLength(VALUE self, VALUE text)
{
    return INT2NUM(TextLength(StringValueCStr(text)));
}

static VALUE erl_LoadTextLines(VALUE self, VALUE text, VALUE count)
{
    int icount = GET_MutableInteger(count);
    char **strs = LoadTextLines(StringValueCStr(text), &icount);
    SET_MutableInteger(count, icount);

    VALUE ret = rb_ary_new_capa(icount);
    for (int i=0; i<icount; i++) {
        VALUE entry = rb_str_new_cstr(strs[i]);
        rb_ary_store(ret, i, entry);
    }
    UnloadTextLines(strs, icount);
    return ret;
}

static VALUE erl_UnloadTextLines(VALUE self, VALUE lines, VALUE count)
{
    /* do nothing - raylib allocated memory was already freed in erl_LoadTextLines */
    return Qnil;
}

static VALUE erl_TextSubtext(VALUE self, VALUE text, VALUE position, VALUE length)
{
    const char *ret = TextSubtext(StringValueCStr(text),
                                  NUM2INT(position),
                                  NUM2INT(length));
    return rb_str_new_cstr(ret);
}

static VALUE erl_GetTextBetween(VALUE self, VALUE text, VALUE mark_begin, VALUE mark_end)
{
    char *ret = GetTextBetween(StringValueCStr(text),
                               StringValueCStr(mark_begin),
                               StringValueCStr(mark_end));
    return rb_str_new_cstr(ret);
}

static VALUE erl_TextSplit(VALUE self, VALUE text, VALUE delimiter, VALUE count)
{
    int icount = GET_MutableInteger(count);
    char **split = TextSplit(StringValueCStr(text),
                             INT_OR_STR_TO_CHAR(delimiter),
                             &icount);
    SET_MutableInteger(count, icount);

    VALUE ret = rb_ary_new_capa(icount);
    for (int i=0; i<icount; i++) {
        VALUE entry = rb_str_new_cstr(split[i]);
        rb_ary_store(ret, i, entry);
    }
    return ret;
}

static VALUE erl_TextToUpper(VALUE self, VALUE text)
{
    char *ret = TextToUpper(StringValueCStr(text));
    return rb_str_new_cstr(ret);
}

static VALUE erl_TextToLower(VALUE self, VALUE text)
{
    char *ret = TextToLower(StringValueCStr(text));
    return rb_str_new_cstr(ret);
}

static VALUE erl_TextToPascal(VALUE self, VALUE text)
{
    char *ret = TextToPascal(StringValueCStr(text));
    return rb_str_new_cstr(ret);
}

static VALUE erl_TextToSnake(VALUE self, VALUE text)
{
    char *ret = TextToSnake(StringValueCStr(text));
    return rb_str_new_cstr(ret);
}

static VALUE erl_TextToCamel(VALUE self, VALUE text)
{
    char *ret = TextToCamel(StringValueCStr(text));
    return rb_str_new_cstr(ret);
}

static VALUE erl_TextToInteger(VALUE self, VALUE text)
{
    int ret = TextToInteger(StringValueCStr(text));
    return INT2NUM(ret);
}

static VALUE erl_TextToFloat(VALUE self, VALUE text)
{
    float ret = TextToFloat(StringValueCStr(text));
    return DBL2NUM((double)ret);
}

/********************************************/

void Init_easy_raylib_module_text(void)
{
    id_codepoints = rb_intern("codepoints");

    /* font loading */
    W(GetFontDefault, 0);
    W(LoadFont, 1);
    W(LoadFontEx, 4);
    W(LoadFontFromImage, 3);
    W(LoadFontFromMemory, 4);
    W(IsFontValid, 1);
    W(LoadFontData, 6);
    W(GenImageFontAtlas, 5);
    W(UnloadFontData, 1);
    W(UnloadFont, 1);
    W(ExportFontAsCode, 2);

    /* text drawing */
    W(DrawFPS, 2);
    W(DrawText, 5);
    W(DrawTextEx, 6);
    W(DrawTextPro, 8);
    W(DrawTextCodepoint, 5);
    W(DrawTextCodepoints, 6);

    /* text font info */
    W(SetTextLineSpacing, 1);
    W(MeasureText, 2);
    W(MeasureTextEx, 4);
    W(MeasureTextCodepoints, 4);
    W(GetGlyphIndex, 2);
    W(GetGlyphInfo, 2);
    W(GetGlyphAtlasRec, 2);

    /* text codepoint management (unicode) */
    W(LoadUTF8, 1);
    W(UnloadUTF8, 1);
    W(LoadCodepoints, 2)     /* use String#codepoints */
    W(UnloadCodepoints, 1)
    W(GetCodepointCount, 1);
    W(GetCodepoint, 2);
    //W(GetCodepointNext, 2);
    //W(GetCodepointPrevious, 2);
    W(CodepointToUTF8, 2)

    /* text string management (only byte chars) */
    W(LoadTextLines, 2);        /* use String#split("\n") */
    W(UnloadTextLines, 2);
    //W(TextCopy, 2);                                           /* impl in: text.rb */
    //W(TextIsEqual, 2);        /* use String#== */             /* impl in: text.rb */
    W(TextLength, 1);           /* use String#length */
    //W(TextFormat, 2);         /* use String#% */              /* impl in: text.rb */
    W(TextSubtext, 3);          /* use String#slice */
    //W(TextRemoveSpaces, 1);   /* use str.gsub(/\s/, '') */    /* impl in: text.rb */
    W(GetTextBetween, 3);
    //W(TextReplace, 3);              /* use String#sub */      /* impl in: text.rb */
    //W(TextReplaceAlloc, 3);         /* use String#sub */      /* impl in: text.rb */
    //W(TextReplaceBetween, 4);                                 /* impl in: text.rb */
    //W(TextReplaceBetweenAlloc, 4);                            /* impl in: text.rb */
    //W(TextInsert, 3);               /* use String#insert */   /* impl in: text.rb */
    //W(TextInsertAlloc, 3);          /* use String#insert */   /* impl in: text.rb */
    //W(TextJoin, 3);                 /* use Array#join */      /* impl in: text.rb */
    W(TextSplit, 3);                  /* use String#split */
    //W(TextAppend, 3);               /* use String#insert */   /* impl in: text.rb */
    //W(TextFindIndex, 2);            /* use String#index */    /* impl in: text.rb */
    W(TextToUpper, 1);                /* use String#upcase */
    W(TextToLower, 1);                /* use String#downcase */
    W(TextToPascal, 1);
    W(TextToSnake, 1);
    W(TextToCamel, 1);
    W(TextToInteger, 1);              /* use String#to_i */     /* impl in: text.rb */
    W(TextToFloat, 1);                /* use String#to_f */     /* impl in: text.rb */
}
