-- WRP World Foundation — entry point.
-- Usage from the Studio command bar (Edit mode), in this order:
--   local M = require(game.ServerStorage.WRP_WorldGen.Main)
--   M.Clear()                 -- removes WRP_World and all terrain
--   M.BuildTerrain(1, 4)      -- chunk rows 1-4 (of 8); repeat with 5, 8
--   M.BuildLayout()           -- zones, spawn, boundaries, ford stones, viewpoint rocks
--   M.BuildVegetation()       -- needs ServerStorage.WRP_ForestLibrary
-- Requires are cached per session: after editing a module, require a fresh clone of the folder.

local Terrain = require(script.Parent.TerrainGen)
local Layout = require(script.Parent.LayoutGen)
local Vegetation = require(script.Parent.VegetationGen)

local Main = {}

function Main.Clear()
	local w = workspace:FindFirstChild("WRP_World")
	if w then
		w:Destroy()
	end
	workspace.Terrain:Clear()
end

function Main.BuildTerrain(r0: number?, r1: number?)
	return Terrain.Build(r0 or 1, r1 or Terrain.Rows())
end

function Main.BuildLayout()
	return Layout.Build()
end

function Main.BuildVegetation()
	return Vegetation.Build()
end

return Main
