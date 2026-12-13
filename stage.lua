require("conf")
require("res")
require("enemies")

title = {
  sceneActive = true,
  switchSND_P = false,
  switch = false,
  switch_T    = 1,
  draw = true,

  optMenu         = false,
  mainButtonsW    = 140,
  mainButtonsH    = 50,
  optMenuW        = window.width - 50,
  optMenuH        = window.height - 50,
  mouseHeld = false,

  titleY = 60,

  enemiesHB = false,
  playerHB  = false,
}

stage = {
  wind1Y = window.height,
  wind2Y = 0,
  windSP = 300,

  lvl = 1,
  advMET  = 0,
  crystalX = -32,
  crystalY = -16,
  cry_chose = true,
  cry_timer = 3,
  cry_rot   = 0,
  barAnim   = false,
  barAnim_T = 1,
  barAnim_T2 = 0.1,

  GO_set      = false,
  GO_draw     = false,
  GO_draw_T   = 2,
  switchSND_P = false,

  heart_chance = 0,
  sceneActive = false,

  bg1X = -window.width,
  bg2X = 0,
  bgSP = 50,
}

function title:Update(dt)

  if not self.switch then
    TitleBGM:play()
  else
    TitleBGM:stop()
  end

  if self.mouseHeld then
    mouseDown = false
  end
  if love.mouse.isDown(1) == false then
    self.mouseHeld = false
  end

  if CheckCollision(mouseX, mouseY, 1, 1, (window.width / 2) - 70, (window.height / 2), 140, 50) and
    mouseDown and not self.optMenu and not self.switch then
    self.switch = true
    if not self.switchSND_P then
      switchSND:stop()
      switchSND:play()
      selectSND:play()
    end

  end

  ------------------------------------------ Option Menu

  if CheckCollision(mouseX, mouseY, 1, 1, (window.width / 2) - 70, (window.height / 2) + 75, 140, 50)
    and mouseDown and not self.optMenu and not self.switch then
    
    selectSND:play()
    self.optMenu = true
  end

  if self.optMenu then
    if CheckCollision(mouseX, mouseY, 1, 1, self.optMenuW, 25, 25, 25) and mouseDown then
      selectSND:play()
      self.optMenu = false
    end

    for i=1, 4 do
      if CheckCollision(mouseX, mouseY, 1, 1, 140 + (40 * i), 75, 25, 25) and mouseDown then
        canvasActive = false
        window.scale = i
        love.window.setMode(400 * i, 300 * i)
        canvasActive = true

        selectSND:stop()
        selectSND:play()
        self.mouseHeld = true
      end

    end

    if CheckCollision(mouseX, mouseY, 1, 1, 220, 135, 25, 25) and mouseDown and not self.playerHB then
      selectSND:play()
      player.hitbox = true
      self.playerHB = true
    elseif CheckCollision(mouseX, mouseY, 1, 1, 260, 135, 25, 25) and mouseDown and self.playerHB then
      selectSND:play()
      player.hitbox = false
      self.playerHB = false
    end

    if CheckCollision(mouseX, mouseY, 1, 1, 220, 195, 25, 25) and mouseDown and not self.enemiesHB then
      selectSND:play()
      enemies.hitboxes = true
      self.enemiesHB = true
    elseif CheckCollision(mouseX, mouseY, 1, 1, 260, 195, 25, 25) and mouseDown and self.enemiesHB then
      selectSND:play()
      enemies.hitboxes = false
      self.enemiesHB = false
    end

  end

  ------------------------------------------ Switching Scenes
  if self.switch then
    self.switch_T = self.switch_T - (1 * dt)
    self.draw = false
    if self.switch_T <= 0 then
      self.sceneActive = false
      stage.sceneActive = true
      switchSND:stop()
      switchSND:play()
    end
  end

end

