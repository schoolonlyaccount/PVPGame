// Fullscreen toggle
fullscreen_toggle_ability();

// Get the current menu level's options
var _options = menu[level].options;

// Get the current menu level's option length
var _option_length = array_length(_options);

// Change option
var _dir = keyboard_check_pressed(ord("S")) - keyboard_check_pressed(ord("W"));
if (_dir != 0)
{
	audio_stop_sound(snd_change);
	audio_play_sound(snd_change, 1 ,false);
}
option = (option + _dir + _option_length) % _option_length;

// Choose current selected option
if (keyboard_check_pressed(vk_space))
{
	audio_stop_sound(snd_chose);
	audio_play_sound(snd_chose, 1 ,false);
	
	// Execute the current option's action
	_options[option].action();
}