require('player')
require('ball')
require('ai')
require('background')
require('sounds')
require('music')
require('shaders')
require('particles')
require('mainmenu.ui')
require('mainmenu.editgame')

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    Particles:load()
    Background:load()
    Shader:load()
    Sounds:load()
    Music:load()
    Player:load()
    Ball:load()
    AI:load()
    UI:load()
    Edit:load()
    game_state = "menu"
    Score = {player = 0, ai = 0}
    silkscreen = love.graphics.newFont('fonts/silkscreen/slkscr.ttf', 18)
    silkscreenbold = love.graphics.newFont('fonts/silkscreen/slkscrb.ttf',30)
    
end

function love.update(dt)
    Shader:update(dt)
    Background:update(dt)

    Sounds:update(dt)
    Music:update(dt)

    if game_state == "menu" then
        UI:update(dt)
    end

    if game_state == "menu_edit" then
        Edit:update(dt)
    end
    if game_state == "game" then
            Player:update(dt)
    Ball:update(dt)
    AI:update(dt)
    Particles:update(dt)
    end

    
end

function love.draw()
    Background:draw()
    Shader:draw()
    Sounds:draw()
    Music:draw()

    if game_state == "menu" then
    UI:draw()
    end

    if game_state == "menu_edit" then
        Edit:draw()
    end

    if game_state == "game" then
            Particles:draw()
            Player:draw()
            Ball:draw()
            AI:draw()
            drawScore()
    end

    
end

function drawScore()
    love.graphics.setFont(silkscreenbold)
    love.graphics.print("Player: " .. Score.player, 50,50)
    love.graphics.print("AI: " .. Score.ai, 500,50)
end

function checkCollision(a, b)
    if a.x + a.w > b.x and a.x < b.x + b.w and a.y + a.h > b.y and a.y < b.y + b.h then
        return true
    else
        return false
    end
end

function love.keypressed(key)
if game_state == "menu" then
    UI:SelectorInput(key)
    UI:SelectorConfirm(key)
end

if game_state == "menu_edit" then
    Edit:SelectorInput(key)
    Edit:EnableDisableInput(key)
    Edit:BackMenu(key)
end

if game_state == "game" then
        if key == 'escape' then
            Sounds:confirmsnd()
            game_state = "menu"
        end
    end
end