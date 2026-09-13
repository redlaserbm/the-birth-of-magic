// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_dict_test(_text_id){
	switch(_text_id){
		
		case("npc_test"):
			scr_text(spr_narrator, 0, "Hello I am a textbox!");
			scr_text(spr_narrator, 0, "If you are able to read me, then congratulations!");
			scr_text(spr_narrator, 0, "You have successfully setup the textbox system!");
			break;
			
		case("npc_test_1"):
			scr_text(spr_narrator, 0, "Woah, you're saying hello to me again!");
			scr_text(spr_narrator, 0, "Two times is twice as nice, y'know!");
			break; 
		
		case("chinese"):
			scr_flag("shop_convo_start", true);
			scr_text(spr_narrator, 0, "(Welcome to Laser is Lost! Do you need a tutorial on the controls for the game?)");
			scr_option("Yes", "tutorial"); 
			scr_option("No", "chinese_1");
			break;
			
			case "tutorial":
				scr_text(spr_narrator, 0, "(Navigating text is easy! Just left-click!)");
				scr_text(spr_narrator, 0, "(Left-clicking after all dialogue appears on screen advances to the next textbox.)");
				scr_text(spr_narrator, 0, "(Left-clicking while text is appearing on screen causes all text for the textbox to instantaneously appear.)");
				scr_text(spr_narrator, 0, "(You can skip large chunks of dialogue at once by using right-click.");
				scr_text(spr_narrator, 0, "(Try right-clicking this dialogue box to see what happens!");
				scr_text(spr_narrator, 0, "(Hah, you can't see me because you skipped over me with right-click!)");
				scr_goto("tutorial_1");
				break;
				
			case "tutorial_1":
				scr_text(spr_narrator, 0, "(If you missed any dialogue, or want to go back to read through dialogue you've already seen, press L to bring up the log.");
				scr_text(spr_narrator, 0, "(Finally, if you need to save or load progress, you can use the S and U keys respectively.)");
				scr_text(spr_narrator, 0, "(That's it for this tutorial! Let's move on to the game now.)");
				scr_goto("chinese_1");
				break;
				
				
		case("chinese_1"):
			scr_text(spr_narrator, 0, "(You are Temmie. You and your coworker, Laser, are unfortunately stuck in a dead-end job at a Chinese take-out.)");
			scr_text(spr_temmie, 1, "(...)");
			scr_text(spr_laser_idle, 1, "(...)");
			scr_text(spr_narrator, 1, "(But, things don't have to be all that bad! Try interacting with your fellow coworker! He seems open to conversation.)");
			scr_text(spr_laser_idle, 1, "(...)");
			scr_text(spr_temmie, 1, "(Hmm... What to say, what to say?)");
			
			// OPTIONS
			scr_option("Say something nice about Laser", "chinese_nice");
			scr_option("Call him a bitch", "chinese_bitch");
			break;
			
			// BRANCHING DIALOGUE
			case "chinese_nice":
				scr_text(spr_temmie, 1, "(Ew no. I'm not doing that.)");
				scr_text(spr_narrator, 1, "(*sigh*)");
				scr_text(spr_narrator, 1, "(Well I can't say I didn't try...)");
				scr_text(spr_narrator, 1, "(I'm just going to say, my momma always told me if you don't have anything nice to say, don't say i---)", [scr_force_go()]);
				scr_goto("chinese_bitch");
				break;
				
			case "chinese_bitch":
				scr_text(spr_temmie, 1, "Bitch.");
				scr_text(spr_laser_idle, 1, "...");
				scr_text(spr_laser_idle, 1, "I *just* got here.");
				scr_text(spr_laser_idle, 1, "I haven't even been formally introduced and you're *already* insulting me.");
				scr_text(spr_temmie, 1, "Okay, and?");
				scr_text(spr_temmie, 1, "Deal with it.");
				scr_text(spr_laser_idle, 1, "*sigh* I'll be in the back frying the rice if you need me...");
				scr_text(spr_laser_idle, 1, "Also, we have a customer waiting to place an order, can you tend to them?");
				scr_text(spr_temmie, 1, "Roger.");
				scr_goto("egg_roll");
				break;
			
	};
};