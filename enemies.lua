require("conf")
require("player")
require("res")

enemies = {
  multiplier = 0.5,

  goombas = {},
  gSpawn_T = 3 / (0.5 * 2),

  koopas = {},
  kSpawn_T = 10 / (2.5 * 2),
  koopasR = false,

  hearts = {},

  hitboxes = false,
}

-------------------------------------------------------------- Functions

function CheckCollision(x1,y1,w1,h1, x2,y2,w2,h2)
  return x1 < x2+w2 and
         x2 < x1+w1 and
         y1 < y2+h2 and
         y2 < y1+h1
end

function enemies:createGoomba()
  goomba = {
    x = math.random(0, window.width - 16),
    y = window.height,
    anim_T = 1,
    size = 16,
    sp = math.random(15, 30 * (self.multiplier / 3)),
    rotate = 0,
    anim = 1,
    dir = math.random(0, 1),
    set = false,
  }

  table.insert(self.goombas, goomba)
end

function enemies:createKoopa()
  koopa = {
    x = 0,
    y = math.random(8, window.height - 8),
    size = 16,
    sp = math.random(120, 140),
    anim = 0.4,
    dir = math.random(0, 1),
    set = false,
  }

  table.insert(self.koopas, koopa)
end

function enemies:createHeart()
  heart = {
    x = math.random(16, window.width - 16),
    y = window.height + 8,
    size = 16,
    sp = 40,
    set = false,
    dir = math.random(0, 1)
  }

  table.insert(self.hearts, heart)
end

function enemies:Update(dt)
  -------------------------------------------------------------- Goombas

  if self.gSpawn_T >= 0 then
    self.gSpawn_T = self.gSpawn_T - (1 * dt)
  else
    self.gSpawn_T = 3 / (self.multiplier * 2)
    self:createGoomba()
  end
  
  for i, v in ipairs(self.goombas) do
  
    ----------- Movement
    if v.dir == 0 then
      if v.set == false then
        v.y = -16
        v.set = true
      end
      v.y = v.y + (v.sp * dt)
    elseif v.dir == 1 then
      if v.set == false then
        v.y = window.height + 16
        v.set = true
      end
      v.y = v.y - (v.sp * dt)
    end
    
    v.rotate = v.rotate + (5 * dt)

    ----- Anim
    if v.anim >= 0 then
      v.anim = v.anim - (1 * dt)
    else
      v.anim = 1
    end

    ---------------------- Hit detection
    if CheckCollision(player.x - (player.collisionBoxS / 2), player.y - (player.collisionBoxS / 2),
                      player.collisionBoxS, player.collisionBoxS, v.x - (v.size / 2), v.y - (v.size / 2), v.size, v.size) and player.dashing == false then
      player.hit = true
    end

    ----- Table removal
    if v.x + (v.size / 2) <= 0 or v.x - (v.size / 2) >= window.width or
    v.y + (v.size / 2) <= -16 or v.y - (v.size / 2) >= window.height + 16 then
      table.remove(self.goombas, i)
    end

  end
---------------------------------------------------------------------- Koopas
  if self.kSpawn_T >= 0 and self.koopasR then
    self.kSpawn_T = self.kSpawn_T - (1 * dt)
  elseif self.kSpawn_T <= 0 then
    self.kSpawn_T = 10 / (self.multiplier * 2)
    for i=1, 2 do
      self:createKoopa()
    end
  end
  
  for i, v in ipairs(self.koopas) do

    ----------- Movement
    if v.dir == 0 then
      if v.set == false then
        v.x = -(v.size / 2)
        v.set = true
      end
      v.x = v.x + (v.sp * dt)
    elseif v.dir == 1 then
      if v.set == false then
        v.x = (window.width + v.size / 2)
        v.set = true
      end
      v.x = v.x - (v.sp * dt)
    end

    ----- Anim
    if v.anim >= 0 then
      v.anim = v.anim - (1 * dt)
    else
      v.anim = 0.4
    end

    ---------------------- Hit detection
    if CheckCollision(player.x - (player.collisionBoxS / 2), player.y - (player.collisionBoxS / 2),
                      player.collisionBoxS, player.collisionBoxS, v.x - (v.size / 2), v.y - (v.size / 2), v.size, v.size) and player.dashing == false then
      player.hit = true
    end

    ----- Table removal
    if v.x + (v.size / 2) <= -32 or v.x - (v.size / 2) >= window.width + 32 or
    v.y + (v.size / 2) <= -16 or v.y - (v.size / 2) >= window.height + 16 then
      table.remove(self.koopas, i)
    end

  end

  -------------------------------------------------------------------------------- Hearts
    
  for i, v in ipairs(self.hearts) do

    if CheckCollision(player.x - (player.collisionBoxS / 2), player.y - (player.collisionBoxS / 2),
                      player.collisionBoxS, player.collisionBoxS, v.x - (v.size / 2), v.y - (v.size / 2), v.size, v.size) then
      if player.hp <= 2 then
        player.hp = player.hp + 1
      end
      healSND:stop()
      healSND:play()
      table.remove(self.hearts, i)
    end

    if v.dir == 0 then
      if v.set == false then
        v.y = -8
        v.set = true
      end
      v.y = v.y + (v.sp * dt)
    elseif v.dir == 1 then
      v.y = v.y - (v.sp * dt)
    end

    ----- Table removal
    if v.x + (v.size / 2) <= -32 or v.x - (v.size / 2) >= window.width + 32 or
    v.y + (v.size / 2) <= -16 or v.y - (v.size / 2) >= window.height + 16 then
      table.remove(self.koopas, i)
    end
  end

