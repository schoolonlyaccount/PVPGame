// Draw room layout
//draw_sprite(spr_room_layout, 0, 0, 0);

// Draw the monster and its related components
draw_sprite(spr_monster, 0, 152, 95);
draw_sprite(spr_monster_handles, 0, 138, 95)
draw_sprite(spr_monster_grid, 0, 16, 42);
draw_sprite(spr_monster_grid, 0, 182, 42);

// Player 1
// Draw grid location
var _slot_0_x = 1;
var _slot_0_y = 27;
var _slot_space = 17;
var _slot_my_x = _slot_0_x + ((player_data[0].x + 1) * _slot_space);
var _slot_my_y = _slot_0_y + ((player_data[0].y + 1) * _slot_space);

draw_sprite(
	spr_emotions,
	global.player_data[0].emotion[2],
	_slot_my_x,
	_slot_my_y
);

// Draw health
var _heart_x = 53;
var _heart_y = 4;

draw_sprite(spr_hearts, player_data[0].hp + global.player_data[0].emotion[1], _heart_x, _heart_y);

// Player 2
// Draw grid location
_slot_0_x = 167;
_slot_0_y = 27;
_slot_my_x = _slot_0_x + ((player_data[1].x + 1) * _slot_space);
_slot_my_y = _slot_0_y + ((player_data[1].y + 1) * _slot_space);

draw_sprite(
	spr_emotions,
	global.player_data[1].emotion[2],
	_slot_my_x,
	_slot_my_y
);

// Draw health
_heart_x = 219;

draw_sprite(spr_hearts, player_data[1].hp + global.player_data[1].emotion[1], _heart_x, _heart_y);

#region State exclusives

// Local methods
// Display the hidden grids properly
var _draw_hidden_slots = function()
{
	// Nested for loop for the grid
	for (var _i = GRID_MIN; _i <= GRID_MAX; ++_i)
	{
		for (var _j = GRID_MIN; _j <= GRID_MAX; ++_j)
		{
			// Skip the middle slot
			if (_i == GRID_MIDDLE && _j == GRID_MIDDLE) { continue; }
			
			// Draw the hidden slot
			draw_sprite(spr_slot_hidden, 0, 1 + ((_i + 1) * 17), 27 + ((_j + 1) * 17));
			draw_sprite(spr_slot_hidden, 0, 167 + ((_i + 1) * 17), 27 + ((_j + 1) * 17));
		}
	}
}

// Display the pellets on a grid properly
var _draw_filled_slots = function(_grid, _x, _player_emotion_index)
{
	// Nested for loop for the grid
	for (var _i = GRID_MIN; _i <= GRID_MAX; ++_i)
	{
		for (var _j = GRID_MIN; _j <= GRID_MAX; ++_j)
		{
			// Skip the middle slot
			if (_i == GRID_MIDDLE && _j == GRID_MIDDLE) { continue; }
			
			// Skip if empty
			if (_grid[_i][_j] == PELLET.NONE) { continue; }
			
			// Draw the pellet
			draw_sprite(spr_pellets_real, _player_emotion_index, _x + ((_i + 1) * 17), 27 + ((_j + 1) * 17));
		}
	}
}

// Local variables
var _x_middle = room_width / 2;

switch (current_state)
{
	case PLAY_STATE.VIEW_OBJECTIVE:
		// Draw the hidden slots, blackground, and message
		_draw_hidden_slots();
		
		var _c1 = c_black;
		var _c2 = c_yellow;
		draw_set_alpha(blackground_alpha);
		draw_rectangle_colour(0, 0, room_width, room_height, _c1, _c1, _c1, _c1, false);
		if (!do_blackground_drain)
		{
			draw_text(_x_middle, room_height / 2.5, "COLLECT ALL YOUR PELLETS\nBEFORE THE OTHER PLAYER\nTO DAMAGE THEM.");
			draw_text_colour(_x_middle, room_height / 1.5, "\n\nPRESS SPACE TO START...", _c2, _c2, _c2, _c2, 1);
		}
		draw_set_alpha(1);
	break;
	
	case PLAY_STATE.STARTING:
		// Draw the countdown timer
		draw_text(_x_middle, 16, countdown);
		
		// Draw the hidden slots
		_draw_hidden_slots();
	break;
	
	case PLAY_STATE.BEGAN:
		// Draw the began message
		draw_text(_x_middle, 16, "GO!");
		
		// Draw the grid with the pellets for each player
		_draw_filled_slots(the_grid[0], 1, global.player_data[0].emotion[2]);
		_draw_filled_slots(the_grid[1], 167, global.player_data[1].emotion[2]);
	break;
	
	case PLAY_STATE.RESTARTING:
		// Draw the appropriate message based on the state
		if (who_won_game != "NOONE")
		{
			draw_text(_x_middle, 16, "GAME END...");
		}
		else
		{
			draw_text(_x_middle, 16, "NEXT ROUND...");
		}
		
		// Draw the grid with the pellets for each player
		_draw_filled_slots(the_grid[0], 1, global.player_data[0].emotion[2]);
		_draw_filled_slots(the_grid[1], 167, global.player_data[1].emotion[2]);
		
		// Draw the rotated grid sprites
		if (do_sideways_grid)
		{
			draw_sprite(spr_monster_grid_sideways, 0, 16, 42);
			draw_sprite_ext(spr_monster_grid_sideways, 1, 182, 42, 1, 1, 0, c_white, 1);
		}
	break;
	
	case PLAY_STATE.END:
		// Feather ignore GM2044 once
		// Draw the blackground and message
		var _c1 = c_black;
		var _c2 = c_yellow;
		draw_rectangle_colour(0, 0, room_width, room_height, _c1, _c1, _c1, _c1, false);
		draw_text(_x_middle, room_height / 2.5, who_won_game);
		draw_text_colour(_x_middle, room_height / 1.5, "\n\nPRESS SPACE TO GO\n BACK TO CHARACTER SELECTION...", _c2, _c2, _c2, _c2, 1);
	break;
}

#endregion