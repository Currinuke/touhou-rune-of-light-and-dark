local SeijaBombExplode, super = Class(Sprite, "SeijaBombExplode")

function SeijaBombExplode:init(x, y)
	super.init(self, "effects/seijabomb/explode", x, y)
	self:setOrigin(0.5, 0.5)
	self:setScale(2.5, 2.5)
	self:play(1/15, true)
	self.collider = CircleCollider(self, self.width / 2, self.height / 2, 4)
	self.alpha = 1
	self.layer = 0.7
end

function SeijaBombExplode:update()
	if self.playing then
		local radius = {4, 17, 33, 49, 75, 81, 96}
		-- self.collider.radius = radius[self.frame]
		self.collider = CircleCollider(self, self.width / 2, self.height / 2, radius[self.frame])
	end

	super.update(self)
end

return SeijaBombExplode