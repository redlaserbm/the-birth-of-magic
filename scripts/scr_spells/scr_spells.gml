enum SPELL {
    DROP_PEBBLE,
    LEVITATE_PEBBLE,
    MAGIC_SHOVE,
    BOOGIE_WOOGIE,
    // GRAND_METEOR,
    END,
}

// Spells are now slowly given out over the course of the tutorial levels
// See obj_game's room start event for more details 
spell_dictionary = [
    //createSpell("Drop Pebble", 0, dropPebble, sfx_drop_pebble),
    //createSpell("Levitate", 1, levitatePebble, sfx_levitate),
    //createSpell("Shove", 3, pushGuard, sfx_shove),
    //createSpell("Swap", 5, swapGuard, sfx_swap),
    // createSpell("Meteor")
]

if (global.debug) {
    spell_dictionary = [
    createSpell("Drop Pebble", 0, dropPebble, sfx_drop_pebble),
    createSpell("Levitate", 1, levitatePebble, sfx_levitate),
    createSpell("Shove", 3, pushGuard, sfx_shove),
    createSpell("Swap", 5, swapGuard, sfx_swap),
    // createSpell("Meteor")
]
}

function createSpell(name, cost = 0, effect = undefined, sfx = undefined) {
    effect ??= function() {
        show_debug_message("Spell " + name + " used")
    }
    spellData = {
        name: name,
        cost: cost,
        sfx: sfx
    }
	
	spell = {
		name: spellData.name,
		cost: spellData.cost,
        sfx: spellData.sfx,
		effect: method(spellData, effect)
	}
	
	return spell
}

function dropPebble() {
    with obj_constance {
        var pebble_pos_x = x + lengthdir_x(GRID_SIZE, direction)
        var pebble_pos_y = y + lengthdir_y(GRID_SIZE, direction)        
        if (place_meeting(pebble_pos_x, pebble_pos_y, obj_wall) || place_meeting(pebble_pos_x, pebble_pos_y, obj_pebble) || place_meeting(pebble_pos_x, pebble_pos_y, obj_npc_test)) {
            return
        }
        
        show_debug_message($"pebble dropped at ({x}, {y})")
        finishEffect()
        var pebble = instance_create_layer(pebble_pos_x, pebble_pos_y, "Instances", obj_pebble)
    }
}

function levitatePebble() {
    with obj_constance {
        var pebble = obj_constance.search_forward(obj_pebble)
        
        if (pebble != noone) {
            pebble.activate()
            show_debug_message($"pebble at {pebble} activated!");
            
            finishEffect()
        }
    }
}


function pushGuard() {
    with obj_constance {
        var guard = obj_constance.search_forward(obj_guard)
        
        if (guard != noone) {
            var PUSH_FORCE = 4
            var pusher = instance_create_layer(guard.x, guard.y, "Instances", obj_guard_pusher)
            pusher.target = guard
            pusher.direction = direction
            pusher.speed = PUSH_FORCE
            finishEffect()
        }
    }
}

function swapGuard() {
    with obj_constance {
        var guard = obj_constance.search_forward(obj_guard) 
        
        if (guard != noone && !guard.being_pushed) { 
            var tempx = x
            var tempy = y

            x = guard.x 
            y = guard.y 
            
            guard.x = tempx
            guard.y = tempy 
            finishEffect()
        }
    }
}

function finishEffect() {
     if !is_undefined(current_spell.sfx) {
        audio_play_sound(current_spell.sfx, 1, false);
     }
     obj_game.state.rarium_count -= current_spell.cost;
}              