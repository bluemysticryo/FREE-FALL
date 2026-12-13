--------------------------------------- Sprites

--------------------- Menus
titleSPR     = love.graphics.newImage("res/sprites/title.png")
buttonsSPR   = love.graphics.newImage("res/sprites/Buttons.png")
buttonsM_SPR = love.graphics.newQuad(0, 0, 140, 50, buttonsSPR)
optButton_S  = love.graphics.newQuad(141, 0, 25, 25, buttonsSPR)
optButton_Q  = love.graphics.newQuad(167, 0, 25, 25, buttonsSPR)
optMenuSPR   = love.graphics.newQuad(0, 51, 350, 250, buttonsSPR)
bg1SPR       = love.graphics.newImage("res/sprites/bg1.png")
optButton_Y  = love.graphics.newQuad(193, 0, 25, 25, buttonsSPR)
optButton_N  = love.graphics.newQuad(219, 0, 25, 25, buttonsSPR)

----- Player
playerSPR    = love.graphics.newImage("res/sprites/player.png")
playerSPR_F  = love.graphics.newQuad(0, 0, 24, 24, playerSPR)
playerSPR_D1 = love.graphics.newQuad(0, 24, 24, 24, playerSPR)
playerSPR_D2 = love.graphics.newQuad(24, 24, 24, 24, playerSPR)
playerSPR_H  = love.graphics.newQuad(24, 0, 24, 24, playerSPR)

----- ADV. Bar
bar          = love.graphics.newImage("res/sprites/adv_bar.png")
bar0         = love.graphics.newQuad(0, 0, 300, 50, bar)
bar1         = love.graphics.newQuad(0, 50, 300, 50, bar)
bar2         = love.graphics.newQuad(0,100, 300, 50, bar)
barFULL      = love.graphics.newQuad(0, 150, 300, 50, bar)
barFULL_G    = love.graphics.newQuad(0, 200, 300, 50, bar)

----- Enemies
enemiesSPR   = love.graphics.newImage("res/sprites/enemies.png")
goombaSPR1    = love.graphics.newQuad(0, 0, 16, 16, enemiesSPR)
goombaSPR2    = love.graphics.newQuad(16, 0, 16, 16, enemiesSPR)
koopaSPR1     = love.graphics.newQuad(0, 16, 16, 16, enemiesSPR)
koopaSPR2     = love.graphics.newQuad(16, 16, 16, 16, enemiesSPR)
koopaSPR3     = love.graphics.newQuad(32, 16, 16, 16, enemiesSPR)
koopaSPR4     = love.graphics.newQuad(48, 16, 16, 16, enemiesSPR)

----- Crystal & Goodies
goodies      = love.graphics.newImage("res/sprites/goodies.png")
crystalSPR   = love.graphics.newQuad(0, 0, 16, 16, goodies)
hpHeartSPR   = love.graphics.newQuad(16, 0, 16, 16, goodies)

----- BG
windBG       = love.graphics.newImage("res/sprites/wind.png")

-------------------------- Audio
selectSND    = love.audio.newSource("res/audio/select.wav", "static")
hitSND       = love.audio.newSource("res/audio/hurt.wav", "static")
cryGetSND    = love.audio.newSource("res/audio/collect_cry.wav", "static")
healSND      = love.audio.newSource("res/audio/heal.wav", "static")
dashSND      = love.audio.newSource("res/audio/dash_inv.wav", "static")
switchSND    = love.audio.newSource("res/audio/switch.wav", "static")
--------------------------- BGM
MainGameBGM     = love.audio.newSource("res/music/FF_MainGame.wav", "stream")
TitleBGM        = love.audio.newSource("res/music/FF_Title.wav", "stream")
