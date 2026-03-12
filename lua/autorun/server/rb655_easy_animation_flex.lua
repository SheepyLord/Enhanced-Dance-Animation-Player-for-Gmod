--[[
	Easy Animation Tool - Face Flex Playback

	This adds optional per-frame flex animation driven by a JSON file.

	Default search order:
	1) garrysmod/data/rb655_easy_animation/face_flex.json (DATA)
	2) garrysmod/data/face_flex.json (DATA)
	3) data_static/rb655_easy_animation/face_flex.json (GAME) [shipped with this addon]
	4) face_flex.json (GAME) [fallback]

	JSON format (array of entries):
	[
	  { "frame": 1, "flex_name": ["mouth_a"], "value": [0.73] },
	  ...
	]

	Any flex not specified on a frame is forced to 0 for that frame.
]]

if ( CLIENT ) then return end

RB655_EasyAnimation_Flex = RB655_EasyAnimation_Flex or {}

local FaceFlex = {
	loaded = false,
	source = nil,
	frames = {},
	allFlexNames = {},
	maxFrame = 0
}

local function NormalizeFaceFlexData( tbl )
	FaceFlex.frames = {}
	FaceFlex.allFlexNames = {}
	FaceFlex.maxFrame = 0

	if ( !istable( tbl ) ) then return false end

	for _, entry in ipairs( tbl ) do
		local frame = tonumber( entry.frame )
		if ( !frame or frame < 1 ) then continue end

		FaceFlex.maxFrame = math.max( FaceFlex.maxFrame, frame )

		local names = istable( entry.flex_name ) and entry.flex_name or {}
		local values = istable( entry.value ) and entry.value or {}

		local f = {}
		for i, name in ipairs( names ) do
			if ( !isstring( name ) ) then continue end
			FaceFlex.allFlexNames[ name ] = true

			local v = tonumber( values[ i ] )
			if ( v == nil ) then
				-- If values array is shorter than names, treat missing values as 0.
				v = 0
			end

			f[ name ] = math.Clamp( v, 0, 1 )
		end

		FaceFlex.frames[ frame ] = f
	end

	FaceFlex.loaded = FaceFlex.maxFrame > 0
	return FaceFlex.loaded
end

function RB655_EasyAnimation_Flex.Load()
	local paths = {
		{ "rb655_easy_animation/face_flex.json", "DATA" },
		{ "face_flex.json", "DATA" },
		{ "data_static/rb655_easy_animation/face_flex.json", "GAME" },
		{ "face_flex.json", "GAME" }
	}

	for _, p in ipairs( paths ) do
		local json = file.Read( p[ 1 ], p[ 2 ] )
		if ( json and #json > 0 ) then
			local tbl = util.JSONToTable( json )
			if ( NormalizeFaceFlexData( tbl ) ) then
				FaceFlex.source = p[ 1 ] .. " (" .. p[ 2 ] .. ")"
				print( "[EasyAnimation] Loaded face flex data from " .. FaceFlex.source .. " (frames: " .. FaceFlex.maxFrame .. ")" )
				return true
			end
		end
	end

	FaceFlex.loaded = false
	FaceFlex.source = nil
	print( "[EasyAnimation] face_flex.json not found/invalid - flex playback disabled" )
	return false
end

hook.Add( "Initialize", "rb655_easy_animation_flex_load", function()
	RB655_EasyAnimation_Flex.Load()
end )

RB655_EasyAnimation_Flex.Active = RB655_EasyAnimation_Flex.Active or {}

local function BuildFlexIDMap( ent )
	local map = {}
	for flexName, _ in pairs( FaceFlex.allFlexNames ) do
		if ( !ent.GetFlexIDByName ) then break end
		local id = ent:GetFlexIDByName( flexName )
		if ( isnumber( id ) and id >= 0 ) then
			map[ flexName ] = id
		end
	end
	return map
end

function RB655_EasyAnimation_Flex.Start( ent, speed, loop )
	if ( !IsValid( ent ) ) then return end

	if ( !FaceFlex.loaded ) then
		if ( !RB655_EasyAnimation_Flex.Load() ) then return end
	end

	-- Entity has no flexes? Nothing to do.
	if ( !ent.GetFlexNum or ent:GetFlexNum() <= 0 ) then return end
	if ( !ent.SetFlexWeight ) then return end

	local s = RB655_EasyAnimation_Flex.Active[ ent ] or {}

	s.ent = ent
	s.loop = tobool( loop ) or false
	s.speed = tonumber( speed ) or 1
	if ( s.speed == 0 ) then s.speed = 1 end

	local seqDur = ent:SequenceDuration() or 0
	local dur = seqDur / math.abs( s.speed )
	if ( dur <= 0 ) then dur = engine.TickInterval() end

	s.duration = dur
	s.startTime = CurTime()
	s.maxFrame = FaceFlex.maxFrame

	-- Rebuild flex map if model changes (or first time).
	local mdl = ent:GetModel()
	if ( !s.flexIDs or s.lastModel != mdl ) then
		s.flexIDs = BuildFlexIDMap( ent )
		s.lastModel = mdl
	end

	-- Don't leave old frame cached.
	s.lastFrame = nil

	RB655_EasyAnimation_Flex.Active[ ent ] = s
end

function RB655_EasyAnimation_Flex.Stop( ent )
	local s = RB655_EasyAnimation_Flex.Active[ ent ]
	if ( !s ) then return end

	if ( IsValid( ent ) and s.flexIDs ) then
		for _, id in pairs( s.flexIDs ) do
			ent:SetFlexWeight( id, 0 )
		end
	end

	RB655_EasyAnimation_Flex.Active[ ent ] = nil
end

local function CalcFrame( ent, s, elapsed )
	local cycle = nil
	if ( ent.GetCycle ) then
		local c = ent:GetCycle()
		if ( isnumber( c ) ) then cycle = c end
	end

	local progress
	if ( cycle != nil ) then
		progress = math.Clamp( cycle, 0, 1 )
	else
		progress = ( elapsed % s.duration ) / s.duration
	end

	return math.floor( progress * ( s.maxFrame - 1 ) + 1 + 1e-4 )
end

local function ApplyFrame( ent, s, frame )
	local frameData = FaceFlex.frames[ frame ] or {}

	-- Force everything we know about to either its value for this frame, or 0.
	for flexName, id in pairs( s.flexIDs ) do
		local w = frameData[ flexName ] or 0
		ent:SetFlexWeight( id, w )
	end
end

hook.Add( "Think", "rb655_easy_animation_flex_think", function()
	if ( !FaceFlex.loaded ) then return end

	local now = CurTime()
	for ent, s in pairs( RB655_EasyAnimation_Flex.Active ) do
		if ( !IsValid( ent ) ) then
			RB655_EasyAnimation_Flex.Active[ ent ] = nil
			continue
		end

	-- If paused, don't advance by time.
	if ( ent.GetPlaybackRate and ent:GetPlaybackRate() == 0 ) then continue end

	local elapsed = now - ( s.startTime or now )

	if ( !s.loop and elapsed > s.duration + engine.TickInterval() ) then
		RB655_EasyAnimation_Flex.Stop( ent )
		continue
	end

	local frame = CalcFrame( ent, s, elapsed )
	if ( frame != s.lastFrame ) then
		ApplyFrame( ent, s, frame )
		s.lastFrame = frame
	end
	end
end )

-- Optional admin command to reload the JSON at runtime.
concommand.Add( "rb655_easy_animation_reload_flex", function( ply )
	if ( IsValid( ply ) and !ply:IsAdmin() ) then return end
	RB655_EasyAnimation_Flex.Load()
end )
