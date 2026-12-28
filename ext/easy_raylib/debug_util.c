#include <stdio.h>
#include <errno.h>
#include <stdarg.h>

#include "easy_raylib.h"
#include "debug_util.h"

static bool hide_some_log_messages = true;
static bool clear_remaining_space = false;

void plog(char *fmt, ...)
{
    int len = strlen(fmt);
    if (len < 1) {
        return;
    }

    va_list ap;
    va_start(ap, fmt);

    vprintf(fmt, ap);

    if (hide_some_log_messages) {
        if (clear_remaining_space) {
            printf("\e[Y");
            clear_remaining_space = false;
        }
    }

    if (fmt[len - 1] != '\n') {
        printf("\n");
    }

    va_end(ap);

    fflush(stdout);
}

void plog_same_line(char *fmt, ...)
{
    int len = strlen(fmt);
    if (len < 1) {
        return;
    }

    va_list ap;
    va_start(ap, fmt);

    vprintf(fmt, ap);

    if (hide_some_log_messages) {
        if (clear_remaining_space) {
            printf("\e[Y");
            clear_remaining_space = false;
        }

        if (fmt[len - 1] != '\r') {
            printf("\r");
        }
    } else {
        if (fmt[len - 1] != '\n') {
            printf("\n");
        }
    }

    va_end(ap);

    clear_remaining_space = true;

    fflush(stdout);
}

void ExportPixelsAsPPM(Color *pixels, int width, int height, char *filename)
{
    FILE *f = fopen(filename, "w");
    if (!f) {
        rb_fatal("error trying to open '%s' for writing: %s", filename, strerror(errno));
    }

    fprintf(f, "P6\n");
    fprintf(f, "%d\n", width);
    fprintf(f, "%d\n", height);
    fprintf(f, "255\n");

    Color *p = pixels;
    for (int y=0; y<height; y++) {
        for (int x=0; x<width; x++) {
            fwrite(&p->r, sizeof(p->r), 1, f);
            fwrite(&p->g, sizeof(p->g), 1, f);
            fwrite(&p->b, sizeof(p->b), 1, f);
            p++;
        }
    }

    fclose(f);
    printf("wrote pixel data to %s\n", filename);
}

void ExportPixelArrayAsPPM(VALUE list, int width, int height, char *filename)
{
    FILE *f = fopen(filename, "w");
    if (!f) {
        rb_fatal("error trying to open '%s' for writing: %s", filename, strerror(errno));
    }

    fprintf(f, "P6\n");
    fprintf(f, "%d\n", width);
    fprintf(f, "%d\n", height);
    fprintf(f, "255\n");

    long index = 0;
    for (int y=0; y<height; y++) {
        for (int x=0; x<width; x++) {
            VALUE entry = rb_ary_entry(list, index);
            Color *p = VALUE2Color(entry);
            fwrite(&p->r, sizeof(p->r), 1, f);
            fwrite(&p->g, sizeof(p->g), 1, f);
            fwrite(&p->b, sizeof(p->b), 1, f);
            index++;
        }
    }

    fclose(f);
    printf("wrote pixel data to %s\n", filename);
}

#define PF "%7.2f"
#define INDENT_PREFIX_CHARS 8
#define MAX_INDENT_LEVEL 8

#define INDENT_PREFIX_MAXLEN ((INDENT_PREFIX_CHARS) * (MAX_INDENT_LEVEL))
#define INDENT_PREFIX_BUFSIZE (INDENT_PREFIX_MAXLEN + 1)
char indent_prefix_buf[INDENT_PREFIX_BUFSIZE];
int  indent_prefix_chars = 0;

static int indent_level = 0;
static int indent_level_skipped = 0;
static const char *indent_prefix_str = NULL;

#define IDX_BUFSIZE 64

static void update_indent_prefix_buf(bool preserve_length)
{
    if (!preserve_length) {
        indent_prefix_chars = indent_level * INDENT_PREFIX_CHARS;
        if (indent_prefix_str) {
            int len = strlen(indent_prefix_str);
            if (len > indent_prefix_chars) {
                indent_prefix_chars = len;
            }
        }
    }

    assert(indent_prefix_chars < INDENT_PREFIX_BUFSIZE);

    memset(indent_prefix_buf, ' ', indent_prefix_chars);

    char *p = indent_prefix_buf;
    p += indent_prefix_chars;
    *p = '\0';
}

static void indent(void)
{
    if (indent_level < MAX_INDENT_LEVEL) {
        indent_level++;
        update_indent_prefix_buf(false);
    } else {
        indent_level_skipped++;
    }
}

static void outdent(void)
{
    if (indent_level_skipped > 0) {
        indent_level_skipped--;
    } else {
        if (indent_level > 0) {
            indent_level--;
            update_indent_prefix_buf(false);
        }
    }
}

static void indent_with_prefix(const char *prefix)
{
    indent();
    indent_prefix_str = prefix;
    update_indent_prefix_buf(false);
}

