---@meta

-- Auto-generated LuaCATS definitions for Lua Player Plus Vita (lpp-vita)
-- Source: https://github.com
---@enum CameraType
local CameraType = {
    INNER_CAM = 0,
    OUTER_CAM = 1,
}

---@enum CameraRes
local CameraRes = {
    VGA_RES = 0,
    QVGA_RES = 1,
    QQVGA_RES = 2,
    CIF_RES = 3,
    QCIF_RES = 4,
    PSP_RES = 5,
    NGP_RES = 6,
}

---@enum CameraAntiFlick
local CameraAntiFlick = {
    ANTIFLICKER_AUTO = 0,
    ANTIFLICKER_50HZ = 1,
    ANTIFLICKER_60HZ = 2,
}

---@enum CameraISO
local CameraISO = {
    ISO_AUTO = 0,
    ISO_100 = 1,
    ISO_200 = 2,
    ISO_400 = 3,
}

---@enum CameraWB
local CameraWB = {
    WB_AUTO = 0,
    WB_DAYLIGHT = 1,
    WB_CWF = 2,
    WB_SLSA = 3,
}

---@enum CameraBacklight
local CameraBacklight = {
    BACKLIGHT_OFF = 0,
    BACKLIGHT_ON = 1,
}

---@enum CameraNightmode
local CameraNightmode = {
    NIGHTMODE_OFF = 0,
    NIGHTMODE_LOW = 1,
    NIGHTMODE_MED = 2,
    NIGHTMODE_HIGH = 3,
}

---@enum CameraReverse
local CameraReverse = {
    REVERSE_OFF = 0,
    REVERSE_MIRROR = 1,
    REVERSE_FLIP = 2,
    REVERSE_BOTH = 3,
}

---@enum CameraEffect
local CameraEffect = {
    EFFECT_NONE = 0,
    EFFECT_NEGATIVE = 1,
    EFFECT_BLACKWHITE = 2,
    EFFECT_SEPIA = 3,
    EFFECT_BLUE = 4,
    EFFECT_RED = 5,
    EFFECT_GREEN = 6,
}

---Module that handles photo cameras hardware.
---@class Camera
Camera = {}

---Init camera hardware.
---**Usage example:**
---Note: <b>framerate</b> must be between 3 and 120.
---Note: <b>framerate</b> can be set to 120 only with \link CameraRes::QVGA_RES QVGA_RES\endlink,\link CameraRes::QQVGA_RES QQVGA_RES\endlink or \link CameraRes::CIF_RES CIF_RES\endlink as <b>resolution</b>.
---```lua
---Camera.init(INNER_CAM, VGA_RES, 30)
---```
---@param type_ CameraType - Camera to init.
---@param resolution CameraRes - Output resolution.
---@param framerate integer - Output framerate.
function Camera.init(type_, resolution, framerate) end

---Terminate camera hardware.
---**Usage example:**
---```lua
---Camera.term()
---```
function Camera.term() end

---Return current camera output as image.
---**Usage example:**
---Note: The returned image became invalid when Camera.term is called.
---```lua
---img = Camera.getOutput()
---```
---@return integer
function Camera.getOutput() end

---Set camera brightness.
---**Usage example:**
---Note: <b>value</b> must be between 0 and 255.
---```lua
---Camera.setBrightness(200)
---```
---@param value integer - Value to set.
function Camera.setBrightness(value) end

---Get current camera brightness.
---**Usage example:**
---```lua
---brightness = Camera.getBrightness()
---```
---@return integer The current camera brightness.
function Camera.getBrightness() end

---Set camera saturation.
---**Usage example:**
---Note: <b>value</b> must be between 0.0 and 4.0.
---```lua
---Camera.setSaturation(2.0)
---```
---@param value number - Value to set.
function Camera.setSaturation(value) end

---Get current camera saturation.
---**Usage example:**
---```lua
---saturation = Camera.getSaturation()
---```
---@return integer The current camera saturation.
function Camera.getSaturation() end

---Set camera sharpness percentage.
---**Usage example:**
---Note: <b>value</b> must be between 100 and 400.
---```lua
---Camera.setSharpness(100)
---```
---@param value integer - Value to set.
function Camera.setSharpness(value) end

---Get current camera sharpness.
---**Usage example:**
---```lua
---sharpness = Camera.getSharpness()
---```
---@return integer The current camera sharpness.
function Camera.getSharpness() end

---Set camera contrast.
---**Usage example:**
---Note: <b>value</b> must be between 0 and 255.
---```lua
---Camera.setContrast(200)
---```
---@param value integer - Value to set.
function Camera.setContrast(value) end

---Get current camera contrast.
---**Usage example:**
---```lua
---contrast = Camera.getBrightness()
---```
---@return integer The current camera contrast.
function Camera.getContrast() end

---Set camera reverse mode.
---**Usage example:**
---```lua
---Camera.setReverse(REVERSE_FLIP)
---```
---@param mode CameraReverse - Mode to set.
function Camera.setReverse(mode) end

---Get current camera reverse mode.
---**Usage example:**
---```lua
---mode = Camera.getReverse()
---```
---@return CameraReverse The current camera reverse mode.
function Camera.getReverse() end

---Set camera effect.
---**Usage example:**
---Note: <b>value</b> must be between 0 and 255.
---```lua
---Camera.setEffect(EFFECT_SEPIA)
---```
---@param effect CameraEffect - Effect to set.
function Camera.setEffect(effect) end

---Get current camera effect.
---**Usage example:**
---```lua
---effect = Camera.getEffect()
---```
---@return CameraEffect The current camera effect.
function Camera.getEffect() end

---Set camera zoom.
---**Usage example:**
---Note: <b>value</b> must be between 0 and 255.
---```lua
---Camera.setZoom(200)
---```
---@param value integer - Value to set.
function Camera.setZoom(value) end

---Get current camera zoom.
---**Usage example:**
---```lua
---zoom = Camera.getZoom()
---```
---@return integer The current camera zoom.
function Camera.getZoom() end

---Set camera antiflicker mode.
---**Usage example:**
---```lua
---Camera.setAntiFlicker(ANTIFLICKER_50HZ)
---```
---@param mode CameraAntiFlick - Mode to set.
function Camera.setAntiFlicker(mode) end

---Get current camera antiflicker mode.
---**Usage example:**
---```lua
---mode = Camera.getAntiflicker()
---```
---@return CameraAntiFlick The current camera antiflicker mode.
function Camera.getAntiFlicker() end

---Set camera ISO speed mode.
---**Usage example:**
---```lua
---Camera.setISO(ISO_AUTO)
---```
---@param mode CameraISO - Mode to set.
function Camera.setISO(mode) end

---Get current camera ISO speed mode.
---**Usage example:**
---```lua
---mode = Camera.getISO()
---```
---@return CameraISO The current camera ISO speed mode.
function Camera.getISO() end

---Set camera gain.
---**Usage example:**
---Note: <b>value</b> must be between 0 and 16.
---```lua
---Camera.setGain(5)
---```
---@param value integer - Value to set.
function Camera.setGain(value) end

---Get current camera gain.
---**Usage example:**
---```lua
---gain = Camera.getGain()
---```
---@return integer The current camera gain.
function Camera.getGain() end

---Set camera white balance mode.
---**Usage example:**
---```lua
---Camera.setWhiteBalance(WB_SLSA)
---```
---@param mode CameraWB - Mode to set.
function Camera.setWhiteBalance(mode) end

---Get current camera white balance mode.
---**Usage example:**
---```lua
---mode = Camera.getWhiteBalance()
---```
---@return CameraWB The current camera white balance mode.
function Camera.getWhiteBalance() end

---Set camera backlight mode.
---**Usage example:**
---```lua
---Camera.setBacklight(BACKLIGHT_ON)
---```
---@param mode CameraBacklight - Mode to set.
function Camera.setBacklight(mode) end

---Get current camera backlight mode.
---**Usage example:**
---```lua
---mode = Camera.getBacklight()
---```
---@return CameraBacklight The current camera backlight mode.
function Camera.getBacklight() end

---Set camera nightmode mode.
---**Usage example:**
---```lua
---Camera.setNightmode(NIGHTMODE_LOW)
---```
---@param mode CameraNightmode - Mode to set.
function Camera.setNightmode(mode) end

---Get current camera nightmode mode.
---**Usage example:**
---```lua
---mode = Camera.getNightmode()
---```
---@return CameraNightmode The current camera nightmode mode.
function Camera.getNightmode() end

---Module that handles colors and their management.
---@class Color
Color = {}

---Create a new color.
---**Usage example:**
---```lua
---my_color = Color.new(255, 200, 100, 255)
---```
---@param r integer - R channel value.
---@param g integer - G channel value.
---@param b integer - B channel value.
---@param a? integer - A channel value <B></B>.
---@return integer The combined RGBA color.
function Color.new(r, g, b, a) end

---Return the R channel value of a color.
---**Usage example:**
---```lua
---r = Color.getR(my_color)
---```
---@param clr integer - A color created with ::Color.new.
---@return integer The R channel value of the color.
function Color.getR(clr) end

---Return the G channel value of a color.
---**Usage example:**
---```lua
---g = Color.getG(my_color)
---```
---@param clr integer - A color created with ::Color.new.
---@return integer The G channel value of the color.
function Color.getG(clr) end

---Return the B channel value of a color.
---**Usage example:**
---```lua
---b = Color.getB(my_color)
---```
---@param clr integer - A color created with ::Color.new.
---@return integer The B channel value of the color.
function Color.getB(clr) end

---Return the A channel value of a color.
---**Usage example:**
---```lua
---a = Color.getA(my_color)
---```
---@param clr integer - A color created with ::Color.new.
---@return integer The A channel value of the color.
function Color.getA(clr) end

---@enum DevType
local DevType = {
    UNPAIRED_DEV = 0,
    VITA_DEV = 1,
    VIRTUAL_DEV = 2,
    DS3_DEV = 3,
    DS4_DEV = 4,
}

---@enum Ctrl
local Ctrl = {
    SCE_CTRL_UP = 0,
    SCE_CTRL_DOWN = 1,
    SCE_CTRL_LEFT = 2,
    SCE_CTRL_RIGHT = 3,
    SCE_CTRL_CROSS = 4,
    SCE_CTRL_CIRCLE = 5,
    SCE_CTRL_SQUARE = 6,
    SCE_CTRL_TRIANGLE = 7,
    SCE_CTRL_LTRIGGER = 8,
    SCE_CTRL_RTRIGGER = 9,
    SCE_CTRL_START = 10,
    SCE_CTRL_SELECT = 11,
    SCE_CTRL_POWER = 12,
    SCE_CTRL_VOLUP = 13,
    SCE_CTRL_VOLDOWN = 14,
    SCE_CTRL_PSBUTTON = 15,
}

---Module that handles physical user input systems.
---@class Controls
Controls = {}

---Read pressed buttons.
---**Usage example:**
---```lua
---pad = Controls.read()
---```
---@param port? integer - Device port to use <b></b>.
---@return integer Bitmask of the pressed buttons.
function Controls.read(port) end

---Read left analog state.
---**Usage example:**
---```lua
---x, y = Controls.readLeftAnalog()
---```
---@param port? integer - Device port to use <b></b>.
---@return integer X and Y values of left analog.
function Controls.readLeftAnalog(port) end

---Read right analog state.
---**Usage example:**
---```lua
---x, y = Controls.readRightAnalog()
---```
---@param port? integer - Device port to use <b></b>.
---@return integer X and Y values of right analog.
function Controls.readRightAnalog(port) end

---Read touchscreen state.
---**Usage example:**
---Note: A maximum of 6 different touch reports can be detected.
---```lua
---x1, y1, x2, y2 = Controls.readTouch()
---```
---@return integer Several sets of X and Y coordinates for every touch report.
function Controls.readTouch() end

