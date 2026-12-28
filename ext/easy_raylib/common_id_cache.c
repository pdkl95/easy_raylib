#include "easy_raylib.h"

ID erl_bracket_id;
ID erl_bracket_eq_id;
ID erl_delete_suffix_bang_id;
ID erl_getobj_id;
ID erl_setobj_id;
ID erl_valid_array_qmark_id;

#define X(name) ID erl_##name##_id;
COMMON_ID_LIST
#undef X

void Init_easy_raylib_common_id_cache(void)
{
    CONST_ID(erl_bracket_id, "[]");
    CONST_ID(erl_bracket_eq_id, "[]=");
    CONST_ID(erl_delete_suffix_bang_id, "delete_suffix!");
    CONST_ID(erl_getobj_id, "__getobj__");
    CONST_ID(erl_setobj_id, "__setobj__");
    CONST_ID(erl_valid_array_qmark_id, "valid_array?");

#define X(name) CONST_ID(erl_##name##_id, #name);
COMMON_ID_LIST
#undef X
}
