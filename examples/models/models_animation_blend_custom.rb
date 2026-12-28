#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

GLSL_VERSION = if Raylib::Config::GRAPHICS_API_OPENGL_33 then 330 else 100 end

RESOURCES_DIR = File.expand_path('../resources', __FILE__)
SHADER_DIR = File.join(RESOURCES_DIR, 'shaders', "glsl#{GLSL_VERSION}")
MODELS_DIR = File.join(RESOURCES_DIR, 'models')

screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - animation blend custom")

camera = Camera3D.new
camera.position   = Vector3.new  4.0, 4.0, 4.0
camera.target     = Vector3.new  0.0, 1.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load gltf model
model = LoadModel(File.join(MODELS_DIR, "gltf/greenman.glb"))
position = Vector3.new( 0.0, 0.0, 0.0 )  # Set model position

# Load skinning shader
# WARNING: GPU skinning must be enabled in raylib with a compilation flag,
# if not enabled, CPU skinning will be used instead
unless SUPPORT_GPU_SKINNING
  puts "***  GPU Skinning is DISANLED"
  puts "*** Build easy_raylib with the --enable-gpu-skinning option to use GPU Skinning"
end

skinningShader = LoadShader(File.join(SHADER_DIR, "skinning.vs"),
                            File.join(SHADER_DIR, "skinning.fs"))
model.materialCount.times do |i|
  model.materials[i].shader = skinningShader
end

# Load gltf model animations
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "gltf/greenman.glb"), animCount)

# Use specific animation indices: 2-walk/move, 3-attack
animIndex0 = 2  # Walk/Move animation (index 2)
animIndex1 = 3  # Attack animation (index 3)
animCurrentFrame0 = 0
animCurrentFrame1 = 0

# Validate indices
if animIndex0 >= animCount
  animIndex0 = 0
end

if animIndex1 >= animCount
  animIndex1 = if animCount > 1
                 1
               else
                 0
               end
end

# Toggle: true = upper/lower body blending, false = uniform blending (50/50)
upperBodyBlend = true

SetTargetFPS(60)

UPPER_BODY_NAMES = [
  "spine",
  "spine1",
  "spine2",
  "chest",
  "upperChest",
  "neck",
  "head",
  "shoulder",
  "shoulder_L",
  "shoulder_R",
  "upperArm",
  "upperArm_L",
  "upperArm_R",
  "lowerArm",
  "lowerArm_L",
  "lowerArm_R",
  "hand",
  "hand_L",
  "hand_R",
  "clavicle",
  "clavicle_L",
  "clavicle_R"
]

UPPER_BODY_NAME_SUBSTRINGS = [
  "spine",
  "chest",
  "neck",
  "head",
  "shoulder",
  "arm",
  "hand",
  "clavicle"
]

# Check if a bone is part of upper body (for selective blending)
def IsUpperBodyBone(boneName)
  # Common upper body bone names (adjust based on your model)
  return true if UPPER_BODY_NAMES.include?(boneName)

  # Check if bone name contains upper body keywords
  return true if UPPER_BODY_NAME_SUBSTRINGS.any? do |substr|
    !boneName.index(substr).nil?
  end

  false
end

