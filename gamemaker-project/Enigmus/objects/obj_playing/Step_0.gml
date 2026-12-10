// Fullscreen toggle
fullscreen_toggle_ability();

// Back to the title screen
var _button = current_state == PLAY_STATE.END ? vk_space : vk_escape;
if (keyboard_check_pressed(_button))
{
	// Play sound
	audio_play_sound(snd_chose, 1 ,false);
	
	// Go back
	goto_title_screen();
}

#region State exclusives

// Local methods
// ...

// Local variables
// ....

switch (current_state)
{
	case PLAY_STATE.VIEW_OBJECTIVE:		
		// Drain blackground alpha
		if (do_blackground_drain)
		{
			blackground_alpha -= 0.02;
		}
		// Wait for correct input
		else if (keyboard_check_pressed(vk_space))
		{
			// Play sound
			audio_play_sound(snd_chose, 1 ,false);
			
			// Start lowering the alpha on the blackground
			do_blackground_drain = true;
		}
		
		// Change state once blackground alpha is zero or less
		if (blackground_alpha <= 0)
		{
			initalize_round();
			current_state = PLAY_STATE.STARTING;
		}
	break;
	
	case PLAY_STATE.STARTING:
		// Change state once countdown is zero or less
		if (--countdown_timer <= 0)
		{
			countdown_timer = countdown_timer_default;
			if (--countdown <= 0)
			{
				countdown = countdown_default;
				current_state = PLAY_STATE.BEGAN;
			}
		}
	break;
	
	case PLAY_STATE.BEGAN:
		#region Moving
		
		// Player 1
		// Get input
		var _input_horizontal = keyboard_check_pressed(ord("D")) - keyboard_check_pressed(ord("A"));
		var _input_vertical = keyboard_check_pressed(ord("S")) - keyboard_check_pressed(ord("W"));
		
		// Potential move
		player_data[0].x += _input_horizontal;
		player_data[0].x = clamp(player_data[0].x, GRID_MIN, GRID_MAX);
		player_data[0].y += _input_vertical;
		player_data[0].y = clamp(player_data[0].y, GRID_MIN, GRID_MAX);
		
		// Player 2
		// Get input
		_input_horizontal = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
		_input_vertical = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
		
		// Potential move
		player_data[1].x += _input_horizontal;
		player_data[1].x = clamp(player_data[1].x, GRID_MIN, GRID_MAX);
		player_data[1].y += _input_vertical;
		player_data[1].y = clamp(player_data[1].y, GRID_MIN, GRID_MAX);
		
		// Check players' pellet collection
		var _p1_collected = the_grid[0][player_data[0].x][player_data[0].y] == PELLET.REAL;
		var _p2_collected = the_grid[1][player_data[1].x][player_data[1].y] == PELLET.REAL;
		if (_p1_collected)
		{
			the_grid[0][player_data[0].x][player_data[0].y] = PELLET.NONE;
			--real_pellets_left[0];
		}
		if (_p2_collected)
		{
			the_grid[1][player_data[1].x][player_data[1].y] = PELLET.NONE;
			--real_pellets_left[1];
		}
		
		// Determine outcome
		if (real_pellets_left[0] <= 0 && real_pellets_left[1] <= 0)
		{
		    // Tie
			// Change state and set that state's timer
			pause_timer_1 = pause_timer_default_1 * 2;
			current_state = PLAY_STATE.RESTARTING;
		}
		else if (real_pellets_left[0] <= 0)
		{
		    // Player 1 scores
			if (--player_data[1].hp <= 0)
			{
				who_won_game = "PLAYER 1 (" + string(global.player_data[0].emotion[0]) + ") WINS";
			}
			
			// Change state and set that state's timer
			pause_timer_1 = pause_timer_default_1 * 2;
			current_state = PLAY_STATE.RESTARTING;
		}
		else if (real_pellets_left[1] <= 0)
		{
		    // Player 2 scores
			if (--player_data[0].hp <= 0)
			{
				who_won_game = "PLAYER 2 (" + string(global.player_data[1].emotion[0]) + ") WINS";
			}
			
			// Change state and set that state's timer
			pause_timer_1 = pause_timer_default_1 * 2;
			current_state = PLAY_STATE.RESTARTING;
		}
		
		#endregion
	break;
	
	case PLAY_STATE.RESTARTING:
		// Change state when timer is zero or less
		if (do_sideways_grid)
		{
			if (--pause_timer_2 <= 0)
			{
				do_sideways_grid = false;
				pause_timer_2 = pause_timer_default_2;
				initalize_round();
				current_state = PLAY_STATE.STARTING;
			}
		}
		else
		{
			// Change state when timer is zero or less
			if (--pause_timer_1 <= 0)
			{
				if (who_won_game != "NOONE")
				{
					current_state = PLAY_STATE.END;
					break;
				}
				do_sideways_grid = true;
				pause_timer_1 = pause_timer_default_1;
			}
		}
	break;
}

#endregion