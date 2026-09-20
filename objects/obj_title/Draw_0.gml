if !setup {
	setup = true;
	
	draw_set_font(global.main_font);
	draw_set_color(make_colour_rgb(255, 233, 253));
	
	// When we set a point to draw text from, we will be setting the TOP-LEFT most point of that text
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
}

// Draw menu options 
var _vertical_spacing = 8;
draw_text(12, SCREEN_HEIGHT - 20, "New Game");
draw_text(12, SCREEN_HEIGHT - 20 + _vertical_spacing, "Continue");

// Draw cursor
draw_sprite(spr_pointer, 0, 2, SCREEN_HEIGHT - 20 + cursor_pos*_vertical_spacing + 1);

//if ((timer % 45) < 35) {
	//draw_text(4, SCREEN_HEIGHT - 12, "Press Start");	
//}


timer += 1;