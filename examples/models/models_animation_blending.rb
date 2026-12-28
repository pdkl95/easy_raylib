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

InitWindow(screenWidth, screenHeight, "raylib [models] example - animation blending")

camera = Camera3D.new
camera.position   = Vector3.new  6.0, 6.0, 6.0
camera.target     = Vector3.new  0.0, 2.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

# Load model
model = LoadModel(File.join(MODELS_DIR, "gltf/robot.glb"))  # Load character model
position = Vector3.new( 0.0, 0.0, 0.0 ) # Set model world position

# Load skinning shader
# WARNING: It requires SUPPORT_GPU_SKINNING enabled on raylib (disabled by default)
skinningShader = LoadShader(File.join(SHADER_DIR, "skinning.vs"),
                            File.join(SHADER_DIR, "skinning.fs"))

# Assign skinning shader to all materials shaders
if SUPPORT_GPU_SKINNING
  model.materialCount.times do |i|
    model.materials[i].shader = skinningShader
  end
  puts "GPU Skinning is ENANLED"
else
  puts "GPU Skinning is DISANLED"
  puts "Build easy_raylib with the --enable-gpu-skinning option to use GPU Skinning"
end

# Load model animations
animCount = 0.to_mut
anims = LoadModelAnimations(File.join(MODELS_DIR, "gltf/robot.glb"), animCount)

# Animation playing variables
# NOTE: Two animations are played with a smooth transition between them
currentAnimPlaying = 0        # Current animation playing (0 o 1)
nextAnimToPlay = 1            # Next animation to play (to transition)
animTransition = false        # Flag to register anim transition state

animIndex0 = 10.to_mut        # Current animation playing (walking)
animCurrentFrame0 = 0.0       # Current animation frame (supporting interpolated frames)
animFrameSpeed0 = 0.5.to_mut  # Current animation play speed
animIndex1 = 6.to_mut         # Next animation to play (running)
animCurrentFrame1 = 0.0       # Next animation frame (supporting interpolated frames)
animFrameSpeed1 = 0.5.to_mut  # Next animation play speed

animBlendFactor = 0.0         # Blend factor from anim0[frame0] --> anim1[frame1], [0.0..1.0]
# NOTE: 0.0 results in full anim0[] and 1.0 in full anim1[]

animBlendTime = 2.0         # Time to blend from one playing animation to another (in seconds)
animBlendTimeCounter = 0.0  # Time counter (delta time)

animPause = false           # Pause animation

# UI required variables
animNames = anims.map(&:name)

dropdownEditMode0 = false
dropdownEditMode1 = false
animFrameProgress0 = 0.0.to_mut
animFrameProgress1 = 0.0.to_mut
animBlendProgress = 0.0.to_mut

SetTargetFPS(60)

framespeed0_bounds = Rectangle.new( 10, 38, 160, 12 )
dropdown_bounds = Rectangle.new( 10, 10, 160, 24 )
blend_progress_bounds = Rectangle.new( 180, 14, 440, 16 )

