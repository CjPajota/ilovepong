Particles = {}

function Particles:load()
    -- CREATE PARTICLE IMAGE
local particleImageData = love.image.newImageData(2, 2)
particleImageData:setPixel(0, 0, 1, 1, 1, 1)
particleImageData:setPixel(1, 0, 1, 1, 1, 1)
particleImageData:setPixel(0, 1, 1, 1, 1, 1)
particleImageData:setPixel(1, 1, 1, 1, 1, 1)

local particleImage = love.graphics.newImage("assets/confetti.png")

-- CREATE PARTICLE SYSTEM
particles = love.graphics.newParticleSystem(particleImage, 100)

particles:setParticleLifetime(0.3, 0.8)
particles:setSpeed(100, 250)
particles:setSpread(math.pi * 2)
particles:setSizes(2, 0.5)
particles:setColors(
    1, 0.6, 0.8, 1,
    1, 0.6, 0.8, 0
)
particles:setEmissionRate(0)

end

function Particles:update(dt)
    particles:update(dt)
end

function Particles:draw()
    love.graphics.setBlendMode("alpha")
    love.graphics.draw(particles)
end

function Particles:EmitScorePlayer(a)
        particles:setColors(
            1, 0.6, 0.8, 1,
            1, 0.6, 0.8, 0
        )
        particles:setPosition(
            a.x + a.w / 2,
            a.y + a.h / 2
        )

                particles:emit(20)

        a.x = love.math.random(200, 500)
        a.y = love.math.random(200, 400)
end


function Particles:EmitScoreAI(a)
        particles:setColors(
            0.5, 0.8, 1, 1,
            0.5, 0.8, 1, 0
        )
        particles:setPosition(
            a.x + a.w / 2,
            a.y + a.h / 2
        )

                particles:emit(20)

        a.x = love.math.random(200, 500)
        a.y = love.math.random(200, 400)
end