#ifndef EASY_RAYLIB_RAYLIB_STRUCT_MATERIAL_MAP_H
#define EASY_RAYLIB_RAYLIB_STRUCT_MATERIAL_MAP_H

extern VALUE mRaylib_cMaterialMap;
extern const rb_data_type_t erl_MaterialMap_type;

typedef struct MaterialMapWrap {
    MaterialMap *map;
    VALUE texture;
    VALUE color;
} MaterialMapWrap;

static inline MaterialMapWrap *VALUE2MaterialMapWrap(VALUE map)
{
    MaterialMapWrap *wrap;
    TypedData_Get_Struct(map,
                         MaterialMapWrap,
                         &erl_MaterialMap_type,
                         wrap);
    return wrap;
}

static inline MaterialMap *VALUE2MaterialMap(VALUE map)
{
    MaterialMapWrap *wrap = VALUE2MaterialMapWrap(map);
    return wrap->map;
}

VALUE MaterialMapWrapVALUE(MaterialMap *map);

VALUE MaterialMap2VALUE(MaterialMap map);

void Init_easy_raylib_raylib_struct_material_map(void);

#endif /*EASY_RAYLIB_RAYLIB_STRUCT_MATERIAL_MAP_H*/
