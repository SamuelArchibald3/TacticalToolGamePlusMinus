


local function ReturnToolPurchaseDisplay( swepname, ammo, numguns )
	local convertedname = ConvertToPrintName(swepname)
	local toolref = ToolReference(swepname)
	
	if toolref == nil then 
	return "Error"
	end
	
	local namedisplay = nil
	
	--Abilities
	if toolref.class == "ability" then
		//namedisplay = ( "(ABILITY) " .. convertedname )
		namedisplay = ( convertedname )
		
	--Guns
	elseif toolref.class == "gun" then
	
		if numguns == 1 then
			//namedisplay = ( "(GUN) " .. convertedname )
			namedisplay = ( convertedname )
		elseif numguns == 2 then
			//namedisplay = ( "(GUN) " .. "Double " .. convertedname )
			namedisplay = ( "Double " .. convertedname )
		elseif numguns == 3 then
			//namedisplay = ( "(GUN) " .. "Triple " .. convertedname )
			namedisplay = ( "Triple " .. convertedname )
		end
		
		
	--Items
	elseif toolref.class == "item" then
		//namedisplay = ( "(ITEM) " .. convertedname .. " x" .. ammo)
		--nil rather than a number here used to throw, and an error thrown mid
		--rebuild is what froze the whole list
		namedisplay = ( convertedname .. " x" .. ( ammo or 0 ) )
	end
	
	
	if namedisplay == nil then
		namedisplay = "Error"
	end
	
	return namedisplay
end















/*----------------------------------------------------------------------------------------------------------
	Purchases
	
	Shows what everyone on your team and the enemy team has bought
------------------------------------------------------------------------------------------------------------*/


--How tall the purchases panels are: down most of the screen, and never less
--than a team of three with four tools each needs to show without scrolling. It
--was a fixed 450, which cut the third player's last tools off.
--
--That minimum is worked out from the fonts the rows are drawn in, because how tall a line is
--depends on the resolution those fonts were made at. What the list holds: the
--role header if there is one (a label left at the default 24 tall), then per
--player their name, a line per tool and a blank spacer in the small font, with
--5 between every row - the same rows the Update functions below build.
local FIT_PLAYERS = 3
local FIT_TOOLS = 4

--Space left under the panels: they stop above the ability slots (left) and
--the tool's bind hints (right), which reach about 335 up from the bottom
local PANEL_BOTTOM_GAP = 350

function TTG_PurchasesPanelHeight( header )
	surface.SetFont( "TheDefaultSettings7" )
	local _, line = surface.GetTextSize( "Ag" )

	surface.SetFont( "DebugFixed" )
	local _, spacer = surface.GetTextSize( " " )

	local rows = FIT_PLAYERS * ( 1 + FIT_TOOLS + 1 )
	local tall = FIT_PLAYERS * ( ( 1 + FIT_TOOLS ) * line + spacer )

	if header then
		rows = rows + 1
		tall = tall + 24
	end

	tall = tall + ( rows - 1 ) * 5

	--the list starts 25 down the frame, and a few pixels spare so the last
	--line is not flush against the bottom edge
	local fit = tall + 25 + 6

	--Long: every panel starts 100 down the screen, so run it down to the gap
	--above the HUD. The fit above is the floor, for screens too short for that.
	return math.max( fit, ScrH() - 100 - PANEL_BOTTOM_GAP )
end


