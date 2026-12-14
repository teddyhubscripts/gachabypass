local TeddyHub = {}

TeddyHub.AllowedGameID = 2753915549

TeddyHub.ScriptURL = "https://github.com/teddyhubscripts/Teddy-Hub/raw/refs/heads/main/GachaBypass.lua"

function TeddyHub:Verify()
    return game.GameId == self.AllowedGameID
end

function TeddyHub:Execute()
    if not self:Verify() then
        return
    end

    local Success, Result = pcall(function()
        local Source = game:HttpGet(self.ScriptURL)
        local Compiled = loadstring(Source)

        assert(Compiled)
        Compiled()
    end)
end

TeddyHub:Execute()
