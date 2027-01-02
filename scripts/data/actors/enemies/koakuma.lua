local actor, super = Class(Actor, "koakuma")

function actor:init()
    super.init(self)

    self.name = "Koakuma"

    self.width = 35
    self.height = 44

    self.hitbox = {11, 30, 13, 14}

    self.color = {1, 0, 0}

    self.flip = nil

    self.path = "enemies/koakuma"
    self.default = "walk/right"

    self.voice = "koakuma"
    self.portrait_path = "face/koakuma"
    self.portrait_offset = {-22, -14}

    self.talk_sprites = {}

    self.animations = {
        ["walk/right"] = {"walk/right", 1/10, true},
        ["walk/left"] = {"walk/left", 1/10, true},

        ["poke"] = {"poke", 1/5, true},
        ["scared"] = {"scared", 1/10, false, next = "tremble"},
        ["tremble"] = {"tremble", 1/10, true}
    }

    self.offsets = {
        ["walk/right"] = {0, 0},
        ["walk/left"] = {0, 0},
        
        ["poke"] = {0, -1},
        ["scared"] = {-14, 0},
        ["tremble"] = {-14, 12}
    }
end

return actor