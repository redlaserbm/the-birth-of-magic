function scr_dict_intro(_text_id){
	
	switch(_text_id){
		
		case("intro"):
			scr_text(pt_narrator, 0, "Legend speaks of a material known as rarium which, if harvested by");
			scr_text(pt_narrator, 0, "society, could allow for the free manipulation of the elements. ");
			scr_text(pt_narrator, 0, "For a long time, adventurers, researchers, and explorers...");
			scr_text(pt_narrator, 0, "around the world alike, have razed the lands for its existence...");
			scr_text(pt_narrator, 0, "only to come up empty-handed.");
			scr_text(pt_narrator, 0, "Until now...");
			
			// After the initial cutscene, go to the first level.
			scr_room_goto(rm_keylock);
			break;
	}
}