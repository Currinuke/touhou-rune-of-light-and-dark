local Rumia, super = Class(Encounter)

function Rumia:init()
	super.init(self)
	self.text = Game:loc("encounter_rumia_start")
	self.music = "rumia"
	self.hide_world = true
	self.rumia = self:addEnemy("rumia")
end

function Rumia:onActionsEnd()
	if self.rumia.health <= self.rumia.max_health * 0.2 then
		Game.battle:startCutscene("rumia", "heal", self, self.rumia)
		return true
	end
end

function Rumia:getNextWaves()
	if Game.battle.turn_count == 1 then
		return {"rumia/wave1"}
	elseif Game.battle.turn_count == 2 then
		return {"rumia/wave2"}
	end
	return super.getNextWaves(self)
end

function Rumia:onDialogueEnd()
	if self.rumia.wave_override == "empty_wave" then
		self.rumia.wave_override = nil
		Game.battle:setState("ACTIONSELECT")
	else
		super.onDialogueEnd(self)
	end
end

function Rumia:onStateChange(old, new, reason)
	if old == "INTRO" and new == "ACTIONSELECT" then
		--pv用。
		--[[
		local rect = Game.battle:addChild(Rectangle(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT))
		rect.layer = BATTLE_LAYERS['top']
		rect.alpha = 0.75
		Game.battle.timer:tween(1.5, rect, {alpha = 0})
		Game.battle.timer:after(55, function()
			Game.battle.music:fade(0.2, 6)
			rect:setColor(0 ,0, 0)
			Game.battle.timer:tween(6, rect, {alpha = 1})
		end)
		--]]
	end
end

return Rumia