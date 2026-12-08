/*---------------------------------------------------------
	Changelog
---------------------------------------------------------*/

--What changed, for the F3 panel (cl_changelog.lua). Newest first. One short
--line per change, about what a player would notice rather than how it was
--done. Add an entry at the top.

TTG_CHANGELOG = {
	{
		date = "Dec 6",
		notes = {
			"Building Bomb: 30 damage per direct hit (was 25), and no longer hits C4",
			"QuickPort: never puts you inside a wall. If there's no room by the pad, it doesn't teleport",
			"Purchases boxes are longer, in the buy phase and on Tab",
		},
	},
	{
		date = "Nov 29",
		notes = {
			"Repair Stick: 25 per hit (was 15), swings every second (was 1.5), longer reach",
			"Repair Stick: buying more now really does swing faster, as the shop said",
			"Blast-Trap: enemy buildings no longer set it off, 10s between blasts (was 4), and it no longer snares",
			"Blast-Trap: can't be built close enough to the objective to blast anyone on it",
			"Boulder and Evil Boulder: can no longer be steered",
			"Slow Pellet: 4 shots per clip (was 5)",
		},
	},
	{
		date = "Oct 24",
		notes = {
			"Sentry: no longer slows you (keeps its 900 range)",
			"Nade: clip of 2 (was 3)",
			"Bot Factory: out of the shop for now",
		},
	},
	{
		date = "Oct 21",
		notes = {
			"Fixed: Building Bomb hurting players, and physics hits hurting players",
			"Bot Factory: 2 Bots at a time (was 3), one every 10s (was 6), 10 damage (was 15), slower (140, was 170)",
		},
	},
	{
		date = "Oct 19",
		notes = {
			"New item: Bot Factory. Builds, then makes Bots that run at the nearest enemy and hit them",
			"Sentry: 1.5x range (900), and each hit slows you for a second",
		},
	},
	{
		date = "Oct 18",
		notes = {
			"Building Bomb: no longer blocks its own blast. 25 damage per direct hit",
			"Boulder: 550 health (50 while building)",
			"Rewind: two of the same ability both come back, each with its own cooldown",
		},
	},
	{
		date = "Oct 17",
		notes = {
			"New item: Evil Boulder. Comes in twos, hurts everyone, you included",
			"Boulders can be destroyed",
		},
	}
}