---Read rearpad state.
---**Usage example:**
---Note: A maximum of 4 different touch reports can be detected.
---```lua
---x1, y1, x2, y2 = Controls.readRetroTouch()
---```
---@return integer Several sets of X and Y coordinates for every touch report.
function Controls.readRetroTouch() end

---Check if a button is pressed.
---**Usage example:**
---```lua
---pad = Controls.read()
---if Controls.check(pad, SCE_CTRL_CROSS) then
---pressed = true
---end
---```
---@param bitmask integer - A controls bitmask returned by Controls.read.
---@param value Ctrl - A control value to check.
---@return boolean true if pressed, false otherwise.
function Controls.check(bitmask, value) end

---Changes vibration intensity for Dualshock devices.
---**Usage example:**
---```lua
---Controls.rumble(0, 100, 100)
---```
---@param port integer - Device port to use.
---@param small integer - Intensity for small sensor.
---@param large integer - Intensity for large sensor.
function Controls.rumble(port, small, large) end

---Set lightbar color for Dualshock 4 devices.
---**Usage example:**
---```lua
---Controls.setLightbar(0, Color.new(255, 255, 255))
---```
---@param port integer - Device port to use.
---@param color integer - An RGBA color value (See ::Color).
function Controls.setLightbar(port, color) end

---Locks default PS button functionality.
---**Usage example:**
---```lua
---Controls.lockHomeButton()
---```
function Controls.lockHomeButton() end

---Unlocks default PS button functionality.
---**Usage example:**
---```lua
---Controls.lockHomeButton()
---```
function Controls.unlockHomeButton() end

---Get info about controllers.
---**Usage example:**
---```lua
---ctrl = Controls.getDeviceInfo()
---ctrl_type = ctrl[1].type
---```
---@return table A table showing info about the 5 available controllers (See the example above).
function Controls.getDeviceInfo() end

