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
	self.default = "idlel"

	self.talk_sprites = {}

	self.animations = {
		["idlel"] = {"idlel", 1/10, true},
		["idler"] = {"idler", 1/10, true},
		["getaxe"] = {"getaxe", 0, false},

		["battle/idle"] = {"battle/idle", 1/10, true},
		["battle/attack"] = {"battle/attack", 1/10, true},
		["hurt"] = {"battle/hurt", 1/10, false}
	}

	self.offsets = {
		["idlel"] = {0, 0},
		["idler"] = {0, 0},
		["getaxe"] = {5, 0},
		
		["battle/idle"] = {-8,-4},
		["battle/attack"] = {-18,-9},
		["hurt"] = {5, 1}
	}
end

return actor
