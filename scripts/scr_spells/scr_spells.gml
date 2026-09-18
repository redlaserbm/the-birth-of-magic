enum SPELL {
    DROP_PEBBLE,
    LEVITATE_PEBBLE,
    MAGIC_SHOVE,
    BOOGIE_WOOGIE,
    GRAND_METEOR,
    END,
}

spell_dictionary = [
    createSpell("Drop Pebble", 0, dropPebble),
    createSpell("Levitate Pebble", 0, levitatePebble),
    createSpell("Magic Shove", 0, pushGuard),
    createSpell("Boogie Woogie", 0, swapGuard),
    createSpell("Grand Meteor")
]

function createSpell(name, cost = 0, effect = undefined) {
    effect ??= function() {
        show_debug_message("Spell " + name + " used")
    }
    spellData = {
        name: name,
        cost: cost,
    }
	
	spell = {
		name: spellData.name,
		cost: spellData.cost,
		effect: method(spellData, effect)
	}
	
	return spell
}

function dropPebble() {
    with obj_constance {
        var pebble_pos_x = x + lengthdir_x(GRID_SIZE, direction)
        var pebble_pos_y = y + lengthdir_y(GRID_SIZE, direction)        
        if (place_meeting(pebble_pos_x, pebble_pos_y, obj_wall) || place_meeting(pebble_pos_x, pebble_pos_y, obj_npc_test)) {
            return
        }
        
        show_debug_message(["pebble dropped at ", pebble_pos_x, ", ", pebble_pos_x])
        var pebble = instance_create_layer(pebble_pos_x, pebble_pos_x, "Instances", obj_pebble)
    }
}

function levitatePebble() {
    with obj_constance {
        var pebble = obj_constance.search_forward(obj_pebble)
        
        if (pebble != noone) {
            // pebble.activate()
            show_debug_message($"pebble at {pebble.x}, {pebble.y} activated!");
        }
    }
}


function pushGuard() {
    with obj_constance {
        var guard = obj_constance.search_forward(obj_npc_test) //swap with guard
        
        if (guard != noone) {
            var PUSH_FORCE = 4
            var pusher = instance_create_layer(guard.x, guard.y, "Instances", obj_guard_pusher)
            pusher.target = guard
            pusher.direction = direction
            pusher.speed = PUSH_FORCE
        }
    }
}

function swapGuard() {
    with obj_constance {
        var guard = obj_constance.search_forward(obj_npc_test) //swap with guard
        
        if (guard != noone) { // need to add guard clause for pushed guard
            var tempx = x
            var tempy = y
            //offset x's since constance is centered
            x = guard.x + GRID_SIZE/2
            y = guard.y + GRID_SIZE/2
            
            guard.x = tempx - GRID_SIZE/2
            guard.y = tempy - GRID_SIZE/2
        }
    }
}
            