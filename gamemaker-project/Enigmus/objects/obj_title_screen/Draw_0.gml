// Set the font
draw_set_font(fn_main);

// Set the text alignment
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Get the current menu level's option length
var _option_length = array_length(menu[level].options)

// Get the positions
var _middle_x = room_width / 2;
var _spacing = 16;
var _total_height = (_option_length + 1) * _spacing;
var _start_y = (room_height / 2) - (_total_height / 2);

// Draw the current menu level's title
draw_text(_middle_x, _start_y, menu[level].title);

// Draw the current menu level's options
for (var _i = 0; _i < _option_length; ++_i)
{
	// Non-selected color
	var _c = c_white;
	
	// Selected color
	if (_i == option)
	{
		_c = c_yellow;
	}
	
	// Draw option
	draw_text_colour(
		_middle_x,
		_start_y + (_i * _spacing + 32),
		menu[level].options[_i].label,
		_c, _c, _c, _c, 1
	);
}