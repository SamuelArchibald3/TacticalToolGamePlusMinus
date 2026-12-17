AddCSLuaFile( "ent_portal.lua" )

ENT.Type 			= "anim"
ENT.Base 			= "base_ttgentity"

if !SERVER then return end
------------------------------------------------------------------------------------------------
--all server from now on
------------------------------------------------------------------------------------------------

--One of a pair from tool_portalgun. An allied player who touches it comes out
--of its partner - the creator's other portal - facing out of that surface and
--keeping their speed.
--
--The partner and the colour are worked out from the creator's portals rather
--than stored on each other, so one a Rewind rebuilds (with only Creator set)
--still pairs up.

local SLOT_COLOR = { Color( 40, 140, 255 ), Color( 255, 140, 20 ) }

function ENT:Initialize()
	self.Ref = self:GetRef()
	self:SetHealth( self.Ref.health )
	self.CurTakeDamage = true

	if self.PortalSlot == nil then
		self.PortalSlot = IsValid( self:Partner( 1 ) ) and 2 or 1
	end

	self:SpecialEntInit()
	self:ChangeStaticModel( self.Ref.model, COLLISION_GROUP_WEAPON )
	self:SetModelScale( self.Ref.model_scale )
	self:SetMaterial( "models/debug/debugwhite" )
	self.OrigMat = "models/debug/debugwhite"	--FlashWhite puts this back
	self:SetColor( SLOT_COLOR[ self.PortalSlot ] )

	--placed finished, there is no build step
	self.Built = true
	self:EmitSound( self.Ref.sound_place )
end

--Rewind calls this on every building it puts back as built
function ENT:ObjToMachine() end


--this creator's portal in the given slot, or nil
function ENT:Partner( slot )
	for _, ent in ipairs( ents.FindByClass( "ent_portal" ) ) do
		if ent != self and ent.Creator == self.Creator and ent.PortalSlot == slot
		and not ent:IsMarkedForDeletion() then
			return ent
		end
	end
end


function ENT:Think()
	local partner = self:Partner( self.PortalSlot == 1 and 2 or 1 )

	if IsValid( partner ) then
		for _, ply in ipairs( ents.FindInSphere( self:GetPos(), self.Ref.radius ) ) do
			if ply:IsValidGamePlayer() and ply:Team() == self.TTG_Team
			and CurTime() >= ( ply.PortalNext or 0 ) and not ply:IsRewinding() then
				self:SendThrough( ply, partner )
			end
		end
	end

	self:NextThink( CurTime() + 0.05 )
	return true
end


function ENT:SendThrough( ply, partner )
	local out = partner:GetUp()
	local spot = partner:GetPos() + out * 34

	--the player's position is their feet: drop it so they come out centred on a
	--wall portal, and hang below a ceiling one
	if math.abs( out.z ) < 0.7 then
		spot = spot - Vector( 0, 0, 36 )
	elseif out.z < 0 then
		spot = spot - Vector( 0, 0, 72 )
	end

	if not ply:RewindCanFit( spot ) then
		spot = ply:FindQuickportSpot( partner )
		if spot == nil then return end	--nowhere fits, stay put rather than end up in a wall
	end

	local speed = math.max( ply:GetVelocity():Length(), self.Ref.exit_speed )

	ply:RewindDetachWallgrab()
	ply:SetPos( spot )
	ply:RewindSetVelocity( out * speed )

	if math.abs( out.z ) < 0.7 then
		ply:SetEyeAngles( Angle( ply:EyeAngles().p, out:Angle().y, 0 ) )
	end

	--long enough to clear the exit portal's radius, so they do not bounce straight back
	ply.PortalNext = CurTime() + self.Ref.cooldown

	self:EmitSound( self.Ref.sound_teleport )
	partner:EmitSound( self.Ref.sound_teleport )
end
