local actor, super = Class(Actor, "yousei_blue")

function actor:init()
	super.init(self)

	self.name = "Yousei"

	self.width = 35
	self.height = 32

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/yousei_blue"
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
