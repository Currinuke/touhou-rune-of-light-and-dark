local diamond, super = Class(DoubleBullet)

function diamond:init(x, y, no_damage)
    super.init(self, x, y, "bullets/flandre/diamondbullet",no_damage)
    self:setScale(1)
end

function diamond:update()
    super.update(self)
end

return diamond