-----------------------------------
-- Area: Zone_Name
-- NPC: NPC_Name
-- Description: Brief description of NPC functionality
-----------------------------------
local ID = zones[xi.zone.ZONE_CONSTANT]
-----------------------------------

local entity = {}

-- Called when NPC is spawned
entity.onSpawn = function(npc)
    -- Initialization logic here
end

-- Called when player triggers interaction (typically by clicking NPC)
entity.onTrigger = function(player, npc)
    -- Check for quest/mission progress
    local questStatus = player:getQuestStatus(xi.questLog.ZONE, xi.quest.id.zone.QUEST_NAME)

    -- Example: Basic dialog
    if questStatus == xi.questStatus.QUEST_AVAILABLE then
        -- Quest is available to start
        player:startEvent(100) -- Event ID for quest offer
    elseif questStatus == xi.questStatus.QUEST_ACCEPTED then
        -- Quest is in progress
        if player:hasKeyItem(xi.ki.REQUIRED_KEY_ITEM) then
            -- Player has completed quest objective
            player:startEvent(101) -- Event ID for quest completion
        else
            -- Player still needs to complete objective
            player:startEvent(102) -- Event ID for reminder
        end
    elseif questStatus == xi.questStatus.QUEST_COMPLETED then
        -- Quest already completed
        player:startEvent(103) -- Event ID for post-completion dialog
    else
        -- Default dialog
        player:startEvent(104)
    end
end

-- Called when event finishes
entity.onEventUpdate = function(player, csid, option, npc)
    -- Handle event updates (for multi-stage cutscenes)
end

-- Called when event ends
entity.onEventFinish = function(player, csid, option, npc)
    -- Example: Quest acceptance
    if csid == 100 and option == 1 then -- Player accepted quest
        player:addQuest(xi.questLog.ZONE, xi.quest.id.zone.QUEST_NAME)
        -- Optional: Give key item or set quest variables
        -- player:addKeyItem(xi.ki.SOME_KEY_ITEM)
        -- player:setCharVar("QuestProgress", 1)

    -- Example: Quest completion
    elseif csid == 101 then
        if player:getQuestStatus(xi.questLog.ZONE, xi.quest.id.zone.QUEST_NAME) == xi.questStatus.QUEST_ACCEPTED then
            -- Give rewards
            player:addGil(1000)
            player:addFame(xi.fameArea.CITY, 30)
            player:addExp(500)

            -- Remove key item if needed
            if player:hasKeyItem(xi.ki.REQUIRED_KEY_ITEM) then
                player:delKeyItem(xi.ki.REQUIRED_KEY_ITEM)
            end

            -- Complete quest
            player:completeQuest(xi.questLog.ZONE, xi.quest.id.zone.QUEST_NAME)
        end
    end
end

-- Called when player trades item to NPC
entity.onTrade = function(player, npc, trade)
    -- Example: Check for specific item
    if npcUtil.tradeHasExactly(trade, { { 'item_id', 1 } }) then
        -- Handle trade
        player:startEvent(200)
    end
end

-- Called when event finishes after trade
entity.onTradeFinish = function(player, npc, trade)
    -- Confirm trade and remove items
    if npcUtil.tradeHasExactly(trade, { { 'item_id', 1 } }) then
        player:confirmTrade()
        -- Give something in return
        npcUtil.giveCurrency(player, 'gil', 1000)
    end
end

return entity

-----------------------------------
-- Common patterns and tips:
-----------------------------------

-- Getting quest/mission status:
-- player:getQuestStatus(logId, questId)
-- player:getMissionStatus(logId, missionId)

-- Quest operations:
-- player:addQuest(logId, questId)
-- player:completeQuest(logId, questId)
-- player:delQuest(logId, questId)

-- Key items:
-- player:hasKeyItem(keyItemId)
-- player:addKeyItem(keyItemId)
-- player:delKeyItem(keyItemId)

-- Character variables (for tracking custom progress):
-- player:getCharVar("VarName")
-- player:setCharVar("VarName", value)
-- player:setCharVar("VarName", value, expireTime) -- With expiration

-- Common rewards:
-- player:addGil(amount)
-- player:addFame(area, amount)
-- player:addExp(amount)
-- npcUtil.giveItem(player, itemId)

-- Trade helpers:
-- npcUtil.tradeHasExactly(trade, items)
-- npcUtil.tradeHas(trade, items) -- At least these items
-- player:confirmTrade() -- Removes traded items

-- Checking job/level:
-- player:getMainJob()
-- player:getMainLvl()

-- Zone IDs: xi.zone.ZONE_NAME
-- Quest IDs: xi.quest.id.zone.QUEST_NAME
-- Key Item IDs: xi.ki.KEY_ITEM_NAME
-- Item IDs: xi.item.ITEM_NAME
