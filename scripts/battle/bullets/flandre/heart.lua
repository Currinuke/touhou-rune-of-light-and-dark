local heart, super = Class(DoubleBullet)

function heart:init(x, y, no_damage)
    super.init(self, x, y, "bullets/flandre/heart",no_damage)
end

function heart:update()
    super.update(self)
end

return heart