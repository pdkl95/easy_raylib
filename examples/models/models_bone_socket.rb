#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

BONE_SOCKETS       = 3
BONE_SOCKET_HAT    = 0
BONE_SOCKET_HAND_R = 1
BONE_SOCKET_HAND_L = 2

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - bone socket")

camera = Camera3D.new
camera.position   = Vector3.new  5.0, 5.0, 5.0
camera.target     = Vector3.new  0.0, 2.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

characterModel = LoadModel(File.join(RESOURCES_DIR, "models/gltf/greenman.glb"))
equipModel = [
  LoadModel(File.join(RESOURCES_DIR, "models/gltf/greenman_hat.glb")),
  LoadModel(File.join(RESOURCES_DIR, "models/gltf/greenman_sword.glb")),
  LoadModel(File.join(RESOURCES_DIR, "models/gltf/greenman_shield.glb"))
]

showEquip = [ true, true, true ]

animIndex = 0
animCurrentFrame = 0
modelAnimations = LoadModelAnimations(File.join(RESOURCES_DIR, "models/gltf/greenman.glb")) #, animsCount.to_mut)
animsCount = modelAnimations.length

boneSocketIndex = [ -1, -1, -1 ]

characterModel.skeleton.boneCount.times do |i|
  if characterModel.skeleton.bones[i].name == "socket_hat"
    boneSocketIndex[BONE_SOCKET_HAT] = i
    next
  end

  if characterModel.skeleton.bones[i].name == "socket_hand_R"
    boneSocketIndex[BONE_SOCKET_HAND_R] = i
    next
  end

  if characterModel.skeleton.bones[i].name == "socket_hand_L"
    boneSocketIndex[BONE_SOCKET_HAND_L] = i
    next
  end
end

position = Vector3.zero
angle = 0

DisableCursor();

SetTargetFPS(60)

axis = Vector3.new 0.0, 1.0, 0.0

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_THIRD_PERSON)

  if IsKeyDown(KEY_F)
    angle = (angle + 1) % 360
  elsif IsKeyDown(KEY_H)
    angle = (360 + angle - 1) % 360
  end

  if IsKeyPressed(KEY_T)
    animIndex = (animIndex + 1) % animsCount
  elsif IsKeyPressed(KEY_G)
    animIndex = (animIndex + animsCount - 1) % animsCount
  end

  if IsKeyPressed(KEY_ONE)
    showEquip[BONE_SOCKET_HAT] = !showEquip[BONE_SOCKET_HAT]
  end

  if IsKeyPressed(KEY_TWO)
    showEquip[BONE_SOCKET_HAND_R] = !showEquip[BONE_SOCKET_HAND_R]
  end

  if IsKeyPressed(KEY_THREE)
    showEquip[BONE_SOCKET_HAND_L] = !showEquip[BONE_SOCKET_HAND_L]
  end

  anim = modelAnimations[animIndex]
  animCurrentFrame = (animCurrentFrame + 1) % anim.keyframeCount;
  UpdateModelAnimation(characterModel, anim, animCurrentFrame)

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      characterRotate = Quaternion.from_axis_angle(axis, angle * DEG2RAD)
      characterModel.transform = characterRotate.to_matrix * Matrix.translate(position.x, position.y, position.z)
      UpdateModelAnimation(characterModel, anim, animCurrentFrame)
      DrawMesh(characterModel.meshes[0], characterModel.materials[1], characterModel.transform)

      BONE_SOCKETS.times do |i|
        next if !showEquip[i]
        poses = anim.keyframePoses
        pose = poses[animCurrentFrame]
        bindex = boneSocketIndex[i]
        transform = pose[bindex]
        inRotation = characterModel.skeleton.bindPose[boneSocketIndex[i]].rotation
        outRotation = transform.rotation

        inv_inRotation = inRotation.invert
        rotate = outRotation * inv_inRotation
        matrixTransform = rotate.to_matrix

        mtranslate = transform.translation
        matrixTransform = matrixTransform * Matrix.translate(mtranslate.x, mtranslate.y, mtranslate.z)

        matrixTransform = matrixTransform * characterModel.transform

        DrawMesh(equipModel[i].meshes[0], equipModel[i].materials[1], matrixTransform)
      end

      DrawGrid(10, 1.0)
    end

    DrawText("Use the T/G to switch animation", 10, 10, 20, GRAY)
    DrawText("Use the F/H to rotate character left/right", 10, 35, 20, GRAY)
    DrawText("Use the 1,2,3 to toggle shown of hat, sword and shield", 10, 60, 20, GRAY)
  end
end

UnloadModelAnimations(modelAnimations) #, animsCount)
UnloadModel(characterModel)

equipModel.each do |equip|
  UnloadModel(equip)
end

CloseWindow()
