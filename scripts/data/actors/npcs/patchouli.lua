local actor, super = Class(Actor, "patchouli")

function actor:init()
    super.init(self)
    self.name = "Patchouli"

    self.width = 24
    self.height = 46

    self.hitbox = {2, 12, 16, 16}

    self.path = "npcs/patchouli"
    self.default = "idle"

    self.offsets = {
        ["idle"] = {0, 0},
    }
end

return actor
