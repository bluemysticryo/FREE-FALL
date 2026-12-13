love = require("love")
require("conf")
require("player")
require("stage")
require("enemies")
require("res")

  -- Window Screen preperations
love.graphics.setDefaultFilter("nearest", "nearest")

bitFont1 = love.graphics.newFont("res/bytebounce.medium.ttf", 16)
bitFont2 = love.graphics.newFont("res/bytebounce.medium.ttf", 32)

function love.load()

  math.randomseed(os.time())
  success = love.window.setMode( window.width * window.scale,
                                 window.height * window.scale)
  canvas = love.graphics.newCanvas(window.width * window.scale,
                                   window.height * window.scale)
  canvasActive = false
  mouseDown = false
  mouse2Down = false
  love.graphics.setFont(bitFont1)

end

function love.update(dt)
  -- Update mouse
  mouseX = love.mouse.getX() / window.scale
  mouseY = love.mouse.getY() / window.scale
  if love.mouse.isDown(1) then mouseDown = true else mouseDown = false end
  if love.mouse.isDown(2) then mouse2Down = true else mouse2Down = false end
  -- Update scenes
  if window.scale == 1 then
    canvasActive = false
  else
    canvasActive = true
  end

  if title.sceneActive then
    title:Update(dt)
    stage:WindUpdate(dt)
  end

  if player.gameOver == false and stage.sceneActive then
    player:Update(dt)
    stage:Update(dt)
    enemies:Update(dt)
  elseif player.gameOver then
    stage:GO_Update(dt)
  end

end

function love.draw()
  if canvasActive then
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
  end

  if title.sceneActive then
    if not title.switch then
      stage:DrawWind()
    end
    title:Draw()
  end

  if player.gameOver == false and stage.sceneActive then
    stage:DrawWind()
    enemies:Draw()
    player:Draw()
    stage:Draw()
  elseif player.gameOver == true and stage.sceneActive then
    if not stage.GO_draw then
      player:GO_Draw()
    end
    stage:GO_Draw()
  end

  love.graphics.setCanvas()
  if canvasActive then
    love.graphics.draw(canvas, 0, 0, 0, window.scale, window.scale)
  end
end
