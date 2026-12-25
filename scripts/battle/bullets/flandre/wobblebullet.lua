local WobbleBullet, super = Class(DoubleBullet)

function WobbleBullet:init(x, y, no_damage)
    super.init(self, x, y, "bullets/flandre/wobblebullet",no_damage)
end

function WobbleBullet:update()
    super.update(self)
end

return WobbleBullet