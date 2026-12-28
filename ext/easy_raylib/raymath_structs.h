#ifndef EASY_RAYLIB_RAYMATH_STRUCTS_H
#define EASY_RAYLIB_RAYMATH_STRUCTS_H

#if defined(EMBED_RAYMATH_VECTORS)
# if !defined(EMBED_RAYMATH_VECTOR2)
#  define EMBED_RAYMATH_VECTOR2
# endif

# if !defined(EMBED_RAYMATH_VECTOR3)
#  define EMBED_RAYMATH_VECTOR3
# endif

# if !defined(EMBED_RAYMATH_VECTOR4)
#  define EMBED_RAYMATH_VECTOR4
# endif
#endif

extern VALUE mRaylib_cVector2;
extern VALUE mRaylib_cVector3;
extern VALUE mRaylib_cVector4;
extern VALUE mRaylib_cMatrix;
extern VALUE mRaylib_cQuaternion;

extern const rb_data_type_t erl_Vector2_type;
extern const rb_data_type_t erl_Vector3_type;
extern const rb_data_type_t erl_Vector4_type;
extern const rb_data_type_t erl_Matrix_type;
extern const rb_data_type_t erl_Quaternion_type;

extern const rb_data_type_t erl_Vector2_wraponly_type;
extern const rb_data_type_t erl_Vector3_wraponly_type;
extern const rb_data_type_t erl_Vector4_wraponly_type;
extern const rb_data_type_t erl_Matrix_wraponly_type;
extern const rb_data_type_t erl_Quaternion_wraponly_type;

bool has_Vector2_getters(VALUE obj);
bool has_Vector3_getters(VALUE obj);
bool has_Vector4_getters(VALUE obj);

Vector2 *VALUE2Vector2OrNULL(VALUE vector2);

static inline Vector2 *VALUE2Vector2(VALUE vector2)
{
    Vector2 *v;
    TypedData_Get_Struct(vector2, Vector2, &erl_Vector2_type, v);
    return v;
}

static inline Vector3 *VALUE2Vector3(VALUE vector3)
{
    Vector3 *v;
    TypedData_Get_Struct(vector3, Vector3, &erl_Vector3_type, v);
    return v;
}

static inline Vector4 *VALUE2Vector4(VALUE vector4)
{
    Vector4 *v;
    TypedData_Get_Struct(vector4, Vector4, &erl_Vector4_type, v);
    return v;
}

static inline Matrix *VALUE2Matrix(VALUE matrix)
{
    Matrix *m;
    TypedData_Get_Struct(matrix, Matrix, &erl_Matrix_type, m);
    return m;
}

static inline Quaternion *VALUE2Quaternion(VALUE quaternion)
{
    Quaternion *q;
    TypedData_Get_Struct(quaternion, Quaternion, &erl_Quaternion_type, q);
    return q;
}

VALUE Vector22VALUE(Vector2 vector2);
VALUE Vector32VALUE(Vector3 vector3);
VALUE Vector42VALUE(Vector4 vector4);
VALUE Matrix2VALUE(Matrix matrix);
VALUE Quaternion2VALUE(Quaternion quaternion);

static inline VALUE Vector2WrapVALUE(Vector2 *vector2)
{
    return TypedData_Wrap_Struct(mRaylib_cVector2, &erl_Vector2_wraponly_type, vector2);
}

static inline VALUE Vector3WrapVALUE(Vector3 *vector3)
{
    return TypedData_Wrap_Struct(mRaylib_cVector3, &erl_Vector3_wraponly_type, vector3);
}

static inline VALUE Vector4WrapVALUE(Vector4 *vector4)
{
    return TypedData_Wrap_Struct(mRaylib_cVector4, &erl_Vector4_wraponly_type, vector4);
}

static inline VALUE MatrixWrapVALUE(Matrix *matrix)
{
    return TypedData_Wrap_Struct(mRaylib_cMatrix, &erl_Matrix_wraponly_type, matrix);
}

static inline VALUE QuaternionWrapVALUE(Quaternion *quaternion)
{
    return TypedData_Wrap_Struct(mRaylib_cQuaternion, &erl_Quaternion_wraponly_type, quaternion);
}

int MatrixEquals(Matrix *p, Matrix *q);

void Init_easy_raylib_raymath_structs(void);
void Init_easy_raylib_raymath_struct_vector2(void);
void Init_easy_raylib_raymath_struct_vector3(void);
void Init_easy_raylib_raymath_struct_vector4(void);
void Init_easy_raylib_raymath_struct_matrix(void);
void Init_easy_raylib_raymath_struct_quaternion(void);

#endif /*EASY_RAYLIB_RAYMATH_STRUCTS_H*/
