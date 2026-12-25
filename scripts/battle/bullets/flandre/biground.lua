local BigRound, super = Class(DoubleBullet)

function BigRound:init(x, y, no_damage)
    super.init(self, x, y, "bullets/remilia/biground",no_damage)
    self.collider = CircleCollider(self, self.width / 2, self.height / 2, self.height / 3)
    self.layer = BATTLE_LAYERS['above_bullets']
    self.destroy_on_hit=false
end

function BigRound:update()
    super.update(self)
end

return BigRound