# Blend two animations per-bone with selective upper/lower body blending
def UpdateModelAnimationBones(model, anim0, frame0, anim1, frame1, blend, upperBodyBlend)
  # Validate inputs
  if ((anim0.boneCount != 0) && (anim0.keyframePoses != nil) &&
      (anim1.boneCount != 0) && (anim1.keyframePoses != nil) &&
      (model.skeleton.boneCount != 0) && (model.skeleton.bindPose != nil))
    # Clamp blend factor to [0, 1]
    blend = Clamp(blend, 0.0, 1.0)

    # Ensure frame indices are valid
    frame0 = anim0.keyframeCount - 1 if frame0 >= anim0.keyframeCount
    frame1 = anim1.keyframeCount - 1 if frame1 >= anim1.keyframeCount
    frame0 = 0 if frame0 < 0
    frame1 = 0 if frame1 < 0

    # Get bone count (use minimum of all to be safe)
    boneCount = model.skeleton.boneCount
    boneCount = anim0.boneCount if anim0.boneCount < boneCount
    boneCount = anim1.boneCount if anim1.boneCount < boneCount

    # Blend each bone
    boneCount.times do |boneIndex|
      # Determine blend factor for this bone
      boneBlendFactor = blend

      # If upper body blending is enabled, use different blend factors for upper vs lower body
      if upperBodyBlend
        boneName = model.skeleton.bones[boneIndex].name
        isUpperBody = IsUpperBodyBone(boneName)

        # Upper body: use anim1 (attack), Lower body: use anim0 (walk)
        # blend = 0.0 means full anim0 (walk), 1.0 means full anim1 (attack)
        if isUpperBody
          # Upper body: blend towards anim1 (attack)
          boneBlendFactor = blend
        else
          # Lower body: blend towards anim0 (walk) - invert the blend
          boneBlendFactor = 1.0 - blend
        end
      end

      # Get transforms from both animations
      bindTransform  = model.skeleton.bindPose[boneIndex];
      animTransform0 = anim0.keyframePoses[frame0][boneIndex]
      animTransform1 = anim1.keyframePoses[frame1][boneIndex]

      # Blend the transforms
      blended_translation = Vector3Lerp(animTransform0.translation, animTransform1.translation, boneBlendFactor)
      blended_rotation = QuaternionSlerp(animTransform0.rotation, animTransform1.rotation, boneBlendFactor)
      blended_scale = Vector3Lerp(animTransform0.scale, animTransform1.scale, boneBlendFactor)

      # Convert bind pose to matrix
      bind_scale = MatrixScale(bindTransform.scale.x,
                               bindTransform.scale.y,
                               bindTransform.scale.z)
      bind_rot   = QuaternionToMatrix(bindTransform.rotation)
      bind_trans = MatrixTranslate(bindTransform.translation.x,
                                   bindTransform.translation.y,
                                   bindTransform.translation.z)
      bindMatrix = (bind_scale * bind_rot) * bind_trans

      # Convert blended transform to matrix
      blended_scale = MatrixScale(blended_scale.x,
                                  blended_scale.y,
                                  blended_scale.z)
      blended_rot   = QuaternionToMatrix(blended_rotation)
      blended_trans = MatrixTranslate(blended_translation.x,
                                      blended_translation.y,
                                      blended_translation.z)
      blendedMatrix = (blended_scale * blended_rot) * blended_trans

      # Calculate final bone matrix (similar to UpdateModelAnimationBones)
      model.boneMatrices[boneIndex] = MatrixInvert(bindMatrix) * blendedMatrix
    end

    # CPU skinning, updates CPU buffers and uploads them to GPU (if available)
    # NOTE: Fallback in case GPU skinning is not supported or enabled
    model.meshCount.times do |m|
      mesh = model.meshes[m]
      animVertex = Vector3.new
      animNormal = Vector3.new
      vertexValuesCount = mesh.vertexCount * 3

      boneIndex = 0
      boneCounter = 0
      boneWeight = 0.0
      bufferUpdateRequired = false  # Flag to check when anim vertex information is updated

      # Skip if missing bone data or missing anim buffers initialization
      if ((mesh.boneWeights == nil) || (mesh.boneIndices == nil) ||
          (mesh.animVertices == nil) || (mesh.animNormals == nil))
        next
      end

      vCounter = 0
      while vCounter < vertexValuesCount
        mesh.animVertices[vCounter] = 0
        mesh.animVertices[vCounter + 1] = 0
        mesh.animVertices[vCounter + 2] = 0
        if mesh.animNormals != nil
          mesh.animNormals[vCounter] = 0
          mesh.animNormals[vCounter + 1] = 0
          mesh.animNormals[vCounter + 2] = 0
        end

        # Iterates over 4 bones per vertex
        4.times do |j|
          boneWeight = mesh.boneWeights[boneCounter]
          boneIndex = mesh.boneIndices[boneCounter]
          #p mesh.boneWeights.to_a
          # Early stop when no transformation will be applied
          if boneWeight == 0.0
            boneCounter += 1
            next
          end
          animVertex.set(
            mesh.vertices[vCounter],
            mesh.vertices[vCounter + 1],
            mesh.vertices[vCounter + 2]
          )
          animVertex.copy Vector3Transform(animVertex, model.boneMatrices[boneIndex])
          mesh.animVertices[vCounter]     += animVertex.x * boneWeight
          mesh.animVertices[vCounter + 1] += animVertex.y * boneWeight
          mesh.animVertices[vCounter + 2] += animVertex.z * boneWeight
          bufferUpdateRequired = true

          # Normals processing
          # NOTE: We use meshes.baseNormals (default normal)
          # to calculate meshes.normals (animated normals)
          if (mesh.normals != nil) && (mesh.animNormals != nil)
            animNormal.set(
              mesh.normals[vCounter],
              mesh.normals[vCounter + 1],
              mesh.normals[vCounter + 2]
            )
            animNormal.copy Vector3Transform(animNormal, MatrixTranspose(MatrixInvert(model.boneMatrices[boneIndex])))
            mesh.animNormals[vCounter]     += animNormal.x * boneWeight
            mesh.animNormals[vCounter + 1] += animNormal.y * boneWeight
            mesh.animNormals[vCounter + 2] += animNormal.z * boneWeight
          end

          boneCounter += 1
        end

        vCounter += 3
      end

      if bufferUpdateRequired
        # Update GPU vertex buffers with updated data (position + normals)
        rlUpdateVertexBuffer(mesh.vboId[SHADER_LOC_VERTEX_POSITION],
                             mesh.animVertices,
                             mesh.vertexCount * 3 * mesh.animVertices.element_size,
                             0)
        if mesh.normals != nil
          rlUpdateVertexBuffer(mesh.vboId[SHADER_LOC_VERTEX_NORMAL],
                               mesh.animNormals,
                               mesh.vertexCount * 3 * mesh.animNormals.element_size,
                               0)
        end
      end
    end
  end