end

function enemies:Draw()
  for i, v in ipairs(self.goombas) do
    if v.anim >= 0.5 then
      love.graphics.draw(enemiesSPR, goombaSPR1, v.x, v.y, v.rotate, 1, 1, v.size / 2, v.size / 2)
    else
      love.graphics.draw(enemiesSPR, goombaSPR2, v.x, v.y, v.rotate, 1, 1, v.size / 2, v.size / 2)
    end

    if self.hitboxes then
      love.graphics.rectangle("line", math.ceil(v.x - v.size / 2 + 2), math.ceil(v.y - v.size / 2 + 2), v.size - 2, v.size - 2)
    end
  end
  for i, v in ipairs(self.koopas) do
    ---------- Motion trail
    if v.dir == 0 then

      love.graphics.setColor(1,1,1,0.5)
      if v.anim >= 0.3 then
        love.graphics.draw(enemiesSPR, koopaSPR4, v.x + 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      elseif v.anim >= 0.2 then
        love.graphics.draw(enemiesSPR, koopaSPR1, v.x + 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      elseif v.anim >= 0.1 then
        love.graphics.draw(enemiesSPR, koopaSPR2, v.x + 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      else
        love.graphics.draw(enemiesSPR, koopaSPR3, v.x + 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      end

    elseif v.dir == 1 then

      love.graphics.setColor(1,1,1,0.5)
      if v.anim >= 0.3 then
        love.graphics.draw(enemiesSPR, koopaSPR4, v.x - 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      elseif v.anim >= 0.2 then
        love.graphics.draw(enemiesSPR, koopaSPR1, v.x - 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      elseif v.anim >= 0.1 then
        love.graphics.draw(enemiesSPR, koopaSPR2, v.x - 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      else
        love.graphics.draw(enemiesSPR, koopaSPR3, v.x - 8, v.y, 0, 1, 1, v.size / 2, v.size / 2)
      end

    end
    love.graphics.setColor(1,1,1,1)
    if v.anim >= 0.3 then
      love.graphics.draw(enemiesSPR, koopaSPR1, v.x, v.y, 0, 1, 1, v.size / 2, v.size / 2)
    elseif v.anim >= 0.2 then
      love.graphics.draw(enemiesSPR, koopaSPR2, v.x, v.y, 0, 1, 1, v.size / 2, v.size / 2)
    elseif v.anim >= 0.1 then
      love.graphics.draw(enemiesSPR, koopaSPR3, v.x, v.y, 0, 1, 1, v.size / 2, v.size / 2)
    else
      love.graphics.draw(enemiesSPR, koopaSPR4, v.x, v.y, 0, 1, 1, v.size / 2, v.size / 2)
    end

    if self.hitboxes then
      love.graphics.rectangle("line", math.ceil(v.x - v.size / 2 + 2), math.ceil(v.y - v.size / 2 + 2), v.size - 2, v.size - 2)
    end

  end

  ----------------------- Draw hearts
  for i, v in ipairs(self.hearts) do
    love.graphics.draw(goodies, hpHeartSPR, v.x, v.y, 0, 1, 1, v.size / 2, v.size / 2)
  end

  love.graphics.setColor(1,1,1,1)
end
