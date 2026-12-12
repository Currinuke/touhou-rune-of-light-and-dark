local actor, super = Class(Actor, "daiyousei")

function actor:init()
	super.init(self)

	self.name = "Daiyousei"

	self.width = 25
	self.height = 41

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/daiyousei"
	self.default = "idle"

	self.talk_sprites = {}

	self.animations = {
		--["idle"] = {"idle", 1/10, true},
		["resting"] = {"resting", 1/10, true},
	}

	self.offsets = {
		--["idle"] = {0, 0},
		["resting"] = {0, 0},
	}
end

return actor