---Check if an headset is plugged in.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---if Controls.headsetStatus() then
---headset = true
---end
---```
---@return boolean true if plugged in, false otherwise.
function Controls.headsetStatus() end

---Return set controller enter button.
---**Usage example:**
---```lua
---pad = Controls.read()
---SCE_CTRL_CONFIRM = Controls.getEnterButton()
---if Controls.check(pad, SCE_CTRL_CONFIRM) then
---accepted = yes
---end
---```
---@return Ctrl \link Ctrl::SCE_CTRL_CROSS SCE_CTRL_CROSS\endlink or \link Ctrl::SCE_CTRL_CIRCLE SCE_CTRL_CIRCLE\endlink.
function Controls.getEnterButton() end

---Enable gyroscope sensor.
---**Usage example:**
---```lua
---Controls.enableGyro()
---```
function Controls.enableGyro() end

---Enable accelerometer sensor.
---**Usage example:**
---```lua
---Controls.enableAccel()
---```
function Controls.enableAccel() end

---Disable gyroscope sensor.
---**Usage example:**
---```lua
---Controls.disableGyro()
---```
function Controls.disableGyro() end

---Disable accelerometer sensor.
---**Usage example:**
---```lua
---Controls.disableAccel()
---```
function Controls.disableAccel() end

---Read gyroscope state.
---**Usage example:**
---```lua
---x, y, z = Controls.readGyro()
---```
---@return integer X, Y and Z value of gyroscope state.
function Controls.readGyro() end

---Read accelerometer state.
---**Usage example:**
---```lua
---x, y, z = Controls.readAccel()
---```
---@return integer X, Y and Z value of accelerometer state.
function Controls.readAccel() end

---Module that handles SQLite databases management.
---@class Database
Database = {}

---Open/Create an SQLite database.
---**Usage example:**
---Note: If the database doesn't exist, it's created using this function.
---```lua
---db = Database.open("ur0:shell/db/app.db")
---```
---@param filename string - Filename of the database to open.
---@return integer A valid database handle.
function Database.open(filename) end

---Close an opened database
---**Usage example:**
---```lua
---Database.close(db)
---```
---@param db integer - A valid database handle.
function Database.close(db) end

---Execute a query.
---**Usage example:**
---```lua
---results = Database.execQuery(db, "SELECT columnName FROM tableName")
---Graphics.debugPrint(0, 0, results[1].columnName, Color.new(255, 255, 255))
---```
---@param db integer - A valid database handle.
---@param query string - An SQL query to execute.
---@return table A table with the results of the executed query.
function Database.execQuery(db, query) end

---Module that handles font writing stuffs.
---@class Font
Font = {}

---Load a .ttf/.pgf/.pvf/.woff/.pfa/.pfb/.fnt/.bdf font file.
---**Usage example:**
---```lua
---fnt = Font.load("app0:/font.ttf")
---```
---@param filename string - The name of the font file
---@return integer A valid font ID.
function Font.load(filename) end

---Unload a loaded font.
---**Usage example:**
---```lua
---Font.unload(fnt)
---```
---@param font integer - A valid font loaded with Font.load.
function Font.unload(font) end

---Set font size for drawing.
---**Usage example:**
---```lua
---Font.setPixelSizes(fnt, 20)
---```
---@param font integer - A valid font loaded with Font.load.
---@param size integer - Size to set for Font.print calls in pixels.
function Font.setPixelSizes(font, size) end

---Calculate width for a given text and a given font.
---**Usage example:**
---```lua
---width = Font.getTextWidth(fnt, "Hello World")
---```
---@param font integer - A valid font loaded with Font.load.
---@param text string - Text to calculate width of.
---@return integer The text width in pixels.
function Font.getTextWidth(font, text) end

---Calculate height for a given text and a given font.
---**Usage example:**
---```lua
---width = Font.getTextHeight(fnt, "Hello World")
---```
---@param font integer - A valid font loaded with Font.load.
---@param text string - Text to calculate width of.
---@return integer The text height in pixels.
function Font.getTextHeight(font, text) end

---Print a text on screen using a font.
---**Usage example:**
---```lua
---Font.print(fnt, 5, 10, "Hello World", Color.new(255, 255, 255))
---```
---@param font integer - A valid font loaded with Font.load.
---@param x number - X starting coordinate for the print.
---@param y number - Y starting coordinate for the print.
---@param text string - Text to print.
---@param color integer - Color of the text (See ::Color).
function Font.print(font, x, y, text, color) end

---@enum ImageFilter
local ImageFilter = {
    FILTER_POINT = 0,
    FILTER_LINEAR = 1,
}

---@enum MemType
local MemType = {
    MEM_VRAM = 0,
    MEM_PHYCONT_RAM = 1,
    MEM_RAM = 2,
}

---Module that handles 2D rendering.
---@class Graphics
Graphics = {}

---Create an empty image.
---**Usage example:**
---```lua
---img = Graphics.createImage(Color.new(25, 200, 120))
---```
---@param width integer - Image width.
---@param height integer - Image height.
---@param color? integer - A valid color (See ::Color) <b></b>.
---@param type_? MemType - Memory type to use for the image <b></b>.
---@return integer A valid image ID.
function Graphics.createImage(width, height, color, type_) end

---Print a text on screen using system font.
---**Usage example:**
---```lua
---Graphics.debugPrint(10, 10, "Hello World", Color.new(255, 255, 255))
---```
---@param x number - X coordinate of the text position in pixels.
---@param y number - Y coordinate of the text position in pixels.
---@param text string - Text to print.
---@param color integer - A valid color (See ::Color).
function Graphics.debugPrint(x, y, text, color) end

---Draw an image.
---**Usage example:**
---```lua
---Graphics.drawImage(50, 100, img)
---```
---@param x number - X coordinate of the image in pixels.
---@param y number - Y coordinate of the image in pixels.
---@param img integer - A valid image ID.
---@param color? integer - Image tint color (See ::Color) <b></b>.
function Graphics.drawImage(x, y, img, color) end

---Draw an image with several effects.
---**Usage example:**
---```lua
---Graphics.drawImageExtended(50, 100, img, 20, 20, 100, 100, 1.0, 0.5, 0.5)
---```
---@param x number - X coordinate of the image in pixels.
---@param y number - Y coordinate of the image in pixels.
---@param img integer - A valid image ID.
---@param x_start integer - Image X coordinate for the partial drawing.
---@param y_start integer - Image Y coordinate for the partial drawing.
---@param width number - Partial drawing width.
---@param height number - Partial drawing height.
---@param rad number - Rotation radius.
---@param x_scale number - Scale value for X parameter.
---@param y_scale number - Scale value for Y parameter.
---@param color? integer - Image tint color (See ::Color) <b></b>.
function Graphics.drawImageExtended(x, y, img, x_start, y_start, width, height, rad, x_scale, y_scale, color) end

---Draw a line.
---**Usage example:**
---```lua
---Graphics.drawLine(10, 25, 100, 250, Color.new(25, 200, 120))
---```
---@param x1 number - Starting X coordinate of the line in pixels.
---@param x2 number - Ending X coordinate of the line in pixels.
---@param y1 number - Starting Y coordinate of the line in pixels.
---@param y2 number - Ending Y coordinate of the line in pixels.
---@param color integer - A valid color (See ::Color).
function Graphics.drawLine(x1, x2, y1, y2, color) end

---Draw a part of an image.
---**Usage example:**
---```lua
---Graphics.drawPartialImage(50, 100, img, 20, 20, 100, 100)
---```
---@param x number - X coordinate of the image in pixels.
---@param y number - Y coordinate of the image in pixels.
---@param img integer - A valid image ID.
---@param x_start integer - Image X coordinate for the partial drawing.
---@param y_start integer - Image Y coordinate for the partial drawing.
---@param width number - Partial drawing width.
---@param height number - Partial drawing height.
---@param color? integer - Image tint color (See ::Color) <b></b>.
function Graphics.drawPartialImage(x, y, img, x_start, y_start, width, height, color) end

---Draw a pixel.
---**Usage example:**
---Note: If <b>image</b> is not provided, pixel will be drawn on screen.
---```lua
---Graphics.drawPixel(5, 5, Color.new(15, 255, 200))
---```
---@param x number - X coordinate of the pixel position in pixels.
---@param y number - Y coordinate of the pixel position in pixels.
---@param color integer - A valid color (See ::Color).
---@param image? integer - Image to draw on <b></b>.
function Graphics.drawPixel(x, y, color, image) end

---Draw a rotated image.
---**Usage example:**
---```lua
---Graphics.drawRotateImage(50, 100, img, 1.0)
---```
---@param x number - X coordinate of the image in pixels.
---@param y number - Y coordinate of the image in pixels.
---@param img integer - A valid image ID.
---@param rad number - Rotation radius.
---@param color? integer - Image tint color (See ::Color) <b></b>.
function Graphics.drawRotateImage(x, y, img, rad, color) end

---Draw a scaled image.
---**Usage example:**
---```lua
---Graphics.drawScaleImage(50, 100, img, 0.5, 0.5)
---```
---@param x number - X coordinate of the image in pixels.
---@param y number - Y coordinate of the image in pixels.
---@param img integer - A valid image ID.
---@param x_scale number - Scale value for X parameter.
---@param y_scale number - Scale value for Y parameter.
---@param color? integer - Image tint color (See ::Color) <b></b>.
function Graphics.drawScaleImage(x, y, img, x_scale, y_scale, color) end

---Draw a circle.
---**Usage example:**
---```lua
---Graphics.fillCircle(10, 25, 1.0, Color.new(25, 200, 120))
---```
---@param x number - X coordinate of the circle in pixels.
---@param y number - Y coordinate of the circle in pixels.
---@param rad number - Radius size of the circle.
---@param color integer - A valid color (See ::Color).
function Graphics.fillCircle(x, y, rad, color) end

---Draw an empty rectangle.
---**Usage example:**
---```lua
---Graphics.fillEmptyRect(10, 25, 100, 250, Color.new(25, 200, 120))
---```
---@param x1 number - Starting X coordinate of the rectangle in pixels.
---@param x2 number - Ending X coordinate of the rectangle in pixels.
---@param y1 number - Starting Y coordinate of the rectangle in pixels.
---@param y2 number - Ending Y coordinate of the rectangle in pixels.
---@param color integer - A valid color (See ::Color).
function Graphics.fillEmptyRect(x1, x2, y1, y2, color) end

---Draw a rectangle.
---**Usage example:**
---```lua
---Graphics.fillRect(10, 25, 100, 250, Color.new(25, 200, 120))
---```
---@param x1 number - Starting X coordinate of the rectangle in pixels.
---@param x2 number - Ending X coordinate of the rectangle in pixels.
---@param y1 number - Starting Y coordinate of the rectangle in pixels.
---@param y2 number - Ending Y coordinate of the rectangle in pixels.
---@param color integer - A valid color (See ::Color).
function Graphics.fillRect(x1, x2, y1, y2, color) end

---Free a loaded image.
---**Usage example:**
---```lua
---Graphics.freeImage(img)
---```
---@param img integer - A valid image ID.
function Graphics.freeImage(img) end

---Gets the number of frames of a loaded animated image.
---**Usage example:**
---```lua
---img = Graphics.loadAnimatedImage("app0:/image.gif")
---frames = Graphics.getImageFramesNum(img)
---```
---@param img integer - A valid image ID.
---@return integer The number of frames for the given image.
function Graphics.getImageFramesNum(img) end

---Get an image height.
---**Usage example:**
---```lua
---height = Graphics.getImageHeight(img)
---```
---@param img integer - A valid image ID.
---@return integer The image height in pixels.
function Graphics.getImageHeight(img) end

---Get an image width.
---**Usage example:**
---```lua
---width = Graphics.getImageWidth(img)
---```
---@param img integer - A valid image ID.
---@return integer The image width in pixels.
function Graphics.getImageWidth(img) end

---Get a pixel color from a loaded image.
---**Usage example:**
---```lua
---pixel_color = Graphics.getPixel(5, 25, img)
---```
---@param x integer - X coordinate of the pixel.
---@param y integer - Y coordinate of the pixel.
---@param img integer - A valid image ID.
---@return integer The pixel color value (See ::Color).
function Graphics.getPixel(x, y, img) end

---Initialize drawing phase.
---**Usage example:**
---```lua
---Graphics.initBlend()
---```
function Graphics.initBlend() end

---Initialize a rescaler.
---**Usage example:**
---```lua
---Graphics.initRescaler(0, 0, 2.0, 2.0)
---```
---@param x integer - X coordinate of the rescaler output.
---@param y integer - Y coordinate of the rescaler output.
---@param x_scale number - Scale value for X parameter.
---@param y_scale number - Scale value for Y parameter.
function Graphics.initRescaler(x, y, x_scale, y_scale) end

---Load a .gif animated image.
---**Usage example:**
---```lua
---img = Graphics.loadAnimatedImage("app0:/image.gif")
---```
---@param filename string - Name of the file to open.
---@return integer A valid image ID.
function Graphics.loadAnimatedImage(filename) end

---Load a .png/.jpg/.bmp image.
---**Usage example:**
---```lua
---img = Graphics.loadImage("app0:/image.jpg")
---```
---@param filename string - Name of the file to open.
---@param type_? MemType - Memory type to use for the image <b></b>.
---@return integer A valid image ID.
function Graphics.loadImage(filename, type_) end

---Load a .png/.jpg/.bmp image (asynchronous).
---**Usage example:**
---```lua
---Graphics.loadImageAsync("app0:/image.jpg")
---while System.getAsyncState() == 0 do
---end
---img = System.getAsyncResult()
---```
---@param filename string - Name of the file to open.
function Graphics.loadImageAsync(filename) end

---Copies pixels to a loaded image.
---**Usage example:**
---```lua
---Graphics.overloadImage(0, 32 * 32 * 4, pixels, image)
---```
---@param image integer - Image to copies pixels onto.
---@param offset integer - Offset in bytes to which to copies pixels.
---@param size integer - Size in bytes of the pixels to copy.
---@param data string - Pixels to copy.
function Graphics.overloadImage(image, offset, size, data) end

---Save a loaded image to a .png/.bmp image.
---**Usage example:**
---Note: <b>FORMAT_JPG</b> is not supported.
---```lua
---Graphics.saveImage(img, "ux0:/data/image.png", FORMAT_PNG)
---```
---@param img integer - A valid image ID.
---@param filename string - The filename of the screenshot output.
---@param format? integer - The format to use for the output file <b></b>.
function Graphics.saveImage(img, filename, format) end

---Set filters to use for a given image.
---**Usage example:**
---```lua
---Graphics.setImageFilters(img, FILTER_LINEAR, FILTER_LINEAR)
---```
---@param img integer - A valid image ID.
---@param min_filter ImageFilter - Min filter to use.
---@param mag_filter ImageFilter - Mag filter to use.
function Graphics.setImageFilters(img, min_filter, mag_filter) end

---Set current active frame for a loaded animated image.
---**Usage example:**
---```lua
---img = Graphics.loadAnimatedImage("app0:/image.gif")
---Graphics.setImageFrame(img, 8)
---```
---@param img integer - A valid image ID.
---@param frame integer - The frame to set as active.
function Graphics.setImageFrame(img, frame) end

---Terminate drawing phase.
---**Usage example:**
---```lua
---Graphics.termBlend()
---```
function Graphics.termBlend() end

---Terminate a rescaler.
---**Usage example:**
---```lua
---Graphics.termRescaler()
---```
function Graphics.termRescaler() end

---@enum GuiTheme
local GuiTheme = {
    DARK_THEME = 0,
    LIGHT_THEME = 1,
    CLASSIC_THEME = 2,
}

---@enum WinFlags
local WinFlags = {
    FLAG_NONE = 0,
    FLAG_NO_COLLAPSE = 1,
    FLAG_NO_MOVE = 2,
    FLAG_NO_RESIZE = 3,
    FLAG_NO_SCROLLBAR = 4,
    FLAG_NO_TITLEBAR = 5,
    FLAG_HORIZONTAL_SCROLLBAR = 6,
}

---@enum ConfigMode
local ConfigMode = {
    SET_ONCE = 0,
    SET_ALWAYS = 1,
}

---Module that handles 2D GUI development through dear ImGui wrapper.
---@class Gui
Gui = {}

---Init Gui sub-system.
---**Usage example:**
---```lua
---Gui.init()
---```
function Gui.init() end

---Terminate Gui sub-system.
---**Usage example:**
---```lua
---Gui.term()
---```
function Gui.term() end

---Init Gui drawing phase.
---**Usage example:**
---```lua
---Gui.initBlend()
---```
function Gui.initBlend() end

---Terminate Gui drawing phase.
---**Usage example:**
---```lua
---Gui.termBlend()
---```
function Gui.termBlend() end

---Change theme for the running Gui.
---**Usage example:**
---```lua
---Gui.setTheme(DARK_THEME)
---```
---@param theme GuiTheme - The theme to set.
function Gui.setTheme(theme) end

---Change input mode for the running Gui.
---**Usage example:**
---```lua
---Gui.setInputMode(true, false, true, true)
---```
---@param use_touch boolean - Enable front touch usage for cursor movement.
---@param use_rear boolean - Enable rearpad touch usage for cursor movement.
---@param use_buttons boolean - Enable buttons usage for cursor movement.
---@param indirect_touch boolean - If enabled, cursor is moved by dragging it. If disabled, cursor jumps to the touched location.
function Gui.setInputMode(use_touch, use_rear, use_buttons, indirect_touch) end

---Init screen menubar.
---**Usage example:**
---```lua
---if Gui.initMainMenubar() then
---Gui.termMainMenubar()
---end
---```
---@return boolean true if the menubar is opened, false otherwise.
function Gui.initMainMenubar() end

---Terminate screen menubar.
---**Usage example:**
---```lua
---if Gui.initMainMenubar() then
---Gui.termMainMenubar()
---end
---```
function Gui.termMainMenubar() end

---Init a menu.
---**Usage example:**
---```lua
---if Gui.initMenu("My Menu") then
---Gui.termMenu()
---end
---```
---@param label string - The label to show.
---@param enabled? boolean - The menu status to set <b></b>.
---@return boolean true if the menu is opened, false otherwise.
function Gui.initMenu(label, enabled) end

---Terminate a menu.
---**Usage example:**
---```lua
---if Gui.initMenu() then
---Gui.termMenu()
---end
---```
function Gui.termMenu() end

---Draw a menu item.
---**Usage example:**
---```lua
---if Gui.drawMenuItem("Feature", is_enabled) then
---is_enabled = true
---end
---```
---@param label string - The label to show.
---@param selected? boolean - The item checked status <b></b>.
---@param enabled? boolean - The item status to set <b></b>.
---@return boolean true if clicked, false otherwise.
function Gui.drawMenuItem(label, selected, enabled) end

---Draw a text.
---**Usage example:**
---```lua
---Gui.drawText("Hello World", Color.new(255, 255, 0))
---```
---@param label string - The label to show.
---@param color? integer - A valid color (See ::Color) <b></b>.
function Gui.drawText(label, color) end

---Calculate a text size.
---**Usage example:**
---```lua
---w, h = Gui.getTextSize("Hello World")
---end
---```
---@param text string - The text to calculate the size about.
---@return integer The size of the text in pixels.
function Gui.getTextSize(text) end

---Draw a greyed out text.
---**Usage example:**
---```lua
---Gui.drawDisabledText("Hello World")
---```
---@param label string - The label to show.
function Gui.drawDisabledText(label) end

---Draw a text with automatic newlines to fit the window.
---**Usage example:**
---```lua
---Gui.drawWrappedText("Hello World")
---```
---@param label string - The label to show.
function Gui.drawWrappedText(label) end

---Draw a button.
---**Usage example:**
---```lua
---if Gui.drawButton("Exit") then
---System.exit()
---end
---```
---@param label string - The label to show.
---@param width? number - The width of the button <b></b>.
---@param height? number - The height of the button <b></b>.
---@return boolean true if the button has been clicked, false otherwise.
function Gui.drawButton(label, width, height) end

---Draw a small button.
---**Usage example:**
---```lua
---if Gui.drawSmallButton("Exit") then
---System.exit()
---end
---```
---@param label string - The label to show.
---@return boolean true if the button has been clicked, false otherwise.
function Gui.drawSmallButton(label) end

---Draw a checkbox.
---**Usage example:**
---```lua
---is_checked = Gui.drawCheckbox("Check", is_checked)
---```
---@param label string - The label to show.
---@param status boolean - The initial checked status of the checkbox.
---@return boolean true if the checkbox is checked, false otherwise.
function Gui.drawCheckbox(label, status) end

---Draw a radiobutton.
---**Usage example:**
---```lua
---is_checked = Gui.drawRadiobutton("Check", is_checked)
---```
---@param label string - The label to show.
---@param status boolean - The initial checked status of the radiobutton.
---@return boolean true if the radiobutton is checked, false otherwise.
function Gui.drawRadioButton(label, status) end

---Make next element be drawn on current line.
---**Usage example:**
---```lua
---Gui.resetLine()
---```
function Gui.resetLine() end

---Init a window.
---**Usage example:**
---```lua
---Gui.initWindow("Window", FLAG_NO_MOVE + FLAG_NO_RESIZE + FLAG_NO_TITLEBAR + FLAG_NO_COLLAPSE)
---```
---@param label string - The label to show.
---@param flags WinFlags - The flags to use with the window.
function Gui.initWindow(label, flags) end

---Terminate a window.
---**Usage example:**
---```lua
---Gui.termWindow()
---```
function Gui.termWindow() end

---Set next window position.
---**Usage example:**
---```lua
---Gui.setWindowPos(100, 100, SET_ALWAYS)
---```
---@param x number - X coordinate of the window position in pixels.
---@param y number - Y coordinate of the window position in pixels.
---@param mode ConfigMode - A mode to use for the function.
function Gui.setWindowPos(x, y, mode) end

---Set next window size.
---**Usage example:**
---```lua
---Gui.setWindowSize(100, 100, SET_ALWAYS)
---```
---@param w number -Width of the window in pixels.
---@param h number - Height of the window in pixels.
---@param mode ConfigMode - A mode to use for the function.
function Gui.setWindowSize(w, h, mode) end

---Draw a separator.
---**Usage example:**
---```lua
---Gui.drawSeparator()
---```
function Gui.drawSeparator() end

---Draw a tooltip when cursor hover on the previous item.
---**Usage example:**
---```lua
---Gui.drawText("Text")
---Gui.drawTooltip("This is a textbox")
---```
---@param label string - The label to show.
function Gui.drawTooltip(label) end

---Draw a slider with variable amount of values.
---**Usage example:**
---```lua
---slider_val = Gui.drawSlider("A slider", 0, 100, slider_val)
---```
---@param label string - The label to show.
---@param val_min number - The minimum value settable through the slider.
---@param val_max number - The maximum value settable through the slider.
---@param val1 number - The first value to handle with the slider.
---@param val2? number - The second value to handle with the slider <b></b>.
---@param val3? number - The third value to handle with the slider <b></b>.
---@param val4? number - The forth value to handle with the slider <b></b>.
---@return integer The updated values after the frame execution.
function Gui.drawSlider(label, val_min, val_max, val1, val2, val3, val4) end

---Draw a slider with variable amount of integer values.
---**Usage example:**
---```lua
---slider_val = Gui.drawIntSlider("A int slider", 0, 100, slider_val)
---```
---@param label string - The label to show.
---@param val_min integer - The minimum value settable through the slider.
---@param val_max integer - The maximum value settable through the slider.
---@param val1 integer - The first value to handle with the slider.
---@param val2? integer - The second value to handle with the slider <b></b>.
---@param val3? integer - The third value to handle with the slider <b></b>.
---@param val4? integer - The forth value to handle with the slider <b></b>.
---@return integer The updated values after the frame execution.
function Gui.drawIntSlider(label, val_min, val_max, val1, val2, val3, val4) end

---Draw a combobox.
---**Usage example:**
---```lua
---elems = {"Element 1", "Element 2", "Element 3", "Element 4"}
---combo_idx = Gui.drawComboBox("##combo", combo_idx, elems)
---end
---```
---@param label string - The label to show.
---@param index integer - The currently selected element.
---@param elements table - The elements to use for the combobox.
---@return integer The updated selected element.
function Gui.drawComboBox(label, index, elements) end

---Draw a listbox.
---**Usage example:**
---```lua
---elems = {"Element 1", "Element 2", "Element 3", "Element 4"}
---list_idx = Gui.drawListBox("##list", list_idx, elems)
---end
---```
---@param label string - The label to show.
---@param index integer - The currently selected element.
---@param elements table - The elements to use for the combobox.
---@return integer The updated selected element.
function Gui.drawListBox(label, index, elements) end

---Draw a color picker.
---**Usage example:**
---```lua
---color = Color.new(255, 127, 65)
---color = Gui.drawColorPicker("##color_picker", color)
---end
---```
---@param label string - The label to show.
---@param color integer - The currently picked color (See ::Color)
---@param alpha? boolean - If true, alpha value will be pickable, not otherwise. <b></b>.
---@return integer The updated picked color.
function Gui.drawColorPicker(label, color, alpha) end

---Draw a progressbar.
---**Usage example:**
---```lua
---Gui.drawProgressbar(0.25, 200, 0)
---end
---```
---@param fraction number - Progress value to show in 0.0 - 1.0 range.
---@param w? number - Width of the element in pixels <b></b>.
---@param h? number - Height of the element in pixels <b></b>.
function Gui.drawProgressbar(fraction, w, h) end

---Draw an image in the Gui subsystem.
---**Usage example:**
---```lua
---icon = Graphics.loadImage("app0:/icon.png")
---Gui.drawImage(icon, 32, 32, 0, 0, 20, 20)
---```
---@param img integer - A valid image ID.
---@param width? number - Width in pixels of the widget <b></b>.
---@param height? number - Height in pixels of the widget <b></b>.
---@param img_x? number - Source image X coordinate <b></b>.
---@param img_y? number - Source image Y coordinate <b></b>.
---@param img_w? number - Source image width <b></b>.
---@param img_h? number - Source image height <b></b>.
---@param color? integer - Image tint color (See ::Color) <b></b>.
function Gui.drawImage(img, width, height, img_x, img_y, img_w, img_h, color) end

---Set next widget position.
---**Usage example:**
---```lua
---Gui.setWidgetPos(300, 200)
---Gui.drawText("Hello World")
---end
---```
---@param x number - X coordinate in pixels.
---@param y number - Y coordinate in pixels.
function Gui.setWidgetPos(x, y) end

---Set next widgets width.
---**Usage example:**
---```lua
---Gui.setWidgetWidth(400)
---color = Color.new(255, 255, 255)
---color = Gui.drawColorPicker("##color_picker", color)
---end
---```
---@param w number - Width of the element in pixels.
function Gui.setWidgetWidth(w) end

---Reset next widgets width to original values.
---**Usage example:**
---```lua
---Gui.resetWidgetWidth()
---color = Color.new(255, 255, 255)
---color = Gui.drawColorPicker("##color_picker", color)
---end
---```
function Gui.resetWidgetWidth() end

---@enum KeyMode
local KeyMode = {
    MODE_TEXT = 0,
    MODE_PASSWORD = 1,
}

---@enum KeyType
local KeyType = {
    TYPE_DEFAULT = 0,
    TYPE_LATIN = 1,
    TYPE_NUMBER = 2,
    TYPE_NUMBER_EXT = 3,
}

---@enum KeyOption
local KeyOption = {
    OPT_MULTILINE = 0,
    OPT_NO_AUTOCAP = 1,
    OPT_NO_ASSISTANCE = 2,
}

---Module that handles system keyboard.
---@class Keyboard
Keyboard = {}

---Start a keyboard instance.
---**Usage example:**
---```lua
---Keyboard.start("Insert a text", "Text", 512, TYPE_DEFAULT, MODE_TEXT, OPT_MULTILINE + OPT_NO_AUTOCAP)
---```
---@param title string - The keyboard title.
---@param text string - The keyboard initial text.
---@param length? integer - The text maximum length <b></b>.
---@param type_? KeyType - The keyboard type <b></b>.
---@param mode? KeyMode - The keyboard mode <b></b>.
---@param opt? KeyOption - Optional keyboard features to use <b></b>.
function Keyboard.start(title, text, length, type_, mode, opt) end

---Get keyboard state.
---**Usage example:**
---```lua
---state = Keyboard.getState()
---```
---@return integer Current state of the system keyboard instance.
function Keyboard.getState() end

---Get keyboard user input.
---**Usage example:**
---```lua
---if Keyboard.getState() == FINISHED then
---result_text = Keyboard.getInput()
---end
---```
---@return string The text entered by the user.
function Keyboard.getInput() end

---Close current system keyboard instance.
---**Usage example:**
---```lua
---Keyboard.clear()
---```
function Keyboard.clear() end

---Module that handles microphone.
---@class Mic
Mic = {}

---Start a microphone recording phase.
---**Usage example:**
---Note: <b>samplerate</b> must be a multiple of 16000.
---```lua
---Mic.start(5, 32000)
---```
---@param time integer - The time to record in seconds.
---@param samplerate integer - The samplerate of the output in Hz.
---@return integer
function Mic.start(time, samplerate) end

---Stop microphone recording and save result.
---**Usage example:**
---Note: The resulting file will always be a mono WAV file.
---```lua
---Mic.stop("ux0:/data/record.wav")
---```
---@param filename string - The filename of the resulting WAV file.
function Mic.stop(filename) end

---Pause microphone recording.
---**Usage example:**
---```lua
---Mic.pause()
---```
function Mic.pause() end

---Resume microphone recording.
---**Usage example:**
---```lua
---Mic.resume()
---```
function Mic.resume() end

---Check if the microphone is recording.
---**Usage example:**
---```lua
---if Mic.isRecording() then
---Mic.pause()
---end
---```
---@return boolean true if recording, false otherwise.
function Mic.isRecording() end

---@enum HTTPMethod
local HTTPMethod = {
    GET_METHOD = 0,
    POST_METHOD = 1,
    HEAD_METHOD = 2,
    OPTIONS_METHOD = 3,
    PUT_METHOD = 4,
    DELETE_METHOD = 5,
    TRACE_METHOD = 6,
    CONNECT_METHOD = 7,
}

---Module that handles network and online features.
---@class Network
Network = {}

---Initialize network system.
---**Usage example:**
---```lua
---Network.init()
---```
function Network.init() end

---Terminate network system.
---**Usage example:**
---```lua
---Network.term()
---```
function Network.term() end

---Initialize debug FTP.
---**Usage example:**
---```lua
---Network.initFTP()
---```
function Network.initFTP() end

---Terminate debug FTP.
---**Usage example:**
---```lua
---Network.termFTP()
---```
function Network.termFTP() end

---Get console IP address.
---**Usage example:**
---```lua
---ip_addr = Network.getIPAddress()
---```
---@return string The IP Address of the console.
function Network.getIPAddress() end

---Get console Mac address.
---**Usage example:**
---```lua
---mac_addr = Network.getMacAddress()
---```
---@return string The Mac Address of the console.
function Network.getMacAddress() end

---Check if WiFi is available.
---**Usage example:**
---```lua
---if Network.isWifiEnabled() then
---Network.downloadFile("http://www.website.com/file.zip", "ux0:/data/file.zip")
---end
---```
---@return boolean true if available, false otherwise.
function Network.isWifiEnabled() end

---Get WiFi strength level.
---**Usage example:**
---```lua
---wifi_lv = Network.getWifiLevel()
---```
---@return integer The WiFi strength level percentage.
function Network.getWifiLevel() end

---Download a file via HTTP protocol (synchronous).
---**Usage example:**
---Note: <b>postdata</b> will work only with <b>method</b> set to \link HTTPMethod::POST_METHOD POST_METHOD\endlink.
---Note: If not specified, \link HTTPMethod::GET_METHOD GET_METHOD\endlink is used as default.
---```lua
---Network.downloadFile("http://www.website.com/file.zip", "ux0:/data/file.zip")
---```
---@param url string - The url from where to download the file.
---@param file string - Filename where to save the downloaded file.
---@param useragent? string - Custom useragent to use <b></b>.
---@param method? HTTPMethod - Method to use to perform the HTTP request <b></b>.
---@param postdata? string - POST data to send with the HTTP request <b></b>.
function Network.downloadFile(url, file, useragent, method, postdata) end

---Download a file via HTTP protocol (asynchronous).
---**Usage example:**
---Note: <b>postdata</b> will work only with <b>method</b> set to \link HTTPMethod::POST_METHOD POST_METHOD\endlink.
---Note: If not specified, \link HTTPMethod::GET_METHOD GET_METHOD\endlink is used as default.
---```lua
---Network.downloadFileAsync("http://www.website.com/file.zip", "ux0:/data/file.zip")
---```
---@param url string - The url from where to download the file.
---@param file string - Filename where to save the downloaded file.
---@param useragent? string - Custom useragent to use <b></b>.
---@param method? HTTPMethod - Method to use to perform the HTTP request <b></b>.
---@param postdata? string - POST data to send with the HTTP request <b></b>.
function Network.downloadFileAsync(url, file, useragent, method, postdata) end

---Get an HTTP request result (synchronous).
---**Usage example:**
---Note: <b>postdata</b> will work only with <b>method</b> set to \link HTTPMethod::POST_METHOD POST_METHOD\endlink.
---Note: If not specified, \link HTTPMethod::GET_METHOD GET_METHOD\endlink is used as default.
---```lua
---result = Network.requestString("http://www.website.com/file.txt")
---```
---@param url string - The url where to send the HTTP request.
---@param useragent? string - Custom useragent to use <b></b>.
---@param method? HTTPMethod - Method to use to perform the HTTP request <b></b>.
---@param postdata? string - POST data to send with the HTTP request <b></b>.
---@return string The HTTP request result.
function Network.requestString(url, useragent, method, postdata) end

---Get an HTTP request result (asynchronous).
---**Usage example:**
---Note: <b>postdata</b> will work only with <b>method</b> set to \link HTTPMethod::POST_METHOD POST_METHOD\endlink.
---Note: If not specified, \link HTTPMethod::GET_METHOD GET_METHOD\endlink is used as default.
---```lua
---Network.requestStringAsync("http://www.website.com/file.txt")
---```
---@param url string - The url where to send the HTTP request.
---@param useragent? string - Custom useragent to use <b></b>.
---@param method? HTTPMethod - Method to use to perform the HTTP request <b></b>.
---@param postdata? string - POST data to send with the HTTP request <b></b>.
function Network.requestStringAsync(url, useragent, method, postdata) end

---@enum RegType
local RegType = {
    TYPE_STRING = 0,
    TYPE_NUMBER = 1,
    TYPE_BINARY = 2,
}

---Module that handles system registry.
---@class Registry
Registry = {}

---Get a value for a given key.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---flight_mode = Registry.getKey("/CONFIG/SYSTEM/", "flight_mode", TYPE_NUMBER)
---```
---@param category string - The category from which to take the value.
---@param name string - The key related to the value.
---@param type_ RegType - The type of the value.
---@return integer The requested value.
function Registry.getKey(category, name, type_) end

