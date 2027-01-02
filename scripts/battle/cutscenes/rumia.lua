return {
	heal = function(cutscene, encounter, enemy)
		local healed = encounter.healed or 0
		Assets.playSound("spellcast")
		Assets.playSound("magicsprinkle")

		local darkeffectcount = 0
		local heal_finished = false
		local anim_finished = false
		enemy:setAnimation("get_axe")
		enemy:shake(6, 0, 3)
		Game.battle.timer:every(0.1, function()
			darkeffectcount = darkeffectcount + 1
			local tx, ty = enemy.x - 160, enemy.y - 80
			local randomangle = math.rad(MathUtils.random(0, 360))
			local darkeffect = Game.battle:addChild(DarkEffect(tx + 80 * math.cos(randomangle), ty + 80 * math.sin(randomangle)))
			darkeffect.alpha = 0
			Game.battle.timer:tween(1, darkeffect, {x = tx, y = ty, alpha = 1}, nil, function()
				darkeffect:fadeOutAndRemove(0.5)
			end)
			if darkeffectcount == 8 then
				return false
			end
		end)
		Game.battle.timer:after(2.5, function()
			enemy:heal(enemy.max_health - enemy.health)
			heal_finished = true
			Game.battle.timer:after(0.5, function()
				anim_finished = true
				enemy:setAnimation("battle/idle")
				enemy:shake(6, 0, 3)
			end)
		end)

		if healed <= 0 then
			-- 初次触发
			local rin = cutscene:getCharacter("rin")
			local seija = cutscene:getCharacter("seija")

			if not rin.is_down then
				cutscene:setSprite(rin, "battle/hurt")
				cutscene:shakeCharacter(rin, 4, 0, 2)
				cutscene:battlerText(rin, "{battle_rumia_heal_1}", {advance = false, right = true})
			end

			cutscene:wait(cutscene:text("{battle_rumia_heal_text_1}[func:anim]", nil, nil, {advance = false, wait = true, functions = {anim = function()
				cutscene:wait(function() return heal_finished end)
			end}}))

			cutscene:closeText()
			cutscene:text("{battle_rumia_heal_text_2}")

			if not rin.is_down then
				local text = "{battle_rumia_heal_2}"
				if enemy.last_attackers and #enemy.last_attackers > 0 then
					-- 除正邪外的其他人在本回合攻击
					text = "{battle_rumia_heal_2_alt}"
				end

				cutscene:battlerText(rin, text, {right = true})

				if not seija.is_down then
					cutscene:battlerText("seija", "{battle_rumia_heal_3}", {right = true})
					cutscene:battlerText("seija", "{battle_rumia_heal_4}", {right = true})
				end
			end
		else
			cutscene:wait(cutscene:text("{battle_rumia_heal_text_1_alt}[func:anim]", nil, nil, {advance = false, wait = true, functions = {anim = function()
				cutscene:wait(function() return anim_finished end)
			end}}))

			if healed < 3 then
				cutscene:text("{battle_rumia_heal_text_2}")
			end
		end

		if healed < 3 then
			enemy.attack = enemy.attack + 1
			healed = healed + 1
			encounter.healed = healed
		end

		enemy.current_target = nil
		enemy.wave_override = "empty_wave"
	end,

	act_wind = function(cutscene, battler, enemy)
		local points = 0
		cutscene:text("{battle_rumia_wind_text_1}")
		cutscene:text("{battle_rumia_wind_text_2}[func:qte]", nil, nil, {advance = false, wait = true, skip = false, functions = {qte = function()
			local finished = false
			local wind = Game.battle:addChild(RumiaWind(SCREEN_WIDTH / 2, SCREEN_HEIGHT / 2))
			local counter = 0
			cutscene:during(function()
				if wind.finished then
					finished = true
					wind:remove()
					points = counter * 5
					return false
				else
					if Input.pressed("confirm") then
						enemy:setAnimation("get_axe")
						enemy:shake(6, 0, 3)
						counter = counter + 1
						wind.after_func(enemy.x - 80, enemy.y - 80)
					end
				end
			end)
			cutscene:wait(function() return finished end)
		end}})

		enemy:setAnimation("battle/idle")
		if points > 0 then
			enemy:addMercy(points)
			if enemy.mercy >= 100 then
				enemy:setTired(true)
			end
		end
	end,

	act_seijas_idea = function(cutscene, battler, enemy)
		cutscene:closeText()
	end
}