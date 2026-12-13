require("conf")
require("res")

player = {
  x = (window.width / 2),
  y = (window.height / 2),
  w = 24,
  h = 24,
  collisionBoxS = 12,
  Speed = 75,
  Speedx4 = 400,
  hp = 3,
  rotate = 0,
  gameOver = false,
  dashT     = 3,
  dashingT  = 0.25,
  dash      = false,
  dashing   = false,
  dashSPR_T = 0.1,
  inv_T     = 1,
  hit       = false,
  hitSPR_T  = 0.2,
  hitbox    = false,
}

function player:Update(dt)
  -------- Dash Timer
  if self.dashT > 0 then
    self.dashT = self.dashT - (1 * dt)
    self.dash = false
  else
    self.dash = true
    self.dashT = 0
  end
  ----------------------------------------------- Movement
  if love.keyboard.isDown("d", "right") then
    self.x = self.x + (self.Speed * dt)
  end
  if love.keyboard.isDown("a", "left") then
    self.x = self.x - (self.Speed * dt)
  end
  if love.keyboard.isDown("w", "up") then
    self.y = self.y - (self.Speed * dt)
  end
  if love.keyboard.isDown("s", "down") then
    self.y = self.y + (self.Speed * dt)
  end

  ------- rotation
  self.rotate = self.rotate + (3 * dt)
  if self.rotate >= 6.3 or self.dashing then self.rotate = 0 end

  ------ Dashing
  if self.dash and love.keyboard.isDown("lshift", "rshift", "space") and self.hit == false then
    self.dashing = true
  end

  if self.dashing then
    dashSND:play()
    self.Speed = self.Speedx4
    self.dashingT = self.dashingT - (1 * dt)
    self.dashSPR_T = self.dashSPR_T - (1 * dt)
    if self.dashSPR_T <= 0 then self.dashSPR_T = 0.1 end
  end

  if self.dashingT <= 0 then
    self.Speed = 75
    self.dash = false
    self.dashingT = 0.25
    self.dashSPR_T = 0.1
    self.dashing = false
    self.dashT = 3
  end

  ----------------------- Boundries / Collision
  if self.x - (self.w / 2) <= 0 then
    self.x = 0 + (self.w / 2)
  elseif self.x + (self.w / 2) >= window.width then
    self.x = window.width - (self.w / 2)
  end
  if self.y - (self.h / 2) <= 0 then
    self.y = 0 + (self.h / 2)
  elseif self.y + (self.h / 2) >= window.height then
    self.y = window.height - (self.h / 2)
  end
  ------------------------ Damage Checking

  if self.hit then
    self.rotate = 0
    if self.hitSPR_T <= 0 then
      self.hitSPR_T = 0.2
    end
    if self.inv_T == 1 then
      self.hp = self.hp - 1
      hitSND:stop()
      hitSND:play()
    end

    self.inv_T = self.inv_T - (1 * dt)
    self.hitSPR_T = self.hitSPR_T - (1 * dt)

    if self.inv_T <= 0 then
      self.hit = false
      self.hitSND_P = false
      self.inv_T = 1
      self.hitSPR_T = 0.2
    end

    if self.hp <= 0 then
      self.gameOver = true
    end

  end

end

function player:Draw()
  if self.dashT > 0 then
    love.graphics.print(math.ceil(self.dashT), math.ceil(self.x) - 3, math.ceil(self.y) - 56)
  end

  -------------------------------------------- Player
  if self.dashing and self.hit == false then
    if self.dashSPR_T >= 0.05 then
      love.graphics.draw(playerSPR, playerSPR_D1, math.ceil(self.x), math.ceil(self.y), self.rotate, 1, 1, self.w / 2, self.h / 2)
    else
      love.graphics.draw(playerSPR, playerSPR_D2, math.ceil(self.x), math.ceil(self.y), self.rotate, 1, 1, self.w / 2, self.h / 2)
    end
  elseif self.dashing == false and self.hit == false then
    love.graphics.draw(playerSPR, playerSPR_F, math.ceil(self.x), math.ceil(self.y), self.rotate, 1, 1, self.w / 2, self.h / 2)
  else
    if self.hitSPR_T >= 0.1 then
      love.graphics.setColor(1,1,1,1)
      love.graphics.draw(playerSPR, playerSPR_H, math.ceil(self.x), math.ceil(self.y), self.rotate, 1, 1, self.w / 2, self.h / 2)
    else
      love.graphics.setColor(1,1,1,0.25)
      love.graphics.draw(playerSPR, playerSPR_H, math.ceil(self.x), math.ceil(self.y), self.rotate, 1, 1, self.w / 2, self.h / 2)
    end
  end

  love.graphics.setColor(1,1,1,1)

  if self.hitbox then
    love.graphics.setColor(0.8,0.8,1,1)
    love.graphics.rectangle("line", math.ceil(self.x - self.collisionBoxS / 2 + 2), math.ceil(self.y - self.collisionBoxS / 2 + 2),
                                              self.collisionBoxS - 2, self.collisionBoxS - 2)
  end

  -------- UI Elements
  love.graphics.setColor(1,1,1)
  if self.dash == true then
    love.graphics.rectangle("fill", math.ceil(self.x - 4), math.ceil(self.y - 40), 8, 8)
  else
    love.graphics.rectangle("line", math.ceil(self.x - 4), math.ceil(self.y - 40), 8, 8)
  end

  love.graphics.setColor(1, 0, 0)
  for i=0, 2 do
    love.graphics.rectangle("line", math.ceil(self.x - 20 + (16 * i)), math.ceil(self.y - 24), 8, 8)
  end
  for i=0, self.hp - 1 do
    love.graphics.rectangle("fill", math.ceil(self.x - 20 + (16 * i)), math.ceil(self.y - 24), 8, 8)
  end

  love.graphics.setColor(1,1,1)
end



------------------ gameOver
function player:GO_Draw()
  love.graphics.setColor(1,1,1,1)
  love.graphics.draw(playerSPR, playerSPR_H, math.ceil(self.x), math.ceil(self.y), 0, 1, 1, self.w / 2, self.h / 2)
end