function NewShowTeamPurchasesMenu()
	local ply = LocalPlayer()
	local panel_width = 300
	local panel_height = TTG_PurchasesPanelHeight( true )
	
	
	--quick and dirty fix for resolution problems, will fix it correctly later
	local override = false
	if ScrW() <= 1366 then
		override = true
	end
 
 
	//Panel for friendly team's purchases, updates as purchases are made
	local PanelFriendly = vgui.Create( "DFrame" )
	PanelFriendly:SetPos( 25, 100 )
	PanelFriendly:SetSize( panel_width, panel_height )
	if ply:Team() == TEAM_SPEC then
		PanelFriendly:SetTitle( "Red Team" ) 
	else
		PanelFriendly:SetTitle( "Your Team's Purchases" ) 
	end
	if override == false then
		PanelFriendly:SetVisible( true )
	else
		PanelFriendly:SetVisible( false )
	end
	PanelFriendly:SetDraggable( false ) //Can the player drag the frame /True/False
	PanelFriendly:ShowCloseButton( false ) //Show the X (Close button) /True/False
	PanelFriendly:SetDeleteOnClose(true)
	

	local InventoryListFriendly = vgui.Create( "DPanelList", PanelFriendly )
	InventoryListFriendly:SetPos( 25,25 )
	InventoryListFriendly:SetSize( panel_width - 25, panel_height -25 )
	InventoryListFriendly:SetSpacing( 5 ) -- Spacing between items
	InventoryListFriendly:EnableHorizontal( false ) -- Only vertical items
	InventoryListFriendly:EnableVerticalScrollbar( true ) -- Allow scrollbar if you exceed the Y axis
 
 
	//Panel for enemy team's purchases, updates as purchases are made
	local PanelEnemy = vgui.Create( "DFrame" )
	PanelEnemy:SetPos( ScrW()-panel_width-25, 100 )
	PanelEnemy:SetSize( panel_width, panel_height )
	if ply:Team() == TEAM_SPEC then
		PanelEnemy:SetTitle( "Blue Team" ) 
	else
		PanelEnemy:SetTitle( "Enemy Team's Purchases" ) 
	end	
	if override == false then
		PanelEnemy:SetVisible( true )
	else
		PanelEnemy:SetVisible( false )
	end
	PanelEnemy:SetDraggable( false ) //Can the player drag the frame /True/False
	PanelEnemy:ShowCloseButton( false ) //Show the X (Close button) /True/False
	PanelEnemy:SetDeleteOnClose(true)
	

	local InventoryListEnemy = vgui.Create( "DPanelList", PanelEnemy )
	InventoryListEnemy:SetPos( 25,25 )
	InventoryListEnemy:SetSize( panel_width - 25, panel_height -25 )
	InventoryListEnemy:SetSpacing( 5 ) -- Spacing between items
	InventoryListEnemy:EnableHorizontal( false ) -- Only vertical items
	InventoryListEnemy:EnableVerticalScrollbar( true ) -- Allow scrollbar if you exceed the Y axis
	
	
	
	
	--What the two lists are currently showing.
	--
	--Rebuilding them destroys and recreates a DLabel per player and per tool,
	--and SizeToContents measures the text on every one. That ran five times a
	--second whether or not anything had changed, which is why everybody hitched
	--while somebody was shopping. Nothing changes between most of those
	--rebuilds, so the work is skipped unless this string moves.
	local shown = nil

	local function InventorySignature()
		local parts = {}

		for _,v in pairs(player.GetAll()) do
			if v:Team() != TEAM_SPEC then
				table.insert( parts, v:Name() )
				table.insert( parts, tostring( v:Team() ) )
				table.insert( parts, tostring( v:IsValidGamePlayer() ) )

				local t_table = v:GetAllToolNamesAndAmmo()
				for _,swep in pairs( t_table ) do
					table.insert( parts, swep.name .. "," .. tostring( swep.ammo ) .. "," .. tostring( swep.numguns ) )
				end
			end
		end

		--roles are drawn as headers, and swap between rounds
		table.insert( parts, tostring( GetTeamRole( TEAM_RED ) ) )
		table.insert( parts, tostring( GetTeamRole( TEAM_BLUE ) ) )

		return table.concat( parts, "|" )
	end


	local function Update()

		local signature = InventorySignature()
		if signature == shown then return end

		--`shown` is set at the END of this function, not here.
		--
		--Setting it up front meant an error part way through the rebuild left
		--the list half built AND the guard satisfied, so it never rebuilt again:
		--partial items, frozen for the rest of the round. Marking it only on a
		--completed pass turns that into a retry next tick instead.

		--Friendly Vars--------------------------------------------------
		local friendly_team = nil
		
		if ply:Team() == TEAM_SPEC then
			friendly_team = TEAM_RED
		else
			friendly_team = ply:Team()
		end
	
		local friendly_color = nil
		if friendly_team == TEAM_RED then
			friendly_color = Color(255,150,150,255)
			friendly_color_dead = Color(100,50,50,255)
		else
			friendly_color = Color(150,150,255,255)
			friendly_color_dead = Color(50,50,100,255)
		end
		----------------------------------------------------------------
		--Enemy Vars-----------------------------------------------------
		local enemy_team = nil
		if ply:Team() == TEAM_RED then
			enemy_team = TEAM_BLUE
		elseif ply:Team() == TEAM_BLUE then
			enemy_team = TEAM_RED
		elseif ply:Team() == TEAM_SPEC then
			enemy_team = TEAM_BLUE
		end
		
		
		
		local enemy_color = nil
		if enemy_team == TEAM_RED then
			enemy_color = Color(255,150,150,255)
			enemy_color_dead = Color(100,50,50,255)
		else
			enemy_color = Color(150,150,255,255)
			enemy_color_dead = Color(50,50,100,255)
		end
		-----------------------------------------------------------------
		
		//Clear both display lists
		InventoryListFriendly:Clear(true)
		InventoryListEnemy:Clear(true)
		

		local role_friendly = GetTeamRole( friendly_team )
		local RoleFriendly = vgui.Create( "DLabel" )
		RoleFriendly:SetText( "         ---- " .. role_friendly .. " ----", TEXT_ALIGN_CENTER)
		RoleFriendly:SetColor( Color(255,255,255,255) )
		RoleFriendly:SetFont( "TheDefaultSettings7" )
		InventoryListFriendly:AddItem( RoleFriendly )
		
		local role_enemy = GetTeamRole( enemy_team )
		local RoleEnemy = vgui.Create( "DLabel" )
		RoleEnemy:SetText( "         ---- " .. role_enemy .. " ----", TEXT_ALIGN_CENTER)
		RoleEnemy:SetColor( Color(255,255,255,255) )
		RoleEnemy:SetFont( "TheDefaultSettings7" )
		InventoryListEnemy:AddItem( RoleEnemy )
		

		for _,v in pairs(player.GetAll()) do
			if v:Team() != TEAM_SPEC then
				local dead = false
				if v:IsValidGamePlayer() then
					dead = false
				else
					dead = true
				end
		
		
				----Friends--------------------------------------------------------------------------------------------
				if v:Team() == friendly_team then				
					local PlayerInventoryFriendly = vgui.Create( "DLabel" )
					if dead == false then
						PlayerInventoryFriendly:SetText( v:Name() .. ":" )
						PlayerInventoryFriendly:SetColor( friendly_color )
					else
						PlayerInventoryFriendly:SetText( v:Name() .. ":    (DEAD)" )
						PlayerInventoryFriendly:SetColor( friendly_color_dead )
					end	
					PlayerInventoryFriendly:SetFont("TheDefaultSettings7")
					PlayerInventoryFriendly:SizeToContents()
						InventoryListFriendly:AddItem( PlayerInventoryFriendly )
					
					local t_table = v:GetAllToolNamesAndAmmo()
					
					for _,swep in pairs(t_table) do
						local swepname = swep.name
						local ammo = swep.ammo
						local numguns = swep.numguns
						
						local namedisplay = ReturnToolPurchaseDisplay( swepname, ammo, numguns )
						
						
						local PlayerTool = vgui.Create( "DLabel" )
						PlayerTool:SetText( "     " .. namedisplay )
						PlayerTool:SetColor(Color(255,255,255,255))
						PlayerTool:SetFont("TheDefaultSettings7")
						PlayerTool:SizeToContents()
							InventoryListFriendly:AddItem( PlayerTool )
						
					end
					
					local DashLine = vgui.Create( "DLabel" )
						DashLine:SetText( "    " )
						DashLine:SetColor( friendly_color )
						DashLine:SetFont("DebugFixed")
						DashLine:SizeToContents()
							InventoryListFriendly:AddItem( DashLine )
				----Friends--------------------------------------------------------------------------------------------
				

				//print( enemy_team )
				----Enemies--------------------------------------------------------------------------------------------
				elseif v:Team() == enemy_team then
					//print("heres enemy on purhcases menu", v)
					local dead = false
					if v:IsValidGamePlayer() then
						dead = false
					else
						dead = true
					end
				
				
					local PlayerInventory = vgui.Create( "DLabel" )
					if dead == false then
						PlayerInventory:SetText( v:Name() .. ":" )
						PlayerInventory:SetColor( enemy_color )
					else
						PlayerInventory:SetText( v:Name() .. ":    (DEAD)" )
						PlayerInventory:SetColor( enemy_color_dead )
					end	
					PlayerInventory:SetFont("TheDefaultSettings7")
					PlayerInventory:SizeToContents()
						InventoryListEnemy:AddItem( PlayerInventory )
					
					
					local t_table = v:GetAllToolNamesAndAmmo()
					

					for _,swep in pairs(t_table) do

						local swepname = swep.name
						local ammo = swep.ammo
						local numguns = swep.numguns
							
						local namedisplay = ReturnToolPurchaseDisplay( swepname, ammo, numguns )
			
						local PlayerTool = vgui.Create( "DLabel" )
						PlayerTool:SetText( "     " .. namedisplay )
						PlayerTool:SetColor(Color(255,255,255,255))
						PlayerTool:SetFont("TheDefaultSettings7")
						PlayerTool:SizeToContents()
							InventoryListEnemy:AddItem( PlayerTool )
					end
					
					
					local DashLine = vgui.Create( "DLabel" )
						DashLine:SetText( "    " )
						DashLine:SetFont("DebugFixed")
						DashLine:SizeToContents()
						InventoryListEnemy:AddItem( DashLine )
				
				end	
			end
		end

		--got all the way here, so what is on screen now matches the signature
		shown = signature
	end
	Update()
	
		
	local StopTimer = false
	
	local function DoTimer()
		timer.Simple( .2, function()
			if StopTimer then return end
			Update()
			DoTimer()
		end)
	end
	DoTimer()
	//hook.Add("Tick", "Update_TeamPurchasesVgui", Update)

	
	
	local function Close()
		--Same as the buy menu: the hook can outlive the panels it closes over
		if IsValid( PanelFriendly ) then PanelFriendly:Close() end
		if IsValid( PanelEnemy )    then PanelEnemy:Close()    end

		StopTimer = true
		//hook.Remove( "Tick", "Update_TeamPurchasesVgui" )
	end
	usermessage.Hook( "Close_TeamPurchasesVgui", Close )
 

end
usermessage.Hook( "Open_TeamPurchasesVgui", NewShowTeamPurchasesMenu )


