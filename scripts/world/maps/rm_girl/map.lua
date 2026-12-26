local Map = Class(Map)

function Map:onEnter()
	local seija = Game.world:removeFollower("seija")
 	if seija then seija:remove() end
	local rin = Game.world:removeFollower("rin")
	if rin then rin:remove() end
	local reisen = Game.world:removeFollower("reisen")
	if reisen then reisen:remove() end
end

return Map