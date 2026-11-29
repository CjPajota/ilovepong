Music = {}

function Music:load()
    self.enabled = true
    self.bgm = love.audio.newSource('music/8bitattempt.ogg', 'stream')
    self.menumus = love.audio.newSource('music/Loop-Menu.wav', 'stream')
end

function Music:update(dt)

if self.enabled == true then
    if game_state == "menu" or game_state == "menu_edit" then
        self:PlayGameMusic(self.menumus, 0.20)
        else
            self:StopGameMusic(self.menumus)
    end

    if game_state == "game" then
        self:PlayGameMusic(self.bgm, 0.16)
    else
        self:StopGameMusic(self.bgm)
    end
    end

if self.enabled == false then
    self:StopGameMusic(self.bgm)
    self:StopGameMusic(self.menumus)
end
end

function Music:PlayGameMusic(playMusic, volume)
    self.bgm:setVolume(volume)
    love.audio.play(playMusic)
end

function Music:StopGameMusic(stopMusic)
    love.audio.stop(stopMusic)
end


function Music:draw()
    
end