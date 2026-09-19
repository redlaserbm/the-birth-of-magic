/// @description Room start trigger events

// Generally, the purpose of obj_game's Room Start, obj_game being the object that tracks the 
// game's state (through state.flags) is to:
// 1. Trigger contextual dialogue for certain (flag, room) combos
// 2. Ensure the game is reading dialogue from the correct dictionary.

// The code uses multiple dictionaries for cleanliness sake. 
// Go to Scripts/Dictionaries for more on this.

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
        state.flags.obtained_first_rarium = true;
        
        // Introduce the first two spells of the game
        array_insert(
            global.spell_dictionary,
            array_length(global.spell_dictionary),
            createSpell("Drop Pebble", 0, dropPebble, sfx_drop_pebble),
            createSpell("Levitate", 1, levitatePebble, sfx_levitate),
        );
        
        global.dictionary = scr_dict_ingame;
        obj_music.change_music(mus_constance);	
        scr_textbox_create("tutorial_pebbles");
        break;
    
    case rm_tutorial_shove:
        array_insert(
            global.spell_dictionary,
            array_length(global.spell_dictionary),
            createSpell("Shove", 3, pushGuard, sfx_shove)
        );
        scr_textbox_create("tutorial_shove");
        break;
    
    case rm_tutorial_swap:
        array_insert(
            global.spell_dictionary,
            array_length(global.spell_dictionary),
            createSpell("Swap", 5, swapGuard, sfx_swap)
        );
        scr_textbox_create("tutorial_swap");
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
} else if (room == rm_dummy_puzzle) {
    obj_music.change_music(mus_caves);
} else if (room == rm_cutscene_rarium) {
    scr_textbox_create("rarium_get");
    obj_music.change_music(mus_mysterious);
} else if (room == rm_dummy_puzzle_1) {
    obj_music.change_music(mus_caves);
}
	
//	if !(state.flags.shop_convo) { scr_textbox_create("shop") };	

//} else if (room == rm_courtyard) {
	
//	if !(state.flags.courtyard_convo_start) { scr_textbox_create("flashback")};
	
//} else if (room == rm_research) {
	
//	if !(state.flags.research_convo_start) { 
//		show_debug_message("obj_game: Triggered textbox agi");
//		scr_textbox_create("agi") 
//	};	
//} else if (room == rm_hallway) {
	
//	// The end conversation that triggers in the hallway depends on what Temmie did
//	// to the researcher in the research lab.
//	if !(state.flags.hallway_convo_start) {
//		if (state.flags.researcher_threaten) {
//			scr_textbox_create("epilogue_threaten");	
//		} else if (state.flags.researcher_strangle) {
//			scr_textbox_create("epilogue_strangle");	
//		} else {
//			scr_textbox_create("epilogue_standdown");	
//		};
//	};

//} else if (room == rm_main_menu) {
//	obj_music.change_music(mus_title);	
//}

// LASER NOTE: If i recall correctly, some of the code might be "bandaid" code that we
// should either clean up look to eliminate for this project.

// Identify what the current room is using as a background sprite
var _layer_id = layer_get_id("Background");
var _background_id = layer_background_get_id(_layer_id);
	
// What is the current background sprite?
state.background_sprite = layer_background_get_sprite(_background_id);