function title:Draw()
  if self.draw then
    love.graphics.setFont(bitFont1)
    love.graphics.draw(titleSPR, window.width / 2, self.titleY, 0, 1, 1, 56, 31)
    love.graphics.draw(buttonsSPR, buttonsM_SPR, window.width / 2, 175, 0, 1, 1, self.mainButtonsW / 2, self.mainButtonsH / 2)
    love.graphics.print("Play", (window.width / 2) - 15, 168)
    love.graphics.draw(buttonsSPR, buttonsM_SPR, window.width / 2, 250, 0, 1, 1, self.mainButtonsW / 2, self.mainButtonsH / 2)
    love.graphics.print("Options", (window.width / 2) - 24, 243)
  end

  if self.optMenu then
    love.graphics.draw(buttonsSPR, optMenuSPR, 25, 25)
    love.graphics.print("Window Scale:", 75, 80)
    
    for i=1, 4 do
      love.graphics.draw(buttonsSPR, optButton_S, 140 + (40 * i), 75)
      love.graphics.print(i, 149 + (40 * i), 81)
    end
    -------------------------------------------------------------------- HITBOX STATUS DRAWING
    love.graphics.print("Player Hitbox:", 75, 140)
    if self.playerHB then
      love.graphics.setColor(1,1,1,1)
      love.graphics.draw(buttonsSPR, optButton_Y, 220, 135)
      love.graphics.setColor(1,1,1,0.5)
      love.graphics.draw(buttonsSPR, optButton_N, 260, 135)
      love.graphics.setColor(1,1,1,1)
    else
      love.graphics.setColor(1,1,1,0.5)
      love.graphics.draw(buttonsSPR, optButton_Y, 220, 135)
      love.graphics.setColor(1,1,1,1)
      love.graphics.draw(buttonsSPR, optButton_N, 260, 135)
      love.graphics.setColor(1,1,1,1)
    end

    love.graphics.print("Enemy Hitboxes:", 70, 200)
    if self.enemiesHB then
      love.graphics.setColor(1,1,1,1)
      love.graphics.draw(buttonsSPR, optButton_Y, 220, 195)
      love.graphics.setColor(1,1,1,0.5)
      love.graphics.draw(buttonsSPR, optButton_N, 260, 195)
      love.graphics.setColor(1,1,1,1)
    else
      love.graphics.setColor(1,1,1,0.5)
      love.graphics.draw(buttonsSPR, optButton_Y, 220, 195)
      love.graphics.setColor(1,1,1,1)
      love.graphics.draw(buttonsSPR, optButton_N, 260, 195)
      love.graphics.setColor(1,1,1,1)
    end
    
    love.graphics.draw(buttonsSPR, optButton_Q, self.optMenuW, 25)

  end

end

function stage:WindUpdate(dt)
  ------------------ Wind
  self.wind2Y = self.wind2Y - (self.windSP * dt)
  self.wind1Y = self.wind1Y - (self.windSP * dt)
  if self.wind1Y <= 0 then
    self.wind2Y = 0
    self.wind1Y = window.height
  end
end

function stage:DrawWind()
  ---- Wind
  love.graphics.draw(windBG, 0, self.wind1Y, 0)
  love.graphics.draw(windBG, 0, self.wind2Y)
end

function stage:Update(dt)

  self:WindUpdate(dt)

  if not player.gameOver then
    MainGameBGM:play()
  else
    MainGameBGM:stop()
  end

  -------------------------------------------------------------------- Advancing and Crystal Checking
  
  if self.cry_timer > 0 and self.cry_chose == true then
    self.cry_timer = self.cry_timer - (1 * dt)
    self.crystalX = -32
  elseif self.cry_timer < 0 and self.cry_chose == true then
    self.cry_timer = 0
    self.cry_chose = false
  end

  self.cry_rot = self.cry_rot + (1 * dt)

  if self.cry_timer == 0 and self.cry_chose == false then
    self.crystalX = math.random(16, window.width - 16)
    self.crystalY = math.random(16, window.height - 32)
    self.cry_chose = true
  end

  if CheckCollision(player.x - (player.collisionBoxS / 2), player.y - (player.collisionBoxS / 2), player.collisionBoxS, player.collisionBoxS,
                                self.crystalX - 8, self.crystalY - 8, 16, 16) then
    cryGetSND:stop()
    cryGetSND:play()
    self.advMET = self.advMET + 1
    self.cry_timer = 3
  end

  if self.advMET == 3 then
    self.barAnim = true
    self.lvl = self.lvl + 1
    enemies.multiplier = enemies.multiplier + 0.5
    self.advMET = 0
    self.cry_rot = 0
    if player.hp < 3 and self.lvl >= 5 then
      enemies:createHeart()
    end
    if self.lvl == 5 then
      enemies.koopasR = true
    end
  end

  ---------------- Animating bar
  if self.barAnim == true then
    self.barAnim_T = self.barAnim_T - (1 * dt)
    self.barAnim_T2 = self.barAnim_T2 - (1 * dt)
    
    if self.barAnim_T2 <= 0 then self.barAnim_T2 = 0.1 end
    
    if self.barAnim_T <= 0 then
      self.barAnim_T = 1
      self.barAnim_T2 = 0.1
      self.barAnim = false
    end
  end

end

