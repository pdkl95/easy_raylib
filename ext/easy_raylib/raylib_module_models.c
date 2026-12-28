#include "easy_raylib.h"

/*******************************
 * geometric 3D shapes drawing *
 *******************************/

static VALUE erl_DrawLine3D(VALUE self, VALUE startPos, VALUE endPos, VALUE color)
{
    Vector3 *vstartPos = VALUE2Vector3(startPos);
    Vector3 *vendPos = VALUE2Vector3(endPos);
    Color *pcolor = VALUE2Color(color);
    DrawLine3D(*vstartPos, *vendPos, *pcolor);
    return Qnil;
}

static VALUE erl_DrawPoint3D(VALUE self, VALUE position, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Color *pcolor = VALUE2Color(color);
    DrawPoint3D(*vposition, *pcolor);
    return Qnil;
}

static VALUE erl_DrawCircle3D(VALUE self, VALUE center, VALUE radius, VALUE rotationAxis, VALUE rotationAngle, VALUE color)
{
    Vector3 *vcenter = VALUE2Vector3(center);
    Vector3 *vrotationAxis = VALUE2Vector3(rotationAxis);
    Color *pcolor = VALUE2Color(color);
    DrawCircle3D(*vcenter, (float)NUM2DBL(radius), *vrotationAxis, (float)NUM2DBL(rotationAngle), *pcolor);
    return Qnil;
}

static VALUE erl_DrawTriangle3D(VALUE self, VALUE v1, VALUE v2, VALUE v3, VALUE color)
{
    Vector3 *vv1 = VALUE2Vector3(v1);
    Vector3 *vv2 = VALUE2Vector3(v2);
    Vector3 *vv3 = VALUE2Vector3(v3);
    Color *pcolor = VALUE2Color(color);
    DrawTriangle3D(*vv1, *vv2, *vv3, *pcolor);
    return Qnil;
}

static VALUE erl_DrawTriangleStrip3D(VALUE self, VALUE points, VALUE color)
{
    int pointCount = 0;
    Vector3 *pbuf = erl_gather_Vector3_array(points, &pointCount);

    Color *pcolor = VALUE2Color(color);

    DrawTriangleStrip3D(pbuf, pointCount, *pcolor);
    return Qnil;
}

static VALUE erl_DrawCube(VALUE self, VALUE position, VALUE width, VALUE height, VALUE length, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Color *pcolor = VALUE2Color(color);
    DrawCube(*vposition,
             (float)NUM2DBL(width),
             (float)NUM2DBL(height),
             (float)NUM2DBL(length),
             *pcolor);
    return Qnil;
}

static VALUE erl_DrawCubeV(VALUE self, VALUE position, VALUE size, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Vector3 *vsize = VALUE2Vector3(size);
    Color *pcolor = VALUE2Color(color);
    DrawCubeV(*vposition, *vsize, *pcolor);
    return Qnil;
}

static VALUE erl_DrawCubeWires(VALUE self, VALUE position, VALUE width, VALUE height, VALUE length, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Color *pcolor = VALUE2Color(color);
    DrawCubeWires(*vposition,
                  (float)NUM2DBL(width),
                  (float)NUM2DBL(height),
                  (float)NUM2DBL(length),
                  *pcolor);
    return Qnil;
}

static VALUE erl_DrawCubeWiresV(VALUE self, VALUE position, VALUE size, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Vector3 *vsize = VALUE2Vector3(size);
    Color *pcolor = VALUE2Color(color);
    DrawCubeWiresV(*vposition, *vsize, *pcolor);
    return Qnil;
}

static VALUE erl_DrawSphere(VALUE self, VALUE centerPos, VALUE radius, VALUE color)
{
    Vector3 *vcenterPos = VALUE2Vector3(centerPos);
    Color *pcolor = VALUE2Color(color);
    DrawSphere(*vcenterPos, (float)NUM2DBL(radius), *pcolor);
    return Qnil;
}

