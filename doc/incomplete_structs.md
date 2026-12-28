# Incomplete Structs

## raylib

### FilePathList

Cannot be created with `.new`.

Unimplemented methods:

- `#count=`
- `#paths=`


### ModelAnimation

Cannot be created with `.new`.

Unimplemented methods:

- `#boneCount=`
- `#keyframeCount=`
- `#keyframePoses=`


### ModelSkeleton

Cannot be created with `.new`.

Unimplemented methods:

- `#boneCount=`
- `#bones=`
- `#bindPose=`


### ModelAnimPose & ModelAnimPosePtr

Cannot be created with `.new`.

ModelAnimPose & ModelAnimPosePtr only exist to make the
"array of arrays of Transform" possible:

```ruby
model_anim.keyframePoses[keyframe][pose]
```

For now, they are read only (you can index into the data
returned from `LoadModelAnimations`).
