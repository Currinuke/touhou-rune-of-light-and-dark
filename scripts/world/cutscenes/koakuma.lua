return {
	bridge = function(cutscene, event)
		local kogasa = Game.world.player
		local seija = cutscene:getCharacter("seija")
		local koakuma = cutscene:getCharacter("koakuma")
		local rumia = cutscene:getCharacter("rumia")
		local rin = cutscene:getCharacter("rin")

		if kogasa and seija and koakuma and rumia and rin then
			local triggered = Game.world.map:getFlag("bridge_cutscene")
			local noskip = false

			if triggered then
				cutscene.text = HookSystem.override(cutscene.text, function(orig, ...)
					if not noskip then
						return true
					end
					orig(...)
				end)
			else
				Game.world.map:setFlag("bridge_cutscene", true)
			end

			cutscene:setSpeaker(koakuma)
			cutscene:text("{world_rm_lake_bridge_cutscene_1}", "smile_left")

			local x = event.x + event.width / 2 + 10
			local y = event.y + event.height * 0.75

			cutscene:detachFollowers()
			cutscene:detachCamera()
			cutscene:walkTo(kogasa, x + 80, y + 12, 1, "up")
			cutscene:walkTo(rin, x + 20, y + 12, 1, "up")
			cutscene:walkTo(seija, x - 40, y + 12, 1, "up")
			local chest = cutscene:getCharacter("bridge_chest")
			cutscene:setSprite(chest, "closed")
			cutscene:wait(1.2)

			cutscene:text("{world_rm_lake_bridge_cutscene_2}", "smile_right")
			cutscene:text("{world_rm_lake_bridge_cutscene_3}", "smile_left")
			cutscene:text("{world_rm_lake_bridge_cutscene_4}", "angry", "rin")
			cutscene:text("{world_rm_lake_bridge_cutscene_5}", "smile_left")
			cutscene:text("{world_rm_lake_bridge_cutscene_6}", "smile_right")
			cutscene:text("{world_rm_lake_bridge_cutscene_7}", "neutral")
			cutscene:text("{world_rm_lake_bridge_cutscene_8}", "bangs/mad", "seija")

			cutscene:walkTo(kogasa, x + 280, y - 20, 2, "right")
			cutscene:walkTo(rin, x + 220, y - 20, 2, "right")
			cutscene:walkTo(seija, x + 160, y - 20, 2, "right")
			cutscene:panToSpeed("camera")
			cutscene:wait(4)

			cutscene:text("{world_rm_lake_bridge_cutscene_9}", "smile", "rin")
			cutscene:text("{world_rm_lake_bridge_cutscene_10}", "bangs/unhappy", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_11}", "excited")
			cutscene:text("{world_rm_lake_bridge_cutscene_12}", "bangs/upset_narrow", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_13}", "bangs/smile_mad", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_14}", "afraid")

			local rx = rumia.x
			cutscene:walkTo(rumia, rx - 82, rumia.y, 1)
			cutscene:wait(1.5)
			Assets.playSound("boarditemget", 0.8)
			cutscene:setAnimation(rumia, "get_axe")
			cutscene:setSprite(chest, "empty")
			local axe = Game.world:addChild(Sprite("enemies/rumia/axe", rumia.x, rumia.y - 65))
			axe:setLayer(0.5)
			axe:setOrigin(0.5, 0.5)
			axe:setScale(2, 2)
			Game.world.timer:tween(0.2, axe, {y = axe.y - 20}, nil, function()
				axe.layer = 0.6
				Game.world.timer:tween(0.2, axe, {y = axe.y + 20})
			end)
			cutscene:wait(1)
			Game.world.timer:after(0.2, function()
				axe:remove()
				cutscene:setAnimation(rumia, "battle/attack")
			end)
			local slashsound = Game.world.timer:every(0.2, function()
				Assets.playSound('laz_c', 0.3)
			end)
			cutscene:wait(0.5)
			cutscene:text("{world_rm_lake_bridge_cutscene_15}", "explain")
			Game.world.timer:cancel(slashsound)
			rumia.alpha = 0
			cutscene:startEncounter("rumia", true, rumia)

			noskip = true
			cutscene:text("{world_rm_lake_bridge_cutscene_16}", "bangs/surprise_b", "seija")
			cutscene:wait(cutscene:walkTo(koakuma, rx - 120, koakuma.y, 1))
			cutscene:setAnimation(koakuma, "left")
			cutscene:text("{world_rm_lake_bridge_cutscene_17}", "smile_left")
			cutscene:text("{world_rm_lake_bridge_cutscene_18}", "smile_right")
			cutscene:text("{world_rm_lake_bridge_cutscene_19}", "smile_right")
			cutscene:text("{world_rm_lake_bridge_cutscene_20}", "bangs/smile", "seija")

			cutscene:setSpeaker(rin)
			cutscene:text("{world_rm_lake_bridge_cutscene_21}", "sad")

			cutscene:look(kogasa, "left")
			cutscene:look(rin, "left")

			cutscene:text("{world_rm_lake_bridge_cutscene_22}", "sad")
			cutscene:text("{world_rm_lake_bridge_cutscene_23}", "sad")
			cutscene:text("{world_rm_lake_bridge_cutscene_24}", "sad")
			cutscene:text("{world_rm_lake_bridge_cutscene_25}", "smile_b")
			cutscene:text("{world_rm_lake_bridge_cutscene_26}", "smile_b")
			cutscene:text("{world_rm_lake_bridge_cutscene_27}", "bangs/neutral", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_28}", "bangs/neutral", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_29}", "bangs/neutral", "seija")

			cutscene:look(rin, "down")
			cutscene:wait(1)
			cutscene:look(rin, "left")

			cutscene:text("{world_rm_lake_bridge_cutscene_30}", "suspicious")
			cutscene:text("{world_rm_lake_bridge_cutscene_31}", "bangs/neutral_narrow", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_32}", "smile_left", "koakuma")

			cutscene:look(rin, "down")
			cutscene:wait(1)
			cutscene:look(rin, "left")

			cutscene:text("{world_rm_lake_bridge_cutscene_33}", "sad_b")

			cutscene:look(seija, "down")
			cutscene:wait(1)
			cutscene:look(seija, "right")

			cutscene:text("{world_rm_lake_bridge_cutscene_34}", "bangs/smile_narrow", "seija")
			cutscene:text("{world_rm_lake_bridge_cutscene_35}", "nervous")
			cutscene:text("{world_rm_lake_bridge_cutscene_36}", "suspicious")
			cutscene:text("{world_rm_lake_bridge_cutscene_37}", "suspicious")
			cutscene:text("{world_rm_lake_bridge_cutscene_38}", "suspicious")
			cutscene:text("{world_rm_lake_bridge_cutscene_39}", "sad")

			cutscene:look(seija, "down")
			cutscene:wait(1)
			cutscene:look(seija, "right")
			cutscene:setSpeaker(seija)
			cutscene:text("{world_rm_lake_bridge_cutscene_40}", "bangs/upset")
			cutscene:text("{world_rm_lake_bridge_cutscene_41}", "bangs/neutral")
			cutscene:text("{world_rm_lake_bridge_cutscene_42}", "bangs/smile")

			Game.world.timer:after(0.2, function()
				cutscene:look(rin, "down")
			end)

			local seija_y = seija.y + 20
			cutscene:walkTo(seija, seija.x, seija_y, 1, "up", true)
			cutscene:text("{world_rm_lake_bridge_cutscene_43}", "bangs/smile")
			cutscene:wait(function() return seija_y == seija.y end)
			Game.world.timer:after(0.2, function()
				cutscene:look(rin, "right")
				cutscene:look(kogasa, "down")
				Game.world.timer:after(0.2, function()
					cutscene:look(kogasa, "right")
				end)
			end)
			cutscene:wait(cutscene:walkTo(seija, seija.x + 460, seija.y, 1.3, "left"))

			cutscene:text("{world_rm_lake_bridge_cutscene_44}", "bangs/smile_mad")
			cutscene:text("{world_rm_lake_bridge_cutscene_45}", "bangs/smile_mad")
			cutscene:text("{world_rm_lake_bridge_cutscene_46}", "bangs/smile_mad")
			cutscene:text("{world_rm_lake_bridge_cutscene_47}", "bangs/smile_mad")
			cutscene:text("{world_rm_lake_bridge_cutscene_48}", "excited", "koakuma")
			cutscene:text("{world_rm_lake_bridge_cutscene_49}", "excited_right", "koakuma")
			cutscene:text("{world_rm_lake_bridge_cutscene_50}", "bangs/smile_eye")
			cutscene:text("{world_rm_lake_bridge_cutscene_51}", "surprise", "rin")
			cutscene:text("{world_rm_lake_bridge_cutscene_52}", "excited_right", "koakuma")
			cutscene:text("{world_rm_lake_bridge_cutscene_53}", "bangs/smile_eye")
			cutscene:text("{world_rm_lake_bridge_cutscene_54}", "excited_right", "koakuma")
			cutscene:text("{world_rm_lake_bridge_cutscene_55}", "bangs/smile_eye")
			cutscene:text("{world_rm_lake_bridge_cutscene_56}", "excited_right", "koakuma")
			cutscene:text("{world_rm_lake_bridge_cutscene_57}", "bangs/smile_narrow")
			cutscene:text("{world_rm_lake_bridge_cutscene_58}", "bangs/smile_mad")
			cutscene:text("{world_rm_lake_bridge_cutscene_59}", "excited_right", "koakuma")

			cutscene:setAnimation(koakuma, "right")
			cutscene:walkTo(koakuma, koakuma.x + 460, koakuma.y, 1.3)
			cutscene:walkTo(seija, seija.x + 460, seija.y, 1.3)
			Assets.playSound("board_mantle_laugh_mid")
			cutscene:wait(2)
			koakuma:setFlag("dont_load", true)
			koakuma:remove()
			Game:removePartyMember("seija")
			Game:removeFollower("seija")
			seija:remove()

			cutscene:wait(cutscene:walkTo(rin, rx - 280, rin.y, 1.8, "left"))
			cutscene:setSpeaker(rin)
			cutscene:text("{world_rm_lake_bridge_cutscene_60}", "sad_cry")
			cutscene:text("{world_rm_lake_bridge_cutscene_61}", "cry_b")
			cutscene:text("{world_rm_lake_bridge_cutscene_62}", "sad_cry")
			cutscene:text("{world_rm_lake_bridge_cutscene_63}", "cry_b")
			cutscene:text("{world_rm_lake_bridge_cutscene_64}", "sad_cry_b")
			cutscene:text("{world_rm_lake_bridge_cutscene_65}", "smile_cry")
			cutscene:text("{world_rm_lake_bridge_cutscene_66}", "smile_b")

			cutscene:alignFollowers()
			cutscene:attachFollowers()
			cutscene:attachCamera(1.6)
		end
	end
}
