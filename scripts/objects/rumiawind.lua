local rumiawind, super = Class(Object, "RumiaWind")

function rumiawind:init(x, y, angle)
	super.init(self, x, y, angle)
	self:setSprite("enemies/rumia/darkness")
	self.alpha = 1
	self:setOrigin(0.5, 0.5)

	self.timermax = 60
	self.after_func = function(x, y)
		local tx, ty = x + MathUtils.random(-10, 10), y + MathUtils.random(-40, 40)

		for _ = 1, MathUtils.random(1, 4) do
			local darkeffect = Game.battle:addChild(DarkEffect(tx, ty))
			darkeffect.alpha = 0
			darkeffect:setOrigin(0.5, 0.5)
			darkeffect:setScale(1, 1)
			Game.battle.timer:tween(0.2, darkeffect, {alpha = 1})
			Game.battle.timer:tween(1.2, darkeffect, {x = tx + 240}, nil, function()
				Game.battle.timer:tween(0.4, darkeffect, {x = tx + 320, alpha = 0}, nil, function()
					darkeffect:remove()
				end)
			end)
		end
	end
end

function rumiawind:update()
	super.update(self)
	self.timer = (self.timer or self.timermax) - DTMULT
	if self.timer <= 0 then
		self.finished = true
	end
end

function rumiawind:draw()
	love.graphics.setColor(0, 1, 1, self.alpha)
	local length = math.max(math.ceil(self.timer) / self.timermax, 0)
	local width = SCREEN_WIDTH / 4
	love.graphics.rectangle("fill", 0, 80, length * width, 20)
end

function rumiawind:setSprite(sprite)
	if self.sprite then
		self.sprite:remove()
	end
	self.sprite = Sprite(sprite, 0, 0)
	self:addChild(self.sprite)
	self:setSize(self.sprite:getSize())
end

return rumiawind