/*---------------------------------------------------------
	Ent base table
---------------------------------------------------------*/
//any ent that tools create is in this list
//used to clean up everything at the end of a round, like the buildable barriers and such.
//Ent = entity a tool created


ENT_TABLE = 
{



ent_barrier =
{
name = "ent_barrier",
print_name = "Barrier",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/tacticaltoolgame_models/barrier01.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_c = "vehicles/digger_grinder_stop1.wav",
sound_toggle = "ambient/machines/thumper_startup1.wav",
sound_build = "ambient/machines/engine4.wav",
sound_pass = "physics/wood/wood_box_impact_bullet4.wav",
takes_damage = true,
health_building = 75,
health = 250,
build_time = 5,
build_radius = 90,
toggle_time = .2,
time_disable_collision = .1,
special_mat = "models/debug/debugwhite",
}
,


ent_stepbox =
{
name = "ent_stepbox",
print_name = "Box",
model = "models/items/grenadeammo.mdl",
built_model = "models/tacticaltoolgame_models/box01.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_c = "vehicles/digger_grinder_stop1.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
health = 300,
build_time = .5,
build_radius = 64,
}
,

ent_stepbox_big =
{
name = "ent_stepbox_big",
print_name = "Box",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/tacticaltoolgame_models/box01_big.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_c = "vehicles/digger_grinder_stop1.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
health = 550,
build_time = 3,
build_radius = 256,
}
,

--[[

ent_speed =
{
name = "ent_speed",
print_name = "Speed Capsule",
model = "models/items/tf_gift.mdl",
built_model = "models/items/tf_gift.mdl",
sound_a = "weapons/jar_explode.wav",
takes_damage = false,
}
,
]]--


ent_jumppad =
{
name = "ent_jumppad",
print_name = "Jump-Pad",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_wasteland/wheel01.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
health = 100,
radius = 32,
build_time = 6,
}
,

ent_healdispenser =
{
name = "ent_healdispenser",
print_name = "Heal Dispenser",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_c17/canister_propane01a.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
health = 250,
build_time = 10,
build_radius = 40,
radius = 80,
heal_amount = 1,
heal_rate = .2,		--every x seconds heal
}
,

ent_proximitybomb =
{
name = "ent_proximitybomb",
print_name = "Proximity Bomb Item",
model = "models/props_c17/consolebox03a.mdl",
special_mat = "models/props_c17/frostedglass_01a",
imagnitude = "70",
iradiusoverride = "200",
sound_explode = "npc/vort/attack_shoot.wav",
takes_damage = false,
collides_with_barriers = true,
affected_by_lasso = true,
//health = 10,
radius = 80,
delay = 2,
}
,

--[[
ent_inviscapsule =
{
name = "ent_inviscapsule",
print_name = "Invisiblity Capsule",
model = "models/items/tf_gift.mdl",
built_model = "models/items/tf_gift.mdl",
sound_a = "weapons/jar_explode.wav",
takes_damage = false,
}
,
]]--

ent_revealer =
{
name = "ent_revealer",
print_name = "Radar",
model = "models/items/grenadeammo.mdl",
built_model = "models/combine_helicopter/helicopter_bomb01.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_beep = "hl1/fvox/beep.wav",
takes_damage = true,
health = 100,
build_time = 1,
--radius used to gate the reveal to a 900-unit bubble around the device.
--The reveal is map-wide now, so nothing reads this any more - removed rather
--than left as a number nobody reads.
beep_delay = 2,
}
,

ent_sentrydefender =
{
name = "ent_sentrydefender",
print_name = "Sentry",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_c17/furnitureboiler001a.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/crane/crane_magnet_release.wav",
sound_c = "npc/stalker/go_alert2a.wav",
sound_d = "weapons/smg1/smg1_fire1.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
health = 125,
build_time = 24,
build_radius = 64,
radius = 900,		--600 until Oct 19
bullet_damage = 1,	--3
aim_cone = .02,
charge_time = .3,	//.2
aim_height = .7,	--where up the target to aim, as a fraction of their height. .5 is the waist, .7 is about the chest
sight_grace = .4,	--how long it keeps a target it cannot currently see, before giving up and searching again
}
,

--The Bot Factory: built, and while a fight is on, a Bot beside it every
--bot_interval seconds, no more than bot_max at once. The Bots are
--ent_botminion and everything about them is here, in the bot_ fields: they are
--not buildings, so they have no entry of their own. See ent_botfactory.lua.
ent_botfactory =
{
name = "ent_botfactory",
print_name = "Bot Factory",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_combine/breenpod.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/crane/crane_magnet_release.wav",
sound_build = "ambient/machines/engine4.wav",
sound_spawn = "npc/turret_floor/deploy.wav",
takes_damage = true,
health = 150,
health_building = 50,
build_time = 8,
build_radius = 64,

bot_interval = 10,		--seconds between Bots
bot_max = 2,			--alive at once, per factory
bot_health = 20,		--one crowbar swing
bot_speed = 140,		--players run at 190, so they can walk away from one
bot_damage = 10,
bot_reach = 60,			--how close it has to be to hit
bot_hit_interval = 1,	--seconds between hits
bot_lifetime = 20,		--seconds, then it fizzles
bot_range = 1500,		--how far it looks for somebody to run at
bot_track_time = 4,		--seconds it keeps after somebody out of sight, where the map has a navmesh
bot_lose_time = 1,		--the same where it has none: it can only walk straight at them
bot_model = "models/player/skeleton.mdl",
bot_material = "phoenix_storms/grey_steel",	--metal under its side's colour; "" for the model's own
bot_scale = 1,
bot_sound_hit = "npc/zombie/claw_strike1.wav",
bot_sound_die = "npc/roller/mine/rmine_explode_shock1.wav",
}
,

ent_stuntrap =
{
name = "ent_stuntrap",
print_name = "Stun Trap",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_wasteland/chimneypipe02a.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/crane/crane_magnet_release.wav",
sound_c = "npc/roller/mine/rmine_explode_shock1.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
health = 60,
build_time = 5,
reveal_time = 1,
radius = 64,
stun_duration = 4,
think_rate = .1,
}
,

ent_airblastmachine =
{
name = "ent_airblastmachine",
print_name = "Blast-Trap",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/tacticaltoolgame_models/boulder01_small.mdl",
skin = 1,
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/crane/crane_magnet_release.wav",
sound_c = "Weapon_Mortar.Single",
takes_damage = true,
build_time = 8,
health = 125,
radius_effect = 192,
radius_activation = 96,
cooldown = 10,
force_physics_blast = 2000,
force_player_blast = 1000,
think_rate = .05,
}
,

ent_firstaid =
{
name = "ent_firstaid",
print_name = "First Aid",
model = "models/items/healthkit.mdl",
sound_heal = "items/smallmedkit1.wav",
heal_amount = 20,
takes_damage = false,
affected_by_lasso = true,
radius = 32,
}
,

ent_spikepanel =
{
name = "ent_spikepanel",
print_name = "Spike Panel",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
//built_model = "models/props_wasteland/prison_heavydoor001a.mdl",
//built_model = "models/props_junk/trashdumpster02b.mdl",
built_model = "models/tacticaltoolgame_models/spikepanel01.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_c = "vehicles/digger_grinder_stop1.wav",
sound_kill = "weapons/physcannon/energy_disintegrate4.wav",
sound_build = "ambient/machines/engine4.wav",
takes_damage = true,
//health_prebuild = 100,
health = 100,
build_time = 5,
build_radius = 64,
}
,

ent_quickport =
{
name = "ent_quickport",
print_name = "QPort",
//model = "models/props_junk/plasticbucket001a.mdl",
model = "models/tacticaltoolgame_models/boulder01_small.mdl",
built_model = "models/props_junk/trafficcone001a.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_build = "ambient/machines/engine4.wav",
sound_build_finish = "vehicles/digger_grinder_stop1.wav",
takes_damage = true,
health = 40,
radius = 32,
radius_die = 64,
build_time = 5,
}
,



ent_portal =
{
name = "ent_portal",
print_name = "Portal",
model = "models/hunter/tubes/circle2x2.mdl",
model_scale = .6,
sound_place = "weapons/physcannon/energy_bounce1.wav",
sound_teleport = "npc/scanner/cbot_energyexplosion1.wav",
takes_damage = true,
damage_color_override = true,	--keeps its blue/orange instead of the team colour
health = 60,
radius = 40,
cooldown = .75,
exit_speed = 200,
}
,

ent_lasso =
{
name = "ent_lasso",
print_name = "Lasso",
model = "models/tacticaltoolgame_models/boulder01_small.mdl",
skin = 1,
takes_damage = false,
radius = 100,
force_physics_blast = 500,
force_player_blast = 700,
sit_time = .2,
think_rate = .1,
}
,

ent_boulder =
{
name = "ent_boulder",
print_name = "Boulder",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/tacticaltoolgame_models/boulder01.mdl",
sound_hit = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_builddone = "vehicles/crane/crane_magnet_release.wav",
sound_build = "ambient/machines/engine4.wav",
sound_kill = "weapons/physcannon/energy_disintegrate4.wav",
damage = 200,
takes_damage = true,
collides_with_barriers = true,
affected_by_lasso = true,
--As much as the Big Box. Two C4s; anything else takes a while: 28 crowbar
--swings, 22 zaps or Slow Pellets, 22 Building Bombs hit square on, or 3
--Explosions
health = 550,
--but only this much while it is still building, as it always had: damage
--taken then comes off the full health once it is built, as the Barrier's does
health_building = 50,
build_time = 5,
build_radius = 80,
time_break_control = 1,
}
,

--the Boulder, but it hurts everybody: see ent_evilboulder.lua
ent_evilboulder =
{
name = "ent_evilboulder",
print_name = "Evil Boulder",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/tacticaltoolgame_models/boulder01.mdl",
sound_hit = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_builddone = "vehicles/crane/crane_magnet_release.wav",
sound_build = "ambient/machines/engine4.wav",
sound_kill = "weapons/physcannon/energy_disintegrate4.wav",
damage = 200,
takes_damage = true,
collides_with_barriers = true,
affected_by_lasso = true,
health = 550,		--as the Boulder's
health_building = 50,
build_time = 5,
build_radius = 80,
time_break_control = 1,
color = Color( 170, 60, 220, 255 ),	--nobody's team colour: it is on nobody's side
}
,

ent_smokecube =
{
name = "ent_smokecube",
print_name = "Smoke Cube",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/tacticaltoolgame_models/smokecube01_bullcollide.mdl",
//built_model = "models/tacticaltoolgame_models/smokecube01_nocollision.mdl",
sound_hit = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_builddone = "vehicles/crane/crane_magnet_release.wav",
sound_build = "ambient/machines/engine4.wav",
sound_dispel = "npc/combine_gunship/attack_stop2.wav",
sound_kill = "weapons/physcannon/energy_disintegrate4.wav",
takes_damage = true,
//damage_color_override = true,
health = 50,
build_time = .5,
build_radius = 80,
}
,

ent_decoy =
{
name = "ent_decoy",
print_name = "DecoyBarrel",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_c17/oildrum001.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_build = "ambient/machines/engine4.wav",
sound_damage = "ambient/energy/zap1.wav",
takes_damage = true,
damage_color_override = true,
do_not_flash = true,
health = 300,
build_time = 2,
build_radius = 40,
damage_return_melee = 15,
}
,

ent_deflector =
{
name = "ent_deflector",
print_name = "Deflector",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_c17/lockers001a.mdl",
sound_a = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_b = "vehicles/tank_readyfire1.wav",
sound_build = "ambient/machines/engine4.wav",
sound_damage = "ambient/energy/zap1.wav",
takes_damage = true,
health = 125,
build_time = 5,
build_radius = 50,
damage_return = 15,
damage_return_melee = 5,
}
,

ent_c4 =
{
name = "ent_c4",
print_name = "C4",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_c17/furniturewashingmachine001a.mdl",
sound_hit = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_build = "ambient/machines/engine4.wav",
sound_built = "vehicles/crane/crane_magnet_release.wav",
sound_beep = "hl1/fvox/beep.wav",
sound_explode = "ambient/explosions/explode_2.wav",
build_time = 1,
takes_damage = true,
damages_players = false,
health = 100,
//mass_override = 800,
damage = 450,
radius = 512,
force_radius = 256,
force_physics_blast = 3000,
fuse = 20,
beep_rate = 1,
beep_rate_amp = .026,
build_radius = 50,
}
,

--[[
ent_missile =
{
name = "ent_missile",
print_name = "Missile",
model = "models/props_junk/metal_paintcan001a.mdl",
sound_hitent = "physics/body/body_medium_impact_hard2.wav",
sound_hitworld = "physics/flesh/flesh_strider_impact_bullet1.wav",
damage_player = 25,
damage_ent = 20,
time_stick = 1,
takes_damage = false,
}
,
]]--

ent_mine =
{
name = "ent_mine",
print_name = "InvisibleMine",
takes_damage = true,
health = 75,
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_c17/furniturewashingmachine001a.mdl",
sound_hit = "physics/metal/metal_box_break"..math.random(1,2)..".wav",
sound_builddone = "vehicles/crane/crane_magnet_release.wav",
sound_beep = "npc/strider/charging.wav",
sound_build = "ambient/machines/engine4.wav",
sound_explode = "npc/vort/attack_shoot.wav",
//sound_explode = "ambient/explosions/explode_2.wav",
imagnitude = "100",
iradiusoverride = "256",
build_time = 6,
fuse = 1,
//beep_rate = 1,
}
,



ent_buildingbomb =
{
name = "ent_buildingbomb",
print_name = "Building Bomb",
model = "models/props_junk/metal_paintcan001a.mdl",
sound_explode = "vehicles/airboat/pontoon_impact_hard1.wav",
--The damage at the middle of the blast, down to nothing at iradiusoverride: a
--direct hit does about 97% of it, and with health a whole number that comes
--to 30 off at 31. It was 55 when the bomb was in the way of its own blast, and a
--direct hit did 18 to a box and 14 to a boulder.
imagnitude = 31,
iradiusoverride = 200,
takes_damage = false,
force_radius = 128,
force_physics_blast = 200,
force_player_blast = 500,
}
,


ent_whistlemissile =
{
name = "ent_whistlemissile",
print_name = "Pellet",
model = "models/props_junk/propanecanister001a.mdl",
sound_hitent = "physics/metal/metal_computer_impact_bullet1.wav",
sound_hitworld = "physics/flesh/flesh_strider_impact_bullet1.wav",
damage_player = 20,
damage_ent = 25,
time_stick = 1,
takes_damage = false,
distance_damage_player = 128,
}
,

ent_pucknade =
{
name = "ent_pucknade",
print_name = "Nade",
model = "models/props_vehicles/tire001c_car.mdl",
sound_explode = "npc/vort/attack_shoot.wav",
imagnitude = 45,
iradiusoverride = 250,
health = 45,
takes_damage = false,
force_radius = 200,
force_physics_blast = 0,
force_player_blast = 350,
force_player_blast_vert = 250,
fuse = 2.5,
friction = .01,
radius = 60,
think_rate = .1,
}
,

ent_slowthrow =
{
name = "ent_slowthrow",
print_name = "Crippler",
model = "models/props_junk/metal_paintcan001a.mdl",
sound_explode = "npc/scanner/scanner_explode_crash2.wav",
radius = 200,
duration_level1 = 5,
duration_level2 = 7,
duration_level3 = 9,
takes_damage = false,
}
,

ent_wallgrabber =
{
name = "ent_wallgrabber",
print_name = "WallGrabber",
model = "models/props_c17/oildrum001.mdl",
takes_damage = true,
health = 50,
}
,

ent_bomb_barrage =
{
name = "ent_bomb_barrage",
print_name = "Barrage Bomb",
model = "models/props_junk/metal_paintcan001a.mdl",
sound_explode = "npc/vort/attack_shoot.wav",
imagnitude = 35,	--40
iradiusoverride = 250,
takes_damage = false,
}
,

ent_bomb =
{
name = "ent_bomb",
print_name = "Height Bomb",
model = "models/props_junk/metal_paintcan001a.mdl",
damage_multiplier = .02,
damage_ground = 3,
radius = 128,
gravity_force = 45000,	--50000
think_rate = .1,
sound_explode = "npc/vort/attack_shoot.wav",
sound_hit = "Metal_Barrel.BulletImpact",
takes_damage = false,
}
,

dev_posmark =
{
name = "dev_posmark",
model = "models/props_junk/garbage_coffeemug001a.mdl",
}
,

--Claude, thrown from its weapon - see ent_claude.lua
ent_claude =
{
name = "ent_claude",
print_name = "Claude Weapon",
model = "models/props_junk/popcan01a.mdl",
radius = 220,
damage = 35,
heal = 30,
sound_hit = "npc/scanner/scanner_explode_crash2.wav",
sound_heal = "items/medshot4.wav",
sound_nothing = "buttons/button10.wav",
takes_damage = false,
}
,

--Claude, deployed as an item - see ent_claudebox.lua
ent_claudebox =
{
name = "ent_claudebox",
print_name = "Claude Item",
model = "models/items/grenadeammo.mdl",
transition_model = "models/props_junk/plasticbucket001a.mdl",
built_model = "models/props_lab/monitor01a.mdl",
sound_a = "physics/metal/metal_box_break1.wav",
sound_b = "buttons/button9.wav",
sound_build = "ambient/machines/engine4.wav",
sound_ping = "buttons/blip2.wav",
takes_damage = true,
health = 150,
build_time = 5,
build_radius = 40,
radius = 600,			--how near an enemy has to come to be reported
scan_rate = .5,
repeat_after = 6,		--seconds before the same enemy is reported again
}
,

}

--recieves an actual ent, not the string name of one
function CheckIfInEntTable(ent)
	for _, value in pairs(ENT_TABLE) do		///check if the ent is one of the the games's objects
		if value.name == ent:GetClass() then
			return true
		end
	end
	return false
end


function EntReference(entstring)		//returns the ent from the main table of stats for easy reference
	local ref = nil
	for _, ent in pairs(ENT_TABLE) do
		if ent.name == entstring then
			ref = ent
		end
	end
	return ref
end