#include "easy_raylib.h"

VALUE mRaylib_cModel;

#define MODEL_BUFFER_FIELDS 9
ID erl_Model_keyword_ids[MODEL_BUFFER_FIELDS];

static VALUE erl_Model_set_transform(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_meshCount(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_materialCount(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_meshes(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_materials(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_meshMaterial(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_skeleton(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_currentPose(VALUE self, VALUE newvalue);
static VALUE erl_Model_set_boneMatrices(VALUE self, VALUE newvalue);

class_writer_func erl_Model_writer_func[] = {
    erl_Model_set_transform,
    erl_Model_set_meshCount,
    erl_Model_set_materialCount,
    erl_Model_set_meshes,
    erl_Model_set_materials,
    erl_Model_set_meshMaterial,
    erl_Model_set_skeleton,
    erl_Model_set_currentPose,
    erl_Model_set_boneMatrices
};

RUBY_REFERENCES(ModelWrap_refs) = {
    RUBY_REF_EDGE(ModelWrap, transform),
    RUBY_REF_EDGE(ModelWrap, meshes),
    RUBY_REF_EDGE(ModelWrap, materials),
    RUBY_REF_EDGE(ModelWrap, meshMaterial),
    RUBY_REF_EDGE(ModelWrap, skeleton),
    RUBY_REF_EDGE(ModelWrap, currentPose),
    RUBY_REF_EDGE(ModelWrap, boneMatrices),
    RUBY_REF_END
};

const rb_data_type_t erl_Model_type = {
    .wrap_struct_name = "Model",
    .function = {
        .dmark = RUBY_REFS_LIST_PTR(ModelWrap_refs),
        .dfree = RUBY_DEFAULT_FREE,
        .dsize = 0,
    },
    .flags = RUBY_TYPED_FREE_IMMEDIATELY | RUBY_TYPED_DECL_MARKING | RUBY_TYPED_WB_PROTECTED
};

static void Model_setup_internal_object_refs(ModelWrap *wrap, VALUE self)
{
    RB_OBJ_WRITE(self, &wrap->transform,    MatrixWrapVALUE(&wrap->model.transform));
    RB_OBJ_WRITE(self, &wrap->meshes,       CArray_Mesh_wrap_indirect_count_indirect(&wrap->model.meshes, &wrap->model.meshCount, self));
    RB_OBJ_WRITE(self, &wrap->materials,    CArray_Material_wrap_indirect_count_indirect(&wrap->model.materials, &wrap->model.materialCount, self));
    RB_OBJ_WRITE(self, &wrap->meshMaterial, CArray_Int_wrap_indirect_count_indirect(&wrap->model.meshMaterial, &wrap->model.meshCount, self));
    RB_OBJ_WRITE(self, &wrap->skeleton,     ModelSkeletonWrapVALUE(&wrap->model.skeleton));
    RB_OBJ_WRITE(self, &wrap->currentPose,  ModelAnimPoseWrapVALUE(wrap->model.currentPose, &wrap->model.skeleton.boneCount));
    RB_OBJ_WRITE(self, &wrap->boneMatrices, CArray_Matrix_wrap_indirect_count_unsigned_indirect(&wrap->model.boneMatrices, &wrap->model.skeleton.boneCount, self));
}

CLASS_TMPL_WRAP_FUNCTIONS(Model, model);


bool has_Model_getters(VALUE obj)
{
    for (int i=0; i<MODEL_BUFFER_FIELDS; i++) {
        if (!rb_respond_to(obj, erl_Model_keyword_ids[i])) {
            return false;
        }
    }
    return true;
}

static VALUE erl_Model_initialize(int argc, VALUE *argv, VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    Model *pself = &wrap->model;

    VALUE kwargs[9];
    VALUE transform = Qnil;
    VALUE meshCount = Qnil;
    VALUE materialCount = Qnil;
    VALUE meshes = Qnil;
    VALUE materials = Qnil;
    VALUE meshMaterial = Qnil;
    VALUE skeleton = Qnil;
    VALUE currentPose = Qnil;
    VALUE boneMatrices = Qnil;
    VALUE opt;

    rb_scan_args(argc, argv, "09:", &transform, &meshCount, &materialCount, &meshes, &materials, &meshMaterial, &skeleton, &currentPose, &boneMatrices, &opt);

    if ((meshCount == Qnil) && (materialCount == Qnil) && (meshes == Qnil) && (materials == Qnil) && (meshMaterial == Qnil) && (skeleton == Qnil) && (currentPose == Qnil) && (boneMatrices == Qnil)) {
        if (!NIL_P(transform)) {
            VALUE in = transform;
            if (has_Model_getters(in)) {
                transform     = rb_funcall(in, erl_transform_id,     0);
                meshCount     = rb_funcall(in, erl_meshCount_id,     0);
                materialCount = rb_funcall(in, erl_materialCount_id, 0);
                meshes        = rb_funcall(in, erl_meshes_id,        0);
                materials     = rb_funcall(in, erl_materials_id,     0);
                meshMaterial  = rb_funcall(in, erl_meshMaterial_id,  0);
                skeleton      = rb_funcall(in, erl_skeleton_id,      0);
                currentPose   = rb_funcall(in, erl_currentPose_id,   0);
                boneMatrices  = rb_funcall(in, erl_boneMatrices_id,  0);
            } else if (TYPE(in) == T_ARRAY) {
                if (RARRAY_LEN(in) < MODEL_BUFFER_FIELDS) {
                    rb_raise(rb_eArgError, "array is too short - expected 9 entries (transform, meshCount, materialCount, meshes, materials, meshMaterial, skeleton, currentPose, boneMatrices)");
                }

                transform     = rb_ary_entry(in, 0);
                meshCount     = rb_ary_entry(in, 1);
                materialCount = rb_ary_entry(in, 2);
                meshes        = rb_ary_entry(in, 3);
                materials     = rb_ary_entry(in, 4);
                meshMaterial  = rb_ary_entry(in, 5);
                skeleton      = rb_ary_entry(in, 6);
                currentPose   = rb_ary_entry(in, 7);
                boneMatrices  = rb_ary_entry(in, 8);
            } else {
                rb_raise(rb_eTypeError, "expected a 9-element array, an object with Model getters (transform, meshCount, materialCount, meshes, materials, meshMaterial, skeleton, currentPose, boneMatrices) or 9 (optionally keyword) args");
            }
        }
    }

    if (!NIL_P(opt)) {
        rb_get_kwargs(opt, erl_Model_keyword_ids, 0, MODEL_BUFFER_FIELDS, kwargs);
        if (kwargs[0] != Qundef) { transform     = kwargs[0]; }
        if (kwargs[1] != Qundef) { meshCount     = kwargs[1]; }
        if (kwargs[2] != Qundef) { materialCount = kwargs[2]; }
        if (kwargs[3] != Qundef) { meshes        = kwargs[3]; }
        if (kwargs[4] != Qundef) { materials     = kwargs[4]; }
        if (kwargs[5] != Qundef) { meshMaterial  = kwargs[5]; }
        if (kwargs[6] != Qundef) { skeleton      = kwargs[6]; }
        if (kwargs[7] != Qundef) { currentPose   = kwargs[7]; }
        if (kwargs[8] != Qundef) { boneMatrices  = kwargs[8]; }
    }

    if (transform != Qnil) {
        erl_Model_set_transform(self, transform);
    }

    if (meshCount == Qnil) {
        pself->meshCount = 0;
    } else {
        pself->meshCount = NUM2INT(meshCount);
    }

    if (materialCount == Qnil) {
        pself->materialCount = 0;
    } else {
        pself->materialCount = NUM2INT(materialCount);
    }

    if (meshes != Qnil) {
        erl_Model_set_meshes(self, meshes);
    }

    if (materials != Qnil) {
        erl_Model_set_materials(self, materials);
    }

    if (meshMaterial != Qnil) {
        erl_Model_set_meshMaterial(self, meshMaterial);
    }

    if (skeleton != Qnil) {
        erl_Model_set_skeleton(self, skeleton);
    }

    if (currentPose != Qnil) {
        erl_Model_set_currentPose(self, currentPose);
    }

    if (boneMatrices != Qnil) {
        erl_Model_set_boneMatrices(self, boneMatrices);
    }

    return self;
}


static VALUE erl_Model_get_transform(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->transform;
}

static VALUE erl_Model_get_skeleton(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->skeleton;
}

static VALUE erl_Model_get_currentPose(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->currentPose;
}

static VALUE erl_Model_get_meshCount(VALUE self)
{
    Model *m = VALUE2Model(self);
    return INT2NUM(m->meshCount);
}

static VALUE erl_Model_get_materialCount(VALUE self)
{
    Model *m = VALUE2Model(self);
    return INT2NUM(m->materialCount);
}

static VALUE erl_Model_get_meshes(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->meshes;
}

static VALUE erl_Model_get_materials(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->materials;
}

static VALUE erl_Model_get_meshMaterial(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->meshMaterial;
}

static VALUE erl_Model_get_boneMatrices(VALUE self)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    return wrap->boneMatrices;
}

static VALUE erl_Model_set_transform(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    Matrix *mat = VALUE2Matrix(newvalue);
    wrap->model.transform = *mat;
    return wrap->transform;
}

static VALUE erl_Model_set_skeleton(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    ModelSkeleton *skel = VALUE2ModelSkeleton(newvalue);
    wrap->model.skeleton = *skel;
    return wrap->skeleton;
}

static VALUE erl_Model_set_meshCount(VALUE self, VALUE newvalue)
{
    Model *m = VALUE2Model(self);
    m->meshCount = NUM2INT(newvalue);
    return INT2NUM(m->meshCount);
}

static VALUE erl_Model_set_materialCount(VALUE self, VALUE newvalue)
{
    Model *m = VALUE2Model(self);
    m->materialCount = NUM2INT(newvalue);
    return INT2NUM(m->materialCount);
}

static VALUE erl_Model_set_meshes(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    RB_OBJ_WRITE(self, &wrap->meshes, CArray_Mesh_assign_pointer(newvalue, &wrap->model.meshes, 1, CARRAY_TYPE_MESH, self));
    return wrap->meshes;
}

static VALUE erl_Model_set_materials(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    RB_OBJ_WRITE(self, &wrap->materials, CArray_Material_assign_pointer(newvalue, &wrap->model.materials, 1, CARRAY_TYPE_MATERIAL, self));
    return wrap->materials;
}

static VALUE erl_Model_set_meshMaterial(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    RB_OBJ_WRITE(self, &wrap->meshMaterial, CArray_Int_assign_pointer(newvalue, &wrap->model.meshMaterial, 1, CARRAY_TYPE_INT, self));
    return wrap->meshMaterial;
}

static VALUE erl_Model_set_currentPose(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    ModelAnimPose newpose = VALUE2ModelAnimPose(newvalue);
    wrap->model.currentPose = newpose;
    return wrap->currentPose;
}

static VALUE erl_Model_set_boneMatrices(VALUE self, VALUE newvalue)
{
    ModelWrap *wrap = VALUE2ModelWrap(self);
    RB_OBJ_WRITE(self, &wrap->boneMatrices, CArray_Matrix_assign_pointer(newvalue, &wrap->model.boneMatrices, 1, CARRAY_TYPE_MATRIX, self));
    return wrap->boneMatrices;
}

static VALUE erl_Model_valid_qmark(VALUE self)
{
    Model *m = VALUE2Model(self);
    if (IsModelValid(*m)) {
        return Qtrue;
    } else {
        return Qfalse;
    }
}

static VALUE erl_Model_unload_bang(VALUE self)
{
    Model *m = VALUE2Model(self);
    UnloadModel(*m);
    return self;
}

static VALUE erl_Model_get_bounding_box(VALUE self)
{
    Model *m = VALUE2Model(self);
    return BoundingBox2VALUE(GetModelBoundingBox(*m));
}

static VALUE erl_Model_set_mesh_material_bang(VALUE self, VALUE meshId, VALUE materialId)
{
    Model *m = VALUE2Model(self);
    SetModelMeshMaterial(m, NUM2INT(meshId), NUM2INT(materialId));
    return self;
}


static VALUE erl_Model_class_load(VALUE klass, VALUE filename)
{
    return Model2VALUE(LoadModel(StringValueCStr(filename)));
}

static VALUE erl_Model_class_load_from_mesh(VALUE klass, VALUE mesh)
{
    Mesh *pmesh = VALUE2Mesh(mesh);
    return Model2VALUE(LoadModelFromMesh(*pmesh));
}

void Init_easy_raylib_raylib_struct_model(void)
{
    erl_Model_keyword_ids[0] = erl_transform_id;
    erl_Model_keyword_ids[1] = erl_meshCount_id;
    erl_Model_keyword_ids[2] = erl_materialCount_id;
    erl_Model_keyword_ids[3] = erl_meshes_id;
    erl_Model_keyword_ids[4] = erl_materials_id;
    erl_Model_keyword_ids[5] = erl_meshMaterial_id;
    erl_Model_keyword_ids[6] = erl_skeleton_id;
    erl_Model_keyword_ids[7] = erl_currentPose_id;
    erl_Model_keyword_ids[8] = erl_boneMatrices_id;

    CLASS_TMPL_BASIC_DEFS(Model);

    rb_define_singleton_method(mRaylib_cModel, "load", erl_Model_class_load, 1);
 
    rb_define_method(mRaylib_cModel, "initialize",  erl_Model_initialize, -1);

    rb_define_method(mRaylib_cModel, "transform",  erl_Model_get_transform, 0);
    rb_define_method(mRaylib_cModel, "skeleton",  erl_Model_get_skeleton, 0);
    rb_define_method(mRaylib_cModel, "meshCount",  erl_Model_get_meshCount, 0);
    rb_define_method(mRaylib_cModel, "materialCount",  erl_Model_get_materialCount, 0);
    rb_define_method(mRaylib_cModel, "meshes",  erl_Model_get_meshes, 0);
    rb_define_method(mRaylib_cModel, "materials",  erl_Model_get_materials, 0);
    rb_define_method(mRaylib_cModel, "meshMaterial",  erl_Model_get_meshMaterial, 0);
    rb_define_method(mRaylib_cModel, "currentPose",  erl_Model_get_currentPose, 0);
    rb_define_method(mRaylib_cModel, "boneMatrices",  erl_Model_get_boneMatrices, 0);

    rb_define_method(mRaylib_cModel, "transform=", erl_Model_set_transform, 1);
    rb_define_method(mRaylib_cModel, "skeleton=",  erl_Model_set_skeleton, 1);
    rb_define_method(mRaylib_cModel, "meshCount=",  erl_Model_set_meshCount, 1);
    rb_define_method(mRaylib_cModel, "materialCount=",  erl_Model_set_materialCount, 1);
    rb_define_method(mRaylib_cModel, "meshes=",  erl_Model_set_meshes, 1);
    rb_define_method(mRaylib_cModel, "materials=",  erl_Model_set_materials, 1);
    rb_define_method(mRaylib_cModel, "meshMaterial=",  erl_Model_set_meshMaterial, 1);
    rb_define_method(mRaylib_cModel, "currentPose=",  erl_Model_set_currentPose, 1);
    rb_define_method(mRaylib_cModel, "boneMatrices=",  erl_Model_set_boneMatrices, 1);

    rb_define_method(mRaylib_cModel, "valid?",  erl_Model_valid_qmark, 0);
    rb_define_method(mRaylib_cModel, "unload!",  erl_Model_unload_bang, 0);
    rb_define_method(mRaylib_cModel, "get_bounding_box",  erl_Model_get_bounding_box, 0);
    rb_define_method(mRaylib_cModel, "set_mesh_material!",  erl_Model_set_mesh_material_bang, 2);
}
