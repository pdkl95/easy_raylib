#ifndef EASY_RAYLIB_UNIFORM_H
#define EASY_RAYLIB_UNIFORM_H

#ifndef MAX
# define MAX(a,b) ((a) > (b) ? (a) : (b))
#endif

#ifdef USE_REAL_GL_TYPES

#define UNIFORM_FLOAT_TYPE GLfloat
#define UNIFORM_INT_TYPE   GLint
#define UNIFORM_UINT_TYPE  GLuint

#else

#define UNIFORM_FLOAT_TYPE float
#define UNIFORM_INT_TYPE   int
#define UNIFORM_UINT_TYPE  unsigned int

#endif


#define MAX_SCALAR_UNIFORM_SIZE (MAX(sizeof(UNIFORM_FLOAT_TYPE), MAX(sizeof(UNIFORM_INT_TYPE), sizeof(UNIFORM_UINT_TYPE))))
#define MAX_UNIFORM_VECTOR_LENGTH 4
#define MAX_UNIFORM_SIZE          (MAX_SCALAR_UNIFORM_SIZE * MAX_UNIFORM_VECTOR_LENGTH)

#ifndef MAX_UNIFORM_STATIC_BUFFERS
# define MAX_UNIFORM_STATIC_BUFFERS 4
#endif

typedef enum uniform_scalar_type {
    UNIFORM_SCALAR_TYPE_NULL = 0,
    UNIFORM_SCALAR_TYPE_FLOAT,
    UNIFORM_SCALAR_TYPE_INT,
    UNIFORM_SCALAR_TYPE_UINT
} uniform_scalar_type;

int get_uniform_multiplier(int type);
int get_uniform_size(int type);

void get_uniform_float_pointer(VALUE value, int type, float *fbuf);
void *get_uniform_pointer(VALUE value, VALUE uniformType);

//void *get_uniform_array_pointer(VALUE value, VALUE uniformType, CALUE count);
//void *alloc_uniform_pointer(VALUE value, VALUE uniformType, CALUE count);

#endif /* EASY_RAYLIB_UNIFORM_H */
