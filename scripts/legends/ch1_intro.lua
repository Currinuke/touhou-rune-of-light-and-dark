return function(cutscene)
	Game.legend.music:play("legend")
	cutscene:setSpeed(0.5)
	local waits = {8, 6, 6, 6, 10, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 16, 8, 8, 8, 8, 8, 8, 8, 8, 6}
	local total_wait = 0

	for i = 1, 25 do
		if i == 1 then
			local slide = cutscene:slide("legends/intro1")
			slide:setScale(2)
			slide:setOrigin(0.5, 0)
			slide.x = SCREEN_WIDTH / 2
			slide.y = SCREEN_HEIGHT / 2 + 38 + 15
			Game.world.timer:tween(32 * 60 / 110, slide, {y = slide.y - slide.height * slide.scale_y}, nil, function()
				Game.world.timer:after(2 * 60 / 110, function() cutscene:removeSlides() end)
			end)
			cutscene:text("{legend_ch1_intro_1}", "far_left")
		elseif i <= 4 then
			cutscene:text("{legend_ch1_intro_" .. i .. "left}", "far_left")
			cutscene:text("{legend_ch1_intro_" .. i .. "right}", "far_right")
		elseif i <= 8 then
			if i == 6 then
				local slide = cutscene:slide("legends/intro2_1")
				slide:setScale(2)
				slide:setOrigin(0.5, 0.5)
				slide.x = SCREEN_WIDTH / 2
				slide.y = SCREEN_HEIGHT / 3 + 6
			elseif i == 8 then
				local slide = cutscene:slide("legends/intro2_2")
				slide:setScale(2)
				slide:setOrigin(0.5, 0.5)
				slide.x = SCREEN_WIDTH / 2
				slide.y = SCREEN_HEIGHT / 3 + 6
			end

			cutscene:text("{legend_ch1_intro_" .. i .. "}", "left")
		elseif i == 9 then
			cutscene:removeSlides()
			cutscene:hideCover()
			Game.world.timer:after(7 * 60 / 110, function()
				local flash = Rectangle(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)
				flash.alpha = 0
				Game.legend:addChild(flash)
				Game.world.timer:tween(60 / 110, flash, {alpha = 1}, nil, function()
					flash:fadeOutAndRemove(60 / 110)
				end)
			end)
			cutscene:text("{legend_ch1_intro_9}", "top_left")
		elseif i <= 15 then
			if i == 10 then
				cutscene:slide("legends/intro3"):setScale(2)
			elseif i == 13 then
				Game.world.timer:after(6 * 60 / 110, function() cutscene:removeSlides() end)
			elseif i == 14 then
				cutscene:slide("legends/intro4_1"):setScale(2)
			elseif i == 15 then
				cutscene:slide("legends/intro4_2"):setScale(2)
				Game.world.timer:after(6 * 60 / 110, function() cutscene:removeSlides() end)
			end

			cutscene:text("{legend_ch1_intro_" .. i .. "}", "middle_bottom")
		elseif i == 16 then
			cutscene:slide("legends/intro5_1"):setScale(2)
			cutscene:text("{legend_ch1_intro_16left}", "text_human")
			cutscene:musicWait((total_wait + 4) * 60 / 110)
			cutscene:slide("legends/intro5_2"):setScale(2)
			cutscene:text("{legend_ch1_intro_16middle}", "text_monster")
			cutscene:musicWait((total_wait + 8) * 60 / 110)
			cutscene:slide("legends/intro5_3"):setScale(2)
			Game.world.timer:after(6 * 60 / 110, function() cutscene:removeSlides() end)
			cutscene:text("{legend_ch1_intro_16right}", "text_prince")
		elseif i <= 20 then
			if i == 17 then
				cutscene:slide("legends/intro6"):setScale(2)
			elseif i == 20 then
				cutscene:removeSlides()
			end

			cutscene:text("{legend_ch1_intro_" .. i .. "}", "middle_bottom")
		elseif i <= 23 then
			if i == 21 then
				cutscene:showCover()
				local slide = cutscene:slide("legends/intro7")
				slide:setScale(2)
				slide:setOrigin(100 / 280, 0)
				slide.x = SCREEN_WIDTH / 2
				slide.y = SCREEN_HEIGHT / 2 + 38 + 12 - 222
				Game.world.timer:tween(12 * 60 / 110, slide, {y = slide.y + 222 - slide.height * slide.scale_y}, nil, function()
					Game.world.timer:after(12 * 60 / 110, function()
						Game.world.timer:tween(8 * 60 / 110, slide, {x = slide.x - 80 * slide.scale_x + 2})
					end)
				end)
			end
			cutscene:text("{legend_ch1_intro_" .. i .. "}", "left")
		elseif i <= 25 then
			cutscene:text("{legend_ch1_intro_" .. i .. "}", "far_left")
		end
		total_wait = total_wait + (waits[i] or 0)
		Kristal.Console:push("wait(" .. tostring(i) .. "): " .. tostring(waits[i]) .. " - total: " .. tostring(total_wait))
		cutscene:musicWait(total_wait * 60 / 110)
		cutscene:removeText()
	end

	Game.legend.music:stop()
end