until WindowShouldClose()
  UpdateCamera(camera, CAMERA_ORBITAL)

  animPause = !animPause if IsKeyPressed(KEY_P)

  unless animPause
    # Start transition from anim0[] to anim1[]
    if IsKeyPressed(KEY_SPACE) && !animTransition
      if currentAnimPlaying == 0
        # Transition anim0 --> anim1
        nextAnimToPlay = 1
        animCurrentFrame1 = 0.0
      else
        # Transition anim1 --> anim0
        nextAnimToPlay = 0
        animCurrentFrame0 = 0.0
      end

      # Set animation transition
      animTransition = true
      animBlendTimeCounter = 0.0
      animBlendFactor = 0.0
    end

    if animTransition
      # Playing anim0 and anim1 at the same time
      animCurrentFrame0 += animFrameSpeed0
      if animCurrentFrame0 >= anims[animIndex0].keyframeCount
        animCurrentFrame0 = 0.0
      end
      animCurrentFrame1 += animFrameSpeed1
      if animCurrentFrame1 >= anims[animIndex1].keyframeCount
        animCurrentFrame1 = 0.0
      end

      # Increment blend factor over time to transition from anim0 --> anim1 over time
      # NOTE: Time blending could be other than linear, using some easing
      animBlendFactor = animBlendTimeCounter / animBlendTime
      animBlendTimeCounter += GetFrameTime()
      animBlendProgress = animBlendFactor.to_mut

      # Update model with animations blending
      if nextAnimToPlay == 1
        # Blend anim0 --> anim1
        UpdateModelAnimationEx(model, anims[animIndex0], animCurrentFrame0,
                               anims[animIndex1], animCurrentFrame1, animBlendFactor)
      else
        # Blend anim1 --> anim0
        UpdateModelAnimationEx(model, anims[animIndex1], animCurrentFrame1,
                               anims[animIndex0], animCurrentFrame0, animBlendFactor);
      end

      # Check if transition completed
      if animBlendFactor > 1.0
        # Reset frame states
        if currentAnimPlaying == 0
          animCurrentFrame0 = 0.0
        elsif currentAnimPlaying == 1
          animCurrentFrame1 = 0.0
        end

        currentAnimPlaying = nextAnimToPlay  # Update current animation playing

        animBlendFactor = 0.0   # Reset blend factor
        animTransition = false  # Exit transition mode
        animBlendTimeCounter = 0.0
      end

    else
      # Play only one anim, the current one
      if currentAnimPlaying == 0
        # Playing anim0 at defined speed
        animCurrentFrame0 += animFrameSpeed0
        if animCurrentFrame0 >= anims[animIndex0].keyframeCount
          animCurrentFrame0 = 0.0
        end
        UpdateModelAnimation(model, anims[animIndex0], animCurrentFrame0);
      #UpdateModelAnimationEx(model, anims[animIndex0], animCurrentFrame0,
      #                 anims[animIndex1], animCurrentFrame1, 0.0)
      # Same as above, first animation frame blend

      elsif currentAnimPlaying == 1
        # Playing anim1 at defined speed
        animCurrentFrame1 += animFrameSpeed1
        if animCurrentFrame1 >= anims[animIndex1].keyframeCount
          animCurrentFrame1 = 0.0
        end
        UpdateModelAnimation(model, anims[animIndex1], animCurrentFrame1)
        #UpdateModelAnimationEx(model, anims[animIndex0], animCurrentFrame0,
        #                       anims[animIndex1], animCurrentFrame1, 1.0)
        # Same as above, second animation frame blend
      end
    end
  end

  # Update progress bars values with current frame for each animation
  animFrameProgress0 = animCurrentFrame0.to_mut
  animFrameProgress1 = animCurrentFrame1.to_mut

  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      DrawModel(model, position, 1.0, WHITE); # Draw animated model

      DrawGrid(10, 1.0)
    end

    if animTransition
      DrawText("ANIM TRANSITION BLENDING!", 170, 50, 30, BLUE)
    end


    # Draw UI elements
    #---------------------------------------------------------------------------------------------
    GuiDisable() if dropdownEditMode0
    GuiSlider(framespeed0_bounds,
              nil,
              "x%.1f" % animFrameSpeed0,
              animFrameSpeed0,
              0.1,
              2.0)
    GuiEnable();
    GuiDisable() if dropdownEditMode1
    GuiSlider(Rectangle.new( GetScreenWidth() - 170.0, 38, 160, 12 ),
              "%.1fx" % animFrameSpeed1,
              nil,
              animFrameSpeed1,
              0.1,
              2.0)
    GuiEnable()

    # Draw animation selectors for blending transition
    # NOTE: Transition does not start until requested
    GuiSetStyle(DROPDOWNBOX, DROPDOWN_ITEMS_SPACING, 1)
    if GuiDropdownBox(dropdown_bounds,
                      TextJoin(animNames, animCount, ";"),
                      animIndex0,
                      dropdownEditMode0)
      dropdownEditMode0 = !dropdownEditMode0
    end

    # Blending process progress bar
    if nextAnimToPlay == 1
      GuiSetStyle(PROGRESSBAR, PROGRESS_SIDE, 0)  # Left-->Right
    else
      GuiSetStyle(PROGRESSBAR, PROGRESS_SIDE, 1)  # Right-->Left
    end
    GuiProgressBar(blend_progress_bounds,
                   nil,
                   nil,
                   animBlendProgress,
                   0.0,
                   1.0)
    GuiSetStyle(PROGRESSBAR, PROGRESS_SIDE, 0)  # Reset to Left-->Right

    if GuiDropdownBox(Rectangle.new( GetScreenWidth() - 170.0, 10, 160, 24 ),
                      TextJoin(animNames, animCount, ";"),
                      animIndex1,
                      dropdownEditMode1)
      dropdownEditMode1 = !dropdownEditMode1
    end

    # Draw playing timeline with keyframes for anim0[]
    GuiProgressBar(Rectangle.new( 60, GetScreenHeight() - 60.0, GetScreenWidth() - 180.0, 20 ),
                   "ANIM 0",
                   "FRAME: %.2f / %i" % [animFrameProgress0, anims[animIndex0].keyframeCount],
                   animFrameProgress0,
                   0.0,
                   anims[animIndex0].keyframeCount)
    anims[animIndex0].keyframeCount.times do |i|
      DrawRectangle(60 + ((GetScreenWidth() - 180).to_f /
                          anims[animIndex0].keyframeCount.to_f * i.to_f).to_i,
                    GetScreenHeight() - 60, 1, 20, BLUE)
    end

    # Draw playing timeline with keyframes for anim1[]
    GuiProgressBar(Rectangle.new( 60, GetScreenHeight() - 30.0, GetScreenWidth() - 180.0, 20 ),
                   "ANIM 1",
                   "FRAME: %.2f / %i" % [animFrameProgress1, anims[animIndex1].keyframeCount],
                   animFrameProgress1,
                   0.0,
                   anims[animIndex1].keyframeCount)
    anims[animIndex1].keyframeCount.times do |i|
      DrawRectangle(60 + (((GetScreenWidth() - 180).to_f /
                           anims[animIndex1].keyframeCount).to_f * i.to_f),
                    GetScreenHeight() - 30,
                    1,
                    20,
                    BLUE)
    end
    #---------------------------------------------------------------------------------------------
  end
end

UnloadModelAnimations(anims, animCount)
UnloadModel(model)
UnloadShader(skinningShader)

CloseWindow()
