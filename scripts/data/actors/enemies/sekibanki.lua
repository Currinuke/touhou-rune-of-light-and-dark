local actor, super = Class(Actor, "sekibanki")

function actor:init()
	super.init(self)

	self.name = "Sekibanki"

	self.width = 17
	self.height = 36

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/sekibanki"
	self.default = "idle"

	self.talk_sprites = {}

	self.animations = {
		["idle"] = {"idle", 1/5, true},
	}

	self.offsets = {
		["idle"] = {0, 0},
	}
end

return actor
