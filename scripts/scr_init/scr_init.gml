// This script defines all global variables the game needs to run properly

// ### CONTROL SCHEME ###

// Setting things up this way will make it easier to
// allow players to configure the controls the way they want
buttons = {
	a_button: ord("Z"),
	b_button: ord("X"),
	
	dpad_right: vk_right,
	dpad_up: vk_up,
	dpad_left: vk_left,
	dpad_down: vk_down,
	
	select: vk_space,
	start: vk_enter
};

debug = false;

// ### SPEAKERS ###

// Puts the correct name to the correct speaker in dialogue
speaker = ds_map_create();
ds_map_add(speaker, spr_laser_idle, "Laser");
ds_map_add(speaker, pt_narrator, "Narrator");

room_display_names = ds_map_create();
ds_map_add(room_display_names, rm_cutscene_intro, "Introduction");
ds_map_add(room_display_names, rm_tutorial_movement, "Movement");
ds_map_add(room_display_names, rm_tutorial_guards, "Guards");
ds_map_add(room_display_names, rm_tutorial_guards_1, "More Guards");
ds_map_add(room_display_names, rm_cutscene_rarium, "Birth of Magic");
ds_map_add(room_display_names, rm_tutorial_pebbles, "Pebbles");
ds_map_add(room_display_names, rm_tutorial_aim, "Aiming");
ds_map_add(room_display_names, rm_tutorial_shove, "Shoving");
ds_map_add(room_display_names, rm_tutorial_distraction, "Distraction");
ds_map_add(room_display_names, rm_pebble_shove, "Sniper");
ds_map_add(room_display_names, rm_tutorial_swap, "Swapping");
ds_map_add(room_display_names, rm_shove_swap, "Bridge The Gap");
ds_map_add(room_display_names, rm_cutscene_imani, "Meet Imani");
ds_map_add(room_display_names, rm_corridor, "Corridor");
ds_map_add(room_display_names, rm_faux_swap, "Faux Swap");
ds_map_add(room_display_names, rm_guide_dog, "Guide Dog");
ds_map_add(room_display_names, rm_retrace, "Retrace");
ds_map_add(room_display_names, rm_claustrophobic, "Claustrophobic");
ds_map_add(room_display_names, rm_barrier, "Dumb Guard");
ds_map_add(room_display_names, rm_stash, "The Stash");
ds_map_add(room_display_names, rm_driveby_improved, "Driveby");
ds_map_add(room_display_names, rm_fissure, "Fissure");
ds_map_add(room_display_names, rm_clover, "Clover")
ds_map_add(room_display_names, rm_excavation, "Excavation")

// ### AUDIO ###
volume = {
	master: 1,
	music: 1,
	sfx: 1
};

// Determines where to loop certain music tracks
audio_sound_loop_start(mus_constance, 2.217);
audio_sound_loop_end(mus_constance, 36.354); 


audio_sound_loop_start(mus_caves, 0);

audio_sound_loop_start(mus_imani, 17.068);
// ### FONT ###

// What font will we use for drawing text? What color should that font be?
main_font = fnt_main;
main_font_color = make_color_rgb(255,233,253);

// ### TEXTBOX ###

// We still need to make a second pass through this...
textbox = 
{
	textbox_width: 160,
	textbox_height: 40,
	
	textbox_offset_x: 0,
	textbox_offset_y: 144-40,
	
	text_border_x: 4,
	text_border_y: 3,
	
	// We'll set this at a later time...
	option_border_x: 24,
	option_border_y: 18,
	
	option_width: 0,
	option_height: 80,
	
	highlight_border_x: 1,
	highlight_border_y: 1,
	
	nameplate_offset_x: 0,
	nameplate_offset_y: 0,
	
	nameplate_width: 384,
	nameplate_height: 48,
	
	nameplate_border_y: 14,
	
	line_sep: 8,
	
	// Necessary so that we don't break the 4 color rule!
	alpha: 1,
	
	textbox_spr: spr_textbox,
	cursor_spr: spr_cursor,
	
	slider_width: 100,
	
	font: main_font,
	font_color: main_font_color,
	
	// typewriter_sound: snd_click,
	// advance_sound: snd_click
	
};

// Defining dependent variables
textbox.line_width = textbox.textbox_width - textbox.text_border_x - textbox.text_border_y;
textbox.textbox_spr_w = sprite_get_width(textbox.textbox_spr);
textbox.textbox_spr_h = sprite_get_height(textbox.textbox_spr);

textbox.nameplate_offset_y = 480 - textbox.textbox_height - textbox.nameplate_height;

textbox.cursor_spr_w = sprite_get_width(textbox.cursor_spr);
textbox.cursor_spacing = 12; // Governs how much *horizontal* space to leave between the cursor and the text it's selecting.