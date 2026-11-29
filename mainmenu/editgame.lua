Edit = {}

function Edit:load()
    self.sounds = "Sounds:  "
    self.music = "Music:    "
    self.difficulty = "Difficulty:  "
    self.selector = 0
    self.Difficulty = 1
    self.difficultyname = ""
    self.fullscreen = "Fullscreen: "
    self.fullscreenenabledinfo = "Disabled"
end

function Edit:update(dt)
    Edit:EnableDisable()
    Edit:SelectorSelected()
    Edit:SelectorLimit()
    Edit:DifficultyLimit()
    Edit:DifficultyCondition()
end

function Edit:draw()
    love.graphics.setFont(silkscreen)
    love.graphics.print(self.sounds, 0,200)
    love.graphics.setFont(silkscreen)
    love.graphics.print(self.music, 0,240)
    love.graphics.setFont(silkscreen)
    love.graphics.print(self.difficulty .. self.difficultyname, 0,280)
    love.graphics.setFont(silkscreen)
    love.graphics.print(self.fullscreen, 0,320)
end

function Edit:EnableDisable()
    if Sounds.enabled == true then
        self.sounds = "Sounds:  Enabled"
    elseif Sounds.enabled == false then
        self.sounds = "Sounds: Disabled"
    end

    if Music.enabled == true then
        self.music = "Music:    Enabled"
    elseif Music.enabled == false then
        self.music = "Music:    Disabled"
    end
end

function Edit:SelectorSelected()
    if self.selector == 0 then
        self.sounds = "> " .. self.sounds
    elseif self.selector ~= 0 then
        self.sounds = self.sounds
    end
    if self.selector == 1 then
        self.music = "> " .. self.music
    elseif self.selector ~= 1 then
        self.music = self.music
    end
    if self.selector == 2 then
        self.difficulty = "> Difficulty: "
    elseif self.selector ~= 2 then
        self.difficulty = "Difficulty: "
    end
    if self.selector == 3 then
        self.fullscreen = "> Fullscreen: " .. self.fullscreenenabledinfo
    elseif self.selector ~= 3 then
        self.fullscreen = "Fullscreen: " .. self.fullscreenenabledinfo
    end
end

function Edit:SelectorLimit()
    if self.selector <= 0 then
        self.selector = 0
    elseif self.selector >= 3 then
        self.selector = 3
    end
end

function Edit:SelectorInput(key)
    if key == 'up' then
        Sounds:selectsnd()
        self.selector = self.selector - 1
    elseif key == 'down' then
        Sounds:selectsnd()
        self.selector = self.selector + 1
    end
end


function Edit:EnableDisableInput(key)  
    Edit:EnabledDisableSound(key)
    Edit:EnableDisableMusic(key)
    Edit:DifficultyChangeInput(key)
    Edit:BackMenu(key)
    Edit:FullscreenInput(key)
end

function Edit:EnabledDisableSound(key)
  if key == 'left' and self.selector == 0 then
        Sounds:confirmsnd()
        Sounds.enabled = false
    elseif key == 'right' and self.selector == 0 then
        Sounds:confirmsnd()
        Sounds.enabled = true
    end
end

function Edit:EnableDisableMusic(key)
    if key == "left" and self.selector == 1 then
        Sounds:confirmsnd()
        Music.enabled = false
    elseif key == "right" and self.selector == 1 then
        Sounds:confirmsnd()
        Music.enabled = true
    end  
    
end

function Edit:DifficultyChangeInput(key)
       if key == "right" and self.selector == 2 then
        Sounds:confirmsnd()
        self.Difficulty = self.Difficulty + 1
    elseif key == "left" and self.selector == 2 then
        Sounds:confirmsnd()
        self.Difficulty = self.Difficulty - 1
    end
end
function Edit:BackMenu(key)
    if key == 'escape' then
        Sounds:confirmsnd()
        game_state = "menu"
    end
end

function Edit:DifficultyLimit()
    if self.Difficulty <=1 then
        self.Difficulty = 1
    end
    if self.Difficulty >= 3 then
        self.Difficulty = 3
    end
end

function Edit:DifficultyCondition()
    if self.Difficulty == 1 then
        self.difficultyname = "Easy"
        AI.rate = 0.8
    elseif self.Difficulty == 2 then
        self.difficultyname = "Moderate"
        AI.rate = 0.4
    elseif self.Difficulty == 3 then
        self.difficultyname = "Hard"
        AI.rate = 0.2
    end
end

function Edit:FullscreenInput(key)
    local isFullscreen = false
    if key == "left" and self.selector == 3 then
        Sounds:confirmsnd()
        isFullscreen = false
        love.window.setFullscreen(false)
    elseif key == "right" and self.selector == 3 then
        Sounds:confirmsnd()
        isFullscreen = true
        love.window.setFullscreen(true)
    end
    
    if isFullscreen == true then
        self.fullscreenenabledinfo = "Enabled"
    else
        self.fullscreenenabledinfo = "Disabled"
    end
end

