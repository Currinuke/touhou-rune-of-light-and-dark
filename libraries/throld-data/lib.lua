local Lib = {}

function Lib:init()
	MUSIC_VOLUMES["battle"] = 1.15

	MUSIC_LOOPINGS = MUSIC_LOOPINGS or {}
	-- MUSIC_LOOPINGS["battle"] = {begin = 0.88, loopend = 127.94}
	-- 2 ~ 290 * (60 / 136), 136 = bpm
	MUSIC_LOOPINGS["battle"] = {begin = (2 * 60) / 136}

	HookSystem.hook(Music, "update", function(orig, ...)
		orig(...)

		for _, handler in ipairs(Music.getAll()) do
			if handler.looping then
				if MUSIC_LOOPINGS[handler.current] then
					local loop_table = MUSIC_LOOPINGS[handler.current]
					local time = handler:tell()

					if loop_table.begin and time >= loop_table.begin then
						handler.looping_started = true
					elseif handler.looping_started then
						handler:seek(loop_table.begin)
					end

					if loop_table.final and time > loop_table.final then
						handler:seek(loop_table.begin)
					end
				end
			end
		end
	end)
end

return Lib