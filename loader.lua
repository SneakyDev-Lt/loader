local API = "http://195.123.189.241:25947"
local Http = game:GetService("HttpService")
local player = game:GetService("Players").LocalPlayer

local key = script_key
if not key then return player:Kick("no key") end

local hwid = gethwid and gethwid() or game:GetService("RbxAnalyticsService"):GetClientId()

local ok, res = pcall(function()
    return game:HttpGet(API .. "/verify?guild=1554680742607458397&key=" .. Http:UrlEncode(key) .. "&hwid=" .. Http:UrlEncode(hwid))
end)

if not ok then return player:Kick("key server offline") end
if res ~= "ok" then return player:Kick(res) end

print("key accepted")
