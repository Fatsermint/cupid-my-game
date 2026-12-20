-- Coin Chase
local player = {x=384, y=284, w=32, h=32, speed=350}
local player2 = {x=384, y=284, w=32, h=32, speed=300}

local WIDTH, HEIGHT = 800,800
local walls ={
  { x = 0, y = 0, w = WIDTH, h = 40 },
  { x = 0, y = HEIGHT - 40, w = WIDTH, h = 40 },
  { x = 0, y = 0, w = 40, h = HEIGHT },
  { x = WIDTH - 40, y = 0, w = 40, h = HEIGHT },
  -- interior walls
  { x = 120, y = 120, w = 200, h = 40 },
  { x = 480, y = 120, w = 200, h = 40 },
  { x = 120, y = 440, w = 200, h = 40 },
  { x = 480, y = 440, w = 200, h = 40 },
  { x = 200, y = 240, w = 40, h = 120 },
  { x = 560, y = 240, w = 40, h = 120 },
}
local function hitsWalls(box)
  for _, wall in ipairs(walls) do
    if box.x < wall.x + wall.w and wall.x < box.x + box.w
        and box.y < wall.y + wall.h and wall.y < box.y + box.h then
      return true
    end
  end
  return false
end

function love.draw()
  love.graphics.clear(0.55, 0.5, 0.7)
  --walls
  love.graphics.setColor(0.25, 0.2, 0.35)
  for _, wall in ipairs(walls) do
    love.graphics.rectangle("fill", wall.x, wall.y, wall.w, wall.h)
  end
  love.graphics.setColor(1, 0.36, 0.6)
  love.graphics.rectangle("fill", player.x, player.y, player.w, player.h)
  love.graphics.setColor(0, 1, 0.6)

  love.graphics.rectangle("fill", player2.x, player2.y, player2.w, player2.h)

end

function love.update(dt)
  local dx, dy = 0, 0
  if love.keyboard.isDown("a")then dx = -player.speed * dt end
  if love.keyboard.isDown("d")then dx = player.speed * dt end
  if love.keyboard.isDown("w")then dy = -player.speed * dt end
  if love.keyboard.isDown("s")then dy = player.speed * dt end

  player.x  = player.x + dx
  if hitsWalls(player) then
    player.x = player.x -dx
  end
  player.y  = player.y + dy

  if hitsWalls(player) then
    player.y = player.y -dy
  end
  local dx, dy = 0, 0
  if love.keyboard.isDown("left")then dx = -player2.speed * dt end
  if love.keyboard.isDown("right")then dx = player2.speed * dt end
  if love.keyboard.isDown("up")then dy = -player2.speed * dt end
  if love.keyboard.isDown("down")then dy = player2.speed * dt end

  player2.x  = player2.x + dx
  if hitsWalls(player2) then
    player2.x = player2.x -dx
  end
  player2.y  = player2.y + dy

  if hitsWalls(player2) then
    player2.y = player2.y -dy
  end

end
