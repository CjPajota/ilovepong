Sounds = {}

function Sounds:load()
    self.enabled = true
    self.paddlehit = love.audio.newSource('sounds/Hit16.wav', 'static')
    self.scoreSnd = love.audio.newSource('sounds/score.wav', 'static')
    self.select = love.audio.newSource('sounds/select.wav', 'static')
    self.confirm = love.audio.newSource('sounds/confrim.wav', 'static')

end

function Sounds:update(dt)
 
end

function Sounds:paddleHit()
    if self.enabled == true then
    Sounds.paddlehit:setPitch(math.random(2,4))
    love.audio.play(Sounds.paddlehit)
    end
end

function Sounds:scoreSound()
    if self.enabled == true then
    Sounds.scoreSnd:setPitch(math.random(1,2))
    love.audio.play(Sounds.scoreSnd)
    end
end

function Sounds:selectsnd()
    if self.enabled == true then
    Sounds.scoreSnd:setPitch(math.random(1,1))
    love.audio.play(Sounds.select)
    end
end

function Sounds:confirmsnd()
    if self.enabled == true then
    Sounds.scoreSnd:setPitch(math.random(1,1))
    love.audio.play(Sounds.confirm)
    end
end
function Sounds:draw()
    
end