enum EMOTION
{
	NEUTRAL,
	SAD,
	ANGER,
	HAPPY
}

global.emotion =
[
	// Name, heart index, body index
	["NEUTRAL", 0, 0],
	["SAD", 4, 1],
	["ANGER", 8, 2],
	["HAPPY", 12, 3],
];

global.player_data =
[
	// Player 1
	{
		selected : EMOTION.NEUTRAL,
		emotion : global.emotion[EMOTION.NEUTRAL],
		reset : function()
		{
			selected = EMOTION.NEUTRAL;
			emotion = global.emotion[EMOTION.NEUTRAL];
		}
	},
	// Player 2
	{
		selected : EMOTION.SAD,
		emotion : global.emotion[EMOTION.SAD],
		reset : function()
		{
			selected = EMOTION.SAD;
			emotion = global.emotion[EMOTION.SAD];
		}
	}
];

// Set the resolution
#macro RESOLUTION_WIDTH 320
#macro RESOLUTION_HEIGHT 180
#macro RESOLUTION_SCALE 4

#macro REAL_RESOLUTION_WIDTH RESOLUTION_WIDTH * RESOLUTION_SCALE
#macro REAL_RESOLUTION_HEIGHT RESOLUTION_HEIGHT * RESOLUTION_SCALE

surface_resize(application_surface, REAL_RESOLUTION_WIDTH, REAL_RESOLUTION_HEIGHT);
window_set_size(REAL_RESOLUTION_WIDTH, REAL_RESOLUTION_HEIGHT);
window_center();

// Set the fps
#macro FPS 60

game_set_speed(FPS, gamespeed_fps);

// Function that allows fullscreen toggling
function fullscreen_toggle_ability()
{
	if (keyboard_check_pressed(ord("F")))
	{
		window_set_fullscreen((window_get_fullscreen() == true) ? false : true);
	}
}