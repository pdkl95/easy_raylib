#ifndef EASY_RAYLIB_RAYLIB_STRUCT_VR_STEREO_CONFIG_H
#define EASY_RAYLIB_RAYLIB_STRUCT_VR_STEREO_CONFIG_H

extern VALUE mRaylib_cVrStereoConfig;
extern const rb_data_type_t erl_VrStereoConfig_type;

typedef struct VrStereoConfigWrap {
    VrStereoConfig config;
    VALUE projection;
    VALUE viewOffset;
    VALUE leftLensCenter;
    VALUE rightLensCenter;
    VALUE leftScreenCenter;
    VALUE rightScreenCenter;
    VALUE scale;
    VALUE scaleIn;
} VrStereoConfigWrap;

static inline VrStereoConfigWrap *VALUE2VrStereoConfigWrap(VALUE config)
{
    VrStereoConfigWrap *wrap;
    TypedData_Get_Struct(config,
                         VrStereoConfigWrap,
                         &erl_VrStereoConfig_type,
                         wrap);
    return wrap;
}

static inline VrStereoConfig *VALUE2VrStereoConfig(VALUE config)
{
    VrStereoConfigWrap *wrap = VALUE2VrStereoConfigWrap(config);
    return &wrap->config;
}

VALUE VrStereoConfig2VALUE(VrStereoConfig config);

void Init_easy_raylib_raylib_struct_vr_stereo_config(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_VR_STEREO_CONFIG_H*/
