local commands = {}
function RegisterCommand(name, fn) commands[name] = fn end
function BeginTextCommandThefeedPost() end
local message
function AddTextComponentSubstringPlayerName(text) message = text end
function EndTextCommandThefeedPostTicker() end
function PlayerPedId() return 1 end
function GetEntityCoords() return {x=0,y=0} end
local pin
function GetFirstBlipInfoId() return pin end
function DoesBlipExist(id) return id ~= nil end
function GetBlipInfoIdCoord() return pin end
dofile('client.lua')
commands.range(0,{})
assert(message:find('first'))
pin = {x=300,y=400}
commands.range(0,{})
assert(message == 'Waypoint: 500 m')
pin.x, pin.y = 1609.344, 0
commands.range(0,{'mi'})
assert(message == 'Waypoint: 1.00 mi')
-- Switch units exactly at one kilometre.
pin.x, pin.y = 600, 800
commands.range(0,{})
assert(message == 'Waypoint: 1.00 km')
print('Passed fivem-wayrange')
