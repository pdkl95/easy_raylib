#ifndef DEBUG_UTIL_H
#define DEBUG_UTIL_H

#ifdef DEBUG_UTIL

void plog(char *fmt, ...);
void plog_same_line(char *fmt, ...);
#define COLOR_RST    "\e[0m"
#define COLOR_VALUE  "\e[0;92m"
#define COLOR_STRUCT "\e[0;96m"
#define COLOR_BOLD_VALUE  "\e[1;92m"
#define COLOR_BOLD_STRUCT "\e[1;96m"
#define CVALUE(str)  COLOR_VALUE  str COLOR_RST
#define CSTRUCT(str) COLOR_STRUCT str COLOR_RST
#define CBVALUE(str)  COLOR_BOLD_VALUE  str COLOR_RST
#define CBSTRUCT(str) COLOR_BOLD_STRUCT str COLOR_RST
#define PSTRUCT  CSTRUCT("%p")
#define PVALUE   CVALUE("%08lx")
#define PBSTRUCT CBSTRUCT("%p")
#define PBVALUE  CBVALUE("%08lx")

void ExportPixelsAsPPM(Color *pixels, int width, int height, char *filename);
void ExportPixelArrayAsPPM(VALUE list, int width, int height, char *filename);

void ShowVector2Details(Vector2 *v);
void ShowVector3Details(Vector3 *v);
void ShowVector4Details(Vector4 *v);
void ShowRectangleDetails(Rectangle *rec);
void ShowImageDetails(Image *image);
void ShowTexture2DDetails(Texture2D *texture);
void ShowGlyphInfoDetails(GlyphInfo *ginfo);
void ShowFontDetails(Font *font);

void Init_easy_raylib_debug_util(void);


#else /*DEBUG_UTIL*/

#define plog(...) (void)0
#define plog_same_line(...) (void)0
#define COLOR_RST    ""
#define COLOR_VALUE  ""
#define COLOR_STRUCT ""
#define COLOR_BOLD_VALUE  ""
#define COLOR_BOLD_STRUCT ""
#define PSTRUCT  "%p"
#define PVALUE   "%08lx"
#define PBSTRUCT "%p"
#define PBVALUE  "%08lx"

#define ExportPixelsAsPPM(pixels, width, height, filename)
#define ExportPixelArrayAsPPM(list, width, height, filename)
#define ShowFontDetails(font)

#define ShowVector2Details(v)
#define ShowVector3Details(v)
#define ShowVector4Details(v)
#define ShowRectangleDetails(rec)
#define ShowImageDetails(image)
#define ShowTexture2DDetails(texture)
#define ShowGlyphInfoDetails(ginfo)
#define ShowFontDetails(font)

#define Init_easy_raylib_debug_util()

#endif /*DEBUG_UTIL*/


#endif /*DEBUG_UTIL_H*/
