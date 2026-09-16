enum SPELL {
    DROP_PEBBLE,
    LEVITATE_PEBBLE,
    MAGIC_SHOVE,
    BOOGIE_WOOGIE,
    GRAND_METEOR,
}

spell_dictionary = [
    createSpell("Drop Pebble", 0, dropPebble),
    createSpell("Levitate Pebble"),
    createSpell("Magic Shove"),
    createSpell("Boogie Woogie"),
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
        var pebblePosX = x + lengthdir_x(GRID_SIZE, direction)
        var pebblyPosY = y + lengthdir_y(GRID_SIZE, direction)        
        show_debug_message(["pebble dropped at ", pebblePosX, ", ", pebblyPosY])
        var pebble = instance_create_depth(pebblePosX, pebblyPosY, -100, obj_pebble)
    }
}