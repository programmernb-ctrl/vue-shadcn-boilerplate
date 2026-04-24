---@param action string
---@param data any
function SendVueMessage(action, data)
    return SendNUIMessage({
        action = action,
        data = data
    })
end
