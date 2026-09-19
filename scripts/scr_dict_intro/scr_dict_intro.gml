function scr_dict_intro(_text_id){
	
	switch(_text_id){
		
		case("intro"):
			scr_text(pt_narrator, 0, "Legend speaks of a material known as rarium which, if harvested by");
			scr_text(pt_narrator, 0, "society, could allow for the free manipulation of the elements. ");
			scr_text(pt_narrator, 0, "For a long time, adventurers, researchers, and explorers...");
			scr_text(pt_narrator, 0, "around the world alike, have searched the lands for its existence...");
			scr_text(pt_narrator, 0, "only to come up empty-handed.");
			scr_text(pt_narrator, 0, "Until now...");
			
			scr_text(pt_lagrange, 1, "Constance, I must warn you.");
			scr_text(pt_lagrange, 1, "This might be dangerous.");
			scr_text(pt_lagrange, 1, "I can't be the only researcher who's been studying every map written...");
			scr_text(pt_lagrange, 1, "trying to pinpoint where this stuff is.");
			scr_text(pt_lagrange, 1, "The truth is, it's imperative that we get there before anyone else.");
			scr_text(pt_lagrange, 1, "There's no telling what would happen if this fell into the wrong hands.");
			
			scr_text(pt_narrator, 0, "You think to yourself about the danger...");
			
			//scr_text(pt_constance, 1, "Gee. I wish I didn't have to do all of this \"saving the world\" nonsense.");
			//scr_text(pt_constance, 1, "I just wanted a paycheck and some time to myself...");
			
			scr_text(pt_narrator, 0, "You didn't envision finding yourself at the center of a race for treasure...");
			scr_text(pt_narrator, 0, "But it was the only work out there that seemed to care about you.");
			scr_text(pt_narrator, 0, "All that aside, now's not the time to show any doubts towards Lagrange.");
			scr_text(pt_narrator, 0, "You collect your thoughts and deliver a statement of confidence.");
			
			scr_text(pt_constance, 1, "I understand what's at stake, ma'am.");
			scr_text(pt_constance, 1, "But I'm ready for the challenge!");
			
			scr_text(pt_lagrange, 1, "Good. You remember where to go?");
			
			scr_text(pt_constance, 1, "Yes. There's a deep cave off the coast about a mile north of the city.");
			scr_text(pt_lagrange, 1, "Somewhere about a mile deep, you should be able to find the stuff.");
			scr_text(pt_lagrange, 1, "It looks like a minature sun. You should be able to hold it in your hand.");
			scr_text(pt_lagrange, 1, "Find it, and return it here at once. If anyone else shows up...");
			scr_text(pt_lagrange, 1, "Hide, and avoid all conflict if possible.");
			scr_text(pt_lagrange, 1, "I don't want you to get hurt.");
			
			scr_text(pt_constance, 1, "Yes, ma'am!");
			
			// After the initial cutscene, go to the first level.
			scr_room_goto(room_next(room));
			break;
	}
}