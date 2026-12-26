local DoubleWave, super = Class(Wave, "DoubleWave")

function DoubleWave:init()
	super.init(self)

	self.arena_x = nil
	self.arena_y = nil

	self.arena_width = nil
	self.arena_height = nil

	self.arena_shape = nil
	self.arena_rotation = 0
	self.has_arena = true

	-- Whether the wave should spawn the soul
	-- If this is false, the soul can be manually spawned with Wave:spawnSoul()
	self.spawn_soul = false

	-- Position the soul will transition to at the start of the wave

	self.soul_start_x = nil
	self.soul_start_y = nil
	self.soul_offset_x = nil
	self.soul_offset_y = nil
end

function DoubleWave:update()
	super.update(self)
end

--- *(Override)* Called when the arena is created for the wave, before [`Wave:onStart()`](lua://Wave.onStart) has been called or the transition is completed. \
--- *If this function returns true, the wave will start immediately, without waiting for the arena transition*
---@return boolean?
function DoubleWave:onArenaEnter()
	self:spawnSoul(130, 130)
	self:spawnSoul(180, 180)
	-- self.arena_kogasa = Arena(320,172)
	-- Game.battle:addChild(self.arena_kogasa)
end

--- *(Override)* Called when the arena finishes transitioning out after the wave
function DoubleWave:onArenaExit() end

--- *(Override)* Called at the start of the wave, when [`Wave:update()`](lua://Wave.update) starts being called.
function DoubleWave:onStart() end
--- *(Override)* Called at the end of the wave
---@param death boolean Whether the wave is ending because the player is about to gameover
function DoubleWave:onEnd(death) end
--- *(Override)* Called when the wave is about to be ended \
--- *If this function returns true, the wave will not end*
---@return boolean?
function DoubleWave:beforeEnd() end

--- *(Override)* Whether the wave is able to be ended
---@return boolean
function DoubleWave:canEnd() return true end

--- Sets the initial position of the arena, relative to the topleft of the screen
---@param x number
---@param y number
function DoubleWave:setArenaPosition(x, y)
	self.arena_x = x
	self.arena_y = y

	if Game.battle.arena then
		Game.battle.arena:setPosition(x, y)
	end
end

--- Sets the initial position of the arena, relative to its default starting position
---@param x number
---@param y number
function DoubleWave:setArenaOffset(x, y)
	self.arena_x = SCREEN_WIDTH / 2 + x
	self.arena_y = (SCREEN_HEIGHT - 155) / 2 + 10 + y

	if Game.battle.arena then
		Game.battle.arena:move(x, y)
	end
end

--- Sets the initial size of the rectangular arena (Defaults to `142` by `142` pixels)
---@param width	number
---@param height   number
function DoubleWave:setArenaSize(width, height)
	self.arena_width = width
	self.arena_height = height or width

	if Game.battle.arena then
		Game.battle.arena:setSize(width, height or width)
	end
end

--- Sets the initial shape of the arena
---@param ... table<[number, number]>   A list of {`x`, `y`} vertices that form the shape of the arena.
function DoubleWave:setArenaShape(...)
	self.arena_shape = { ... }

	if Game.battle.arena then
		Game.battle.arena:setShape({ ... })
	end
end

--- Sets the rotation of the arena
---@param rotation number
function DoubleWave:setArenaRotation(rotation)
	self.arena_rotation = rotation

	if Game.battle.arena then
		Game.battle.arena.rotation = rotation
	end
end

--- Spawns the soul to the wave.
---@param x? number
---@param y? number
function DoubleWave:spawnSoul(x, y)
	-- Prevents weird shit from going down if this is called in the init function
	-- hopefully
	self.spawn_soul = false

	if self.soul_start_x then
		if not x then x = self.soul_start_x end
		if self.soul_offset_x then
			x = x + self.soul_offset_x
		end
	end
	if self.soul_start_y then
		if not y then y = self.soul_start_y end
		if self.soul_offset_y then
			y = y + self.soul_offset_y
		end
	end

	if not x and not y then
		if Game.battle.arena then
			x, y = Game.battle.arena:getCenter()
		else
			x, y = SCREEN_WIDTH / 2, (SCREEN_HEIGHT - 155) / 2 + 10
		end
	end

	Game.battle:spawnSoul(x, y)
end

--- Sets the soul's starting position, relative to the topleft of the screen.
---@param x number
---@param y number
function DoubleWave:setSoulPosition(x, y)
	self.soul_start_x = x
	self.soul_start_y = y

	if Game.battle.soul then
		Game.battle.soul:setExactPosition(x, y)
	end
end

--- Sets the offset of the soul from its default starting position.
---@param x number
---@param y number
function DoubleWave:setSoulOffset(x, y)
	self.soul_offset_x = x
	self.soul_offset_y = y

	if Game.battle.soul then
		Game.battle.soul:move(x or 0, y or 0)
	end
end

return Wave