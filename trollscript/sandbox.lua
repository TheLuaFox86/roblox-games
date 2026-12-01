owner, input = ...
function log(txt)
game.Workspace.Events.Log:FireClient(owner, txt)
end
--tsapi--
tsapi = require(game.Workspace.API.tsapi)
loadstring([[
    for k, v in pairs({...}) do
        _ENV[k] = v
    end
]] .. %q)(tsapi, {owneer = owner, input = input, log = log, tsapi = tsapi})