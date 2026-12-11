local Flowery, super = Class(Encounter)

function Flowery:init()
    super.init(self)

    -- Text displayed at the bottom of the screen at the start of the encounter
    self.text = "* The air is filled with the scent of icy flowers"

    -- Battle music ("battle" is rude buster)
    self.music = "flower_man"
    -- Enables the purple grid battle background
    self.background = true

    -- Add the Flowery enemy to the encounter
    self:addEnemy("flowery")

    --- Uncomment this line to add another!
    --self:addEnemy("flowery")
end

return Flowery
