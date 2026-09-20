if (state.room_cleared) {   // How much rarium did we collect during that level?
    if variable_struct_exists(state.net_rarium, _room) {
        state.net_rarium[$ room] = max(state.rarium_count - state.saved_rarium, state.net_rarium[$ room]); 
    } else {
        state.net_rarium[$ room] = state.rarium_count - state.saved_rarium; 
    }
    
}


