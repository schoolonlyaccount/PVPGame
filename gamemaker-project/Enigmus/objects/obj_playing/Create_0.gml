// Randomise the seed
randomise();

// Grid Info
#macro GRID_MIDDLE 3
#macro GRID_MIN 0
#macro GRID_MAX 6

// Stores hp and grid location
player_data =
[
	// Player 1
	{
		hp : 3,
		x : GRID_MIDDLE,
		y : GRID_MIDDLE
	},
	// Player 2
	{
		hp : 3,
		x : GRID_MIDDLE,
		y : GRID_MIDDLE
	}
];

// String of who won the game.
who_won_game = "NOONE";

// Method that resets values so another round can be done properly
initalize_round = function()
{	
	// Grid location
	player_data[0].x = GRID_MIDDLE;
	player_data[0].y = GRID_MIDDLE;
	
	player_data[1].x = GRID_MIDDLE;
	player_data[1].y = GRID_MIDDLE;
	
	// Clear grid
	var _the_main_grid = array_create_ext(GRID_MAX + 1, function() { return array_create(GRID_MAX + 1, PELLET.NONE); } );
	
	// Set grid and pellet count;
	real_pellets_left = array_create(2, the_round);
	for (var _i = 0; _i < the_round; ++_i)
	{
		// Pick a random slot
		var _row = irandom_range(GRID_MIN, GRID_MAX);
		var _col = irandom_range(GRID_MIN, GRID_MAX);
					
		// Reroll if it's the middle slot
		while (_the_main_grid[_row][_col] != PELLET.NONE || (_row == GRID_MIDDLE && _col == GRID_MIDDLE))
		{
			_row = irandom_range(GRID_MIN, GRID_MAX);
			_col = irandom_range(GRID_MIN, GRID_MAX);
		}
					
		// Put a value in the selected slot
		_the_main_grid[_row][_col] = PELLET.REAL;
	}
	
	// Clone main grid into players' grid
	the_grid[0] = variable_clone(_the_main_grid);
	the_grid[1] = variable_clone(_the_main_grid);
	
	// Increase round
	the_round += 3;
	the_round = clamp(the_round, 1, 25);
};

// Method that goes back to the title screen
goto_title_screen = function()
{
	with (instance_create_depth(-1, -1, depth, obj_title_screen))
	{
		level = 1;
	}
	instance_destroy();
};

// ...
enum PELLET
{
	NONE = 0,
	REAL = 1,
	SUBTLE_HARM = 2,
	OBVIOUS_HARM = 3
}

// Current round (also determines how many pellets)
the_round = 1;

// Player grids
the_grid =
[
	array_create_ext(GRID_MAX + 1, function() { return array_create(GRID_MAX + 1, PELLET.NONE); } ),
	array_create_ext(GRID_MAX + 1, function() { return array_create(GRID_MAX + 1, PELLET.NONE); } )
];

// Current pellets left
real_pellets_left = [0, 0];

// ...
enum PLAY_STATE
{
	VIEW_OBJECTIVE,
	STARTING,
	BEGAN,
	RESTARTING,
	END
}

// Current state
current_state = PLAY_STATE.VIEW_OBJECTIVE;

// For "VIEW_OBJECTIVE" state
blackground_alpha = 1;
do_blackground_drain = false;

// For "STARTING" state
countdown = 3;
countdown_default = countdown;
countdown_timer = 60;
countdown_timer_default = countdown_timer;

// For "RESTARTING" state
pause_timer_1 = 60;
pause_timer_default_1 = pause_timer_1;
pause_timer_2 = 60;
pause_timer_default_2 = pause_timer_2;
do_sideways_grid = false;