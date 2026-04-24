if Config.versionCheck then

    local currentResource = GetCurrentResourceName()
    local currentVersion = GetResourceMetadata(currentResource, 'version', 5)

    local function FetchVersion()
        PerformHttpRequest('http://raw.githubusercontent.com/programmernb-ctrl/vue-shadcn-boilerplate/main/VERSION', function(errorCode, resultData, resultHeaders, errorData)
            if resultData then
                version = tostring(resultData)

                if currentVersion ~= version then
                    print('^5versionChecker: vue-shadcn-boilerplate is^0 ^1outdated^0 ^5get it from github:^0 ^5https://github.com/programmernb-ctrl/vue-shadcn-boilerplate/tree/main ^0')
                end

                print(string.format('^5versionChecker: vue-shadcn-boilerplate using version:%s^0', version))
            end
        end)
    end

    FetchVersion()
end

return