/// @description Saving/Loading

timer += 1;

save_key = false;
load_key = false;
// save_key = keyboard_check_pressed(ord("S"));
// load_key = keyboard_check_pressed(ord("D"));


if (save_key) {
	scr_game_save();	
} else if (load_key) {
	scr_game_load();	
};

if !(spells_loaded) {
    // When the game first loads, make sure that the player has the spells 
    // they need!
    if (state.flags.obtained_first_rarium) {
        array_insert(
            global.spell_dictionary,
            array_length(global.spell_dictionary),
            createSpell("Drop Pebble", 0, dropPebble, sfx_drop_pebble),
            createSpell("Levitate", 1, levitatePebble, sfx_levitate),
        );
    }
    if (state.flags.learned_shove) {
        array_insert(
            global.spell_dictionary,
            array_length(global.spell_dictionary),
            createSpell("Shove", 3, pushGuard, sfx_shove)
        );
        state.flags.learned_shove = true;
    }
    if (state.flags.learned_swap) {
        array_insert(
            global.spell_dictionary,
            array_length(global.spell_dictionary),
            createSpell("Swap", 5, swapGuard, sfx_swap)
        );
    }
    spells_loaded = true;
}

// FOR QUICKLY MOVING BETWEEN ROOMS
if global.debug {
    if keyboard_check_pressed(ord("Q")) {
        room_goto_previous();
    }
    if keyboard_check_pressed(ord("E")) {
        room_goto_next();
        // instance_create_depth(0,0,0,obj_transition, {target_room: room_next(room)});
    }
}