---Get a value for a given system key.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---val = Registry.getSysKey(0, TYPE_NUMBER)
---```
---@param id integer - The identifier of the key.
---@param type_ RegType - The type of the value.
---@return integer The requested value.
function Registry.getSysKey(id, type_) end

---Set a value for a given key.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---flight_mode = Registry.setKey("/CONFIG/SYSTEM/", "flight_mode", TYPE_NUMBER, 1)
---```
---@param category string - The category from which to take the value.
---@param name string - The key related to the value.
---@param type_ RegType - The type of the value.
---@param value integer - The value to set.
---@param size? integer - The size of the value <b></b>.
function Registry.setKey(category, name, type_, value, size) end

---Module that handles 3D rendering.
---@class Render
Render = {}

---Create a vertex.
---**Usage example:**
---```lua
---v = Render.createVertex(1.0, 1.0, 0.0, 0.0, 0.5, 1.0, 1.0, 1.0)
---```
---@param x number - X coordinate of the vertex.
---@param y number - Y coordinate of the vertex.
---@param z number - Z coordinate of the vertex.
---@param u number - U coordinate for texture mapping.
---@param v number - v coordinate for texture mapping.
---@param n1 number - Normal X coordinate of the vertex.
---@param n2 number - Normal Y coordinate of the vertex.
---@param n3 number - Normal Z coordinate of the vertex.
---@return integer The created vertex ID.
function Render.createVertex(x, y, z, u, v, n1, n2, n3) end

