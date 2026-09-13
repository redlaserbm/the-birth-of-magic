// Dialogue for the last act of the game, where Constance and Lagrange discuss the greater implications of
// Constance's new powers.

function scr_dict_act_4(_text_id){
	
	show_debug_message("GOT TO HERE");
	
	switch(_text_id){
		
		case("convo"):
			scr_text(pt_constance, 1, "You know, I never signed up for this.");
			scr_text(pt_constance, 1, "This was supposed to be a simple courier job.");
			
			scr_text(pt_lagrange, 1, "...");
			
			scr_text(pt_constance, 1, "Why am I fighting for my life?");
			scr_text(pt_constance, 1, "Why are there people who want to kill me?");
			scr_text(pt_constance, 1, "Why are you putting me in danger?");
			
			scr_text(pt_lagrange, 1, "...");
			
			scr_text(pt_constance, 1, "I'm just your soldier on duty, aren't I?");
			scr_text(pt_constance, 1, "Your boots on the ground; the one who has to die so that you don't.");
			
			scr_text(pt_lagrange, 1, "...");
			
			scr_text(pt_constance, 1, "I just wanted a simple life. You promised me this would be simple.");
			scr_text(pt_constance, 1, "Just fetch stuff for you for a pence a day. I damn near got my head blown off!");
			scr_text(pt_constance, 1, "And what for?! All for the same pence I'd get anyways.");
			break;
			
	};
};