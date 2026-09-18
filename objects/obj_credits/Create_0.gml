event_inherited();
scr_activate();

credits = [
    ["Executive Producer", ["redlaserbm"]],
    ["Gameplay Concept", ["SpoonOil"]],
    ["Level Design", ["SpoonOil", "redlaserbm"]],
    ["Programming", ["SpoonOil", "redlaserbm"]],
    ["Character Design", ["redlaserbm", "icyywifie"]],
    ["Art and Music", ["redlaserbm"]],
    ["Writing", ["redlaserbm"]]
]

vertical_spacing = 12;
credits_start_y = SCREEN_HEIGHT;
credits_shift = 0;

timer = 0;
depth = scr_front();
show_debug_message("CREDITS ROLLING");