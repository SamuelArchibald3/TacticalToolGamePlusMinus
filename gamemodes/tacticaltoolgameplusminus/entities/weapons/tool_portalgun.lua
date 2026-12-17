AddCSLuaFile( "tool_portalgun.lua" )

SWEP.Base = "base_ttgtool"

--Primary places the blue portal, alt fire the orange one, on whatever surface
--the crosshair is on. Each one replaces this player's last portal of the same
--colour. Walking into one comes out of the other - see ent_portal.


function SWEP:PrimaryAttack()
	self:ShootPortal( 1 )
end

function SWEP:SecondaryAttack()
	self:ShootPortal( 2 )
end


function SWEP:ShootPortal( slot )
	if ( !self:CanPrimaryAttack() ) then return end
	if self.Owner.HasFreeze == true then return end

	local tr = util.TraceLine( {
		start = self.Owner:GetShootPos(),
		endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Ref.range,
		filter = self.Owner,
		mask = MASK_SOLID_BRUSHONLY,	--world only, so it never sticks to a player or a building
	} )

	--sky, out of range, or a trigger_hurt pit: nothing to put a portal on
	if not tr.HitWorld or tr.HitSky then return end

	self:TakePrimaryAmmo( 1 )
	self.Weapon:SetNextPrimaryFire( CurTime() + self.Primary.Delay )
	self.Weapon:SetNextSecondaryFire( CurTime() + self.Primary.Delay )
	self:ShootEffects( self )

	if !SERVER then return end
	self.Owner:EmitSound( self.ShootSound )

	for _, old in ipairs( ents.FindByClass( self.ThrownEnt ) ) do
		if old.Creator == self.Owner and old.PortalSlot == slot then old:Remove() end
	end

	local ang = tr.HitNormal:Angle()
	ang.p = ang.p + 90	--the disc model faces up, so tip its up onto the surface normal

	local obj = ents.Create( self.ThrownEnt )
	obj:SetPos( tr.HitPos + tr.HitNormal * 2 )
	obj:SetAngles( ang )
	obj.TTG_Team = self.Owner:Team()
	obj.Creator = self.Owner
	obj.CreatorSwep = self
	obj.PortalSlot = slot
	obj:Spawn()
	obj:SetEntTeamForClient()
end


--portals go with the gun: a dead or rearmed player leaves none behind
function SWEP:OnRemove()
	if !SERVER then return end
	if not IsValid( self.Owner ) then return end

	for _, ent in ipairs( self:OwnThrown() ) do ent:Remove() end
end
