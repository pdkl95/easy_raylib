#ifndef EASY_RAYLIB_RLGL_STRUCT_RENDER_BATCH_H
#define EASY_RAYLIB_RLGL_STRUCT_RENDER_BATCH_H

extern VALUE mRaylib_crlRenderBatch;
extern const rb_data_type_t erl_rlRenderBatch_type;

typedef struct rlRenderBatchWrap {
    rlRenderBatch render_batch;
    VALUE vertexBuffer;
    VALUE draws;
} rlRenderBatchWrap;

static inline rlRenderBatchWrap *VALUE2rlRenderBatchWrap(VALUE batch)
{
    rlRenderBatchWrap *wrap;
    TypedData_Get_Struct(batch,
                         rlRenderBatchWrap,
                         &erl_rlRenderBatch_type,
                         wrap);
    return wrap;
}

static inline rlRenderBatch *VALUE2rlRenderBatch(VALUE batch)
{
    rlRenderBatchWrap *wrap = VALUE2rlRenderBatchWrap(batch);
    return &wrap->render_batch;
}

VALUE rlRenderBatch2VALUE(rlRenderBatch vert);

void Init_easy_raylib_rlgl_struct_render_batch(void);

#endif /*EASY_RAYLIB_RLGL_STRUCT_RENDER_BATCH_H*/
