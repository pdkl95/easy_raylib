#include "easy_raylib.h"
#include "raylib/rcamera.h"

static VALUE erl_GetCameraForward(VALUE self, VALUE camera)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    return Vector32VALUE(GetCameraForward(pcamera)) ;
}

static VALUE erl_GetCameraUp(VALUE self, VALUE camera)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    return Vector32VALUE(GetCameraUp(pcamera));
}

static VALUE erl_GetCameraRight(VALUE self, VALUE camera)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    return Vector32VALUE(GetCameraRight(pcamera));
}

static VALUE erl_CameraMoveForward(VALUE self, VALUE camera, VALUE distance, VALUE moveInWorldPlane)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraMoveForward(pcamera, (float)NUM2DBL(distance), RTEST(moveInWorldPlane));
    return Qnil;
}

static VALUE erl_CameraMoveUp(VALUE self, VALUE camera, VALUE distance)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraMoveUp(pcamera, (float)NUM2DBL(distance));
    return Qnil;
}

static VALUE erl_CameraMoveRight(VALUE self, VALUE camera, VALUE distance, VALUE moveInWorldPlane)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraMoveRight(pcamera, (float)NUM2DBL(distance), RTEST(moveInWorldPlane));
    return Qnil;
}

static VALUE erl_CameraMoveToTarget(VALUE self, VALUE camera, VALUE delta)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraMoveToTarget(pcamera, (float)NUM2DBL(delta));
    return Qnil;
}

static VALUE erl_CameraYaw(VALUE self, VALUE camera, VALUE angle, VALUE rotateAroundTarget)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraYaw(pcamera, (float)NUM2DBL(angle), RTEST(rotateAroundTarget));
    return Qnil;
}

static VALUE erl_CameraPitch(VALUE self, VALUE camera, VALUE angle, VALUE lockView, VALUE rotateAroundTarget, VALUE rotateUp)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraPitch(pcamera, (float)NUM2DBL(angle), RTEST(lockView), RTEST(rotateAroundTarget),  RTEST(rotateUp));
    return Qnil;
}

static VALUE erl_CameraRoll(VALUE self, VALUE camera, VALUE angle)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    CameraRoll(pcamera, (float)NUM2DBL(angle));
    return Qnil;
}

static VALUE erl_GetCameraViewMatrix(VALUE self, VALUE camera)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    return Matrix2VALUE(GetCameraViewMatrix(pcamera));
}

static VALUE erl_GetCameraProjectionMatrix(VALUE self, VALUE camera, VALUE aspect)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    return Matrix2VALUE(GetCameraProjectionMatrix(pcamera, (float)NUM2DBL(aspect)));
}

void Init_easy_raylib_module_camera(void)
{
    W(GetCameraForward, 1);
    W(GetCameraUp, 1);
    W(GetCameraRight, 1);

    W(CameraMoveForward, 3);
    W(CameraMoveUp, 2);
    W(CameraMoveRight, 3);
    W(CameraMoveToTarget, 2);

    W(CameraYaw, 3);
    W(CameraPitch, 5);
    W(CameraRoll, 2);

    W(GetCameraViewMatrix, 1);
    W(GetCameraProjectionMatrix, 2);
}
