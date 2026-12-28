#ifndef EASY_RAYLIB_RAYLIB_STRUCT_SHADER_H
#define EASY_RAYLIB_RAYLIB_STRUCT_SHADER_H

extern VALUE mRaylib_cShader;
extern const rb_data_type_t erl_Shader_type;

typedef struct ShaderWrap {
    Shader *shader;
    VALUE locs;
} ShaderWrap;

static inline ShaderWrap *VALUE2ShaderWrap(VALUE shader)
{
    ShaderWrap *wrap;
    TypedData_Get_Struct(shader,
                         ShaderWrap,
                         &erl_Shader_type,
                         wrap);
    return wrap;
}

static inline Shader *VALUE2Shader(VALUE map)
{
    ShaderWrap *wrap = VALUE2ShaderWrap(map);
    return wrap->shader;
}

VALUE ShaderWrapVALUE(Shader *shader);

VALUE Shader2VALUE(Shader shader);

void Init_easy_raylib_raylib_struct_shader(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_SHADER_H*/
