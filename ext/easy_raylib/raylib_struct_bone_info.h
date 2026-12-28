#ifndef EASY_RAYLIB_RAYLIB_STRUCT_BONE_INFO_H
#define EASY_RAYLIB_RAYLIB_STRUCT_BONE_INFO_H

extern VALUE mRaylib_cBoneInfo;
extern const rb_data_type_t erl_BoneInfo_type;
extern const rb_data_type_t erl_BoneInfo_wraponly_type;

static inline BoneInfo *VALUE2BoneInfo(VALUE bone_info)
{
    BoneInfo *bi;
    TypedData_Get_Struct(bone_info,
                         BoneInfo,
                         &erl_BoneInfo_type,
                         bi);
    return bi;
}

static inline VALUE BoneInfoWrapVALUE(BoneInfo *binfo)
{
    return TypedData_Wrap_Struct(mRaylib_cBoneInfo, &erl_BoneInfo_wraponly_type, binfo);
}

VALUE BoneInfo2VALUE(BoneInfo bone_info);

void Init_easy_raylib_raylib_struct_bone_info(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_BONE_INFO_H*/
