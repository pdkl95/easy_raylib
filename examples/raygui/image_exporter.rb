#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path('../../../lib', __FILE__)
require 'raylib'

unless Raylib::BUILD_RAYGUI
  raise "This demo requires the easy_raylib gem to be built with raygui support. (rebuild WITHOUT '--disable-raygui')"
end

include Raylib

screenWidth = 800
screenHeight = 450

# Initialization
#---------------------------------------------------------------------------------------

InitWindow(screenWidth, screenHeight, "raygui - image exporter")

# GUI controls initialization
#----------------------------------------------------------------------------------
windowBoxRec = Rectangle.new(
  screenWidth/2 - 110,
  screenHeight/2 - 100,
  220,
  190
)
windowBoxActive = false
    
fileFormatActive = 0.to_mut
fileFormatTextList = [ "IMAGE (.png)", "DATA (.raw)", "CODE (.h)" ]

pixelFormatActive = 0.to_mut
pixelFormatTextList = [ "GRAYSCALE", "GRAY ALPHA", "R5G6B5", "R8G8B8", "R5G5B5A1", "R4G4B4A4", "R8G8B8A8" ]

textBoxEditMode = false
fileName = "untitled"
#--------------------------------------------------------------------------------------
    
image = Image.new
texture = Texture2D.new
    
imageLoaded = false
imageScale = 1.0
imageRec = Rectangle.new
    
btnExportPressed = false
    
SetTargetFPS(60)
#--------------------------------------------------------------------------------------


# Main game loop
until WindowShouldClose()  # Detect window close button or ESC key
  # Update
  #----------------------------------------------------------------------------------
  if IsFileDropped()
    droppedFiles = LoadDroppedFiles()

    if droppedFiles.count == 1
      imTemp = LoadImage(droppedFiles.paths[0])
                
      if imTemp.data != nil
        UnloadImage(image)
        image = imTemp
                    
        UnloadTexture(texture)
        texture = LoadTextureFromImage(image)
                    
        imageLoaded = true
        pixelFormatActive = (image.format - 1).to_mut
                    
        if texture.height > texture.width
          imageScale = (screenHeight - 100).to_f / texture.height.to_f
        else
          imageScale = (screenWidth - 100).to_f / texture.width
        end
      end
    end

    UnloadDroppedFiles(droppedFiles)
  end
    
  if btnExportPressed
    if imageLoaded
      ImageFormat(image, pixelFormatActive + 1)
                
      if fileFormatActive == 0        # PNG
        if (GetFileExtension(fileName) == nil) || (!IsFileExtension(fileName, ".png"))
          fileName = "#{fileName}.png"  # No extension provided
        end
        ExportImage(image, fileName)

      elsif fileFormatActive == 1   # RAW
        if (GetFileExtension(fileName) == nil) || (!IsFileExtension(fileName, ".raw"))
          fileName = "#{fileName}.raw"  # No extension provided
        end
        File.write(fileName, image.data, binmode: true)

      elsif fileFormatActive == 2   # CODE
        ExportImageAsCode(image, fileName)
      end
    end
            
    windowBoxActive = false
  end
        
  if imageLoaded
    imageScale += GetMouseWheelMove().to_f * 0.05   # Image scale control
    if imageScale <= 0.1
      imageScale = 0.1
    elsif imageScale >= 5
      imageScale = 5
    end

    imageRec = Rectangle.new(
      screenWidth/2 - image.width.to_f * imageScale / 2, 
      screenHeight/2 - image.height.to_f * imageScale / 2, 
      image.width * imageScale,
      image.height * imageScale
    )
  end
  #----------------------------------------------------------------------------------

  # Draw
  #----------------------------------------------------------------------------------
  BeginDrawing() do
    ClearBackground(RAYWHITE)

    if texture.id > 0
      DrawTextureEx(texture, Vector2.new( screenWidth/2 - texture.width.to_f * imageScale / 2, screenHeight / 2 - texture.height.to_f * imageScale / 2 ), 0.0, imageScale, WHITE)
                
      DrawRectangleLinesEx(imageRec, 1, CheckCollisionPointRec(GetMousePosition(), imageRec) ? RED : DARKGRAY)
      DrawText("SCALE: %.2f%%" % (imageScale * 100.0), 20, screenHeight - 40, 20, GetColor(GuiGetStyle(DEFAULT, LINE_COLOR)))
    else
      DrawText("DRAG & DROP YOUR IMAGE!", 350, 200, 10, DARKGRAY)
      GuiDisable()
    end
            
    if GuiButton(Rectangle.new( screenWidth - 170, screenHeight - 50, 150, 30 ), "Image Export")
      windowBoxActive = true
    end

    GuiEnable()

    # Draw window box: windowBoxName
    #-----------------------------------------------------------------------------
    if windowBoxActive
      DrawRectangle(0, 0, screenWidth, screenHeight, Fade(GetColor(GuiGetStyle(DEFAULT, BACKGROUND_COLOR)), 0.7))
      windowBoxActive = !GuiWindowBox(Rectangle.new( windowBoxRec.x, windowBoxRec.y, 220, 190 ), "Image Export Options")
            
      GuiLabel(Rectangle.new( windowBoxRec.x + 10, windowBoxRec.y + 35, 60, 25 ), "File format:")
      GuiComboBox(Rectangle.new( windowBoxRec.x + 80, windowBoxRec.y + 35, 130, 25 ), TextJoin(fileFormatTextList, 3, ";"), fileFormatActive)
      GuiLabel(Rectangle.new( windowBoxRec.x + 10, windowBoxRec.y + 70, 63, 25 ), "Pixel format:")
      GuiComboBox(Rectangle.new( windowBoxRec.x + 80, windowBoxRec.y + 70, 130, 25 ), TextJoin(pixelFormatTextList, 7, ";"), pixelFormatActive)
      GuiLabel(Rectangle.new( windowBoxRec.x + 10, windowBoxRec.y + 105, 50, 25 ), "File name:")
      if GuiTextBox(Rectangle.new( windowBoxRec.x + 80, windowBoxRec.y + 105, 130, 25 ), fileName, 64, textBoxEditMode)
        textBoxEditMode = !textBoxEditMode
      end

      btnExportPressed = GuiButton(Rectangle.new( windowBoxRec.x + 10, windowBoxRec.y + 145, 200, 30 ), "Export Image")
    else
      btnExportPressed = false
    end
            
    if btnExportPressed
      DrawText("Image exported!", 20, screenHeight - 20, 20, RED)
    end
    #-----------------------------------------------------------------------------
  end
  #----------------------------------------------------------------------------------
end

# De-Initialization
#--------------------------------------------------------------------------------------
UnloadImage(image)
UnloadTexture(texture)


CloseWindow()        # Close window and OpenGL context
#--------------------------------------------------------------------------------------
