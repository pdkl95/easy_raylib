#include "easy_raylib.h"
#include "physac_structs.h"

/*************************************************************************/

void Init_easy_raylib_physac_structs(void)
{
    Init_easy_raylib_physac_struct_matrix_2x2();
    Init_easy_raylib_physac_struct_physics_vertex_data();
    Init_easy_raylib_physac_struct_physics_shape();
    Init_easy_raylib_physac_struct_physics_body_data();
}