static VALUE erl_DrawSphereEx(VALUE self, VALUE centerPos, VALUE radius, VALUE rings, VALUE slices, VALUE color)
{
    Vector3 *vcenterPos = VALUE2Vector3(centerPos);
    Color *pcolor = VALUE2Color(color);
    DrawSphereEx(*vcenterPos,
                     (float)NUM2DBL(radius),
                     (float)NUM2DBL(rings),
                     (float)NUM2DBL(slices),
                     *pcolor);
    return Qnil;
}

static VALUE erl_DrawSphereWires(VALUE self, VALUE centerPos, VALUE radius, VALUE rings, VALUE slices, VALUE color)
{
    Vector3 *vcenterPos = VALUE2Vector3(centerPos);
    Color *pcolor = VALUE2Color(color);
    DrawSphereWires(*vcenterPos,
                        (float)NUM2DBL(radius),
                        (float)NUM2DBL(rings),
                        (float)NUM2DBL(slices),
                        *pcolor);
    return Qnil;
}

static VALUE erl_DrawCylinder(VALUE self, VALUE position, VALUE radiusTop, VALUE radiusBottom, VALUE height, VALUE slices, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Color *pcolor = VALUE2Color(color);
    DrawCylinder(*vposition,
                 (float)NUM2DBL(radiusTop),
                 (float)NUM2DBL(radiusBottom),
                 (float)NUM2DBL(height),
                 NUM2INT(slices),
                 *pcolor);
    return Qnil;
}

static VALUE erl_DrawCylinderEx(VALUE self, VALUE startPos, VALUE endPos, VALUE startRadius, VALUE endRadius, VALUE sides, VALUE color)
{
    Vector3 *vstartPos = VALUE2Vector3(startPos);
    Vector3 *vendPos = VALUE2Vector3(endPos);
    Color *pcolor = VALUE2Color(color);
    DrawCylinderEx(*vstartPos,
                   *vendPos,
                   (float)NUM2DBL(startRadius),
                   (float)NUM2DBL(endRadius),
                   NUM2INT(sides),
                   *pcolor);
    return Qnil;
}

static VALUE erl_DrawCylinderWires(VALUE self, VALUE position, VALUE radiusTop, VALUE radiusBottom, VALUE height, VALUE slices, VALUE color)
{
    Vector3 *vposition = VALUE2Vector3(position);
    Color *pcolor = VALUE2Color(color);
    DrawCylinderWires(*vposition,
                      (float)NUM2DBL(radiusTop),
                      (float)NUM2DBL(radiusBottom),
                      (float)NUM2DBL(height),
                      NUM2INT(slices),
                      *pcolor);
    return Qnil;
}

static VALUE erl_DrawCylinderWiresEx(VALUE self, VALUE startPos, VALUE endPos, VALUE startRadius, VALUE endRadius, VALUE sides, VALUE color)
{
    Vector3 *vstartPos = VALUE2Vector3(startPos);
    Vector3 *vendPos = VALUE2Vector3(endPos);
    Color *pcolor = VALUE2Color(color);
    DrawCylinderWiresEx(*vstartPos,
                        *vendPos,
                        (float)NUM2DBL(startRadius),
                        (float)NUM2DBL(endRadius),
                        NUM2INT(sides),
                        *pcolor);
    return Qnil;
}

static VALUE erl_DrawCapsule(VALUE self, VALUE startPos, VALUE endPos, VALUE radius, VALUE rings, VALUE slices, VALUE color)
{
    Vector3 *vstartPos = VALUE2Vector3(startPos);
    Vector3 *vendPos = VALUE2Vector3(endPos);
    Color *pcolor = VALUE2Color(color);
    DrawCapsule(*vstartPos,
                *vendPos,
                (float)NUM2DBL(radius),
                NUM2INT(rings),
                NUM2INT(slices),
                *pcolor);
    return Qnil;
}

