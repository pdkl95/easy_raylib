#ifndef EASY_RAYLIB_MEMORY_H
#define EASY_RAYLIB_MEMORY_H

//#define USE_LIBC_ALLOC
#define USE_RUBY_ALLOC

#if defined(USE_LIBC_ALLOC)
# define ERL_MALLOC(size)       malloc(size)
# define ERL_CALLOC(n, size)    calloc(n, size)
# define ERL_REALLOC(ptr, size) realloc(ptr, size)
# define ERL_FREEONLY(ptr)      free(ptr);

#elif defined(USE_RUBY_ALLOC)
#include "ruby.h"
# define ERL_MALLOC(size)       ruby_xmalloc(size)
# define ERL_CALLOC(n, size)    ruby_xcalloc(n, size)
# define ERL_REALLOC(ptr, size) ruby_xrealloc(ptr, size)
# define ERL_FREEONLY(ptr)      ruby_xfree(ptr)

#else
# error "Either USE_LIBC_ALLOC or USE_RUBY_ALLOC must be defined!"
#endif

#define ERL_FREE(ptr)  do {    \
        if (ptr) {             \
            ERL_FREEONLY(ptr); \
        }                      \
    } while (0)

#define ERL_SAFEFREE(ptr) do {      \
        ERL_FREE(ptr);              \
        ptr = NULL;                 \
    } while (0)

/*** use the same allocator funcs in raylib ***/
#define RL_MALLOC(size)       ERL_MALLOC(size)
#define RL_CALLOC(n, size)    ERL_CALLOC(n, size)
#define RL_REALLOC(ptr, size) ERL_REALLOC(ptr, size)
#define RL_FREE(ptr)          ERL_FREEONLY(ptr)


#endif /*EASY_RAYLIB_MEMORY_H*/
