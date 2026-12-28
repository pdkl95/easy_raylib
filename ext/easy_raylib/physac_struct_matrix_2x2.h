#ifndef EASY_RAYLIB_PHYSAC_STRUCT_MATRIX_2X2_H
#define EASY_RAYLIB_PHYSAC_STRUCT_MATRIX_2X2_H

extern VALUE mRaylib_cMatrix2x2;
extern const rb_data_type_t erl_Matrix2x2_type;
extern const rb_data_type_t erl_Matrix2x2_wraponly_type;

static inline Matrix2x2 *VALUE2Matrix2x2(VALUE mat)
{
    Matrix2x2 *m;
    TypedData_Get_Struct(mat,
                         Matrix2x2,
                         &erl_Matrix2x2_type,
                         m);
    return m;
}

static inline VALUE Matrix2x2WrapVALUE(Matrix2x2 *mat)
{
    return TypedData_Wrap_Struct(mRaylib_cMatrix2x2, &erl_Matrix2x2_wraponly_type, mat);
}

VALUE Matrix2x22VALUE(Matrix2x2 mat);

void Init_easy_raylib_physac_struct_matrix_2x2(void);

#endif /*EASY_RAYLIB_PHYSAC_STRUCT_MATRIX_2X2_H*/
