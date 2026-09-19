function scr_dict_ingame(_text_id){
	
	switch(_text_id){
		
        case("tutorial_movement"):
            scr_text(pt_narrator, 0, "Use the D-Pad *arrow keys* to move");
            break;
        
        case("tutorial_guards"):
            scr_text(pt_narrator, 0, "Guards will kill you if you enter their peripheral vision. Tread carefully.");
            break;
        
        case("tutorial_pebbles"):
            scr_text(pt_narrator, 0, "You can use pebbles to lure guards out of their position.");
            scr_text(pt_narrator, 0, "Press Z to switch between spells. Press X to cast a spell.");
            scr_text(pt_narrator, 0, "For now, you have two spells.");
            scr_text(pt_narrator, 0, "One lets you drop pebbles on the ground.");
            scr_text(pt_narrator, 0, "The other lets you levitate those pebbles off of the ground.");
            scr_text(pt_narrator, 0, "Levitated pebbles will draw the attention of guards.");
            scr_text(pt_narrator, 0, "Levitation costs 1 rarium! You must spend rarium to cast most spells.");
            scr_text(pt_narrator, 0, "The HUD displays your current rarium count and spell cost.");
            scr_text(pt_narrator, 0, "If you get stuck, press the Start button *Enter* to restart the level.")
            break;
        
        case("tutorial_rarium"):
            scr_text(pt_narrator, 0, "Rarium lets you cast spells to influence guard positioning.");
            scr_text(pt_narrator, 0, "Use the A button (Z key) to switch between spells.");
            scr_text(pt_narrator, 0, "Use the B button (X key) to cast a spell.");
            scr_text(pt_narrator, 0, "Casting spells costs rarium. You must have enough rarium to cast a spell.");
            scr_text(pt_narrator, 0, "The cost of the current spell displayed in pink text on the bottom-right.");
            
            break;
        
        
		// To trigger when Constance obtains rarium for the first time
		case("rarium_get"):
			scr_text(pt_constance, 0, "So this is that *magic* that Lagrange was talking about.", [scr_draw_bg(bg_rarium, 0)]);
			scr_text(pt_constance, 0, "Rarium.");
			scr_text(pt_constance, 0, "Up until now its existence had only been theorized.");
			scr_text(pt_constance, 0, "*Gulp* Well, it's real now.");
			scr_text(pt_constance, 0, "I can only wonder possibilities lie ahead...");
			scr_scene_transition();
			break;
			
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
			scr_text(pt_constance, 1, "Jesus... I guess Lagrange wasn't kidding when she said");
			scr_text(pt_constance, 1, "this was gonna be a dangerous mission.");
			scr_text(pt_constance, 1, "and yet I'm still not getting any danger pay for this.");
			scr_text(pt_constance, 1, "What kind of mess did I get myself into?");
			scr_scene_transition();
			break;
	}
}