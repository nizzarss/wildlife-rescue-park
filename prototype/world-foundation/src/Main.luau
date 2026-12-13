-- WRP World Foundation — entry point.
-- Usage from the Studio command bar (Edit mode), in this order:
--   local M = require(game.ServerStorage.WRP_WorldGen.Main)
--   M.Clear()                 -- removes WRP_World and all terrain
--   M.BuildTerrain(1, 4)      -- chunk rows 1-4 (of 8); repeat with 5, 8
--   M.BuildLayout()           -- zones, spawn, boundaries, ford stones, viewpoint rocks
--   M.BuildVegetation()       -- v0.2 rainforest layers; needs WRP_ForestLibrary2 + WRP_ForestLibrary
--   M.BuildLighting()         -- v0.2 lighting, atmosphere, clouds, river water
-- One-off after inserting the forest set v2 asset: M.BuildLibrary2(<imported model>)
-- Requires are cached per session: after editing a module, require a fresh clone of the folder.

local Terrain = require(script.Parent.TerrainGen)
local Layout = require(script.Parent.LayoutGen)
local Vegetation = require(script.Parent.VegetationGen)
local Vegetation2 = require(script.Parent.VegetationGen2)
local Lighting = require(script.Parent.LightingGen)
local Library2 = require(script.Parent.ForestLibrary2)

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
	return Vegetation2.Build()
end

-- v0.1 world vegetation (set v1 trees), kept for comparison.
function Main.BuildVegetationV1()
	return Vegetation.Build()
end

function Main.BuildLighting()
	return Lighting.Apply()
end

function Main.BuildLibrary2(imported: Instance)
	return Library2.Build(imported)
end

return Main
