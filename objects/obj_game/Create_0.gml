/// @description game state initialization

depth = 2;
timer = 0;



game_loaded = false;

// state is a struct which encapsulates all info the game needs to know in order
// to save/load properly.

// Other objects will interact with obj_game.state by inserting other attributes into it
// but obj_game to start needs to know about its own flags...

state = {
	flags : {},
	
	background_sprite: false, // Tracks what sprite the current room is using for the background
	// We need this in order for visuals to appear accurate after saving/loading
	
	// For tracking how much rarium we have in our inventory
	// Because of code limitations, we're going to track "player" variables here
	rarium_count: 0,
	
    // An array for tracking how much rarium was gained across levels
    net_rarium: {},
    
    // Concerns how much rarium the player has at the start of a level
    saved_rarium: 0,
    
    // Track the rooms the player has cleared
    visited_rooms: [],
    
    // Concerns whether the player actually beat the level or is just warping from place-to-place
    room_cleared: false
	
};

state.flags = {
	intro_convo_start: false,
	act4_convo_start: false, // Set to true when the dialogue between Constance and Lagrange *after* Lagrange returns from recovering rarium is triggered.
	
	obtained_first_rarium: global.debug, // Set to true when the player reaches the first level that requires rarium.
    learned_shove: global.debug,
    learned_swap: global.debug
};

save_key = false;
load_key = false;

spells_loaded = false;