static VALUE erl_DrawCapsuleWires(VALUE self, VALUE startPos, VALUE endPos, VALUE radius, VALUE rings, VALUE slices, VALUE color)
{
    Vector3 *vstartPos = VALUE2Vector3(startPos);
    Vector3 *vendPos = VALUE2Vector3(endPos);
    Color *pcolor = VALUE2Color(color);
    DrawCapsuleWires(*vstartPos,
                     *vendPos,
                     (float)NUM2DBL(radius),
                     NUM2INT(rings),
                     NUM2INT(slices),
                     *pcolor);
    return Qnil;
}

static VALUE erl_DrawPlane(VALUE self, VALUE centerPos, VALUE size, VALUE color)
{
    Vector3 *vcenterPos = VALUE2Vector3(centerPos);
    Vector2 *vsize = VALUE2Vector2(size);
    Color *pcolor = VALUE2Color(color);
    DrawPlane(*vcenterPos, *vsize, *pcolor);
    return Qnil;
}

static VALUE erl_DrawRay(VALUE self, VALUE ray, VALUE color)
{
    Ray *pray = VALUE2Ray(ray);
    Color *pcolor = VALUE2Color(color);
    DrawRay(*pray, *pcolor);
    return Qnil;
}

static VALUE erl_DrawGrid(VALUE self, VALUE slices, VALUE spacing)
{
    DrawGrid(NUM2INT(slices), (float)NUM2DBL(spacing));
    return Qnil;
}

/********************
 * Model management *
 ********************/

static VALUE erl_LoadModel(VALUE self, VALUE fileName)
{
    Model m = LoadModel(StringValueCStr(fileName));
    return Model2VALUE(m);
}

static VALUE erl_LoadModelFromMesh(VALUE self, VALUE mesh)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    Model m = LoadModelFromMesh(*pmesh);
    return Model2VALUE(m);
}

static VALUE erl_IsModelValid(VALUE self, VALUE model)
{
    Model *pmodel = VALUE2Model(model);
    if (IsModelValid(*pmodel)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UnloadModel(VALUE self, VALUE model)
{
    return Qnil;
}

static VALUE erl_GetModelBoundingBox(VALUE self, VALUE model)
{
    Model *pmodel = VALUE2Model(model);
    BoundingBox bb = GetModelBoundingBox(*pmodel);
    return BoundingBox2VALUE(bb);
}

/*****************
 * Model drawing *
 *****************/

static VALUE erl_DrawModel(VALUE self, VALUE model, VALUE position, VALUE scale, VALUE tint)
{
    Model *pmodel = VALUE2Model(model);
    Vector3 *vposition = VALUE2Vector3(position);
    Color *ptint = VALUE2Color(tint);
    DrawModel(*pmodel, *vposition, (float)NUM2DBL(scale), *ptint);
    return Qnil;
}

static VALUE erl_DrawModelEx(VALUE self, VALUE model, VALUE position, VALUE rotationAxis, VALUE rotationAngle, VALUE scale, VALUE tint)
{
    Model *pmodel = VALUE2Model(model);
    Vector3 *vposition = VALUE2Vector3(position);
    Vector3 *vrotationAxis = VALUE2Vector3(rotationAxis);
    Vector3 *vscale = VALUE2Vector3(scale);
    Color *ptint = VALUE2Color(tint);
    DrawModelEx(*pmodel, *vposition, *vrotationAxis, (float)NUM2DBL(rotationAngle), *vscale, *ptint);
    return Qnil;
}

static VALUE erl_DrawModelWires(VALUE self, VALUE model, VALUE position, VALUE scale, VALUE tint)
{
    Model *pmodel = VALUE2Model(model);
    Vector3 *vposition = VALUE2Vector3(position);
    Color *ptint = VALUE2Color(tint);
    DrawModelWires(*pmodel, *vposition, (float)NUM2DBL(scale), *ptint);
    return Qnil;
}

static VALUE erl_DrawModelWiresEx(VALUE self, VALUE model, VALUE position, VALUE rotationAxis, VALUE rotationAngle, VALUE scale, VALUE tint)
{
    Model *pmodel = VALUE2Model(model);
    Vector3 *vposition = VALUE2Vector3(position);
    Vector3 *vrotationAxis = VALUE2Vector3(rotationAxis);
    Vector3 *vscale = VALUE2Vector3(scale);
    Color *ptint = VALUE2Color(tint);
    DrawModelWiresEx(*pmodel, *vposition, *vrotationAxis, (float)NUM2DBL(rotationAngle), *vscale, *ptint);
    return Qnil;
}

static VALUE erl_DrawBoundingBox(VALUE self, VALUE box, VALUE color)
{
    BoundingBox *bb = VALUE2BoundingBox(box);
    Color *pcolor = VALUE2Color(color);
    DrawBoundingBox(*bb, *pcolor);
    return Qnil;
}

static VALUE erl_DrawBillboard(VALUE self, VALUE camera, VALUE texture, VALUE position, VALUE scale, VALUE tint)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    Texture2D *ptexture = VALUE2Texture2D(texture);
    Vector3 *vposition = VALUE2Vector3(position);
    Color *ptint = VALUE2Color(tint);
    DrawBillboard(*pcamera, *ptexture, *vposition, (float)NUM2DBL(scale), *ptint);
    return Qnil;
}

static VALUE erl_DrawBillboardRec(VALUE self, VALUE camera, VALUE texture, VALUE source, VALUE position, VALUE size, VALUE tint)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    Texture2D *ptexture = VALUE2Texture2D(texture);
    Rectangle *psource = VALUE2Rectangle(source);
    Vector3 *vposition = VALUE2Vector3(position);
    Vector2 *vsize = VALUE2Vector2(size);
    Color *ptint = VALUE2Color(tint);
    DrawBillboardRec(*pcamera,
                     *ptexture,
                     *psource,
                     *vposition,
                     *vsize,
                     *ptint);
    return Qnil;
}

