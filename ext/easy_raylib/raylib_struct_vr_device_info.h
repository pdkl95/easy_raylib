#ifndef EASY_RAYLIB_RAYLIB_STRUCT_VR_DEViCE_INFO_H
#define EASY_RAYLIB_RAYLIB_STRUCT_VR_DEViCE_INFO_H

extern VALUE mRaylib_cVrDeviceInfo;
extern const rb_data_type_t erl_VrDeviceInfo_type;

typedef struct VrDeviceInfoWrap {
    VrDeviceInfo device_info;
    VALUE lensDistortionValues;
    VALUE chromaAbCorrection;
} VrDeviceInfoWrap;

static inline VrDeviceInfoWrap *VALUE2VrDeviceInfoWrap(VALUE dinfo)
{
    VrDeviceInfoWrap *wrap;
    TypedData_Get_Struct(dinfo,
                         VrDeviceInfoWrap,
                         &erl_VrDeviceInfo_type,
                         wrap);
    return wrap;
}

static inline VrDeviceInfo *VALUE2VrDeviceInfo(VALUE dinfo)
{
    VrDeviceInfoWrap *wrap = VALUE2VrDeviceInfoWrap(dinfo);
    return &wrap->device_info;
}

VALUE VrDeviceInfo2VALUE(VrDeviceInfo dinfo);

void Init_easy_raylib_raylib_struct_vr_device_info(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_VR_DEViCE_INFO_H*/
