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
	
	background_sprite: false // Tracks what sprite the current room is using for the background
	// We need this in order for visuals to appear accurate after saving/loading
};

state.flags = {
	intro_convo_start: false,
	act4_convo_start: false, // Set to true when the dialogue between Constance and Lagrange *after* Lagrange returns from recovering rarium is triggered.
};

save_key = false;
load_key = false;