---Destroy a vertex.
---**Usage example:**
---```lua
---Render.destroyVertex(v)
---```
---@param v integer - Vertex ID created with Render.createVertex to destroy.
function Render.destroyVertex(v) end

---Load a set of vertices as 3D model.
---**Usage example:**
---```lua
---texture = Graphics.loadImage("app0:/texture.png")
---mdl = Render.loadModel(vertices_table, texture)
---```
---@param v table - A table with the model vertices.
---@param texture integer - A valid image ID.
---@return integer A valid model ID.
function Render.loadModel(v, texture) end

---Load an .obj model.
---**Usage example:**
---```lua
---texture = Graphics.loadImage("app0:/texture.png")
---mdl = Render.loadObject("app0:/model.obj", texture)
---```
---@param filename string - Name of the file to load.
---@param texture integer - Texture ID to use.
---@return integer A valid model ID.
function Render.loadObject(filename, texture) end

---Free a model.
---**Usage example:**
---Note: The texture is not unloaded automatically.
---```lua
---Render.unloadModel(mdl)
---```
---@param model integer - A valid model ID.
function Render.unloadModel(model) end

---Print a model on screen.
---**Usage example:**
---Note: If not specified, <b>unbind</b> param will be set as <b>false</b>.
---```lua
---Render.drawModel(mdl, 1.0, 1.0, -5.0, 1.0, 1.0, 0.0)
---```
---@param model integer - A valid model ID.
---@param x number - X coordinate of the model.
---@param y number - Y coordinate of the model.
---@param z number - Z coordinate of the model.
---@param angleX number - X rotation value of the model.
---@param angleY number - Y rotation value of the model.
---@param angleZ number - Z rotation value of the model.
---@param unbind? boolean - Draw the model unbinded from camera instance <b></b>.
function Render.drawModel(model, x, y, z, angleX, angleY, angleZ, unbind) end

---Set a given texture for a model.
---**Usage example:**
---Note: The old texture is not unloaded automatically.
---```lua
---texture = Graphics.loadImage("app0:/texture.png")
---Render.useTexture(mdl, texture)
---```
---@param model integer - A valid model ID.
---@param texture integer - Texture ID to use.
function Render.useTexture(model, texture) end

---Set view camera instance settings.
---**Usage example:**
---```lua
---Render.setCamera(0.0, 1.0, 1.0, 0.0, 0.0, 0.0)
---```
---@param x number - X coordinate of the camera.
---@param y number - Y coordinate of the camera.
---@param z number - Z coordinate of the camera.
---@param rot_x number - X related rotation value of the camera.
---@param rot_y number - Y related rotation value of the camera.
---@param rot_z number - Z related rotation value of the camera.
function Render.setCamera(x, y, z, rot_x, rot_y, rot_z) end

---Module that handles basic screen related stuffs.
---@class Screen
Screen = {}

---Clear the screen framebuffer.
---**Usage example:**
---Note: If clr is passed, that color will be used for successive calls too.
---Note: This function must be called during rendering phase (See ::Graphics).
---```lua
---Screen.clear()
---```
---@param clr? integer - Color of the screen after the clear <B></B>.
function Screen.clear(clr) end

---Flip the screen.
---**Usage example:**
---```lua
---Screen.flip()
---```
function Screen.flip() end

---Get a pixel color from the screen framebuffer.
---**Usage example:**
---```lua
---pixel_color = Screen.getPixel(5, 25)
---```
---@param x integer - X coordinate of the pixel.
---@param y integer - Y coordinate of the pixel.
---@return integer The pixel color value (See ::Color).
function Screen.getPixel(x, y) end

---Wait screen vertical synchronization (VSync).
---**Usage example:**
---```lua
---Screen.waitVblankStart()
---```
function Screen.waitVblankStart() end

---@enum NetProtocol
local NetProtocol = {
    TCP_SOCKET = 0,
    UDP_SOCKET = 1,
}

---Module that handles network sockets.
---@class Socket
Socket = {}

---Create a server socket.
---**Usage example:**
---Note: If not specified, \link NetProtocol::TCP_SOCKET TCP_SOCKET\endlink is used as default.
---```lua
---sock = Socket.createServerSocket(5000, TCP_SOCKET)
---```
---@param port integer - Port to use.
---@param protocol? NetProtocol - Protocol to use <b></b>.
---@return integer The created socket id.
function Socket.createServerSocket(port, protocol) end

---Connect to a server.
---**Usage example:**
---Note: If not specified, \link NetProtocol::TCP_SOCKET TCP_SOCKET\endlink is used as default.
---```lua
---sock = Socket.connect("192.168.1.8", 5000)
---```
---@param host string - Host to connect to.
---@param port integer - Port to use.
---@param protocol? NetProtocol - Protocol to use <b></b>.
---@return integer A valid client socket id.
function Socket.connect(host, port, protocol) end

---Send data via socket.
---**Usage example:**
---```lua
---Socket.send(sock, "Hello World!")
---```
---@param sock integer - A valid socket id.
---@param data string - Data to send.
---@return integer Length of the sent data in bytes.
function Socket.send(sock, data) end

---Send data via socket.
---**Usage example:**
---Note: The received data can be smaller than <b>size</b>.
---```lua
---data = Socket.receive(sock, 32767)
---```
---@param sock integer - A valid socket id.
---@param size integer - Maximum size of the received data.
---@return string The received data.
function Socket.receive(sock, size) end

---Accept new connections for a server socket.
---**Usage example:**
---```lua
---client = Socket.accept(server)
---```
---@param sock integer - A valid server socket id.
---@return integer A valid client socket id.
function Socket.accept(sock) end

---Close a socket.
---**Usage example:**
---```lua
---Socket.close(sock)
---```
---@param sock integer - A valid socket id.
function Socket.close(sock) end

---@enum ShutterId
local ShutterId = {
    IMAGE_CAPTURE = 0,
    VIDEO_CAPTURE_START = 1,
    VIDEO_CAPTURE_END = 2,
}

---Module that handles audio features.
---@class Sound
Sound = {}

---Initialize audio subsystem.
---**Usage example:**
---```lua
---Sound.init()
---```
function Sound.init() end

---Terminate audio subsystem.
---**Usage example:**
---```lua
---Sound.term()
---```
function Sound.term() end

---Open an audio file.
---**Usage example:**
---Note: Supported audio formats: .wav, .aif, .aiff, .opus, .ogg, .mid, .midi, .mp3.
---Note: This function can be used to reproduce audio track from a .pshv video file too.
---```lua
---snd = Sound.open("ux0:/data/audio.opus")
---```
---@param filename string - Name of the file to open
---@return integer A valid sound ID.
function Sound.open(filename) end

---Play a sound.
---**Usage example:**
---```lua
---Sound.play(snd, NO_LOOP)
---```
---@param music integer - A valid sound ID.
---@param loop? boolean - If true, playback will loop <b></b>.
function Sound.play(music, loop) end

---Pause a sound.
---**Usage example:**
---```lua
---Sound.pause(snd)
---```
---@param music integer - A valid sound ID.
function Sound.pause(music) end

---Resume a sound.
---**Usage example:**
---```lua
---Sound.resume(snd)
---```
---@param music integer - A valid sound ID.
function Sound.resume(music) end

---Close an opened sound.
---**Usage example:**
---```lua
---Sound.close(snd)
---```
---@param music integer - A valid sound ID.
function Sound.close(music) end

---Check if a given sound is in playing state.
---**Usage example:**
---```lua
---if Sound.isPlaying(snd) then
---Sound.pause(snd)
---end
---```
---@param music integer - A valid sound ID.
---@return boolean true if playing, false otherwise.
function Sound.isPlaying(music) end

---Set internal volume for a given sound.
---**Usage example:**
---Note: <b>volume</b> must be in a range of 0 and 32767.
---```lua
---Sound.setVolume(snd, 100)
---```
---@param music integer - A valid sound ID.
---@param volume integer - Volume value to set.
function Sound.setVolume(music, volume) end

