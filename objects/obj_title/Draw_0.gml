if !setup {
	setup = true;
	
	draw_set_font(global.main_font);
	draw_set_color(make_colour_rgb(255, 233, 253));
	
	// When we set a point to draw text from, we will be setting the TOP-LEFT most point of that text
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
}

if ((timer % 45) < 35) {
	draw_text(4, SCREEN_HEIGHT - 12, "Press Start");	
}


timer += 1;