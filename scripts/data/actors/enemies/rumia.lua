local actor, super = Class(Actor, "rumia")

function actor:init()
	super.init(self)

	self.name = "Rumia"

	self.width = 28
	self.height = 32

	self.hitbox = {5, 22, 20, 10}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/rumia"
	self.default = "walk/left"

	self.talk_sprites = {}

	self.animations = {
		["walk/left"] = {"walk/left", 1/10, true},
		["walk/right"] = {"walk/right", 1/10, true},
		["get_axe"] = {"get_axe", 0, false},

		["battle/idle"] = {"battle/idle", 1/10, true},
		["battle/attack"] = {"battle/attack", 1/10, true},
		["battle/hurt"] = {"battle/hurt", 1/10, false},

		["hurt"] = {"battle/hurt", 1/10, false}
	}

	self.offsets = {
		["walk/left"] = {0, 0},
		["walk/right"] = {0, 0},
		["get_axe"] = {5, 0},

		["battle/idle"] = {-8, -4},
		["battle/attack"] = {-18, -9},
		["battle/hurt"] = {5, 1},

		["hurt"] = {5, 1}
	}
end

return actor
