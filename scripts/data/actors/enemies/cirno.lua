local actor, super = Class(Actor, "cirno")

function actor:init()
	super.init(self)

	self.name = "Cirno"

	self.width = 20
	self.height = 40

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/cirno"
	self.default = "idle"

	self.talk_sprites = {}

	self.animations = {
		["idle"] = {"idle", 1/5, true},
		["talk"] = {"talk", 1/5, true},
	}

	self.offsets = {
		["idle"] = {0, 0},
		["talk"] = {0, 0},
	}
end

return actor
