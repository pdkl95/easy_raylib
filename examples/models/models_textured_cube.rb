#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

include Raylib

RESOURCES_DIR = File.expand_path('../resources', __FILE__)

# NOTE: Cube position is the center position
def drawCubeTexture(texture, position, width, height, length, color)
  x = position.x
  y = position.y
  z = position.z

  # Set desired texture to be enabled while drawing following vertex data
  rlSetTexture(texture.id)

  # Vertex data transformation can be defined with the commented lines,
  # but in this example we calculate the transformed vertex data directly when calling rlVertex3f()
  #rlPushMatrix() do
    # NOTE: Transformation is applied in inverse order (scale -> rotate -> translate)
    #rlTranslatef(2.0, 0.0, 0.0)
    #rlRotatef(45, 0, 1, 0)
    #rlScalef(2.0, 2.0, 2.0)

  rlBegin(RL_QUADS) do
    rlColor4ub(color.r, color.g, color.b, color.a)
    # Front Face
    rlNormal3f(0.0, 0.0, 1.0)       # Normal Pointing Towards Viewer
    rlTexCoord2f(0.0, 0.0) ; rlVertex3f(x - width/2, y - height/2, z + length/2)  # Bottom Left Of The Texture and Quad
    rlTexCoord2f(1.0, 0.0) ; rlVertex3f(x + width/2, y - height/2, z + length/2)  # Bottom Right Of The Texture and Quad
    rlTexCoord2f(1.0, 1.0) ; rlVertex3f(x + width/2, y + height/2, z + length/2)  # Top Right Of The Texture and Quad
    rlTexCoord2f(0.0, 1.0) ; rlVertex3f(x - width/2, y + height/2, z + length/2)  # Top Left Of The Texture and Quad
    # Back Face
    rlNormal3f(0.0, 0.0, - 1.0)     # Normal Pointing Away From Viewer
    rlTexCoord2f(1.0, 0.0) ; rlVertex3f(x - width/2, y - height/2, z - length/2)  # Bottom Right Of The Texture and Quad
    rlTexCoord2f(1.0, 1.0) ; rlVertex3f(x - width/2, y + height/2, z - length/2)  # Top Right Of The Texture and Quad
    rlTexCoord2f(0.0, 1.0) ; rlVertex3f(x + width/2, y + height/2, z - length/2)  # Top Left Of The Texture and Quad
    rlTexCoord2f(0.0, 0.0) ; rlVertex3f(x + width/2, y - height/2, z - length/2)  # Bottom Left Of The Texture and Quad
    # Top Face
    rlNormal3f(0.0, 1.0, 0.0)       # Normal Pointing Up
    rlTexCoord2f(0.0, 1.0) ; rlVertex3f(x - width/2, y + height/2, z - length/2)  # Top Left Of The Texture and Quad
    rlTexCoord2f(0.0, 0.0) ; rlVertex3f(x - width/2, y + height/2, z + length/2)  # Bottom Left Of The Texture and Quad
    rlTexCoord2f(1.0, 0.0) ; rlVertex3f(x + width/2, y + height/2, z + length/2)  # Bottom Right Of The Texture and Quad
    rlTexCoord2f(1.0, 1.0) ; rlVertex3f(x + width/2, y + height/2, z - length/2)  # Top Right Of The Texture and Quad
    # Bottom Face
    rlNormal3f(0.0, - 1.0, 0.0)     # Normal Pointing Down
    rlTexCoord2f(1.0, 1.0) ; rlVertex3f(x - width/2, y - height/2, z - length/2)  # Top Right Of The Texture and Quad
    rlTexCoord2f(0.0, 1.0) ; rlVertex3f(x + width/2, y - height/2, z - length/2)  # Top Left Of The Texture and Quad
    rlTexCoord2f(0.0, 0.0) ; rlVertex3f(x + width/2, y - height/2, z + length/2)  # Bottom Left Of The Texture and Quad
    rlTexCoord2f(1.0, 0.0) ; rlVertex3f(x - width/2, y - height/2, z + length/2)  # Bottom Right Of The Texture and Quad
    # Right face
    rlNormal3f(1.0, 0.0, 0.0)       # Normal Pointing Right
    rlTexCoord2f(1.0, 0.0) ; rlVertex3f(x + width/2, y - height/2, z - length/2)  # Bottom Right Of The Texture and Quad
    rlTexCoord2f(1.0, 1.0) ; rlVertex3f(x + width/2, y + height/2, z - length/2)  # Top Right Of The Texture and Quad
    rlTexCoord2f(0.0, 1.0) ; rlVertex3f(x + width/2, y + height/2, z + length/2)  # Top Left Of The Texture and Quad
    rlTexCoord2f(0.0, 0.0) ; rlVertex3f(x + width/2, y - height/2, z + length/2)  # Bottom Left Of The Texture and Quad
    # Left Face
    rlNormal3f( - 1.0, 0.0, 0.0)    # Normal Pointing Left
    rlTexCoord2f(0.0, 0.0) ; rlVertex3f(x - width/2, y - height/2, z - length/2)  # Bottom Left Of The Texture and Quad
    rlTexCoord2f(1.0, 0.0) ; rlVertex3f(x - width/2, y - height/2, z + length/2)  # Bottom Right Of The Texture and Quad
    rlTexCoord2f(1.0, 1.0) ; rlVertex3f(x - width/2, y + height/2, z + length/2)  # Top Right Of The Texture and Quad
    rlTexCoord2f(0.0, 1.0) ; rlVertex3f(x - width/2, y + height/2, z - length/2)  # Top Left Of The Texture and Quad
  end
  #rlPopMatrix();

  rlSetTexture(0)
