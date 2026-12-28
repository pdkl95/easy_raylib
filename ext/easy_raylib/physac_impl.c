#include "raylib/raylib.h"

#define PHYSAC_IMPLEMENTATION

//#define PHYSAC_DEBUG

#include "easy_raylib_memory.h"

#define PHYSAC_MALLOC(sz)       ERL_MALLOC(sz)
#define PHYSAC_CALLOC(n,sz)     ERL_CALLOC(n,sz)
#define PHYSAC_FREE(p)          ERL_FREE(p)

#include "physac/physac.h"

#include "easy_raylib.h"

void Init_easy_raylib_physac_impl(void)
{
    Ci(PHYSICS_CIRCLE);
    Ci(PHYSICS_POLYGON);

    Ci(PHYSAC_MAX_BODIES);
    Ci(PHYSAC_MAX_MANIFOLDS);
    Ci(PHYSAC_MAX_VERTICES);
    Ci(PHYSAC_DEFAULT_CIRCLE_VERTICES);
    Ci(PHYSAC_COLLISION_ITERATIONS);

    Cf(PHYSAC_PENETRATION_ALLOWANCE);
    Cf(PHYSAC_PENETRATION_CORRECTION);
    Cf(PHYSAC_PI);
    Cf(PHYSAC_DEG2RAD);
}
