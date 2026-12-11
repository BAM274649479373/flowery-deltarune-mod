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
        "basic",
        "aiming",
        "movingarena"
    }

     -- Scripted dialogue
    function Flowery:onTurnStart()
    local turn = Game.battle.turn_count

    local dialogue = {
        [1] = "Well, look who showed up!",
        [2] = "idk yet",
        [3] = "Kris getting tired yet?\nYes? No? Doesn't matter.",
        [4] = "You know, things didn't have to be this way...",
        [5] = "But i guess [color:red]YOU[color:reset]\nlike doing things the hard way",
        [6] = "I may not know what [color:red]YOU[color:reset] are.",
        [7] = "or what your goals\nare but it involves hurting others...",
    }

    self.dialogue_override = dialogue[turn]
end

    -- Dialogue randomly displayed in the enemy's speech bubble
    self.dialogue = {
        "So, what are you guys doing afrer this?"
    }
    self.dialogue = {
        "Test speach!"
    }
    self.dialogue = {
        "jarona!"
    }
        self.dialogue = {
        "Kris getting tired yet? No? \nYes? Doesn't matter."
    }

    -- Check text (automatically has "ENEMY NAME - " at the start)
    self.check = "AT 99 DF 99\n* Golden heart and blooming eye\n* Looks just like a flowery guy!"

    -- Text randomly displayed at the bottom of the screen each turn
    self.text = {
        "* The Flowery gives you a winning\nsmile.",
        "* The power of flowers is\nin the air.",
        "* Smells like idk.",
    }
    -- Text displayed at the bottom of the screen when the enemy has low health
    self.low_health_text = "* The Flowery looks like it's\nabout to fall over."

    -- Register act called "Smile"
    self:registerAct("Smile")
    -- Register party act with Ralsei called "Tell Story"
    -- (second argument is description, usually empty)
    self:registerAct("Tell Story", "", {"ralsei"})
end

function Flowery:onAct(battler, name)
    if name == "Smile" then
        -- Give the enemy 100% mercy
        self:addMercy(0)
        -- Change this enemy's dialogue for 1 turn
        self.dialogue_override = "Nothing is stronger then a flowers dream!"
        -- Act text (since it's a list, multiple textboxes)
        return {
            "* You smile.[wait:5]\n* The Flowery smiles back.",
            "* It seems the Flowery just wants\nhis friends back..."
        }

    elseif name == "Tell Story" then
        -- Loop through all enemies
        for _, enemy in ipairs(Game.battle.enemies) do
            -- Make the enemy tired
            enemy:setTired(true)
        end
        return "* You and Ralsei told the Flowery\na bedtime story.\n* The enemies became [color:blue]TIRED[color:reset]..."

    elseif name == "Standard" then --X-Action
        -- Give the enemy 50% mercy
        self:addMercy(1)
        if battler.chara.id == "ralsei" then
            -- R-Action text
            return "* Ralsei bowed politely.\n* The Flowery spiritually bowed\nin return."
        elseif battler.chara.id == "susie" then
            -- S-Action: start a cutscene (see scripts/battle/cutscenes/flowery.lua)
            Game.battle:startActCutscene("flowery", "susie_punch")
            return
        else
            -- Text for any other character (like Noelle)
            return "* "..battler.chara:getName().." noelle looked at\nFlowery."
        end
    end

    -- If the act is none of the above, run the base onAct function
    -- (this handles the Check act)
    return super.onAct(self, battler, name)
end

return Flowery