end

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  # Toggle upper/lower body blending mode (SPACE key)
  upperBodyBlend = !upperBodyBlend if IsKeyPressed(KEY_SPACE)

  # Update animation frames
  anim0 = anims[animIndex0]
  anim1 = anims[animIndex1]

  animCurrentFrame0 = (animCurrentFrame0 + 1) % anim0.keyframeCount
  animCurrentFrame1 = (animCurrentFrame1 + 1) % anim1.keyframeCount

  # Blend the two animations
  # When upperBodyBlend is ON: upper body = attack (1.0), lower body = walk (0.0)
  # When upperBodyBlend is OFF: uniform blend at 0.5 (50% walk, 50% attack)
  blendFactor = upperBodyBlend ? 1.0 : 0.5
  UpdateModelAnimationBones(model, anim0, animCurrentFrame0,
                            anim1, animCurrentFrame1, blendFactor, upperBodyBlend)

  # raylib provided animation blending function
  #UpdateModelAnimationEx(model, anim0, animCurrentFrame0,
  #                       anim1, animCurrentFrame1, blendFactor)


  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, position, 1.0, WHITE)

      DrawGrid(10, 1.0)
    end

    # Draw UI
    DrawText(TextFormat("ANIM 0: %s", anim0.name), 10, 10, 20, GRAY)
    DrawText(TextFormat("ANIM 1: %s", anim1.name), 10, 40, 20, GRAY)
    DrawText(TextFormat("[SPACE] Toggle blending mode: %s",
                        upperBodyBlend ? "Upper/Lower Body Blending" : "Uniform Blending"),
             10, GetScreenHeight() - 30, 20, DARKGRAY)
  end
end

UnloadModelAnimations(anims, animCount)
UnloadModel(model)
UnloadShader(skinningShader)

CloseWindow()