---Get internal volume for a given sound.
---**Usage example:**
---```lua
---vol = Sound.getVolume(snd)
---```
---@param music integer - A valid sound ID.
---@return integer Volume value of the given sound.
function Sound.getVolume(music) end

---Get song title of a given sound.
---**Usage example:**
---Note: This function works only with .ogg, .mp3, .opus and .wav audio files.
---```lua
---title = Sound.getTitle(snd)
---```
---@param music integer - A valid sound ID.
---@return string Song title of the given sound.
function Sound.getTitle(music) end

---Get song author of a given sound.
---**Usage example:**
---Note: This function works only with .ogg, .mp3, .opus and .wav audio files.
---```lua
---author = Sound.getAuthor(snd)
---```
---@param music integer - A valid sound ID.
---@return string Song author of the given sound.
function Sound.getAuthor(music) end

---Play a shutter sound.
---**Usage example:**
---```lua
---Sound.playShutter(IMAGE_CAPTURE)
---```
---@param id ShutterId - A valid shutter sound ID.
function Sound.playShutter(id) end

---@enum IOFlags
local IOFlags = {
    FREAD = 0,
    FWRITE = 1,
    FRDWR = 2,
    FCREATE = 3,
}

---@enum IOSeek
local IOSeek = {
    SET = 0,
    CUR = 1,
    END = 2,
}

---@enum PowerTimer
local PowerTimer = {
    AUTO_SUSPEND_TIMER = 0,
    SCREEN_OFF_TIMER = 1,
    SCREEN_DIMMING_TIMER = 2,
}

---@enum ImgFmt
local ImgFmt = {
    FORMAT_BMP = 0,
    FORMAT_JPG = 1,
    FORMAT_PNG = 2,
}

---@enum BtnMode
local BtnMode = {
    BUTTON_NONE = 0,
    BUTTON_OK = 1,
    BUTTON_CANCEL = 2,
    BUTTON_OK_CANCEL = 3,
    BUTTON_YES_NO = 4,
}

---@enum DlgState
local DlgState = {
    RUNNING = 0,
    FINISHED = 1,
    CANCELED = 2,
}

---@enum MntPerm
local MntPerm = {
    READ_ONLY = 0,
    READ_WRITE = 1,
}

---Module that handles system related utilities.
---@class System
System = {}

---Open a file.
---**Usage example:**
---```lua
---handle = System.openFile("ux0:/data/file.txt", FREAD)
---```
---@param filename string - Filename to be opened.
---@param flags IOFlags - An attribute flag.
---@return integer A valid file handle.
function System.openFile(filename, flags) end

---Write into an opened file.
---**Usage example:**
---```lua
---System.writeFile(handle, "Test", 4)
---```
---@param handle integer - A file handle opened with ::System.openFile.
---@param text string - The text to write on file.
---@param len integer - Length of the text.
function System.writeFile(handle, text, len) end

---Read from an opened file.
---**Usage example:**
---```lua
---text = System.readFile(handle, 4)
---```
---@param handle integer - A file handle opened with ::System.openFile.
---@param len integer - Length of the string to read in bytes.
---@return string The read string.
function System.readFile(handle, len) end

---Move cursor of an opened file.
---**Usage example:**
---```lua
---System.seekFile(handle, 0, END)
---```
---@param handle integer - A file handle opened with ::System.openFile.
---@param pos integer - Position to set.
---@param seek IOSeek - Start point for the position.
function System.seekFile(handle, pos, seek) end

---Calculate size of an opened file in bytes.
---**Usage example:**
---```lua
---size = System.sizeFile(handle)
---```
---@param handle integer - A file handle opened with ::System.openFile.
---@return integer Filesize in bytes.
function System.sizeFile(handle) end

---Extract info of a file/directory.
---**Usage example:**
---```lua
---info = System.statFile("ux0:/data/file.txt")
---creation_year = info.creation_time.year
---last_access_year = info.access_time.year
---last_modification_year = info.mod_time.year
---is_directory = info.directory
---filesize = info.size
---```
---@param filename string - Filename to be checked.
---@return table A table with a proper set of info (Look at the sample above).
function System.statFile(filename) end

---Extract info of an opened file.
---**Usage example:**
---```lua
---info = System.statOpenedFile(handle)
---creation_year = info.creation_time.year
---last_access_year = info.access_time.year
---last_modification_year = info.mod_time.year
---is_directory = info.directory
---filesize = info.size
---```
---@param handle integer - A file handle opened with ::System.openFile.
---@return table A table with a proper set of info (Look at the sample above).
function System.statOpenedFile(handle) end

---Close an opened file.
---**Usage example:**
---```lua
---System.closeFile(handle)
---```
---@param handle integer - A file handle opened with ::System.openFile.
function System.closeFile(handle) end

---Check if a file exists.
---**Usage example:**
---```lua
---if System.doesFileExist("ux0:/data/file.txt") then
---handle = System.openFile("ux0:/data/file.txt", FREAD)
---end
---```
---@param filename string - Filename to be checked.
---@return boolean true if exists, false otherwise.
function System.doesFileExist(filename) end

---Check if a folder exists.
---**Usage example:**
---```lua
---if System.doesDirExist("ux0:/data") then
---list = System.listDirectory("ux0:/data")
---end
---```
---@param dirname string - Folder name to be checked.
---@return boolean true if exists, false otherwise.
function System.doesDirExist(dirname) end

---Rename or move a file.
---**Usage example:**
---```lua
---System.rename("ux0:/data/old.txt", "ux0:/data/new.txt")
---```
---@param filename string - Filename to be renamed.
---@param filename2 string - New filename.
function System.rename(filename, filename2) end

---Copy a file.
---**Usage example:**
---```lua
---System.copyFile("ux0:/data/old.txt", "ux0:/data/new.txt")
---```
---@param filename string - Filename to be copied.
---@param filename2 string - New filename.
function System.copyFile(filename, filename2) end

---Delete a file.
---**Usage example:**
---```lua
---System.deleteFile("ux0:/data/file.txt")
---```
---@param filename string - Filename to be removed.
function System.deleteFile(filename) end

---Delete a directory.
---**Usage example:**
---```lua
---System.deleteDirectory("ux0:/data/dir")
---```
---@param dirname string - Path to be removed.
function System.deleteDirectory(dirname) end

---Create a new directory.
---**Usage example:**
---```lua
---System.createDirectory("ux0:/data/dir")
---```
---@param dirname string - Path to be created.
function System.createDirectory(dirname) end

---List a directory contents.
---**Usage example:**
---```lua
---files = System.listDirectory("ux0:/data/dir")
---name = files[0].name
---size = files[0].size
---is_directory = files[0].directory
---```
---@param dirname string - Path to be listed.
---@return table A table with the listed files info (See the example above).
function System.listDirectory(dirname) end

---Close the interpreter.
---**Usage example:**
---```lua
---System.exit()
---```
function System.exit() end

---Get unspoofed system firmware version.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---fw = System.getFirmware()
---```
---@return string The unspoofed system firmware version.
function System.getFirmware() end

---Get spoofed system firmware version.
---**Usage example:**
---```lua
---fw = System.getSpoofedFirmware()
---```
---@return string The spoofed system firmware version.
function System.getSpoofedFirmware() end

---Get factory system firmware version.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---fw = System.getFactoryFirmware()
---```
---@return string The factory system firmware version.
function System.getFactoryFirmware() end

---Sleep the application for a certain time.
---**Usage example:**
---```lua
---System.wait(1000000)
---```
---@param msecs integer - Time to wait in microseconds.
function System.wait(msecs) end

---Check if the battery is under charge.
---**Usage example:**
---```lua
---if System.isBatteryCharging() then
---Graphics.debugPrint(0, 0, "Battery is charging", Color.new(255, 255, 255))
---end
---```
---@return boolean true if charging, false otherwise.
function System.isBatteryCharging() end

---Get current battery life percentage.
---**Usage example:**
---```lua
---life = System.getBatteryPercentage()
---```
---@return integer The battery life percentage.
function System.getBatteryPercentage() end

---Get current battery life.
---**Usage example:**
---```lua
---life = System.getBatteryLife()
---```
---@return integer The battery life in minutes.
function System.getBatteryLife() end

---Get current battery capacity.
---**Usage example:**
---```lua
---cap = System.getBatteryCapacity()
---```
---@return integer The battery capacity in mAh.
function System.getBatteryCapacity() end

---Get full battery capacity.
---**Usage example:**
---```lua
---cap_max = System.getBatteryFullCapacity()
---```
---@return integer The battery full capacity in mAh.
function System.getBatteryFullCapacity() end

---Get battery temperature.
---**Usage example:**
---```lua
---temp = System.getBatteryTemp()
---```
---@return integer The battery temperature in Celsius.
function System.getBatteryTemp() end

---Get battery voltage.
---**Usage example:**
---```lua
---voltage = System.getBatteryVolt()
---```
---@return integer The battery voltage in mV.
function System.getBatteryVolt() end

---Get battery state of health percentage.
---**Usage example:**
---```lua
---soh = System.getBatteryHealth()
---```
---@return integer The battery state of health percentage.
function System.getBatteryHealth() end

---Get battery cycles count.
---**Usage example:**
---```lua
---cycles = System.getBatteryCycles()
---```
---@return integer The battery cycles count.
function System.getBatteryCycles() end

---Disable a power management timer feature.
---**Usage example:**
---```lua
---System.disableTimer(SCREEN_DIMMING_TIMER)
---```
---@param timer PowerTimer - The timer feature to disable.
function System.disableTimer(timer) end

---Enable a power management timer feature.
---**Usage example:**
---```lua
---System.enableTimer(SCREEN_DIMMING_TIMER)
---```
---@param timer PowerTimer - The timer feature to enable.
function System.enableTimer(timer) end

---Reset a power management timer feature.
---**Usage example:**
---```lua
---System.resetTimer(SCREEN_DIMMING_TIMER)
---```
---@param timer PowerTimer - The timer feature to reset.
function System.resetTimer(timer) end

---Set CPU clock speed.
---**Usage example:**
---Note: Clock must be between 0 and 444.
---```lua
---System.setCpuSpeed(444)
---```
---@param clock integer - The clock to set in Mhz.
function System.setCpuSpeed(clock) end

---Set GPU clock speed.
---**Usage example:**
---Note: Clock must be between 0 and 222.
---```lua
---System.setGpuSpeed(222)
---```
---@param clock integer - The clock to set in Mhz.
function System.setGpuSpeed(clock) end

---Set BUS clock speed.
---**Usage example:**
---Note: Clock must be between 0 and 222.
---```lua
---System.setBusSpeed(222)
---```
---@param clock integer - The clock to set in Mhz.
function System.setBusSpeed(clock) end

---Set GPU Crossbar clock speed.
---**Usage example:**
---Note: Clock must be between 0 and 166.
---```lua
---System.setGpuXbarSpeed(166)
---```
---@param clock integer - The clock to set in Mhz.
function System.setBusSpeed(clock) end

---Get CPU clock speed.
---**Usage example:**
---```lua
---clock = System.getCpuSpeed()
---```
---@return integer The CPU clock speed in Mhz.
function System.getCpuSpeed() end

---Get GPU clock speed.
---**Usage example:**
---```lua
---clock = System.getGpuSpeed()
---```
---@return integer The GPU clock speed in Mhz.
function System.getGpuSpeed() end

---Get BUS clock speed.
---**Usage example:**
---```lua
---clock = System.getBusSpeed()
---```
---@return integer The BUS clock speed in Mhz.
function System.getBusSpeed() end

---Get GPU Crossbar clock speed.
---**Usage example:**
---```lua
---clock = System.getGpuXbarSpeed()
---```
---@return integer The GPU Crossbar clock speed in Mhz.
function System.getGpuXbarSpeed() end

