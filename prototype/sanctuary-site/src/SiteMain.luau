-- WRP Sanctuary Site — entry point. Run from the Command Bar in Edit mode, one call at a time:
--   local M = require(game.ServerStorage.WRP_SiteGen:Clone().SiteMain)
--   M.Clear()  M.BuildTerrain(1, 4)  M.BuildTerrain(5, 8)  M.BuildTerrain(9, 12)  M.BuildTerrain(13, 16)
--   M.BuildLayout()  M.BuildWater()  M.BuildVegetation()  M.BuildLighting()

local Main = {}

function Main.Clear()
	local old = workspace:FindFirstChild("WRP_World")
	if old then
		old:Destroy()
	end
	workspace.Terrain:Clear()
	return true
end

function Main.BuildTerrain(r0: number, r1: number)
	return require(script.Parent.SiteTerrain).Build(r0, r1)
end

function Main.BuildLayout()
	return require(script.Parent.SiteLayout).Build()
end

function Main.BuildWater()
	return require(script.Parent.SiteWater).Build()
end

function Main.BuildVegetation()
	return require(script.Parent.SiteVegetation).Build()
end

function Main.BuildLighting()
	return require(script.Parent.SiteLighting).Apply()
end

return Main
