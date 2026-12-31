local item, super = Class(LightEquipItem, "light/halloween_sleeve")

function item:init()
	super.init(self)

	self.name = "Halloween Sleeve"

	self.type = "weapon"
	self.light = true

	self.description = "Orange with black bats on it."

	self.check = "Weapon 1 AT\n* Orange with black bats on it."

	self.usable_in = "all"
	self.result_item = nil

	self.bonuses = {
		attack = 1,
		defense = 0
	}

	self.dark_item = "halloween_sleeve"
end

return item