---Launches a binary file.
---**Usage example:**
---Note: The binary file to launch must be in app0 partition.
---```lua
---System.launchEboot("app0:/updater.bin")
---```
---@param filename string - The file to start.
function System.launchEboot(filename) end

---Launches an installed application.
---**Usage example:**
---```lua
---System.launchApp("MLCL00001")
---```
---@param titleid string - The title ID of the application to start.
function System.launchApp(titleid) end

---Get free space for a given device.
---**Usage example:**
---```lua
---Graphics.debugPrint(5, 5, System.getFreeSpace("ux0:") .. "/" .. System.getTotalSpace("ux0:"), Color.new(255, 255, 255))
---```
---@param dev string - The device name.
function System.getFreeSpace(dev) end

---Get total space for a given device.
---**Usage example:**
---```lua
---Graphics.debugPrint(5, 5, System.getFreeSpace("ux0:") .. "/" .. System.getTotalSpace("ux0:"), Color.new(255, 255, 255))
---```
---@param dev string - The device name.
function System.getTotalSpace(dev) end

---Get console time.
---**Usage example:**
---```lua
---h,m,s = System.getTime()
---```
---@return integer Three values owning hours, minutes and seconds.
function System.getTime() end

---Get console date.
---**Usage example:**
---```lua
---day_num, d, m, y = System.getDate()
---if day_num == 1 then
---day_name = "Monday"
---end
---```
---@return integer Four values owning day value, day, month, year.
function System.getDate() end

---Get account username.
---**Usage example:**
---```lua
---username = System.getUsername()
---```
---@return string The username set on the running console account.
function System.getUsername() end

---Get console language.
---**Usage example:**
---Note: For the available language IDs look at <a href="https://www.vitadevwiki.com/vita/Languages">this</a>.
---```lua
---lang = System.getLanguage()
---```
---@return integer The language ID currently set on the console.
function System.getLanguage() end

---Get console model.
---**Usage example:**
---```lua
---model = System.getModel()
---```
---@return integer 0x10000 if PSVITA, 0x20000 if PSTV.
function System.getModel() end

---Get console unique PsId.
---**Usage example:**
---```lua
---psid = System.getPsId()
---```
---@return string The console unique PsId.
function System.getPsId() end

---Get running application title.
---**Usage example:**
---```lua
---title = System.getTitle()
---```
---@return string The running application title.
function System.getTitle() end

---Get running application title ID.
---**Usage example:**
---```lua
---title_id = System.getTitleID()
---```
---@return string The running application title ID.
function System.getTitleID() end

---Extract info from an SFO file.
---**Usage example:**
---Note: This function can be used also to extract info from PARAM.SFO bundled inside PBP files.
---```lua
---info = System.extractSfo("app0:/sce_sys/param.sfo")
---app_version = info.version
---app_title = info.title
---app_short_title = info.short_title
---app_category = info.category
---app_titleid = info.titleid
---```
---@param filename string - The filename to extract info from.
---@return table A table with a proper set of info (Look at the sample above).
function System.extractSfo(filename) end

---Extract a PBP file (synchronous).
---**Usage example:**
---Note: If <b>dirname</b> doesn't exist, it will be automatically created.
---```lua
---System.extractPbp("app0:/files.zip", "ux0:/data/app_files")
---```
---@param filename string - The filename to extract.
---@param dirname string - The path where to extract files.
function System.extractPbp(filename, dirname) end

---Extract a ZIP file (synchronous).
---**Usage example:**
---Note: If <b>dirname</b> doesn't exist, it will be automatically created.
---```lua
---System.extractZip("app0:/files.zip", "ux0:/data/app_files")
---```
---@param filename string - The filename to extract.
---@param dirname string - The path where to extract files.
function System.extractZip(filename, dirname) end

---Extract a specific file from a ZIP file (synchronous).
---**Usage example:**
---```lua
---System.extractFromZip("app0:/files.zip", "image.jpg", "ux0:/data/app_files/my_image.jpg")
---```
---@param filename string - The filename of the ZIP archive.
---@param file string - The file to extract.
---@param destname string - The filename where to extract file.
function System.extractFromZip(filename, file, destname) end

---Extract a ZIP file (asynchronous).
---**Usage example:**
---Note: If <b>dirname</b> doesn't exist, it will be automatically created.
---```lua
---System.extractZipAsync("app0:/files.zip", "ux0:/data/app_files")
---```
---@param filename string - The filename to extract.
---@param dirname string - The path where to extract files.
function System.extractZipAsync(filename, dirname) end

---Extract a specific file from a ZIP file (asynchronous).
---**Usage example:**
---```lua
---System.extractFromZipAsync("app0:/files.zip", "image.jpg", "ux0:/data/app_files/my_image.jpg")
---```
---@param filename string - The filename of the ZIP archive.
---@param file string - The file to extract.
---@param destname string - The filename where to extract file.
function System.extractFromZipAsync(filename, file, destname) end

---Compress a file or a folder in a ZIP file (synchronous).
---**Usage example:**
---Note: <b>ratio</b> must be between 0 and 9.
---```lua
---System.compressZip("app0:/sce_sys", "ux0:/data/file.zip", 9)
---```
---@param path string - The filename or path to compress.
---@param filename string - The filename of the resulting zip file.
---@param ratio? integer - The compression ratio to use <b></b>.
function System.compressZip(path, filename, ratio) end

---Add a file or a folder in a ZIP file (synchronous).
---**Usage example:**
---Note: <b>ratio</b> must be between 0 and 9.
---```lua
---System.addToZip("app0:/sce_sys/icon0.png", "ux0:/data/file.zip", "sce_sys", 9)
---```
---@param path string - The filename or path to compress.
---@param filename string - The filename of the resulting zip file.
---@param parent string - The parent folder inside the zip file where to place the path.
---@param ratio? integer - The compression ratio to use <b></b>.
function System.addToZip(path, filename, parent, ratio) end

---Get current state of an asynchronous task.
---**Usage example:**
---```lua
---while System.getAsyncState() == 0 do
---running = true
---end
---running = false
---```
---@return integer 0 if running, 1 if successfully finished, -1 otherwise.
function System.getAsyncState() end

---Get result from a finished asynchronous task.
---**Usage example:**
---```lua
---if System.getAsyncState() == 1 then
---res = System.getAsyncResult()
---end
---```
---@return string A string with the result for Network.requestStringAsync() result, nil otherwise.
function System.getAsyncResult() end

---Take a screenshot.
---**Usage example:**
---Note: <b>ratio</b> must be between 0 and 255.
---```lua
---System.takeScreenshot("ux0:/data/shot.jpg", FORMAT_JPG, 255)
---```
---@param filename string - The filename of the screenshot output.
---@param format? ImgFmt - The format to use for the output file <b></b>.
---@param ratio? integer - Compression ratio for JPG compression <b></b>.
function System.takeScreenshot(filename, format, ratio) end

---Execute an URI call.
---**Usage example:**
---```lua
---System.executeUri("psgm:play?titleid=MLCL00001")
---```
---@param uri string - URI to exec.
function System.executeUri(uri) end

---Reboot the console.
---**Usage example:**
---```lua
---System.reboot()
---```
---@return integer
function System.reboot() end

---Shutdown the console.
---**Usage example:**
---```lua
---System.shutdown()
---```
---@return integer
function System.shutdown() end

---Put the console in standby.
---**Usage example:**
---```lua
---System.standby()
---```
---@return integer
function System.standby() end

---Get if application is running in safe mode.
---**Usage example:**
---```lua
---if System.isSafeMode() then
---mode = "safe"
---end
---```
---@return boolean true if in safe mode, false otherwise.
function System.isSafeMode() end

---Start a system message instance.
---**Usage example:**
---Note: If <b>progressbar</b> is true, <b>buttons</b> will not affect the system message.
---```lua
---System.setMessage("Do you want to start this app?", false, BUTTON_YES_NO)
---```
---@param text string - The text of the system message.
---@param progressbar boolean - Progressbar mode.
---@param buttons? BtnMode - Buttons scheme to use <b></b>.
function System.setMessage(text, progressbar, buttons) end

---Get current system message instance state.
---**Usage example:**
---```lua
---state = System.getMessageState()
---```
---@return DlgState Current state of the system message instance.
function System.getMessageState() end

---Set current progress for the system message instance.
---**Usage example:**
---Note: This function affects only progressbar system messages.
---Note: <b>progress</b> must be between 0 and 100.
---```lua
---System.setMessageProgress(10)
---```
---@param progress integer - Progress percentage.
function System.setMessageProgress(progress) end

---Set a submessage for the system message instance.
---**Usage example:**
---Note: This function affects only progressbar system messages.
---```lua
---System.setMessageProgMsg("10%%")
---```
---@param text string - Submessage text to set.
function System.setMessageProgMsg(text) end

---Close the current system message instance.
---**Usage example:**
---```lua
---System.closeMessage()
---```
function System.closeMessage() end

---Unmount an already mounted partition.
---**Usage example:**
---Note: For the index value, look at VSH Mount ID <a href="https://wiki.henkaku.xyz/vita/SceIofilemgr#Mount_Points">here</a>.
---Note: This function is available only in unsafe mode.
---```lua
---System.unmountPartition(0x300)
---```
---@param idx integer - The index number of the partition.
function System.unmountPartition(idx) end

---Mount an unmounted partition.
---**Usage example:**
---Note: For the index value, look at VSH Mount ID <a href="https://wiki.henkaku.xyz/vita/SceIofilemgr#Mount_Points">here</a>.
---Note: This function is available only in unsafe mode.
---```lua
---System.mountPartition(0x300, READ_WRITE)
---```
---@param idx integer - The index number of the partition.
---@param perms MntPerm - Permissions to set for the mounted partition.
function System.mountPartition(idx, perms) end

---Install an extracted app.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---System.installApp("ux0:/vitaQuake")
---```
---@param dir string - The path to the extracted app.
function System.installApp(dir) end

---Uninstall an installed app.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---System.uninstallApp("GTAVCECTY")
---```
---@param titleid string - The titleid of the app to uninstall.
function System.uninstallApp(titleid) end

---Check if an app is installed.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---if System.doesAppExist("GTAVCECTY") then
---System.uninstallApp("GTAVCECTY")
---end
---```
---@param titleid string - The titleid of the app to check.
---@return boolean true if installed, false otherwise.
function System.doesAppExist(titleid) end

---Retrieve params used at app boot.
---**Usage example:**
---```lua
---args = System.getBootParams()
---```
---@return string The params passed to the app when it got launched.
function System.getBootParams() end

---Load and start an user plugin.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---plug_id = System.loadUserPlugin("ux0:data/plugin.suprx")
---```
---@param path string - The path to the plugin to load.
---@return integer An identifier to the loaded module.
function System.loadUserPlugin(path) end

---Load and start a kernel plugin.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---plug_id = System.loadKernelPlugin("ux0:data/plugin.skprx")
---```
---@param path string - The path to the plugin to load.
---@return integer An identifier to the loaded module.
function System.loadKernelPlugin(path) end

---Stop and unload an user plugin.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---System.unloadUserPlugin(plug_id)
---```
---@param plug_id integer - The module identifier for the plugin to unload.
function System.unloadUserPlugin(plug_id) end

