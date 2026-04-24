local Command = Config.Command
local open = false

local function toggleNUI()
    open = not open
    SetNuiFocus(open, open)
    SendVueMessage('setVisibility', open)
end

if Command.enabled then
    local command = Command.cmd or 'testnui' -- fallbacks to "testnui"
    RegisterCommand(command, function()
        toggleNUI()
    end)
end

RegisterNUICallback('setVisibility', function(_, cb)
    toggleNUI()
    cb(open)
end)