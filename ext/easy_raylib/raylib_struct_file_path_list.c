#include "easy_raylib.h"

VALUE mRaylib_cFilePathList;

RUBY_REFERENCES(FilePathList_refs) = {
    RUBY_REF_EDGE(FilePathListRB, paths),
    RUBY_REF_END
};

const rb_data_type_t erl_FilePathList_type = {
    .wrap_struct_name = "FilePathList",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(FilePathList_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING
};

VALUE FilePathList2VALUE(FilePathListRB orig_struct)
{
    FilePathListRB *pstruct;
    VALUE obj = TypedData_Make_Struct(
        mRaylib_cFilePathList,
        FilePathListRB,
        &erl_FilePathList_type,
        pstruct);
    *pstruct = orig_struct;
    return obj;
}

VALUE create_FilePathList_from_array(VALUE paths)
{
    FilePathListRB fpl = {
        .count = RARRAY_LEN(paths),
        .paths = paths
    };

    return FilePathList2VALUE(fpl);
}

VALUE erl_FilePathList_get_count(VALUE self)
{
    FilePathListRB *fpl = VALUE2FilePathList(self);
    return UINT2NUM(fpl->count);
}

VALUE erl_FilePathList_get_paths(VALUE self)
{
    FilePathListRB *fpl = VALUE2FilePathList(self);
    return fpl->paths;
}

void Init_easy_raylib_raylib_struct_file_path_list(void)
{
    mRaylib_cFilePathList = rb_define_class_under(mRaylib,
                                                  "FilePathList",
                                                  rb_cObject);
    rb_undef_alloc_func(mRaylib_cFilePathList);

    rb_define_method(mRaylib_cFilePathList, "count", erl_FilePathList_get_count, 0);
    rb_define_method(mRaylib_cFilePathList, "paths", erl_FilePathList_get_paths, 0);
}
