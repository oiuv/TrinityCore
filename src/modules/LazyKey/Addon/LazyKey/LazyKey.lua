-- Lazy Key: one key, the server picks the next spell of your class and role and casts it (.lazy, the server's LazyKey module).
-- The client will not let an add-on choose spells in a fight, so each key clicks a secure button that sends the server command as
-- your own /say line, in combat too. Press it again for every cast. The heal and tank keys play that role whatever your spec is.
-- The buttons have names of their own: the WoW Forever Bots add-on defines ForeverBotsKeyLazy... (its own .playerbot lazy keys), and
-- the same binding names in both add-ons made the client warn at every login ("attempted to be loaded more than once").
-- "/s " in front: a bare line goes to the chat box's sticky channel (after a /party line out of a group the client refuses it).

BINDING_HEADER_LAZYKEY = "Lazy Key"

local function Key(name, macrotext, label)
    local b = CreateFrame("Button", name, UIParent, "SecureActionButtonTemplate")
    b:RegisterForClicks("AnyUp", "AnyDown")
    b:SetAttribute("type", "macro")
    b:SetAttribute("macrotext", macrotext)
    _G["BINDING_NAME_CLICK " .. name .. ":LeftButton"] = label
end

Key("LazyKeyButton", "/s .lazy", "Lazy key (next spell of your spec)")
Key("LazyKeyHeal", "/s .lazy heal", "Lazy key: heal (most hurt group member)")
Key("LazyKeyTank", "/s .lazy tank", "Lazy key: tank (threat on your target)")
