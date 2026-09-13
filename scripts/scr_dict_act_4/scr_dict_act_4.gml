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
			scr_text(pt_constance, 1, "Just fetch stuff for you for a pence a day. Simple.");
			scr_text(pt_constance, 1, "I damn near got my head blown off!");
			scr_text(pt_constance, 1, "And what for?! All for the same pence I'd get anyways.");
			
			scr_goto("convo_1");
			break;
			
		case("convo_1"):
			scr_text(pt_lagrange, 1, "I didn't sign up for this either.");
			scr_text(pt_lagrange, 1, "Constance, if it wasn't you with these powers, it would've been them");
			scr_text(pt_lagrange, 1, "If you thought fighting them now was hard...");
			scr_text(pt_lagrange, 1, "...just imagine if they had your powers instead.");
			
			scr_text(pt_constance, 1, "But why me?");
			
			scr_text(pt_lagrange, 1, "This world doesn't let us relax, Constance.");
			scr_text(pt_lagrange, 1, "Every day, someone out there in this world is working hard...");
			scr_text(pt_lagrange, 1, "...to destroy the simple life you want to live so bad.");
			scr_text(pt_lagrange, 1, "If it wasn't you just now with these powers, it'd be you later, powerless.");
			
			scr_text(pt_constance, 1, "That still doesn't answer my question.");
			scr_text(pt_constance, 1, "Why don't you go out there and fight this battle that you're so invested in?");
			scr_text(pt_constance, 1, "Why don't you fight it for me? Why do I have to fight it for you?");
			
			scr_text(pt_lagrange, 1, "Think about it. You have the power now.");
			scr_text(pt_lagrange, 1, "You have the unique ability to control your own destiny...");
			scr_text(pt_lagrange, 1, "...and secure this land and life for your own sake, on your own terms.");
			scr_text(pt_lagrange, 1, "And yet, you want to cower away from this power...");
			scr_text(pt_lagrange, 1, "...just because it comes with some responsibility.");
			scr_text(pt_lagrange, 1, "Wouldn't it be a shame if the first thing you did with this power...");
			scr_text(pt_lagrange, 1, "...was to use it to destroy those fighting on your side?");
			
			scr_text(pt_constance, 1, "...");
			
			scr_text(pt_lagrange, 1, "I rest my case.");
			
			break;
	};
};