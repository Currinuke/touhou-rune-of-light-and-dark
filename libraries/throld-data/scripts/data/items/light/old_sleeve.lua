local item, super = Class(LightEquipItem, "light/old_sleeve")

function item:init()
	super.init(self)

	self.name = "Pencil"

	self.type = "weapon"
	self.light = true

	self.description = "Mightier than a sword? Maybe equal at best."

	self.check = "Weapon 1 AT\n* Mightier than a sword?\n* Maybe equal at best."

	self.usable_in = "all"
	self.result_item = nil

	self.bonuses = {
		attack = 1,
		defense = 0
	}

	self.dark_item = "old_sleeve"
end

return item