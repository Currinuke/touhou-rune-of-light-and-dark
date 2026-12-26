local Wave1, super = Class(Wave)

function Wave1:onStart()
	self.timer:every(0.3, function()
		if not self.finished then
			for i = 1, MathUtils.random(1, 3) do
				local bullet = self:spawnBullet("remilia/bat", SCREEN_WIDTH + 20, MathUtils.random(Game.battle.arena.bottom, Game.battle.arena.top), math.rad(180), 10)
				bullet.remove_offscreen = false
			end
		end
	end)

	self.time = 10
end

function Wave1:update()
	for _, bullet in ipairs(self.bullets) do
		if bullet.x <= 540 then
			bullet.physics.speed = 6
			if not bullet.transformed then
				bullet.transformed = true
				bullet.rotation = math.rad(180)
				bullet:setSprite('bullets/remilia/bat', 1/10, true)
			end
			if bullet.x < Game.battle.arena.left then
				if not bullet.tweening then
					bullet.tweening = true
					bullet:fadeOutAndRemove(0.5)
				end
			end
		else
			bullet.rotation = bullet.rotation - math.rad(5) * DTMULT
		end
	end

	super.update(self)
end

function Wave1:canEnd()
	return (#self.bullets <= 0)
end

return Wave1