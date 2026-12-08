ENT.Type 	= "point"
ENT.Base 	= "base_ttgabil"


if !SERVER then return end
------------------------------------------------------------------------------------------------
--all server from now on
------------------------------------------------------------------------------------------------



ENT.Step = 1



--Step 2 means a port is out and the next press teleports to it.
--
--A rewind can take that port off the map - it is an entity like any other, so
--one thrown inside the window is un-thrown with everything else. Left on step
--2 the ability is a dead key: DoAbility takes the teleport branch, finds
--nothing valid to port to, and returns without ever letting another port be
--thrown.
function ENT:RewindReset()
	self.Step = IsValid( self.PreviousEnt ) and 2 or 1
end


function ENT:DoAbility()
	if self.Cooldown == true then
		self:CooldownSound()
	return 
	end
	
	--the quick port cannot be used during setup by attackers, this is to fix people shooting it through the spawn exit door
	if GetTeamRole( self.Owner:Team() ) == "Attacking" then
		if G_CurrentPhase == "GameSetup" then
			return 
		elseif G_CurrentPhase == "DefendersBuy" then
			return 
		elseif G_CurrentPhase == "AttackersBuy" then
			return 
		elseif G_CurrentPhase == "Planning" then
			return 
		elseif G_CurrentPhase == "Setup" then
			return 
		end
	end
	
	//ability code
	------------------------------------------------------------------------------------------------
	
	if self.Step == 1 then
	
		self.Owner:EmitSound( self.Ref.sound_shoot )
		self:ThrowEnt()
		self.Step = 2
		
		
	elseif self.Step == 2 then
		local step2successful = true
	
		--teleport to the quickport
		if IsValid( self.PreviousEnt ) then
			if self.PreviousEnt.Built != true then return end
		
			--nowhere by the pad the player fits: refuse, uncharged, and leave
			--the port out so they can try again once it is clear
			local portpos = self.Owner:FindQuickportSpot( self.PreviousEnt )
			if portpos == nil then
				self:CooldownSound()
				return
			end

			self.Owner:SetPos( portpos )
			
			self.PreviousEnt:EmitSound( self.Ref.sound_teleport )
			
			self.PreviousEnt:Remove()
			
		--if the port was destroyed in the mean time then redo step 1
		else
			self.Owner:EmitSound( self.Ref.sound_shoot )
			self:ThrowEnt()
			self.Step = 2
			
			step2successful = false
		end
		
		
		if step2successful == true then
			self.Step = 1
			self:InitiateCooldown()
		end
	end
	
	--Remove old first aid
	
	------------------------------------------------------------------------------------------------
	//ability code
	
	
	
end



function ENT:ThrowEnt()
	if (!SERVER) then return end
	
	local obj = ents.Create(self.Ref.thrown_ent)

		local tr = self.Owner:GetEyeTrace();
		if ( tr.StartPos:Distance( tr.HitPos ) < 64 ) then 
			obj:SetPos(self.Owner:EyePos() + (self.Owner:GetAimVector()))
		else
			obj:SetPos(self.Owner:EyePos() + (self.Owner:GetAimVector() * 32))
		end
		

		obj.TTG_Team = self.Owner:Team()
		obj.Creator = self.Owner
		
		obj:SetOwner(self.Owner)
		obj:SetAngles( self.Owner:EyeAngles() )
		obj:Spawn()
		
		obj.TTG_Angles = (self.Owner:EyeAngles())
	
	//self.Owner:SetAnimation(PLAYER_ATTACK1)
	
	local phys = obj:GetPhysicsObject()
		phys:ApplyForceCenter (self.Owner:GetAimVector():GetNormalized() *  self.Ref.throw_force)
		
	self.PreviousEnt = obj
end