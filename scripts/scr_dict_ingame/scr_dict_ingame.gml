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
            scr_text(pt_narrator, 0, "Press the A button *Z* to switch between spells.");
            scr_text(pt_narrator, 0, "Press the B button *X* to cast a spell.");
            scr_text(pt_narrator, 0, "You have just learned two new spells.");
            scr_text(pt_narrator, 0, "One lets you drop pebbles on the ground.");
            scr_text(pt_narrator, 0, "The other lets you levitate those pebbles off of the ground.");
            scr_text(pt_narrator, 0, "Levitated pebbles will draw the attention of guards.");
            scr_text(pt_narrator, 0, "Levitation costs 1 rarium! You must spend rarium to cast most spells.");
            scr_text(pt_narrator, 0, "The HUD displays your current rarium count and spell cost.");
            scr_text(pt_narrator, 0, "If you get stuck, press the Start button *Enter* to restart the level.")
            break;
        
        case("tutorial_aim"):
            scr_text(pt_narrator, 0, "You can aim your spells before casting them.");
            scr_text(pt_narrator, 0, "To aim, hold the B button and use the D-pad.");
            scr_text(pt_narrator, 0, "Release the B button to cast the spell in the desired direction.");
            break;
        
        case("tutorial_vision"):
            scr_text(pt_narrator, 0, "Guards walking towards pebbles have tunnel vision. That is...");
            scr_text(pt_narrator, 0, "They can only see what's in front of them while distracted!");
            scr_text(pt_narrator, 0, "You can exploit this to move through otherwise impassable areas.");
            break;
        
        case("tutorial_shove"):
            scr_text(pt_narrator, 0, "The shove spell lets you shove guards out of position.");
            scr_text(pt_narrator, 0, "This is useful when pebbles can't be safely used, but it costs 3 rarium.");
            break;
        
        case("tutorial_levitation"):
            scr_text(pt_narrator, 0, "If you need to, you can levitate pebbles from a distance.");
            break;
        
        case("tutorial_behavior"):
            scr_text(pt_narrator, 0, "Guards have fast reaction times! Too fast in fact...");
            scr_text(pt_narrator, 0, "What happens when one guard enters the sightline of another?");
            break;
        
        case("tutorial_swap"):
            scr_text(pt_narrator, 0, "The swap spell lets you trade positions with a guard.");
            scr_text(pt_narrator, 0, "This is a useful way to navigate through impassable terrain!");
            scr_text(pt_narrator, 0, "This spell costs 5 rarium, however! Use it wisely.");
            break;
        
        case("tutorial_think"):
            scr_text(pt_narrator, 0, "Your spells are incredibly powerful!");
            scr_text(pt_narrator, 0, "You can cast most spells from a faraway distance...");
            scr_text(pt_narrator, 0, "so long as the target is in your line of sight, even if off screen!");
            break;
        
        case("tutorial_persistence"):
            scr_text(pt_narrator, 0, "If you don't have enough rarium to solve the current level...");
            scr_text(pt_narrator, 0, "Try backtracking to a previous level and solving it using less rarium!");
            scr_text(pt_narrator, 0, "You can backtrack to previous levels with select key *SPACEBAR*");
            scr_text(pt_narrator, 0, "Your rarium count will temporarily change to reflect the fact that...");
            scr_text(pt_narrator, 0, "you are essentially going back in time to the past.")
            scr_text(pt_narrator, 0, "Your rarium count will return to normal when you return...");
            scr_text(pt_narrator, 0, "to the current level.");
            break;
        
        case("tutorial_warning"):
            scr_text(pt_narrator, 0, "I hope you saved enough rarium from the previous levels...");
            break;
	}
}