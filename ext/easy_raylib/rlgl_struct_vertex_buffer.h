#ifndef EASY_RAYLIB_RLGL_STRUCT_VERTEX_BUFFER_H
#define EASY_RAYLIB_RLGL_STRUCT_VERTEX_BUFFER_H

extern VALUE mRaylib_crlVertexBuffer;
extern const rb_data_type_t erl_rlVertexBuffer_type;

typedef struct rlVertexBufferWrap {
    rlVertexBuffer *vertex_buffer;
    VALUE vertices;
    VALUE texcoords;
    VALUE normals;
    VALUE colors;
    VALUE indices;
    VALUE vboId;
} rlVertexBufferWrap;

static inline rlVertexBufferWrap *VALUE2rlVertexBufferWrap(VALUE vert_buf)
{
    rlVertexBufferWrap *wrap;
    TypedData_Get_Struct(vert_buf,
                         rlVertexBufferWrap,
                         &erl_rlVertexBuffer_type,
                         wrap);
    return wrap;
}

static inline rlVertexBuffer *VALUE2rlVertexBuffer(VALUE vert_buf)
{
    rlVertexBufferWrap *wrap = VALUE2rlVertexBufferWrap(vert_buf);
    return wrap->vertex_buffer;
}

VALUE rlVertexBufferWrapVALUE(rlVertexBuffer *vert_buf);
VALUE rlVertexBuffer2VALUE(rlVertexBuffer vert_buf);

void Init_easy_raylib_rlgl_struct_vertex_buffer(void);

#endif /*EASY_RAYLIB_RLGL_STRUCT_VERTEX_BUFFER_H*/