static VALUE erl_DrawBillboardPro(VALUE self, VALUE camera, VALUE texture, VALUE source, VALUE position, VALUE up, VALUE size, VALUE origin, VALUE rotation, VALUE tint)
{
    Camera3D *pcamera = VALUE2Camera3D(camera);
    Texture2D *ptexture = VALUE2Texture2D(texture);
    Rectangle *psource = VALUE2Rectangle(source);
    Vector3 *vposition = VALUE2Vector3(position);
    Vector2 *vsize = VALUE2Vector2(size);
    Vector3 *vup = VALUE2Vector3(up);
    Vector2 *vorigin = VALUE2Vector2(origin);
    Color *ptint = VALUE2Color(tint);
    DrawBillboardPro(*pcamera,
                     *ptexture,
                     *psource,
                     *vposition,
                     *vup,
                     *vsize,
                     *vorigin,
                     (float)NUM2DBL(rotation),
                     *ptint);
    return Qnil;
}

/*******************
 * Mesh management *
 *******************/

static VALUE erl_UploadMesh(VALUE self, VALUE mesh, VALUE dynamic)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    UploadMesh(pmesh, RTEST(dynamic));
    return Qnil;
}

static VALUE erl_UpdateMeshBuffer(int argc, VALUE *argv, VALUE self)
{
    NOT_IMPL_REASON(UpdateNeshBuffer, "How should 'void *data' be handled?");
    return Qnil;
}

static VALUE erl_UnloadMesh(VALUE self, VALUE mesh)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    UnloadMesh(*pmesh);
    return Qnil;
}

static VALUE erl_DrawMesh(VALUE self, VALUE mesh, VALUE material,  VALUE transform)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    Material *pmaterial = VALUE2Material(material);
    Matrix *ptransform = VALUE2Matrix(transform);
    DrawMesh(*pmesh, *pmaterial, *ptransform);
    return Qnil;
}

