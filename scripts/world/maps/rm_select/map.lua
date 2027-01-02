local Map = Class(Map)

function Map:onEnter()
	local leader = self.world:getSoulPartyCharacter()
	local characters = self.world:getPlayerAndFollowers()

	for _, member in ipairs(characters) do
		if member == leader then
			self.world.player:remove()
		else
			self.world:removeFollower(member):remove()
		end
	end

	local outer = Component(FixedSizing(640, 480))
	outer:setLayout(VerticalLayout({ gap = 0, align = "center" }))
	local inner = Component(FillSizing(), FitSizing())
	inner:setLayout(HorizontalLayout({ gap = 0, align = "center" }))
	local box = BoxComponent(FitSizing())
	local menu = BasicMenuComponent(FitSizing())
	menu:setLayout(VerticalLayout({gap = 0, align = "start"}))
	menu:addChild(SoulMenuItemComponent(Text("Meirin's Shop"), function() self.world:shopTransition("meirinshop", {facing = "down", map = "room1", marker = "shop_exit"}) outer:remove() end))
	menu:addChild(SoulMenuItemComponent(Text("The Legend"), function() Game:fadeIntoLegend("ch1_intro") end))
	menu:addChild(SoulMenuItemComponent(Text("Behind the Tree"), function() self.world:mapTransition("rm_girl", "entry", "up") outer:remove() end))
	menu:addChild(SoulMenuItemComponent(Text("Rumia Fight"), function() self.world:mapTransition("rm_lake_bridge") outer:remove() end))
	menu:addChild(SoulMenuItemComponent(Text("Remilia Fight"), function() self.world:mapTransition("rm_manor_topbattle") outer:remove() end))
	menu:addChild(SoulMenuItemComponent(Text("Flandre Fight"), function() self.world:mapTransition("rm_manor_basement") outer:remove() end))
	menu:addChild(SoulMenuItemComponent(Text("Test Room"), function() self.world:mapTransition("room1") outer:remove() end))
	menu:setFocused()
	box:addChild(menu)
	inner:addChild(box)
	outer:addChild(inner)
	self.world:addChild(outer)
	self.world:setState("FADING")
end

return Map