---Stop and unload a kernel plugin.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---System.unloadKernelPlugin(plug_id)
---```
---@param plug_id integer - The module identifier for the plugin to unload.
function System.unloadUserPlugin(plug_id) end

---Unmount a virtual mountpoint.
---**Usage example:**
---Note: This function is available only in unsafe mode.
---```lua
---System.unmountMountpoint("app0:")
---```
---@param mnt string - The mountpoint to unmount.
function System.unmountMountpoint(mnt) end

---Print a message on system console.
---**Usage example:**
---```lua
---System.consolePrint("Hello World!")
---```
---@param text string - The text to print.
function System.consolePrint(text) end

---Module that handles system timers.
---@class Timer
Timer = {}

---Create a new system timer.
---**Usage example:**
---Note: The created timer will be already in playing state.
---```lua
---tmr = Timer.new()
---```
---@return integer The system timer ID.
function Timer.new() end

---Get a system timer time.
---**Usage example:**
---```lua
---time = Timer.getTime(tmr)
---```
---@param timer integer - The timer ID to get the time of.
---@return integer The time of the given timer in milliseconds.
function Timer.getTime(timer) end

---Set a system timer time.
---**Usage example:**
---```lua
---Timer.setTime(tmr, 1000)
---```
---@param timer integer - The timer ID to set the time of.
---@param msecs integer - The time to set in milliseconds.
function Timer.setTime(timer, msecs) end

---Destroy a system timer.
---**Usage example:**
---```lua
---Timer.destroy(tmr)
---```
---@param timer integer - The timer ID to destroy.
function Timer.destroy(timer) end

---Pause a system timer.
---**Usage example:**
---```lua
---Timer.pause(tmr)
---```
---@param timer integer - The timer ID to pause.
function Timer.pause(timer) end

---Resume a system timer.
---**Usage example:**
---```lua
---Timer.resume(tmr)
---```
---@param timer integer - The timer ID to resume.
function Timer.resume(timer) end

---Reset a system timer time.
---**Usage example:**
---```lua
---Timer.reset(tmr)
---```
---@param timer integer - The timer ID to reset.
function Timer.reset(timer) end

---Check if a system timer is in playing state.
---**Usage example:**
---```lua
---if Timer.isPlaying(tmr) then
---Timer.pause(tmr)
---end
---```
---@param timer integer - The timer ID to check.
---@return boolean true if playing, false otherwise.
function Timer.isPlaying(timer) end

---@enum PlayMode
local PlayMode = {
    NORMAL_MODE = 0,
    FAST_FORWARD_2X_MODE = 1,
    FAST_FORWARD_4X_MODE = 2,
    FAST_FORWARD_8X_MODE = 3,
    FAST_FORWARD_16X_MODE = 4,
    FAST_FORWARD_32X_MODE = 5,
}

---Module that handles video files playback.
---@class Video
Video = {}

---Init video sub-system.
---**Usage example:**
---```lua
---Video.init()
---```
function Video.init() end

---Terminate video sub-system.
---**Usage example:**
---```lua
---Video.term()
---```
function Video.term() end

---Open an MP4 video file.
---**Usage example:**
---```lua
---Video.open("app0:/video.mp4", false)
---```
---@param filename string - Filepath of the file to reproduce.
---@param loop? boolean - If true, playback will loop <b></b>.
function Video.open(filename, loop) end

---Close the current video playback.
---**Usage example:**
---```lua
---Video.close()
---```
function Video.close() end

---Get the current video frame as image.
---**Usage example:**
---Note: Returned image became invalid when ::Video.term is called.
---```lua
---frame = Video.getOutput()
---if frame ~= 0 then
---Graphics.drawImage(0, 0, frame)
---end
---```
---@return integer The current video frame, 0 if no frame is available.
function Video.getOutput() end

---Pause current video playback.
---**Usage example:**
---```lua
---Video.pause()
---```
function Video.pause() end

---Resume current video playback.
---**Usage example:**
---```lua
---Video.resume()
---```
function Video.resume() end

---Get current playback state.
---**Usage example:**
---```lua
---if Video.isPlaying() then
---Video.pause()
---end
---```
---@return boolean true if playing, false otherwise.
function Video.isPlaying() end

---Set internal volume for current video playback.
---**Usage example:**
---Note: <b>volume</b> must be in a range of 0 and 32767.
---```lua
---Video.setVolume(100)
---```
---@param volume integer - Volume value to set.
function Video.setVolume(volume) end

---Get internal volume for current video playback.
---**Usage example:**
---```lua
---vol = Volume.getVolume()
---```
---@return integer Volume value of the current video playback.
function Video.getVolume() end

---Get current time for current video playback.
---**Usage example:**
---```lua
---t = Volume.getTime()
---```
---@return number Current time position in the video playback in milliseconds.
function Video.getTime() end

---Jump to a specific position for current video playback.
---**Usage example:**
---```lua
---Video.jumpToTime(Video.getTime() + 5000)
---```
---@param time number - The position in milliseconds where to jump in the video playback.
function Video.jumpToTime(time) end

---Set play mode for current video playback.
---**Usage example:**
---```lua
---Video.setPlayMode(FAST_FORWARD_16X_MODE)
---```
---@param mode PlayMode - The mode to set.
function Video.setPlayMode(mode) end

---Open a subtitles file for current video playback.
---**Usage example:**
---Note: Supported subtitles formats: .srt, .vtt.
---```lua
---Video.openSubs("ux0:data/subtitles.vtt")
---```
---@param fname string - The file to use as subtitles source.
function Video.openSubs(fname) end

---Close currently opened subtitles file.
---**Usage example:**
---```lua
---Video.closeSubs()
---```
function Video.closeSubs() end

---Get current available subtitles for the video playback.
---**Usage example:**
---```lua
---Graphics.debugPrint(20, 20, Video.getSubs(), Color.new(255, 255, 255))
---```
---@return string Subtitles matching current video playtime from the opened subtitles file.
function Video.getSubs() end

-- Global Constants & Enums
---@type integer
ANTIFLICKER_50HZ = 1
---@type integer
ANTIFLICKER_60HZ = 2
---@type integer
ANTIFLICKER_AUTO = 0
---@type integer
AUTO_SUSPEND_TIMER = 0
---@type integer
BACKLIGHT_OFF = 0
---@type integer
BACKLIGHT_ON = 1
---@type integer
BUTTON_CANCEL = 2
---@type integer
BUTTON_NONE = 0
---@type integer
BUTTON_OK = 1
---@type integer
BUTTON_OK_CANCEL = 3
---@type integer
BUTTON_YES_NO = 4
---@type integer
CANCELED = 2
---@type integer
CIF_RES = 3
---@type integer
CLASSIC_THEME = 2
---@type integer
CONNECT_METHOD = 7
---@type integer
CUR = 1
---@type integer
DARK_THEME = 0
---@type integer
DELETE_METHOD = 5
---@type integer
DS3_DEV = 3
---@type integer
DS4_DEV = 4
---@type integer
EFFECT_BLACKWHITE = 2
---@type integer
EFFECT_BLUE = 4
---@type integer
EFFECT_GREEN = 6
---@type integer
EFFECT_NEGATIVE = 1
---@type integer
EFFECT_NONE = 0
---@type integer
EFFECT_RED = 5
---@type integer
EFFECT_SEPIA = 3
---@type integer
END = 2
---@type integer
FAST_FORWARD_16X_MODE = 4
---@type integer
FAST_FORWARD_2X_MODE = 1
---@type integer
FAST_FORWARD_32X_MODE = 5
---@type integer
FAST_FORWARD_4X_MODE = 2
---@type integer
FAST_FORWARD_8X_MODE = 3
---@type integer
FCREATE = 3
---@type integer
FILTER_LINEAR = 1
---@type integer
FILTER_POINT = 0
---@type integer
FINISHED = 1
---@type integer
FLAG_HORIZONTAL_SCROLLBAR = 6
---@type integer
FLAG_NONE = 0
---@type integer
FLAG_NO_COLLAPSE = 1
---@type integer
FLAG_NO_MOVE = 2
---@type integer
FLAG_NO_RESIZE = 3
---@type integer
FLAG_NO_SCROLLBAR = 4
---@type integer
FLAG_NO_TITLEBAR = 5
---@type integer
FORMAT_BMP = 0
---@type integer
FORMAT_JPG = 1
---@type integer
FORMAT_PNG = 2
---@type integer
FRDWR = 2
---@type integer
FREAD = 0
---@type integer
FWRITE = 1
---@type integer
GET_METHOD = 0
---@type integer
HEAD_METHOD = 2
---@type integer
IMAGE_CAPTURE = 0
---@type integer
INNER_CAM = 0
---@type integer
ISO_100 = 1
---@type integer
ISO_200 = 2
---@type integer
ISO_400 = 3
---@type integer
ISO_AUTO = 0
---@type integer
LIGHT_THEME = 1
---@type integer
MEM_PHYCONT_RAM = 1
---@type integer
MEM_RAM = 2
---@type integer
MEM_VRAM = 0
---@type integer
MODE_PASSWORD = 1
---@type integer
MODE_TEXT = 0
---@type integer
NGP_RES = 6
---@type integer
NIGHTMODE_HIGH = 3
---@type integer
NIGHTMODE_LOW = 1
---@type integer
NIGHTMODE_MED = 2
---@type integer
NIGHTMODE_OFF = 0
---@type integer
NORMAL_MODE = 0
---@type integer
OPTIONS_METHOD = 3
---@type integer
OPT_MULTILINE = 0
---@type integer
OPT_NO_ASSISTANCE = 2
---@type integer
OPT_NO_AUTOCAP = 1
---@type integer
OUTER_CAM = 1
---@type integer
POST_METHOD = 1
---@type integer
PSP_RES = 5
---@type integer
PUT_METHOD = 4
---@type integer
QCIF_RES = 4
---@type integer
QQVGA_RES = 2
---@type integer
QVGA_RES = 1
---@type integer
READ_ONLY = 0
---@type integer
READ_WRITE = 1
---@type integer
REVERSE_BOTH = 3
---@type integer
REVERSE_FLIP = 2
---@type integer
REVERSE_MIRROR = 1
---@type integer
REVERSE_OFF = 0
---@type integer
RUNNING = 0
---@type integer
SCE_CTRL_CIRCLE = 5
---@type integer
SCE_CTRL_CROSS = 4
---@type integer
SCE_CTRL_DOWN = 1
---@type integer
SCE_CTRL_LEFT = 2
---@type integer
SCE_CTRL_LTRIGGER = 8
---@type integer
SCE_CTRL_POWER = 12
---@type integer
SCE_CTRL_PSBUTTON = 15
---@type integer
SCE_CTRL_RIGHT = 3
---@type integer
SCE_CTRL_RTRIGGER = 9
---@type integer
SCE_CTRL_SELECT = 11
---@type integer
SCE_CTRL_SQUARE = 6
---@type integer
SCE_CTRL_START = 10
---@type integer
SCE_CTRL_TRIANGLE = 7
---@type integer
SCE_CTRL_UP = 0
---@type integer
SCE_CTRL_VOLDOWN = 14
---@type integer
SCE_CTRL_VOLUP = 13
---@type integer
SCREEN_DIMMING_TIMER = 2
---@type integer
SCREEN_OFF_TIMER = 1
---@type integer
SET = 0
---@type integer
SET_ALWAYS = 1
---@type integer
SET_ONCE = 0
---@type integer
TCP_SOCKET = 0
---@type integer
TRACE_METHOD = 6
---@type integer
TYPE_BINARY = 2
---@type integer
TYPE_DEFAULT = 0
---@type integer
TYPE_LATIN = 1
---@type integer
TYPE_NUMBER = 1
---@type integer
TYPE_NUMBER_EXT = 3
---@type integer
TYPE_STRING = 0
---@type integer
UDP_SOCKET = 1
---@type integer
UNPAIRED_DEV = 0
---@type integer
VGA_RES = 0
---@type integer
VIDEO_CAPTURE_END = 2
---@type integer
VIDEO_CAPTURE_START = 1
---@type integer
VIRTUAL_DEV = 2
---@type integer
VITA_DEV = 1
---@type integer
WB_AUTO = 0
---@type integer
WB_CWF = 2
---@type integer
WB_DAYLIGHT = 1
---@type integer
WB_SLSA = 3
