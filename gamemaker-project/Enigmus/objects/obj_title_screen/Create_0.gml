// Current level and option
level = 0;
option = 0;

// System
menu =
[
	// Main menu (level 0)
	{
		title : "WELCOME TO ENIGMUS!",
		options :
		[
			{ label: "PLAY GAME", action : function()
				{
					other.level = 1;
				}
			},
            { label: "EXIT GAME", action : function()
				{
					game_end();
				}
			},
		]
	},
	// Play game (level 1)
	{
		title : "SELECT AN EMOTION",
		options :
		[
			{ label : "PLAYER 1: " + string(global.player_data[0].emotion[0]), action : function()
				{ 
					// Change selected character
					global.player_data[0].selected = (global.player_data[0].selected + 1) % array_length(global.emotion);
					label = "PLAYER 1: " + string(global.emotion[global.player_data[0].selected][0]);
				}
			},
			{ label : "PLAYER 2: " + string(global.player_data[1].emotion[0]), action : function()
				{
					// Change selected character
					global.player_data[1].selected = (global.player_data[1].selected + 1) % array_length(global.emotion);
					label = "PLAYER 2: " + string(global.emotion[global.player_data[1].selected][0]);
				}
			},
			{ label : "BEGIN", action : function()
				{
					// Check if selected emotions match, and if so, prevent it
					if (global.player_data[0].selected == global.player_data[1].selected)
					{
						other.level = 2;
						exit;
					}
					
					// Apply the emotions the players chose
					global.player_data[0].emotion = global.emotion[global.player_data[0].selected];
					global.player_data[1].emotion = global.emotion[global.player_data[1].selected];
					
					// Goto playing
					instance_create_depth(-1, -1, other.depth, obj_playing);
					instance_destroy(other);
				}
			},
            { label : "GO BACK", action : function()
				{					
					other.level = 0;
					other.option = 0;
				}
			}
		]
	},
	// Cannot be same character (level 2)
	{
		title : "YOU CANNOT BE MATCHING EMOTIONS!",
		options :
		[
			{ label: "GO BACK", action : function()
				{
					other.level = 1;
					other.option = 2;
				}
			}
		]
	}
];