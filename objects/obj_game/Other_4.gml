/// @description Room start trigger events

// Generally, the purpose of obj_game's Room Start, obj_game being the object that tracks the 
// game's state (through state.flags) is to:
// 1. Trigger contextual dialogue for certain (flag, room) combos
// 2. Ensure the game is reading dialogue from the correct dictionary.

// The code uses multiple dictionaries for cleanliness sake. 
// Go to Scripts/Dictionaries for more on this.

state.room_cleared = false;
scr_game_save();

// Add the current room to the list of visited rooms, if needed
if !(array_contains(state.visited_rooms, room)) && (room != rm_title) {
    array_insert(state.visited_rooms, array_length(state.visited_rooms), room);
}

// Ensure game is reading dialogue from the correct dictionary
switch (room) {
	case rm_parent_level:
		global.dictionary = scr_dict_test;
		break;
		
	case rm_parent_cutscene:
		global.dictionary = scr_dict_act_4;
        
        scr_textbox_create("convo"); 
		obj_music.change_music(mus_constance);	
		break;
    
    case rm_tutorial_movement:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_movement");
        break;
    
    case rm_tutorial_guards:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_guards");
        break;
    
    case rm_tutorial_pebbles:
        
        // Introduce the first two spells of the game
        if !(state.flags.obtained_first_rarium) {
            array_insert(
                global.spell_dictionary,
                array_length(global.spell_dictionary),
                createSpell("Drop Pebble", 0, dropPebble, sfx_drop_pebble),
                createSpell("Levitate", 1, levitatePebble, sfx_levitate),
            );
            state.flags.obtained_first_rarium = true;
        }
        
        
        global.dictionary = scr_dict_ingame;
        obj_music.change_music(mus_constance);	
        scr_textbox_create("tutorial_pebbles");
        break;
    
    case rm_tutorial_aim:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_aim");
        break;
    
    case rm_tutorial_distraction:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_vision");
        break;
    
    case rm_corridor:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_levitation");
        break;
    
    case rm_pebble_shove:
        global.dictionary = scr_dict_ingame;
        break;
    
    case rm_tutorial_shove:
        
        if !(state.flags.learned_shove) {
            array_insert(
                global.spell_dictionary,
                array_length(global.spell_dictionary),
                createSpell("Shove", 3, pushGuard, sfx_shove)
            );
            state.flags.learned_shove = true;
        }
        
        scr_textbox_create("tutorial_shove");
        break;
    
    case rm_tutorial_swap:
        
        if !(state.flags.learned_swap) {
            state.flags.learned_swap = true;
            array_insert(
                global.spell_dictionary,
                array_length(global.spell_dictionary),
                createSpell("Swap", 5, swapGuard, sfx_swap)
            );
        }
        
        scr_textbox_create("tutorial_swap");
        break;
        
    case rm_shove_swap:
        scr_textbox_create("tutorial_think");
        break;
    
    case rm_cutscene_rarium:
        global.dictionary = scr_dict_rarium;
        break;
		
	case rm_cutscene_intro:
		global.dictionary = scr_dict_intro;
        
        scr_textbox_create("intro");
		obj_music.change_music(mus_constance);
		break;
    
    case rm_cutscene_imani:
        global.dictionary = scr_dict_imani;
        break;
    
    case rm_faux_swap:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_persistence");
        obj_music.change_music(mus_caves);
        break;
    
    case rm_excavation:
        global.dictionary = scr_dict_ingame;
        scr_textbox_create("tutorial_warning");
        break;
        
    
    case rm_cutscene_end:
        global.dictionary = scr_dict_end;
        break;
	
	default:
		global.dictionary = scr_dict_ingame;
		break;
}

if (room == rm_parent_level) {
    
} else if (room == rm_cutscene_end) {
    alarm[2] = 120; // Trigger textbox convo after this timer runs out.
    obj_music.change_music(mus_imani);
    
} else if (room == rm_title) {
	obj_music.change_music(mus_constance);
} else if (room == rm_credits) {
    instance_create_depth(0,0,0,obj_credits);
} else if (room == rm_cutscene_imani) {
    scr_textbox_create("meet_imani");
    obj_music.change_music(mus_mysterious);
} else if (room == rm_cutscene_rarium) {
    scr_textbox_create("rarium_get");
    obj_music.change_music(mus_mysterious);
}
	
// RARIUM COMPUTATION 
// Compute the amount of rarium the player should have, and then give that amount to the player
state.saved_rarium = 0;
var _room = room_first;
while (_room != room) {
    if variable_struct_exists(state.net_rarium, _room) {
        state.saved_rarium += state.net_rarium[$ _room];
    } 
    _room = room_next(_room);
}
state.rarium_count = state.saved_rarium;

// Identify what the current room is using as a background sprite
var _layer_id = layer_get_id("Background");
var _background_id = layer_background_get_id(_layer_id);
	
// What is the current background sprite?
state.background_sprite = layer_background_get_sprite(_background_id);