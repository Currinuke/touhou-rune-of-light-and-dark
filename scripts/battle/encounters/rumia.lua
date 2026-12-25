local Rumia, super = Class(Encounter)

function Rumia:init()
	super.init(self)
	self.text = Game:loc("encounter_rumia_start")
	self.music = "rumia"
	self.hide_world = true
	self.rumia = self:addEnemy("rumia")
end

function Rumia:onActionsEnd()
	if self.rumia.health <= self.rumia.max_health / 5 then
		Game.battle:startCutscene("rumia", "heal", self, self.rumia)
		-- Game.battle:setState("DEFENDINGEND", "WAVEENDED")
		return true
	end
end

function Rumia:getNextWaves()
	local waves = super.getNextWaves(self)

	if Game.battle.turn_count == 1 then
		waves[1] = "rumia/wave1"
	elseif Game.battle.turn_count == 2 then
		waves[1] = "rumia/wave2"
	end
	
	return waves
end

--pv用。
--[[function Rumia:onStateChange(old,new)
	if old=='INTRO' and new=='ACTIONSELECT' then
		local rect=Game.battle:addChild(Rectangle(0,0,640,480))
		rect.layer=BATTLE_LAYERS['top']
		rect.alpha=0.75
		Game.battle.timer:tween(1.5,rect,{alpha=0})
		Game.battle.timer:after(55,function()
			Game.battle.music:fade(0.2,6)
			rect:setColor(0,0,0)
			Game.battle.timer:tween(6,rect,{alpha=1})
		end)
	end
end]]

return Rumia