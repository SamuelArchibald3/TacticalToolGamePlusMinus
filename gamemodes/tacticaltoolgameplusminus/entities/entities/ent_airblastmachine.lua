AddCSLuaFile("ent_airblastmachine.lua")

ENT.Type 			= "anim"
ENT.Base 			= "base_ttgentity"

if !SERVER then return end

------------------------------------------------------------------------------------------------
--all server from now on
------------------------------------------------------------------------------------------------




//ENT.TTG_Angles = Angle( 0, 0, 0 )


//makes it so it has a reference table of all its attributes, to be set within the ent code
function ENT:SetBaseVars()
	self.Ref = self:GetRef()
	self:SetHealth(self.Ref.health)
	
	
	self.Built = false
	self.HitSurface = false
end

function ENT:Initialize()
	self:SetBaseVars()

	self:SpecialEntInit()
	
	self:ChangePhysicsModel( self.Ref.model, COLLISION_GROUP_WEAPON )
end



function ENT:PhysicsCollide(data, phys)
	if self.HitSurface == true then return end

	local normalang = data.HitNormal:Angle() 
	if ( data.HitEntity:IsWorld() and data.HitNormal[3] < 0 ) 
	or ( data.HitEntity:GetClass() == "ent_stepbox" and data.HitEntity.Built == true and normalang.y == 0  ) 
	or ( data.HitEntity:GetClass() == "ent_stepbox_big" and data.HitEntity.Built == true and data.HitNormal[3] < 0 ) then
	
		local pos = data.HitPos
		local world = data.HitEntity

		if self:TooCloseToObjective( pos ) then
			self.HitSurface = true
			self:RefuseNearObjective()
			return
		end

		self:BuildFromCollision( data, pos )
		
		self.HitSurface = true
		self.WallNormal = data.HitNormal
		self.HitPostion = data.HitPos
	end
	
end


--It is never built where its blast could catch somebody on the objective.
--The blast takes anyone whose hull its sphere touches (ents.FindInSphere), so
--the zone's box is grown by a standing player's hull, and the trap has to land
--further than its blast radius from that.
local PLAYER_HULL = Vector( 32, 32, 72 )

function ENT:TooCloseToObjective( pos )
	for _, zone in ipairs( G_LiveZones or {} ) do
		if IsValid( zone ) then
			local mins, maxs = zone:WorldSpaceAABB()
			mins = mins - PLAYER_HULL
			maxs = maxs + PLAYER_HULL

			local nearest = Vector(
				math.Clamp( pos.x, mins.x, maxs.x ),
				math.Clamp( pos.y, mins.y, maxs.y ),
				math.Clamp( pos.z, mins.z, maxs.z ) )

			if pos:Distance( nearest ) <= self.Ref.radius_effect then return true end
		end
	end

	return false
end


--Landed too near the objective: it goes, and its thrower gets it back.
function ENT:RefuseNearObjective()
	local ply = self.Creator

	if IsValid( ply ) then
		ply:ChatPrint( "Blast-Trap: too close to the objective to build. It's back in your inventory." )

		local wep = ply:GetWeapon( "tool_airblastmachine" )
		if IsValid( wep ) then
			wep:SetClip1( wep:Clip1() + 1 )
			wep:SetTTGAmmo( wep:Clip1() )
		end
	end

	self:Remove()
end


function ENT:ObjToMachine( pos )
	--set the angle of the fence to be that of the player when he threw it on the Y axis, TTG_angles is set in SWEP
	//self:SetAngles(Angle( 0, self.TTG_Angles.y, 0 ))
	
	self:SetAngles(Angle( 0, 0, 0 ))
	
	self:SetOwner(nil)
	
	local phys = self:GetPhysicsObject()
		phys:EnableMotion(false)
	
	
	self.Entity:EmitSound(self.Ref.sound_a)
	
	self:ChangeStaticModel( self.Ref.transition_model, COLLISION_GROUP_WEAPON )
	
	
	
	
	timer.Simple( self.Ref.build_time, function()
		if not IsValid(self) then return end
		
		--change the pos of the model
		local vec = self.HitPostion
			//vec:Add(-(self.WallNormal*28))
			self:SetPos(vec)
		
		
		self:EmitSound(self.Ref.sound_b)
		//self.TTG_Team = TEAM_BLUE
		self:ChangeStaticModel( self.Ref.built_model, COLLISION_GROUP_WEAPON )
		
		self.Built = true
	end)	
