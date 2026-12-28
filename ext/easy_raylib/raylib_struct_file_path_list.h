#ifndef EASY_RAYLIB_RAYLIB_STRUCT_FILE_PATH_LIST_H
#define EASY_RAYLIB_RAYLIB_STRUCT_FILE_PATH_LIST_H

extern VALUE mRaylib_cFilePathList;
extern const rb_data_type_t erl_FilePathList_type;

typedef struct FilePathListRB {
    unsigned int count;
    VALUE paths;
} FilePathListRB;

static inline FilePathListRB *VALUE2FilePathList(VALUE list)
{
    FilePathListRB *fpl;
    TypedData_Get_Struct(list,
                         FilePathListRB,
                         &erl_FilePathList_type,
                         fpl);
    return fpl;
}

VALUE create_FilePathList_from_array(VALUE paths);

void Init_easy_raylib_raylib_struct_file_path_list(void);

#endif /* EASY_RAYLIB_RAYLIB_STRUCT_FILE_PATH_LIST_H */
