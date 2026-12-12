local actor, super = Class(Actor, "goblin")

function actor:init()
    super.init(self)
    self.name = "Goblin"

    self.width = 30
    self.height = 43

    self.hitbox = {2, 12, 16, 16}

    self.path = "npcs/goblin"
    self.default = "idle"

    self.animations = {
		["idle"] = {"idle", 1/5, true},
	}

    self.offsets = {
        ["idle"] = {0, 0},
    }
end

return actor
