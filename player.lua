Player = {}

function Player:load()
    self.x = 50
    self.y = love.graphics.getHeight() / 2
    self.img = love.graphics.newImage("assets/paddle1.png")
    self.w = 20
    self.h = 100
    self.speed = 500
end

function Player:update(dt)
    Player:move(dt)
    Player:BoundaryWindow()
end

function Player:move(dt)
        if love.keyboard.isDown("w", "up") then
        self.y = self.y - self.speed * dt
    elseif love.keyboard.isDown("s", "down") then
        self.y = self.y + self.speed * dt
    end
end

function Player:BoundaryWindow()

    if self.y <= 0 then
        self.y = 0
    elseif self.y + self.h > love.graphics.getHeight() then
        self.y = love.graphics.getHeight() - self.h
    end
end

function Player:draw()
    love.graphics.setBlendMode('alpha')
    love.graphics.draw(self.img, self.x, self.y)
end