/// @description Insert description here
// You can write your code in this editor

event_inherited();

show_debug_message("Created obj_music!");

init_setup = false;

// Try and get information from obj_game about what track to use
// If there is no such information avaiable, default to the title screen music
if (!variable_struct_exists(state, "bg_music")) {
	state.bg_music = audio_play_sound(mus_wishing_grounds, 1, true, global.volume.master*global.volume.music);
	state.bg_music_new = mus_wishing_grounds;
};

// In rare cases, the player may save the game during a time when obj_music is transitioning
// from one song to another. In this scenario, auto-switch to playing the new song on load
if (state.bg_music_new != asset_get_index(audio_get_name(state.bg_music))) {
	state.bg_music = audio_play_sound(state.bg_music_new,0,true, global.volume.master*global.volume.music);
};

// The idea is that when certain sound effects are playing, this should be set to 0.
bullshit_multiplier = 1;

music_fade_time = 0.1;

change_music = function(_music, _fade_time = music_fade_time) {
	state.bg_music_new = _music;
	music_fade_time = _fade_time;
}