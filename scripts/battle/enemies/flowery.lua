local Flowery, super = Class(EnemyBattler)

function Flowery:init()
    super.init(self)

    -- Enemy name
    self.name = "Flowery"
    -- Sets the actor, which handles the enemy's sprites (see scripts/data/actors/flowery.lua)
    self:setActor("flowery")

    -- Enemy health
    self.max_health = 7000
    self.health = 7000
    -- Enemy attack (determines bullet damage)
    self.attack = 5
    -- Enemy defense (usually 0)
    self.defense = 2
    -- Enemy reward
    self.money = 100

    -- Mercy given when sparing this enemy before its spareable (20% for basic enemies)
    self.spare_points = 0

    -- List of possible wave ids, randomly picked each turn
    self.waves = {
        --"basic",
        --"aiming",
        --"movingarena",
        "flowerybullet"
    }

     -- Scripted dialogue
    function Flowery:onTurnStart()
    local turn = Game.battle.turn_count

local dialogue = {
    [1] = "So this is where it all led to, huh?",
    [2] = "idk yet",
    [3] = "Kris, getting tired yet?\nYes? No? Doesn't matter.",
    [4] = "You know, things didn't have to turn out this way...",
    [5] = "But I guess [color:red]YOU[color:reset]\nlike doing things the hard way.",
    [6] = "I may not know what [color:red]YOU[color:reset] are.",
    [7] = "Or what you're after...\nBut I know who's getting hurt.",
    [8] = "Well... just know\nthat you won't get any further.",
    [9] = "Who knows? Maybe in a different root,\nwe could've been friends...",
    [10] = "But who am I kidding?\nYou two have already made your choice.",
}
    
self.dialogue_override = dialogue[turn]
end

    -- Dialogue randomly displayed in the enemy's speech bubble
    self.dialogue = {
        "Kris getting tired yet? No? \nYes? Doesn't matter."
    }

    -- Check text (automatically has "ENEMY NAME - " at the start)
    self.check = "AT 99 DF 99\n* Golden heart and blooming eyes\n* Looks just like a flowery guy!"

    -- Text randomly displayed at the bottom of the screen each turn
    self.text = {
        "* The Flowery gives you a winning\nsmile.",
        "* The power of flowers is\nin the air.",
        "* Seems like this fight is still in its beta...",
        "* The petals sway with the cold breeze.",
    }
    -- Text displayed at the bottom of the screen when the enemy has low health
    self.low_health_text = "* The Flowery looks like it's\nabout to fall over."

    -- Register act called "Smile"
    self:registerAct("Smile")
end

function Flowery:onAct(battler, name)
    if name == "Smile" then
        -- Give the enemy 100% mercy
        self:addMercy(0)
        -- Change this enemy's dialogue for 1 turn
        -- self.dialogue_override = "Nothing is stronger then a flowers dream!"
        -- Act text (since it's a list, multiple textboxes)
        return {
            "* You smile.[wait:5]\n* The Flowery smiles back.",
            "* It seems the Flowery just wants\nhis friends back..."
        }

    elseif name == "Standard" then --X-Action
        -- Give the enemy 50% mercy
        self:addMercy(1)
        return "* "..battler.chara:getName().." glares at\nFlowery."
    end

    -- If the act is none of the above, run the base onAct function
    -- (this handles the Check act)
    return super.onAct(self, battler, name)
end

return Flowery
