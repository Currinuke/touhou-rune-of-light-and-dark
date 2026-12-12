local actor, super = Class(Actor, "giant_kedama")

function actor:init()
    super.init(self)
    self.name = "Giant Kedama"

    self.width = 30
    self.height = 43

    self.hitbox = {2, 12, 16, 16}

    self.path = "npcs/giant_kedama"
    self.default = "idle"

    self.offsets = {
        ["idle"] = {0, 0},
    }
    self.shouldinvert=false
end

function actor:onSpriteInit(sprite)
    sprite:setScale(5,5)
    Game.stage.timer:every(0.25,function()
        if sprite.shouldinvert then
            sprite.shouldinvert=false
            sprite.y=sprite.y+5
        else
            sprite.shouldinvert=true
            sprite.y=sprite.y-5
        end
    end)

end

return actor
