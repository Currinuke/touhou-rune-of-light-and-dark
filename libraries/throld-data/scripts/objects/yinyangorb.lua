local YinYangOrb, super = Class(Sprite, "YinYangOrb")

function YinYangOrb:init(red, x, y, tx, ty, after)
	super.init(self, "effects/ruleburster/yinyangorb", x, y)

	self:setOrigin(0.5, 0.5)
	local ts = 1.5

	self:play(1 / 30, true)

	self.target_x = tx
	self.target_y = ty
	self.red = red

	if red then ts = 2.5 end

	self:setScale(ts)

	self.physics.direction = Utils.angle(x, y, tx, ty) + math.rad(20)
	self.physics.speed = 22
	self.physics.friction = -1.5
	self.physics.match_rotation = false

	self.pressed = false
	self.finished = false
	self.after_func = after

	self.bolt_timer = 0
	self.final_bolt = 0
	self.final_bolt_set = false
	self.chosen_bolt = 0
	self.bonus_anim = false
end

function YinYangOrb:update()
	local dir = Utils.angle(self.x, self.y, self.target_x, self.target_y)
	local red = self.red
	local ts = 1.5
	if red then ts = 2.5 end
	self:setScale(ts * (1 + (math.sin(self.bolt_timer / 4) * 0.1)))
	self.physics.direction = MathUtils.approach(self.physics.direction, dir, 0.25 * DTMULT)
	self.rotation = self.rotation + (MathUtils.angleDiff(dir, self.rotation) / 4) * DTMULT

	self.bolt_timer = self.bolt_timer + DTMULT
	if Input.pressed("confirm") and not self.pressed and not self.finished then
		self.pressed = true
		self.chosen_bolt = self.bolt_timer
	end

	if MathUtils.dist(self.x, self.y, self.target_x, self.target_y) <= 10 then
		if not self.final_bolt_set and not self.finished then
			self.final_bolt_set = true
			self.final_bolt = self.bolt_timer
		end
		if self.after_func then
			local damage_bonus, play_sound = 0, false
			if not Game:getConfig("oldRudeBuster") then
				-- Values are rounded since we have to account for different framerates
				-- Don't use floor or ceil since frame rate occasionally drops on low end devices
				-- Which will throw off the values
				self.chosen_bolt = MathUtils.round(self.chosen_bolt)
				self.final_bolt = MathUtils.round(self.final_bolt)
				if self.chosen_bolt > 0 then
					if self.chosen_bolt == self.final_bolt then
						damage_bonus = 30
					elseif self.chosen_bolt == self.final_bolt - 1 then
						damage_bonus = 28
					elseif self.chosen_bolt == self.final_bolt - 2 then
						damage_bonus = 22
					elseif self.chosen_bolt == self.final_bolt - 3 then
						damage_bonus = 20
					elseif self.chosen_bolt == self.final_bolt - 4 then
						damage_bonus = 13
					elseif self.chosen_bolt == self.final_bolt - 5 then
						damage_bonus = 11
					elseif self.chosen_bolt == self.final_bolt - 6 then
						damage_bonus = 10
					end

					if math.abs(self.chosen_bolt - self.final_bolt) <= 2 then
						self.bonus_anim = true
						play_sound = true
					end
				end
			else
				if self.pressed then
					damage_bonus = 30
					play_sound = true
				end
			end
			if not self.finished then
				self.after_func(damage_bonus, play_sound)
			end
		end
		if not self.finished then
			Assets.playSound("rudebuster_hit")
			self.target_x, self.target_y = SCREEN_WIDTH / 2, -SCREEN_HEIGHT
			self.physics.direction = Utils.angle(self.x, self.y, self.target_x, self.target_y)
			self.finished = true
		else
			self:remove()
			return
		end
	end

	super.update(self)
end

return YinYangOrb