Shader = {}

local canvas
local waterShader
local time = 0

function Shader:load()
    canvas = love.graphics.newCanvas()

    local shaderCode = [[
        extern number time;

        vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords) {
            // 1. Create a horizontal wave distortion using sine
            vec2 uv = texture_coords;
            uv.x += sin(uv.y * 25.0 + time * 3.0) * 0.005;
            uv.y += cos(uv.x * 20.0 + time * 2.5) * 0.003;

            // Clamp coordinates so edges don't wrap or smear badly
            uv = clamp(uv, 0.001, 0.999);

            // 2. Sample the distorted pixel
            vec4 pixel = Texel(texture, uv);

            // 3. Apply a blue-green underwater tint
            vec4 waterTint = vec4(0.68, 0.85, 1, 1);
            
            return pixel * waterTint * color;
        }
    ]]

    waterShader = love.graphics.newShader(shaderCode)
end

function Shader:update(dt)
    time = time + dt
    waterShader:send("time", time)
end

function Shader:draw()
     -- Draw your normal game world onto the canvas
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
    
    -- [Draw your player, tiles, and background here]
    love.graphics.setColor(0.68, 0.85, 1, 0.8)
    love.graphics.setBlendMode('alpha')
    love.graphics.draw(Background.back, Background.backquad, 0, 0)
    
    -- Switch back to the main screen
    love.graphics.setCanvas()

    -- Apply the underwater shader and draw the canvas
    love.graphics.setShader(waterShader)
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(canvas, 0, 0)
    
    -- Reset the shader so UI/HUD elements aren't distorted
    love.graphics.setShader()
end

