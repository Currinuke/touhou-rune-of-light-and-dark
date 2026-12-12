local actor, super = Class(Actor, "kagerou")

function actor:init()
	super.init(self)

	self.name = "Kagerou"

	self.width = 25
	self.height = 41

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/kagerou"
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
