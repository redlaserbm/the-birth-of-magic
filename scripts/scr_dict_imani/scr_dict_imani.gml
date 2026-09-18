function scr_dict_imani(_text_id){
	
	switch(_text_id){
		
		// To trigger when the player sees Imani for the first time
		case("meet_imani"):
			scr_text(pt_imani, 0, "What do you mean it's gone?", [scr_draw_bg(bg_imani, 0)]);
			scr_text(pt_imani, 0, "I bribed every last researcher around this place to keep their mouths shut!");
			scr_text(pt_imani, 0, "No one but us should know about this!");
			scr_text(pt_lackey, 1, "Ok, well, it's not there.");
			scr_text(pt_imani, 0, "Find it elsewhere, then!");
			scr_text(pt_imani, 0, "...or I'll make sure you never get a single gold coin again!");
			scr_text(pt_lackey, 1, "*Sigh*... as you wish, Imani.");
			scr_text(pt_imani, 0, "Thank you!");
			scr_goto("meet_imani_1");
			break;
			
		case("meet_imani_1"):
			scr_text(pt_constance, 1, "Jesus... I guess Lagrange wasn't kidding when she said this was gonna");
			scr_text(pt_constance, 1, "be a dangerous mission.");
			scr_text(pt_constance, 1, "...");
			scr_text(pt_constance, 1, "What kind of mess did I get myself into?");
			scr_room_goto(room_next(room));
			break;
	}
}