end

# Draw cube with texture piece applied to all faces
def drawCubeTextureRec(texture, source, position, width, height, length, color)
  x = position.x
  y = position.y
  z = position.z
  texWidth  = texture.width.to_f
  texHeight = texture.height.to_f

  # Set desired texture to be enabled while drawing following vertex data
  rlSetTexture(texture.id)

  # We calculate the normalized texture coordinates for the desired texture-source-rectangle
  # It means converting from (tex.width, tex.height) coordinates to [0.0f, 1.0f] equivalent
  rlBegin(RL_QUADS) do
    rlColor4ub(color.r, color.g, color.b, color.a)

    # Front face
    rlNormal3f(0.0, 0.0, 1.0)
    rlTexCoord2f(source.x/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x - width/2, y - height/2, z + length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x + width/2, y - height/2, z + length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, source.y/texHeight)
    rlVertex3f(x + width/2, y + height/2, z + length/2)
    rlTexCoord2f(source.x/texWidth, source.y/texHeight)
    rlVertex3f(x - width/2, y + height/2, z + length/2)

    # Back face
    rlNormal3f(0.0, 0.0, - 1.0)
    rlTexCoord2f((source.x + source.width)/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x - width/2, y - height/2, z - length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, source.y/texHeight)
    rlVertex3f(x - width/2, y + height/2, z - length/2)
    rlTexCoord2f(source.x/texWidth, source.y/texHeight)
    rlVertex3f(x + width/2, y + height/2, z - length/2)
    rlTexCoord2f(source.x/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x + width/2, y - height/2, z - length/2)

    # Top face
    rlNormal3f(0.0, 1.0, 0.0)
    rlTexCoord2f(source.x/texWidth, source.y/texHeight)
    rlVertex3f(x - width/2, y + height/2, z - length/2)
    rlTexCoord2f(source.x/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x - width/2, y + height/2, z + length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x + width/2, y + height/2, z + length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, source.y/texHeight)
    rlVertex3f(x + width/2, y + height/2, z - length/2)

    # Bottom face
    rlNormal3f(0.0, - 1.0, 0.0)
    rlTexCoord2f((source.x + source.width)/texWidth, source.y/texHeight)
    rlVertex3f(x - width/2, y - height/2, z - length/2)
    rlTexCoord2f(source.x/texWidth, source.y/texHeight)
    rlVertex3f(x + width/2, y - height/2, z - length/2)
    rlTexCoord2f(source.x/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x + width/2, y - height/2, z + length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x - width/2, y - height/2, z + length/2)

    # Right face
    rlNormal3f(1.0, 0.0, 0.0)
    rlTexCoord2f((source.x + source.width)/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x + width/2, y - height/2, z - length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, source.y/texHeight)
    rlVertex3f(x + width/2, y + height/2, z - length/2)
    rlTexCoord2f(source.x/texWidth, source.y/texHeight)
    rlVertex3f(x + width/2, y + height/2, z + length/2)
    rlTexCoord2f(source.x/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x + width/2, y - height/2, z + length/2)

    # Left face
    rlNormal3f( - 1.0, 0.0, 0.0)
    rlTexCoord2f(source.x/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x - width/2, y - height/2, z - length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, (source.y + source.height)/texHeight)
    rlVertex3f(x - width/2, y - height/2, z + length/2)
    rlTexCoord2f((source.x + source.width)/texWidth, source.y/texHeight)
    rlVertex3f(x - width/2, y + height/2, z + length/2)
    rlTexCoord2f(source.x/texWidth, source.y/texHeight)
    rlVertex3f(x - width/2, y + height/2, z - length/2)
  end

  rlSetTexture(0)
end


screenWidth  = 800
screenHeight = 450

InitWindow(screenWidth, screenHeight, "raylib [models] example - textured cube")

camera = Camera3D.new
camera.position   = Vector3.new  0.0, 10.0, 10.0
camera.target     = Vector3.new  0.0, 0.0, 0.0
camera.up         = Vector3.new  0.0, 1.0, 0.0
camera.fovy       = 45.0
camera.projection = CAMERA_PERSPECTIVE

texture = LoadTexture(File.join(RESOURCES_DIR, "cubicmap_atlas.png"))

SetTargetFPS(60)

until WindowShouldClose()
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    BeginMode3D(camera) do
      # Draw cube with an applied texture
      drawCubeTexture(texture, Vector3.new( -2.0, 2.0, 0.0 ), 2.0, 4.0, 2.0, WHITE)

      # Draw cube with an applied texture, but only a defined rectangle piece of the texture
      drawCubeTextureRec(texture, Rectangle.new( 0.0, texture.height/2.0, texture.width/2.0, texture.height/2.0 ),
                         Vector3.new( 2.0, 1.0, 0.0 ), 2.0, 2.0, 2.0, WHITE)

      DrawGrid(10, 1.0)
    end

    DrawFPS(10, 10)
  end
end

CloseWindow()
