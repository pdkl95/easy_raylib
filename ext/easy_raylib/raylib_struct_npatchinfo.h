#ifndef EASY_RAYLIB_RAYLIB_STRUCT_NPATCHINFO_H
#define EASY_RAYLIB_RAYLIB_STRUCT_NPATCHINFO_H

extern VALUE mRaylib_cNPatchInfo;
extern const rb_data_type_t erl_NPatchInfo_type;

typedef struct NPatchInfoWrap {
    NPatchInfo npinfo;
    VALUE source;
} NPatchInfoWrap;

static inline NPatchInfoWrap *VALUE2NPatchInfoWrap(VALUE npinfo)
{
    NPatchInfoWrap *wrap;
    TypedData_Get_Struct(npinfo,
                         NPatchInfoWrap,
                         &erl_NPatchInfo_type,
                         wrap);
    return wrap;
}

static inline NPatchInfo *VALUE2NPatchInfo(VALUE npinfo)
{
    NPatchInfoWrap *wrap = VALUE2NPatchInfoWrap(npinfo);
    return &wrap->npinfo;
}

VALUE NPatchInfo2VALUE(NPatchInfo npinfo);

void Init_easy_raylib_raylib_struct_npatchinfo(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_NPATCHINFO_H*/