static void print_indent_prefix(void)
{
    if (indent_prefix_str) {
        int prefix_str_len = strlen(indent_prefix_str);
        int offset = indent_prefix_chars - prefix_str_len;
        char *p = indent_prefix_buf;
        p += offset;
        memcpy(p, indent_prefix_str, prefix_str_len);
        p += prefix_str_len;
        *p = '\0';

        printf("%s", indent_prefix_buf);

        /* only the first line */
        indent_prefix_str = NULL;
        update_indent_prefix_buf(true);
    } else {
        printf("%s", indent_prefix_buf);
    }
}

#define indent_printf(...) do { \
        print_indent_prefix();  \
        printf(__VA_ARGS__);    \
    } while (0)

void ShowVector2Details(Vector2 *v)
{
    indent_printf("Vector2<%p>{ x:"PF" y:"PF" }\n",
                  v,
                  v->x,
                  v->y);
}

void ShowVector3Details(Vector3 *v)
{
    indent_printf("Vector3<%p>{ x:"PF" y:"PF" z:"PF" }\n",
                  v,
                  v->x,
                  v->y,
                  v->z);
}

void ShowVector4Details(Vector4 *v)
{
    indent_printf("Vector4<%p>{ x:"PF" y:"PF" z:"PF" w:"PF" }\n",
                  v,
                  v->x,
                  v->y,
                  v->z,
                  v->w);
}

void ShowRectangleDetails(Rectangle *rec)
{
    indent_printf("Rectangle<%p>{ x:"PF" y:"PF" width:"PF" height:"PF" }\n",
                  rec,
                  rec->x,
                  rec->y,
                  rec->width,
                  rec->height);
}

void ShowImageDetails(Image *image)
{
    indent_printf("Image<%p>{ width:% 4d height:% 4d mipmaps:% 2d format:% 2d data:%p}\n",
                  image,
                  image->width,
                  image->height,
                  image->mipmaps,
                  image->format,
                  image->data);
}

void ShowTexture2DDetails(Texture2D *texture)
{
    indent_printf("Texture2D<%p>{ id:%d width:% 4d height:% 4d mipmaps:% 2d format:% 2d }\n",
                  texture,
                  texture->id,
                  texture->width,
                  texture->height,
                  texture->mipmaps,
                  texture->format);
}

void ShowGlyphInfoDetails(GlyphInfo *ginfo)
{
    indent_printf("GlyphInfo<%p>{ value:% 4d offsetX:% 2d offsetY:% 2d advanceX:% 2d\n",
                  ginfo,
                  ginfo->value,
                  ginfo->offsetX,
                  ginfo->offsetY,
                  ginfo->advanceX);

    indent_with_prefix("image=");
    ShowImageDetails(&(ginfo->image));
    outdent();

    indent_printf("}\n");
}

void ShowFontDetails(Font *font)
{
    static char idx_buf[IDX_BUFSIZE];

    indent_printf("Font<%p>{ baseSize:% 3d glyphCount:% 3d glyphPadding:%d\n",
                  font,
                  font->baseSize,
                  font->glyphCount,
                  font->glyphPadding);

    indent_with_prefix("  texture=");
    ShowTexture2DDetails(&(font->texture));
    outdent();

    indent_with_prefix("  recs=");
    indent_printf("[\n");

    for (int i=0; i<font->glyphCount; i++) {
        snprintf(idx_buf, IDX_BUFSIZE, "[%d]: ", i);
        indent_with_prefix(idx_buf);

        ShowRectangleDetails(&(font->recs[i]));

        outdent();
    }

    indent_printf("]\n");
    outdent();

    indent_with_prefix("  glyphs=");
    indent_printf("[\n");

    for (int i=0; i<font->glyphCount; i++) {
        snprintf(idx_buf, IDX_BUFSIZE, "[%d]: ", i);
        indent_with_prefix(idx_buf);

        ShowGlyphInfoDetails(&(font->glyphs[i]));

        outdent();
    }

    indent_printf("]\n");
    outdent();

    indent_printf("}\n");
}

#define wrapshow(type) \
    VALUE Show##type##DetailsRB(VALUE self, VALUE obj)  \
    {                                                   \
        type *p = VALUE2##type(obj);                    \
        Show##type##Details(p);                         \
        return Qnil;                                    \
    }

wrapshow(Vector2);
wrapshow(Vector3);
wrapshow(Vector4);
wrapshow(Rectangle);
wrapshow(Image);
wrapshow(Texture2D);
wrapshow(GlyphInfo);
wrapshow(Font);

#undef wrapshow

void Init_easy_raylib_debug_util(void)
{
    hide_some_log_messages = false;

    update_indent_prefix_buf(false);

#define defshow(type) \
    rb_define_module_function(mRaylib, "Show" #type "Details", Show##type##DetailsRB, 1);

    defshow(Vector2);
    defshow(Vector3);
    defshow(Vector4);
    defshow(Rectangle);
    defshow(Image);
    defshow(Texture2D);
    defshow(GlyphInfo);
    defshow(Font);

#undef defshow
}
