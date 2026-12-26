local Map = Class(Map)

function Map:onExit()
	local find = ((not Game:getFlag("ch1_found_girl", false)) and MathUtils.random() <= 2)

	if find then
		self.world:mapTransition("rm_girl")
	end
end

return Map