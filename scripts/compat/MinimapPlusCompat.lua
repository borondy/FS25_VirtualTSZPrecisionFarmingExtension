-- Optional compatibility with MiniMap+ (FS25_minimapPlus by 50keda): adds our P / K / OM maps to its overlay cycle
-- (Alt+9 / Ctrl+9). MiniMap+ is never required and none of its files are touched or bundled.
--
-- How MiniMap+ works (src/MMapPlus.lua, v1.0.2.0): MapOverlayGenerator:cycleSelectedOverlayType builds a fixed local list of
-- overlay ids, so we cannot extend it. MapOverlayGenerator:updatePFOverlay however already draws any PF value map whose `id`
-- equals the selected overlay id (our maps have id VTSZ_P / VTSZ_K / VTSZ_OM and sit in g_precisionFarming.valueMaps).
-- So we only wrap three things: the cycle (our maps go after the last MiniMap+ page, before "no overlay"), the dispatch
-- of generateSelectedOverlay, and the label function.
-- MiniMap+ patches MapOverlayGenerator in its loadMap, so the install runs from our first update, after every loadMap.
-- Any failed check or error disables only this module; one log line.

VtszMinimapPlusCompat = {
	state = "pending", -- pending | active | off
}

local FIELDS_ID = "FIELDS" -- MiniMap+ "no overlay" page (MMapPlusMapIDs.FIELDS)

-- Every mod runs in its own environment: the MiniMap+ globals (MMapPlusPF, getMMapOverlayLabel, ...) live in _G[<mod name>].
local env = nil

local function findMinimapPlusEnv()
	for modName, loaded in pairs(g_modIsLoaded) do
		if loaded and string.lower(modName) == "fs25_minimapplus" then
			return _G[modName], true
		end
	end
	return nil, false
end

local function getOurIds()
	local ids = {}
	for _, map in ipairs(VtszNutrients.maps) do
		table.insert(ids, map.id)
	end
	return ids
end

local function indexOf(list, value)
	for i, v in ipairs(list) do
		if v == value then
			return i
		end
	end
	return nil
end

local function getOurMap(id)
	for _, map in ipairs(VtszNutrients.maps) do
		if map.id == id then
			return map
		end
	end
	return nil
end

-- same steps as the end of MiniMap+ cycleSelectedOverlayType
local function selectOverlay(generator, id)
	generator.mMapPlusSelectedOverlayType = id
	env.MMapPlusLocalSettings.selectedOverlay = id
	env.saveMMapLocalSettings()
	generator:generateSelectedOverlay(true)
end

local function cycle(generator, superFunc, direction)
	if direction == nil then
		direction = 1
	end
	local ours = getOurIds()
	local current = generator.mMapPlusSelectedOverlayType
	local index = indexOf(ours, current)

	if index ~= nil then
		local target = index + direction
		if target >= 1 and target <= #ours then
			selectOverlay(generator, ours[target])
		else
			-- leave our pages: let MiniMap+ do the move from "no overlay" (direction 0 stays; it also clears its PF legend state)
			generator.mMapPlusSelectedOverlayType = FIELDS_ID
			superFunc(generator, target < 1 and -1 or 0)
		end
		return
	end

	if current == FIELDS_ID and direction < 0 and #ours > 0 then
		selectOverlay(generator, ours[#ours])
		return
	end

	superFunc(generator, direction)
	-- forward past the last MiniMap+ page wrapped to "no overlay": go to our first page instead
	if direction > 0 and #ours > 0 and generator.mMapPlusSelectedOverlayType == FIELDS_ID then
		selectOverlay(generator, ours[1])
	end
end

local function generate(generator, superFunc, forcedUpdate)
	if getOurMap(generator.mMapPlusSelectedOverlayType) ~= nil then
		generator:updatePFOverlay(forcedUpdate)
		return
	end
	return superFunc(generator, forcedUpdate)
end

function VtszMinimapPlusCompat.install()
	if type(env) ~= "table" then
		return false
	end
	local checks = {
		MapOverlayGenerator ~= nil,
		MapOverlayGenerator ~= nil and type(MapOverlayGenerator.cycleSelectedOverlayType) == "function",
		MapOverlayGenerator ~= nil and type(MapOverlayGenerator.generateSelectedOverlay) == "function",
		MapOverlayGenerator ~= nil and type(MapOverlayGenerator.updatePFOverlay) == "function",
		MapOverlayGenerator ~= nil and type(MapOverlayGenerator.getSelectedPFValueMap) == "function",
		type(env.getMMapOverlayLabel) == "function",
		type(env.saveMMapLocalSettings) == "function",
		type(env.MMapPlusLocalSettings) == "table",
		env.MMapPlusPF ~= nil,
		#VtszNutrients.maps > 0,
	}
	for _, ok in ipairs(checks) do
		if not ok then
			return false
		end
	end

	MapOverlayGenerator.cycleSelectedOverlayType = Utils.overwrittenFunction(MapOverlayGenerator.cycleSelectedOverlayType, cycle)
	MapOverlayGenerator.generateSelectedOverlay = Utils.overwrittenFunction(MapOverlayGenerator.generateSelectedOverlay, generate)

	local oldLabel = env.getMMapOverlayLabel
	env.getMMapOverlayLabel = function(overlayType)
		local map = getOurMap(overlayType)
		if map ~= nil then
			return map:getOverviewLabel()
		end
		return oldLabel(overlayType)
	end
	return true
end

function VtszMinimapPlusCompat:update(dt)
	if self.state ~= "pending" then
		return
	end
	self.state = "off"
	local loaded
	env, loaded = findMinimapPlusEnv()
	if not loaded then
		Logging.devInfo("[VTSZ-NUT] MiniMap+ not loaded, no minimap overlay integration")
		return
	end
	local ok, installed = pcall(VtszMinimapPlusCompat.install)
	if ok and installed then
		self.state = "active"
		Logging.info("[VTSZ-NUT] MiniMap+ found: P / K / OM added to its overlay cycle")
	else
		Logging.info("[VTSZ-NUT] MiniMap+ found but its internals differ (%s), minimap overlay integration skipped", ok and "missing function or environment" or tostring(installed))
	end
end
