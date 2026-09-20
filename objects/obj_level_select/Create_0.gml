// Inherit the parent event
event_inherited();

scr_activate();

depth = scr_front();

index = array_length(obj_game.state.visited_rooms)-1;

grace_timer = 0;

audio_play_sound(sfx_rarium_collect, 1, false);