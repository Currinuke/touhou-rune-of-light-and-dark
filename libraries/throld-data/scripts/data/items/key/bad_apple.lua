local item, super = Class(Item, "bad_apple")

function item:init()
	super.init(self)

	self.name = "Bad Apple"
	self.use_name = nil

	self.type = "key"

	self.effect = ""
	self.shop = ""
	self.description = "Not too important, not too unimportant."

	self.price = 0
	self.can_sell = false

	self.target = "none"
	self.usable_in = "world"
	self.result_item = nil
	self.instant = false
end

function item:onWorldUse()
	Assets.playSound("egg")
	Game.world:showText("{item_bad_apple_use}")
end


function item:convertToLight(inventory)
	return "light/bad_apple"
end

return item