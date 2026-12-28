#include "easy_raylib.h"

static VALUE erl_InitPhysics(VALUE self)
{
    InitPhysics();
    return Qnil;
}

static VALUE erl_UpdatePhysics(VALUE self)
{
    UpdatePhysics();
    return Qnil;
}

static VALUE erl_ResetPhysics(VALUE self)
{
    ResetPhysics();
    return Qnil;
}

static VALUE erl_ClosePhysics(VALUE self)
{
    ClosePhysics();
    return Qnil;
}

static VALUE erl_SetPhysicsTimeStep(VALUE self, VALUE delta)
{
    SetPhysicsTimeStep(NUM2DBL(delta));
    return Qnil;
}

static VALUE erl_SetPhysicsGravity(VALUE self, VALUE x, VALUE y)
{
    SetPhysicsGravity((float)NUM2DBL(x), (float)NUM2DBL(y));
    return Qnil;
}

static VALUE erl_CreatePhysicsBodyCircle(VALUE self, VALUE pos, VALUE radius, VALUE density)
{
    Vector2 *v = VALUE2Vector2(pos);
    PhysicsBodyData *body = CreatePhysicsBodyCircle(*v, (float)NUM2DBL(radius), (float)NUM2DBL(density));
    return PhysicsBodyDataWrapVALUE(body);
}

static VALUE erl_CreatePhysicsBodyRectangle(VALUE self, VALUE pos, VALUE width, VALUE height, VALUE density)
{
    Vector2 *v = VALUE2Vector2(pos);
    PhysicsBodyData *body = CreatePhysicsBodyRectangle(*v,
                                                       (float)NUM2DBL(width),
                                                       (float)NUM2DBL(height),
                                                       (float)NUM2DBL(density));
    return PhysicsBodyDataWrapVALUE(body);
}

static VALUE erl_CreatePhysicsBodyPolygon(VALUE self, VALUE pos, VALUE radius, VALUE sides, VALUE density)
{
    Vector2 *v = VALUE2Vector2(pos);
    PhysicsBodyData *body = CreatePhysicsBodyPolygon(*v,
                                                     (float)NUM2DBL(radius),
                                                     NUM2INT(sides),
                                                     (float)NUM2DBL(density));
    return PhysicsBodyDataWrapVALUE(body);
}

static VALUE erl_DestroyPhysicsBody(VALUE self, VALUE body)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(body);
    DestroyPhysicsBody(bd);
    return Qnil;
}

static VALUE erl_PhysicsAddForce(VALUE self, VALUE body, VALUE force)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(body);
    Vector2 *vforce = VALUE2Vector2(force);
    PhysicsAddForce(bd, *vforce);
    return Qnil;
}

static VALUE erl_PhysicsAddTorque(VALUE self, VALUE body, VALUE amount)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(body);
    PhysicsAddTorque(bd, (float)NUM2DBL(amount));
    return Qnil;
}

static VALUE erl_PhysicsShatter(VALUE self, VALUE body, VALUE position, VALUE force)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(body);
    Vector2 *vposition = VALUE2Vector2(position);
    PhysicsShatter(bd, *vposition, (float)NUM2DBL(force));
    return Qnil;
}

static VALUE erl_SetPhysicsBodyRotation(VALUE self, VALUE body, VALUE radians)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(body);
    SetPhysicsBodyRotation(bd, (float)NUM2DBL(radians));
    return Qnil;
}

static VALUE erl_GetPhysicsBody(VALUE self, VALUE index)
{
    PhysicsBodyData *body = GetPhysicsBody(NUM2INT(index));
    if (body) {
        return PhysicsBodyDataWrapVALUE(body);
    } else {
        return Qnil;
    }
}

static VALUE erl_GetPhysicsBodiesCount(VALUE self)
{
    return INT2NUM(GetPhysicsBodiesCount());
}

static VALUE erl_GetPhysicsShapeType(VALUE self, VALUE index)
{
    return INT2NUM(GetPhysicsShapeType(NUM2INT(index)));
}

static VALUE erl_GetPhysicsShapeVerticesCount(VALUE self, VALUE index)
{
    return INT2NUM(GetPhysicsShapeVerticesCount(NUM2INT(index)));
}

static VALUE erl_GetPhysicsShapeVertex(VALUE self, VALUE body, VALUE vertex)
{
    PhysicsBodyData *bd = VALUE2PhysicsBodyData(body);
    Vector2 v = GetPhysicsShapeVertex(bd, NUM2INT(vertex));
    return Vector22VALUE(v);
}

void Init_easy_raylib_physac_functions(void)
{
    W(InitPhysics, 0);
    W(UpdatePhysics, 0);
    W(ResetPhysics, 0);
    W(ClosePhysics, 0);
    W(SetPhysicsTimeStep, 1);
    W(SetPhysicsGravity, 2);

    W(CreatePhysicsBodyCircle, 3);
    W(CreatePhysicsBodyRectangle, 4);
    W(CreatePhysicsBodyPolygon, 4);
    W(DestroyPhysicsBody, 1);

    W(PhysicsAddForce, 2);
    W(PhysicsAddTorque, 2);
    W(PhysicsShatter, 3);
    W(SetPhysicsBodyRotation, 2);

    W(GetPhysicsBody, 1);
    W(GetPhysicsBodiesCount, 0);
    W(GetPhysicsShapeType, 1);
    W(GetPhysicsShapeVerticesCount, 1);
    W(GetPhysicsShapeVertex, 2);
}
