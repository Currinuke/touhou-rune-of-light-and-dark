local actor, super = Class(Actor, "rumia")

function actor:init()
	super.init(self)

	self.name = "Rumia"

	self.width = 40
	self.height = 49

	self.hitbox = {12, 34, 19, 14}

	self.color = {1, 0, 0}

	self.flip = nil

	self.path = "enemies/rumia"
	self.default = "idle"

	self.talk_sprites = {}

	self.animations = {
		["idle"] = {"idle", 1/10, true},
		["obtain_axe"] = {"obtain_axe", 0, false},

		["battle/idle"] = {"battle/idle", 1/10, true},
		["battle/attack"] = {"battle/attack", 1/15, false},
		["hurt"] = {"battle/hurt", 1/10, false}
	}

	self.offsets = {
		["idle"] = {0, 0},
		["obtain_axe"] = {8, 4},
		
		["battle/idle"] = {-4,0},
		["battle/attack"] = {-25,-3},
		["hurt"] = {0, 0}
	}
end

function actor:onSpriteInit(sprite)
	sprite:setScale(1,1)
end

return actor