static VALUE erl_DrawMeshInstanced(VALUE self, VALUE mesh, VALUE material, VALUE transforms, VALUE instances)
{
    int req_instances = NUM2INT(instances);
    int buf_instances = 0;
    Matrix *mbuf = erl_gather_Matrix_array(transforms, &buf_instances);
    if (req_instances > buf_instances) {
        rb_raise(rb_eArgError,
                 "requested drawing %d instances, but was only given %d Matrix transforms",
                 req_instances,
                 buf_instances);
    }
    Material *pmaterial = VALUE2Material(material);
    Mesh *pmesh = VALUE2Mesh(mesh);
    DrawMeshInstanced(*pmesh, *pmaterial, mbuf, req_instances);
    return Qnil;
}

static VALUE erl_GetMeshBoundingBox(VALUE self, VALUE mesh)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    BoundingBox bb = GetMeshBoundingBox(*pmesh);
    return BoundingBox2VALUE(bb);
}

static VALUE erl_GenMeshTangents(VALUE self, VALUE mesh)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    GenMeshTangents(pmesh);
    return Qnil;
}

static VALUE erl_ExportMesh(VALUE self, VALUE mesh, VALUE fileName)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    if (ExportMesh(*pmesh, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_ExportMeshAsCode(VALUE self, VALUE mesh, VALUE fileName)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    if (ExportMeshAsCode(*pmesh, StringValueCStr(fileName))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

/*******************
 * Mesh generation *
 *******************/

static VALUE erl_GenMeshPoly(VALUE self, VALUE sides, VALUE radius)
{
    Mesh ret = GenMeshPoly(NUM2INT(sides),
                           (float)NUM2DBL(radius));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshPlane(VALUE self, VALUE width, VALUE length, VALUE resX, VALUE resY)
{
    Mesh ret = GenMeshPlane((float)NUM2DBL(width),
                            (float)NUM2DBL(length),
                            NUM2INT(resX),
                            NUM2INT(resY));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshCube(VALUE self, VALUE width, VALUE height, VALUE length)
{
    Mesh ret = GenMeshCube((float)NUM2DBL(width),
                           (float)NUM2DBL(height),
                           (float)NUM2DBL(length));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshSphere(VALUE self, VALUE radius, VALUE rings, VALUE slices)
{
    Mesh ret = GenMeshSphere((float)NUM2DBL(radius),
                             NUM2INT(rings),
                             NUM2INT(slices));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshHemiSphere(VALUE self, VALUE radius, VALUE rings, VALUE slices)
{
    Mesh ret = GenMeshHemiSphere((float)NUM2DBL(radius),
                                 NUM2INT(rings),
                                 NUM2INT(slices));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshCylinder(VALUE self, VALUE radius, VALUE height, VALUE slices)
{
    Mesh ret = GenMeshCylinder((float)NUM2DBL(radius),
                               (float)NUM2DBL(height),
                               NUM2INT(slices));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshCone(VALUE self, VALUE radius, VALUE height, VALUE slices)
{
    Mesh ret = GenMeshCone((float)NUM2DBL(radius),
                           (float)NUM2DBL(height),
                           NUM2INT(slices));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshTorus(VALUE self, VALUE radius, VALUE size, VALUE radSeg, VALUE sides)
{
    Mesh ret = GenMeshTorus((float)NUM2DBL(radius),
                            (float)NUM2DBL(size),
                            NUM2INT(radSeg),
                            NUM2INT(sides));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshKnot(VALUE self, VALUE radius, VALUE size, VALUE radSeg, VALUE sides)
{
    Mesh ret = GenMeshKnot((float)NUM2DBL(radius),
                           (float)NUM2DBL(size),
                           NUM2INT(radSeg),
                           NUM2INT(sides));
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshHeightmap(VALUE self, VALUE heightmap, VALUE size)
{
    Image *pheightmap = VALUE2Image(heightmap);
    Vector3 *vsize = VALUE2Vector3(size);
    Mesh ret = GenMeshHeightmap(*pheightmap, *vsize);
    return Mesh2VALUE(ret);
}

static VALUE erl_GenMeshCubicmap(VALUE self, VALUE cubicmap, VALUE cubeSize)
{
    Image *pcubicmap = VALUE2Image(cubicmap);
    Vector3 *vcubeSize = VALUE2Vector3(cubeSize);
    Mesh ret = GenMeshCubicmap(*pcubicmap, *vcubeSize);
    return Mesh2VALUE(ret);
}

/********************
 * Material loading *
 ********************/

static VALUE erl_LoadMaterials(VALUE self, VALUE fileName)
{
    int count;
    Material *mat = LoadMaterials(StringValueCStr(fileName), &count);
    VALUE ret = rb_ary_new_capa(count);
    for (int i=0; i<count; i++) {
        rb_ary_store(ret, i, Material2VALUE(mat[i]));
    }
    return ret;
}

static VALUE erl_LoadMaterialDefault(VALUE self)
{
    return Material2VALUE(LoadMaterialDefault());
}

static VALUE erl_IsMaterialValid(VALUE self, VALUE material)
{
    Material *pmaterial = VALUE2Material(material);
    if (IsMaterialValid(*pmaterial)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_UnloadMaterial(VALUE self, VALUE material)
{
    Material *pmaterial = VALUE2Material(material);
    UnloadMaterial(*pmaterial);
    return Qnil;
}

static VALUE erl_SetMaterialTexture(VALUE self, VALUE material, VALUE mapType, VALUE texture)
{
    Material *pmaterial = VALUE2Material(material);
    Texture2D *ptexture = VALUE2Texture2D(texture);
    SetMaterialTexture(pmaterial, NUM2INT(mapType), *ptexture);
    return Qnil;
}

static VALUE erl_SetModelMeshMaterial(VALUE self, VALUE model, VALUE meshId, VALUE materialId)
{
    Model *pmodel = VALUE2Model(model);
    SetModelMeshMaterial(pmodel, NUM2INT(meshId), NUM2INT(materialId));
    return Qnil;
}

/***************************
 * Model animation loading *
 ***************************/

static VALUE erl_LoadModelAnimations(int argc, VALUE *argv, VALUE klass)
{
    int count = 0;
    ModelAnimation *anim = NULL;

    switch (argc) {
    case 1:
        anim = LoadModelAnimations(StringValueCStr(argv[0]), &count);
        break;

    case 2:
        count = GET_MutableInteger(argv[1]);
        anim = LoadModelAnimations(StringValueCStr(argv[0]), &count);
        SET_MutableInteger(argv[1], count);
        break;

    default:
        rb_raise(rb_eArgError, "wrong number of args (expected 1 or 2)");
    }
#if 0
    VALUE ret = rb_ary_new_capa(count);
    for (int i=0; i<count; i++) {
        VALUE ma = ModelAnimation2VALUE(anim[i]);
        rb_ary_store(ret, i, ma);
    }
#else
    VALUE ret = CArray_ModelAnimation_acquire(anim, count);
#endif
    return ret;
}

static VALUE erl_UpdateModelAnimation(VALUE self, VALUE model, VALUE anim, VALUE frame)
{
    Model *pmodel = VALUE2Model(model);
    ModelAnimation *panim = VALUE2ModelAnimation(anim);
    UpdateModelAnimation(*pmodel, *panim, (float)NUM2DBL(frame));
    return Qnil;
}

static VALUE erl_UpdateModelAnimationEx(VALUE self, VALUE model, VALUE animA, VALUE frameA, VALUE animB, VALUE frameB, VALUE blend)
{
    Model *pmodel = VALUE2Model(model);
    ModelAnimation *panimA = VALUE2ModelAnimation(animA);
    ModelAnimation *panimB = VALUE2ModelAnimation(animB);
    UpdateModelAnimationEx(*pmodel,
                           *panimA, (float)NUM2DBL(frameA),
                           *panimB, (float)NUM2DBL(frameB),
                           (float)NUM2DBL(blend));
    return Qnil;
}

static VALUE erl_UnloadModelAnimations(int argc, VALUE *argv, VALUE klass)
{
    if ((argc < 1) || (argc > 2)) {
        rb_raise(rb_eArgError, "wrong number of args (expected 1 or 2)");        
    }

    VALUE animations = argv[0];
    if (is_carray_ModelAnimation(animations)) {
        carray *ref = VALUE2ModelAnimation_carray(animations);
        ModelAnimation *panim = ModelAnimation_carray_get_pointer(ref);
        int count = ModelAnimation_carray_get_count(ref);
        UnloadModelAnimations(panim, count);
        carray_nullify(ref);
    } else if (TYPE(animations) == T_ARRAY) {
        int count = 0;
        ModelAnimation *panims = erl_gather_ModelAnimation_array(animations, &count);
        if (argc > 1) {
            int given_count = NUM2INT(argv[1]);
            if (count > given_count) {
                count = given_count;
            }
        }
        UnloadModelAnimations(panims, count);
    } else {
        ModelAnimation *panim = VALUE2ModelAnimation(animations);
        UnloadModelAnimations(panim, 1);
    }
    return Qnil;
}

static VALUE erl_IsModelAnimationValid(VALUE self, VALUE model, VALUE anim)
{
    Model *pmodel = VALUE2Model(model);
    ModelAnimation *panim = VALUE2ModelAnimation(anim);
    if (IsModelAnimationValid(*pmodel, *panim)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}



/***********************
 * collision detection *
 ***********************/

static VALUE erl_CheckCollisionSpheres(VALUE self, VALUE center1, VALUE radius1, VALUE center2, VALUE radius2)
{
    Vector3 *vcenter1 = VALUE2Vector3(center1);
    Vector3 *vcenter2 = VALUE2Vector3(center2);
    if (CheckCollisionSpheres(*vcenter1, (float)NUM2DBL(radius1),
                              *vcenter2, (float)NUM2DBL(radius2))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_CheckCollisionBoxes(VALUE self, VALUE box1, VALUE box2)
{
    BoundingBox *pbox1 = VALUE2BoundingBox(box1);
    BoundingBox *pbox2 = VALUE2BoundingBox(box2);
    if (CheckCollisionBoxes(*pbox1, *pbox2)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_CheckCollisionBoxSphere(VALUE self, VALUE box, VALUE center, VALUE radius)
{
    BoundingBox *pbox = VALUE2BoundingBox(box);
    Vector3 *vcenter = VALUE2Vector3(center);
    if (CheckCollisionBoxSphere(*pbox, *vcenter, (float)NUM2DBL(radius))) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_GetRayCollisionSphere(VALUE self, VALUE ray, VALUE center, VALUE radius)
{
    Ray *pray = VALUE2Ray(ray);
    Vector3 *vcenter = VALUE2Vector3(center);
    RayCollision ret = GetRayCollisionSphere(*pray, *vcenter, (float)NUM2DBL(radius));
    return RayCollision2VALUE(ret);
}

static VALUE erl_GetRayCollisionBox(VALUE self, VALUE ray, VALUE box)
{
    Ray *pray = VALUE2Ray(ray);
    BoundingBox *pbox = VALUE2BoundingBox(box);
    RayCollision ret = GetRayCollisionBox(*pray, *pbox);
    return RayCollision2VALUE(ret);
}

static VALUE erl_GetRayCollisionMesh(VALUE self, VALUE ray, VALUE mesh, VALUE transform)
{
    Ray *pray = VALUE2Ray(ray);
    Mesh *pmesh = VALUE2Mesh(mesh);
    Matrix *ptransform = VALUE2Matrix(transform);
    RayCollision ret = GetRayCollisionMesh(*pray, *pmesh, *ptransform);
    return RayCollision2VALUE(ret);
}

static VALUE erl_GetRayCollisionTriangle(VALUE self, VALUE ray, VALUE p1, VALUE p2, VALUE p3)
{
    Ray *pray = VALUE2Ray(ray);
    Vector3 *vp1 = VALUE2Vector3(p1);
    Vector3 *vp2 = VALUE2Vector3(p2);
    Vector3 *vp3 = VALUE2Vector3(p3);
    RayCollision ret = GetRayCollisionTriangle(*pray, *vp1,  *vp2,  *vp3);
    return RayCollision2VALUE(ret);
}

static VALUE erl_GetRayCollisionQuad(VALUE self, VALUE ray, VALUE p1, VALUE p2, VALUE p3, VALUE p4)
{
    Ray *pray = VALUE2Ray(ray);
    Vector3 *vp1 = VALUE2Vector3(p1);
    Vector3 *vp2 = VALUE2Vector3(p2);
    Vector3 *vp3 = VALUE2Vector3(p3);
    Vector3 *vp4 = VALUE2Vector3(p4);
    RayCollision ret = GetRayCollisionQuad(*pray, *vp1,  *vp2,  *vp3, *vp4);
    return RayCollision2VALUE(ret);
}

/**************************************/

void Init_easy_raylib_module_models(void)
{
    /* geometric 3D shapes drawing */
    W(DrawLine3D, 3);
    W(DrawPoint3D, 2);
    W(DrawCircle3D, 5);
    W(DrawTriangle3D, 4);
    W(DrawTriangleStrip3D, 2);
    W(DrawCube, 5);
    W(DrawCubeV, 3);
    W(DrawCubeWires, 5);
    W(DrawCubeWiresV, 3);
    W(DrawSphere, 3);
    W(DrawSphereEx, 5);
    W(DrawSphereWires, 5);
    W(DrawCylinder, 6);
    W(DrawCylinderEx, 6);
    W(DrawCylinderWires, 6);
    W(DrawCylinderWiresEx, 6);
    W(DrawCapsule, 6);
    W(DrawCapsuleWires, 6);
    W(DrawPlane, 3);
    W(DrawRay, 2);
    W(DrawGrid, 2);

    /* Model management */
    W(LoadModel, 1);
    W(LoadModelFromMesh, 1);
    W(IsModelValid, 1);
    W(UnloadModel, 1);
    W(GetModelBoundingBox, 1);

    /* Model drawing */
    W(DrawModel, 4);
    W(DrawModelEx, 6);
    W(DrawModelWires, 4);
    W(DrawModelWiresEx, 6);

    W(DrawBoundingBox, 2);
    W(DrawBillboard, 5);
    W(DrawBillboardRec, 6);
    W(DrawBillboardPro, 9);

    /* Mesh management */
    W(UploadMesh, 2);
    W(UpdateMeshBuffer, -1);
    W(UnloadMesh, 1);
    W(DrawMesh, 3);
    W(DrawMeshInstanced, 4);
    W(GetMeshBoundingBox, 1);
    W(GenMeshTangents, 1);
    W(ExportMesh, 2);
    W(ExportMeshAsCode, 2);

    /* Mesh generation */
    W(GenMeshPoly, 2);
    W(GenMeshPlane, 4);
    W(GenMeshCube, 3);
    W(GenMeshSphere, 3);
    W(GenMeshHemiSphere, 3);
    W(GenMeshCylinder, 3);
    W(GenMeshCone, 3);
    W(GenMeshTorus, 4);
    W(GenMeshKnot, 4);
    W(GenMeshHeightmap, 2);
    W(GenMeshCubicmap, 2);

    /* Material loading */
    W(LoadMaterials, 1);
    W(LoadMaterialDefault, 0);
    W(IsMaterialValid, 1);
    W(UnloadMaterial, 1);
    W(SetMaterialTexture, 3);
    W(SetModelMeshMaterial, 3);

    /* Model animation loading */
    W(LoadModelAnimations, -1);
    W(UpdateModelAnimation, 3);
    W(UpdateModelAnimationEx, 6);
    W(UnloadModelAnimations, -1);
    W(IsModelAnimationValid, 2);

    /* collision detection */
    W(CheckCollisionSpheres, 4);
    W(CheckCollisionBoxes, 2);
    W(CheckCollisionBoxSphere, 3);
    W(GetRayCollisionSphere, 3);
    W(GetRayCollisionBox, 2);
    W(GetRayCollisionMesh, 3);
    W(GetRayCollisionTriangle, 4);
    W(GetRayCollisionQuad, 5);
}
