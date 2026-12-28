#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MATERIAL_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MATERIAL_H

extern VALUE mRaylib_cMaterial;
extern const rb_data_type_t erl_Material_type;

typedef struct MaterialWrap {
    Material *material;
    VALUE shader;
    VALUE maps;
    VALUE params;
} MaterialWrap;

static inline MaterialWrap *VALUE2MaterialWrap(VALUE material)
{
    MaterialWrap *wrap;
    TypedData_Get_Struct(material,
                         MaterialWrap,
                         &erl_Material_type,
                         wrap);
    return wrap;
}

static inline Material *VALUE2Material(VALUE map)
{
    MaterialWrap *wrap = VALUE2MaterialWrap(map);
    return wrap->material;
}

VALUE MaterialWrapVALUE(Material *mat);

VALUE Material2VALUE(Material material);

void Init_easy_raylib_raylib_struct_material(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MATERIAL_H*/
