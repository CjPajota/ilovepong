Background = {}

function Background:load()
    self.back = love.graphics.newImage('assets/background.png')
    self.back:setWrap("repeat","repeat")
    
    self.backquad = love.graphics.newQuad(0, 0, love.graphics.getWidth(), love.graphics.getHeight(), self.back:getWidth(), self.back:getHeight())
end

function Background:update(dt)

end

function Background:draw()
    love.graphics.setBlendMode('alpha')
    love.graphics.draw(self.back,self.backquad, 0,0)
end