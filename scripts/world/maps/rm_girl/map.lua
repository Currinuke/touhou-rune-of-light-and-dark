local Map = Class(Map)

function Map:onEnter()
	local leader = Game.world:getSoulPartyCharacter()
	local characters = Game.world:getPlayerAndFollowers()

	for _, member in ipairs(characters) do
		if member ~= leader then
			Game.world:removeFollower(member):remove()
		end
	end
end

return Map