function stage:Draw()

  love.graphics.draw(goodies, crystalSPR, self.crystalX, self.crystalY, self.cry_rot, 1, 1, 8, 8)

  love.graphics.print("Level: " .. self.lvl, (window.width / 2) - 25, 1)
  love.graphics.setFont(bitFont1)

  love.graphics.print("ADVANCE METER:",  window.width / 2 - 125, window.height - 25)
  
  ---------------- Animating bar
  if self.advMET == 0 and self.barAnim == false then
    love.graphics.draw(bar, bar0, window.width / 2 - 150, window.height - 16)
  elseif self.advMET == 1 and self.barAnim == false then
    love.graphics.draw(bar, bar1, window.width / 2 - 150, window.height - 16)
  elseif self.advMET == 2 and self.barAnim == false then
    love.graphics.draw(bar, bar2, window.width / 2 - 150, window.height - 16)
  end
  if self.barAnim_T2 >= 0.05 and self.barAnim then
    love.graphics.draw(bar, barFULL, window.width / 2 - 150, window.height - 16)
  elseif self.barAnim_T2 <= 0.05 and self.barAnim then
    love.graphics.draw(bar, barFULL_G, window.width / 2 - 150, window.height - 16)
  end

end

------------------------ GameOver

function stage:GO_Update(dt)
  if not self.GO_set then
    player.hp = 3
    player.hit = false
    player.hitSPR_T = 0.2
    player.inv_T = 1
    self.switchSND_P = false
    self.GO_draw_T = 2
    self.GO_draw   = false
    enemies.multiplier = 0.5
    player.dashT = 3
    self.advMET = 0

    self.GO_set = true
  end

  for i=0, #enemies.koopas do
    table.remove(enemies.koopas, i)
  end

  enemies.koopasR = false
  enemies.kSpawn_T = 10 / (2.5 * 2)

  for i=0, #enemies.goombas do
    table.remove(enemies.goombas, i)
  end
  enemies.gSpawn_T = 3 / (0.5 * 2)
  enemies.multiplier = 0.5

  if self.GO_draw_T > 0 then
    self.GO_draw_T = self.GO_draw_T - (1 * dt)
  else
    player.x = window.width / 2
    player.y = window.height / 2
    if not self.switchSND_P then
      switchSND:play()
      self.switchSND_P = true
    end
    self.GO_draw_T = 0
    self.GO_draw = true
  end

  if CheckCollision(mouseX, mouseY, 1, 1, (window.width / 2) - 170, (window.height / 2) + 25, 140, 50) and mouseDown then
    switchSND:play()
    self.GO_set = false
    self.GO_draw_T = 2
    self.lvl = 1
    self.GO_draw = false
    hitSND:stop()
    selectSND:play()
    player.gameOver = false
  end

  if CheckCollision(mouseX, mouseY, 1, 1, (window.width / 2) + 30, (window.height / 2) + 25, 140, 50) and mouseDown then
    switchSND:play()
    self.GO_set = false
    self.GO_draw = false
    self.lvl = 1
    self.GO_draw_T = 2
    hitSND:stop()
    selectSND:play()
    player.gameOver = false

    title.switchSND_P = false
    title.sceneActive = true
    title.switch = false
    title.draw = true
    title.switch_T = 1
    self.sceneActive = false

    if mouseDown then
      title.mouseHeld = true
    end

  end

  if self.bg1X <= 0 then
    self.bg1X = self.bg1X + (self.bgSP * dt)
    self.bg2X = self.bg2X + (self.bgSP * dt)
  else
    self.bg1X = -window.width
    self.bg2X = 0
  end

end

function stage:GO_Draw()
  if self.GO_draw then
    love.graphics.draw(bg1SPR, self.bg1X, 0)
    love.graphics.draw(bg1SPR, self.bg2X, 0)
    love.graphics.setFont(bitFont2)
    love.graphics.print("GAME OVER", window.width / 2 - 65, 50)
    love.graphics.setFont(bitFont1)
    love.graphics.print("Died at Stage " .. self.lvl, window.width / 2 - 45, 75)
    love.graphics.draw(buttonsSPR, buttonsM_SPR, window.width / 2 - 100, window.height / 2 + 50, 0, 1, 1, 70, 25)
    love.graphics.setFont(bitFont1)
    love.graphics.print("Retry!", window.width / 2 - 120, window.height / 2 + 42)
    love.graphics.draw(buttonsSPR, buttonsM_SPR, window.width / 2 + 100, window.height / 2 + 50, 0, 1, 1, 70, 25)
    love.graphics.print("Title", window.width / 2 + 85, window.height / 2 + 42)
  end
end
