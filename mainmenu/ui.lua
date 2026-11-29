UI = {}

function UI:load()
    self.title = love.graphics.newImage('assets/title.png')
    self.button = love.graphics.newImage('assets/UIbutton.png')
    self.copyright = "(c)Christian Janjuv Pajota 2026"
    self.start = "Start"
    self.editGame = "Edit Game"
    self.quit = "Quit"
    self.selector = 1
end

function UI:update(dt)
    self:SelectorSelected()
    self:SelectorLimit()
end

function UI:draw()
    self:StartButton()
    self:EditGameButton()
    self:QuitButton()

    love.graphics.draw(self.title, love.graphics.getWidth() - 315, love.graphics.getHeight()-480)
    love.graphics.print(self.copyright, love.graphics.getWidth() -380,love.graphics.getHeight()-20)
end

function UI:StartButton()
    love.graphics.setFont(silkscreen)
    love.graphics.draw(self.button,0,190)
    love.graphics.print(self.start, 0, 200)
end

function UI:EditGameButton()
    love.graphics.setFont(silkscreen)
    love.graphics.draw(self.button,0,230)
    love.graphics.print(self.editGame, 0, 240)
end

function UI:QuitButton()
    love.graphics.setFont(silkscreen)
    love.graphics.draw(self.button,0,270)
    love.graphics.print(self.quit, 0, 280)
end

function UI:SelectorSelected()
    if self.selector == 0 then
        self.start = "> Start"
    elseif self.selector ~= 0 then
        love.graphics.draw(self.button,0,200)
        self.start = "Start"
    end
    if self.selector == 1 then
        self.editGame = "> Edit Game"
    elseif self.selector ~= 1 then
        self.editGame = "Edit Game"
    end
        if self.selector == 2 then
        self.quit = "> Quit"
    elseif self.selector ~= 2 then
        self.quit = "Quit"
    end
end


function UI:SelectorLimit()
    if self.selector <= 0 then
        self.selector = 0
    elseif self.selector >=2 then
        self.selector = 2
    end
end


function UI:SelectorInput(key)
    if key == 'up' then
        Sounds:selectsnd()
        UI.selector = UI.selector - 1
    elseif key == 'down' then
        Sounds:selectsnd()
        UI.selector = UI.selector + 1
    end
end

function UI:SelectorConfirm(key)
    if key == 'return' and self.selector == 0 then
        Sounds:confirmsnd()
        game_state = "game"
    elseif key == 'return' and self.selector == 1 then
        Sounds:confirmsnd()
        game_state = "menu_edit"
    elseif key == 'return' and self.selector == 2 then
        Sounds:confirmsnd()
        love.event.quit()
    end
    
end