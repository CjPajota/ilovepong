Ball = {}

function Ball:load()
    self.img = love.graphics.newImage("assets/ball.png")
    self.x = love.graphics.getWidth() / 2
    self.y = love.graphics.getHeight() / 2
    self.w = 20
    self.h = 20
    self.speed = 350
    self.xVel = -self.speed
    self.yVel = 0
end

function Ball:update(dt)
    Ball:move(dt)
    Ball:collision()
end

function Ball:collision()
    self:collideAI()
    self:collidePlayer()
    self:collideScore()
    self:collideWall()
end

function Ball:collidePlayer()
    if checkCollision(self, Player) then
        Sounds:paddleHit()
        self.xVel = self.speed
        local middleBall = self.y + self.h / 2
        local middlePlayer = Player.y + Player.h / 2
        local collisionPosition = middleBall - middlePlayer
        self.yVel = collisionPosition * 5
    end
end

function Ball:collideAI()
    if checkCollision(self, AI) then
        Sounds:paddleHit()
        self.xVel = -self.speed
        local middleBall = self.y + self.h / 2
        local middleAI = AI.y + AI.h / 2
        local collisionPosition = middleBall - middleAI
        self.yVel = collisionPosition * 5
    end
end

function Ball:collideWall()
    if self.y < 0 then
        self.y = 0
        self.yVel = -self.yVel
    elseif self.y + self.h > love.graphics.getHeight() then
        self.y = love.graphics.getHeight() - self.h
        self.yVel = -self.yVel
    end

end

function Ball:collideScore()
    if self.x < 0 then
        Particles:EmitScoreAI(self)
        self:resetPosition(1)
        Sounds:scoreSound()
        Score.ai = Score.ai + 1
    end

    if self.x + self.w > love.graphics.getWidth() then
        Particles:EmitScorePlayer(self)
        Sounds:scoreSound()
        self:resetPosition(-1)
        Score.player = Score.player + 1
    end
end



function Ball:resetPosition(modifier)
        self.x = love.graphics.getWidth() / 2 - self.w / 2
        self.y = love.graphics.getHeight() / 2 - self.h / 2
        self.yVel = 0
        self.xVel = self.speed * modifier
end
function Ball:move(dt)
    self.x = self.x + self.xVel * dt
    self.y = self.y + self.yVel * dt
end

function Ball:draw()
    love.graphics.setBlendMode('alpha')
    love.graphics.draw(self.img,self.x,self.y)
end

