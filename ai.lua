AI = {}

function AI:load()
    self.img = love.graphics.newImage("assets/paddle2.png")
    self.w = 20
    self.h = 100
    self.x = love.graphics.getWidth() - self.w - 50
    self.y = love.graphics.getHeight() / 2
    self.yVel = 0
    self.speed = 500

    self.timer = 0
    self.rate = 0.9
end

function AI:update(dt)
    self:move(dt)
    self:BoundaryWindow()
    self.timer = self.timer + dt
    if self.timer > self.rate then
        self.timer = 0
        self:acquireTarget()
    end
    self:DifficultyChange()
end

function AI:move(dt)
    self.y = self.y + self.yVel * dt
end

function AI:acquireTarget()
    if Ball.y + Ball.h < self.y then
        self.yVel = -self.speed
    elseif Ball.y > self.y + self.h then
        self.yVel = self.speed
    else
        self.yVel = 0
    end
end

function AI:BoundaryWindow()

    if self.y <= 0 then
        self.y = 0
    elseif self.y + self.h > love.graphics.getHeight() then
        self.y = love.graphics.getHeight() - self.h
    end
end

function AI:DifficultyChange()

if Edit.Difficulty == 1 then
    if Score.player >= 5 then
        self.rate = 0.7
    elseif Score.player >=10 then
        self.rate = 0.5
    elseif Score.player >=20 then
        self.rate = 0.3
    elseif Score.player >= 50 then
        self.rate = 0.1
    end
end


if Edit.Difficulty == 2 then
    elseif Score.player >=20 then
        self.rate = 0.3
    elseif Score.player >= 50 then
        self.rate = 0.1
    end

if Edit.Difficulty == 3 then
    if Score.player >= 50 then
        self.rate = 0.1
     end
    end
end




function AI:draw()
    love.graphics.draw(self.img,self.x,self.y)
end