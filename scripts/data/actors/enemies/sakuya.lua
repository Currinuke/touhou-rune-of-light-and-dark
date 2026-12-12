local actor, super = Class(Actor, "sakuya")

function actor:init()
	super.init(self)

	self.name = "Sakuya"

	self.width = 17
	self.height = 36

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/sakuya"
	self.default = "idle"

	self.talk_sprites = {}

	self.animations = {
		["idle"] = {"idle", 0, false},
		["coolshirt"] = {"coolshirt", 0, false},
	}

	self.offsets = {
		["idle"] = {0, 0},
		["coolshirt"] = {0, 0},
	}
end

return actor
