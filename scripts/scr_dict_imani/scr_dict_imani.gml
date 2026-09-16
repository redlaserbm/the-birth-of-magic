function scr_dict_imani(_text_id){
	
	switch(_text_id){
		
		case("convo"):
			scr_text(pt_imani, 1, "What do you mean it's gone?");
			scr_text(pt_imani, 1, "I bribed every last researcher around this place to keep");
			scr_text(pt_imani, 1, "their mouths shut about what they knew.");
			scr_text(pt_imani, 1, "It should be no one but us who knows about this!");
			scr_text(pt_lackey, 1, "Ok, well, it's not there.");
			scr_text(pt_imani, 1, "Make it be there, or I'll make sure you never get a single");
			scr_text(pt_imani, 1, "ounce of plunder again!");
			scr_text(pt_lackey, 1, "*Sigh*... as you wish, Imani.");
			scr_text(pt_imani, 1, "Thank you!");
			scr_goto("convo_1");
			
			scr_text(pt_imani, 1, "I wonder what I can do with this element...",[scr_draw_bg(bg_rarium, 0)]);
			scr_transition();
			break;
			
		case("convo_1"):
			scr_text(pt_constance, 1, "(Jesus... I guess Lagrange wasn't kidding when)");
			scr_text(pt_constance, 1, "(she said this was gonna be a dangerous mission.)");
			scr_text(pt_constance, 1, "(and yet I'm still not getting any danger pay for this.)");
			scr_text(pt_constance, 1, "(What kind of mess did I get myself into?)");
			break;
	}
}