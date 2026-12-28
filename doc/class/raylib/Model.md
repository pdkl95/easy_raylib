# Model (raylib)

### Class Method List

[`initialize_params`](#modelinitialize_params), [`load`](#modelload), [`new`](#modelnew)

### Instance Method List

[`boneMatrices`](#bonematrices), [`boneMatrices=`](#bonematrices_equals), [`bytesize`](#bytesize), [`copy`](#copy), [`currentPose`](#currentpose), [`currentPose=`](#currentpose_equals), [`get_bounding_box`](#get_bounding_box), [`materialCount`](#materialcount), [`materialCount=`](#materialcount_equals), [`materials`](#materials), [`materials=`](#materials_equals), [`meshCount`](#meshcount), [`meshCount=`](#meshcount_equals), [`meshMaterial`](#meshmaterial), [`meshMaterial=`](#meshmaterial_equals), [`meshes`](#meshes), [`meshes=`](#meshes_equals), [`set`](#set), [`set_mesh_material!`](#set_mesh_material_bang), [`skeleton`](#skeleton), [`skeleton=`](#skeleton_equals), [`transform`](#transform), [`transform=`](#transform_equals), [`unload!`](#unload_bang), [`valid?`](#valid_qmark)

## Class Methods

### `Model.initialize_params`

```ruby
Model.initialize_params
```



Returns `[:transform, :meshCount, :materialCount, :meshes, :materials, :meshMaterial, :skeleton, :currentPose, :boneMatrices]`


### `Model.load`

```ruby
Model.load(filename)
```



Alternative to [`LoadModel(fileName)`](/functions/raylib/rmodels.html#loadmodel)

Load model from files (meshes and materials)


### `Model.new`

```ruby
Model.new()
Model.new(transform, meshCount, materialCount, meshes, materials, meshMaterial, skeleton, currentPose, boneMatrices)
Model.new([transform, meshCount, materialCount, meshes, materials, meshMaterial, skeleton, currentPose, boneMatrices])
Model.new(transform: Matrix, meshCount: Integer, materialCount: Integer, meshes: Mesh[], materials: Material[], meshMaterial: Integer[], skeleton: ModelSkeleton, currentPose: ModelAnimPose, boneMatrices: Matrix[])
```



Create a new `Model`



## Instance Methods

### `#boneMatrices`

```ruby
model.boneMatrices
```



Get field `boneMatrices` of `struct Model`

Bones animated transformation matrices


### `#boneMatrices=` {#bonematrices_equals}

```ruby
model.boneMatrices = new_value
```



Set field `boneMatrices` of `struct Model` to `new_value`

Bones animated transformation matrices


### `#bytesize`

```ruby
model.bytesize
```



Returns the size (in bytes) of the struct contained in this object.


### `#copy`

```ruby
model.copy( other_object_with_Model_getters )
```



Calls `#transform`, `#meshCount`, `#materialCount`, `#meshes`, `#materials`, `#meshMaterial`, `#skeleton`, `#currentPose`, `#boneMatrices` on the given object and writes the returned values to the corresponding attribute on self.


### `#currentPose`

```ruby
model.currentPose
```



Get field `currentPose` of `struct Model`

Current animation pose (Transform[])


### `#currentPose=` {#currentpose_equals}

```ruby
model.currentPose = new_value
```



Set field `currentPose` of `struct Model` to `new_value`

Current animation pose (Transform[])


### `#get_bounding_box`

```ruby
model.get_bounding_box
```



Alternative to [`GetModelBoundingBox(model)`](/functions/raylib/rmodels.html#getmodelboundingbox)

Compute model bounding box limits (considers all meshes)


### `#materialCount`

```ruby
model.materialCount
```



Get field `materialCount` of `struct Model`

Number of materials


### `#materialCount=` {#materialcount_equals}

```ruby
model.materialCount = new_value
```



Set field `materialCount` of `struct Model` to `new_value`

Number of materials


### `#materials`

```ruby
model.materials
```



Get field `materials` of `struct Model`

Materials array


### `#materials=` {#materials_equals}

```ruby
model.materials = new_value
```



Set field `materials` of `struct Model` to `new_value`

Materials array


### `#meshCount`

```ruby
model.meshCount
```



Get field `meshCount` of `struct Model`

Number of meshes


### `#meshCount=` {#meshcount_equals}

```ruby
model.meshCount = new_value
```



Set field `meshCount` of `struct Model` to `new_value`

Number of meshes


### `#meshMaterial`

```ruby
model.meshMaterial
```



Get field `meshMaterial` of `struct Model`

Mesh material number


### `#meshMaterial=` {#meshmaterial_equals}

```ruby
model.meshMaterial = new_value
```



Set field `meshMaterial` of `struct Model` to `new_value`

Mesh material number


### `#meshes`

```ruby
model.meshes
```



Get field `meshes` of `struct Model`

Meshes array


### `#meshes=` {#meshes_equals}

```ruby
model.meshes = new_value
```



Set field `meshes` of `struct Model` to `new_value`

Meshes array


### `#set`

```ruby
model.set()
```



Writes the given args to self, similar to `.new`


### `#set_mesh_material!` {#set_mesh_material_bang}

```ruby
model.set_mesh_material!(meshId, materialId)
```



Alternative to [`SetModelMeshMaterial(model, meshId, materialId)`](/functions/raylib/rmodels.html#setmodelmeshmaterial)

Set material for a mesh


### `#skeleton`

```ruby
model.skeleton
```



Get field `skeleton` of `struct Model`

Skeleton for animation


### `#skeleton=` {#skeleton_equals}

```ruby
model.skeleton = new_value
```



Set field `skeleton` of `struct Model` to `new_value`

Skeleton for animation


### `#transform`

```ruby
model.transform
```



Get field `transform` of `struct Model`

Local transform matrix


### `#transform=` {#transform_equals}

```ruby
model.transform = new_value
```



Set field `transform` of `struct Model` to `new_value`

Local transform matrix


### `#unload!` {#unload_bang}

```ruby
model.unload!
```



Alternative to [`UnloadModel(model)`](/functions/raylib/rmodels.html#unloadmodel)

Unload model (including meshes) from memory (RAM and/or VRAM)


### `#valid?` {#valid_qmark}

```ruby
model.valid?
```



Alternative to [`IsModelValid(model)`](/functions/raylib/rmodels.html#ismodelvalid)

Check if model is valid (loaded in GPU, VAO/VBOs)