end


function ENT:Think()
	if !SERVER then return end
	
	local orgin_ents = ents.FindInSphere( self:GetPos(), self.Ref.radius_activation )
	
	for k, ent in pairs( orgin_ents ) do
		if ent:IsValidGamePlayer() and ent:Team() != self.TTG_Team then
			//print(ent)
			if self.OnCooldown != true then
				self:AirblastAbility(  )
			end
		--an enemy Bot sets it off as an enemy player does; enemy buildings do not
		elseif ent:IsTTGBot() and ent.TTG_Team != self.TTG_Team then
			if self.OnCooldown != true then
				self:AirblastAbility(  )
			end
		end
	end
	
	self:NextThink( CurTime() + self.Ref.think_rate )
	return true
end


function ENT:AirblastAbility( blastallies )
	if self.Built != true then return end
	if self.OnCooldown == true then return end
	
	self:EmitSound(self.Ref.sound_c)

	
	local function BlastEnt( ent )
		if ent:IsPlayer() then
		
			--if the player doesnt have hunker on, stop them before the blast (no snare)
			if ent:HowManyOfThisBuff( "Buff_Hunker" ) < 1 then
				ent:SetVelocity( -ent:GetVelocity() * 1 )
			end
			
			timer.Simple( .1, function()
				if not IsValid(self) then return end
				local newang = Angle(0,self.TTG_Angles.y,0)
				local finalang = newang:Forward()
				
				ent:Knockback( finalang, 1000, 300 )
			end)

		--a Bot, as a player who has no hunker - stopped, then blasted - less
		--the snare
		elseif ent:IsTTGBot() then
			ent:Shove( -ent:ShoveVelocity() )

			timer.Simple( .1, function()
				if not IsValid(self) or not IsValid(ent) then return end
				local newang = Angle(0,self.TTG_Angles.y,0)

				ent:Knockback( newang:Forward(), 1000, 300 )
			end)

		elseif ent:GetPhysicsObject( ):IsValid() and not ent:IsPlayer() then
			local newang = Angle(0,self.TTG_Angles.y,0)
			local finalang = newang:Forward()
			
			ent:Knockback( finalang, self.Ref.force_physics_blast, 300 )
		end
	end
	
	
	
	
	
	//local orgin_ents = ents.FindInSphere( self:GetPos() + ( self.TTG_Angles:Forward( ) * (self.Ref.radius_effect - 30) ), self.Ref.radius_effect )
	local orgin_ents = ents.FindInSphere( self:GetPos(), self.Ref.radius_effect )
	
	for k, ent in pairs( orgin_ents ) do
	
		if ent:IsValidGamePlayer() then
		
			if blastallies == true then 
				BlastEnt( ent )
			elseif  blastallies != true then 
				if ent:Team() != self.TTG_Team then
					BlastEnt( ent )
				end
			end

		--a Bot, as a player
		elseif ent:IsTTGBot() then
			if blastallies == true or ent.TTG_Team != self.TTG_Team then
				BlastEnt( ent )
			end

		elseif ent:GetPhysicsObject( ):IsValid() and not ent:IsPlayer() then
			BlastEnt( ent )
		end
	end
	
	self.OnCooldown = true
	
	timer.Simple( self.Ref.cooldown, function()
		if not IsValid(self) then return end
		self.OnCooldown = false
	end)
end

