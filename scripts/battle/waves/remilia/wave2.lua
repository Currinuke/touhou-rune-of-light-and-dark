local Wave2, super = Class(Wave)

local batfollow = {}
local spinbullet = {}

function Wave2:onStart()
	local batleft = self:spawnBullet("remilia/bat", -20, -20, 0, 0)
	batleft.destroy_on_hit = false
	batleft.rotation = math.rad(-90)
	batleft:setScale(1.5)
	batleft:setSprite('bullets/remilia/bat', 1/10, true)
	self.timer:tween(0.5, batleft, {x = Game.battle.arena.left, y = Game.battle.arena.top}, nil, function() batleft:shake(3, 3) end)
	batfollow["left"] = batleft

	local batright = self:spawnBullet("remilia/bat", SCREEN_WIDTH + 20, -20, 0, 0)
	batright.destroy_on_hit = false
	batright.rotation = math.rad(-90)
	batright:setScale(1.5)
	batright:setSprite('bullets/remilia/bat', 1/10, true)
	self.timer:tween(0.5, batright, {x = Game.battle.arena.right, y = Game.battle.arena.top}, nil, function() batright:shake(3, 3) end)
	batfollow["right"] = batright

	self.timer:after(0.5, function()
		Assets.playSound('grab')
		Game.battle.arena:shake(3, 3)

		local function spinstar(x, y)
			local bullet = self:spawnBullet("remilia/bat", x, y, 0, 0)
			bullet.alpha = 0
			bullet:setScale(0.1)
			self.timer:tween(0.3, bullet, {scale_x = 1, scale_y = 1, alpha = 1})
			bullet.spinstar = true
			table.insert(spinbullet, bullet)
		end

		spinstar(250, 50)
		spinstar(390, 50)
		spinstar(250, 290)
		spinstar(390, 290)

		self.timer:every(0.5, function()
			if not self.transition_out then
				local function spawnbat(x, y, rad, fromup)
					local bullet = self:spawnBullet("remilia/bat", x, y, 0, 0)
					bullet:setSprite('bullets/remilia/bat', 1/10, true)
					bullet.rotation = math.rad(rad)
					bullet.alpha = 0
					bullet.physics.match_rotation = true
					bullet:setScale(0.1)
					self.timer:tween(0.3, bullet, {scale_x = 0.75, scale_y = 0.75, alpha = 1}, nil, function() bullet.physics.speed = 5 end)
					bullet.needtrans = true
					bullet.fromup = fromup
				end

				spawnbat(250, 290, -90, false)
				spawnbat(390, 50, 90, true)
			end
		end)
	end)

	self.time = 12
	self.transition_out = false
end

function Wave2:update()
	if Game.battle.wave_timer >= 1 and not self.transition_out then
		local tx = 320 + math.sin((Game.battle.wave_timer - 1) * 1.5) * 160

		if Game.battle.wave_timer >= self.time and (Game.battle.arena.x - 320) * (tx - 320) <= 0 then
			tx = 320
			self.transition_out = true
		end

		Game.battle.arena.x = tx
		batfollow["left"].x = tx - Game.battle.arena.width / 2
		batfollow["right"].x = tx + Game.battle.arena.width / 2
	end

	for _, bullet in ipairs(spinbullet) do
		bullet.rotation = bullet.rotation + math.rad(3) * DTMULT

		if self.transition_out then
			bullet.alpha = bullet.alpha - 0.1 * DTMULT

			if bullet.alpha <= 0 then
				bullet:remove()
			end
		end
	end

	for _, bullet in ipairs(self.bullets) do
		if self.transition_out then
			bullet.collidable = false

			if not bullet.spinstar then
				bullet.alpha = bullet.alpha - 0.1 * DTMULT
				bullet.rotation = math.rad(-45)
				bullet.physics.speed = 0
				bullet.physics.speed_x = 6
				bullet.physics.speed_y = -6

				if bullet.alpha <= 0 then
					bullet:remove()
				end
			end

		elseif bullet.needtrans then
			if bullet.fromup then
				if bullet.y >= 290 then
					bullet.needtrans = false
				end
			else
				if bullet.y <= 50 then
					bullet.needtrans = false
				end
			end

			if not bullet.needtrans then
				bullet.physics.speed = 0
				self.timer:tween(0.3, bullet, {scale_x = 0.1, scale_y = 0.1, alpha = 0}, nil, function() bullet:remove() end)
			end
		end
	end

	super.update(self)
end

function Wave2:canEnd()
	return (#self.bullets <= 0)
end

return Wave2