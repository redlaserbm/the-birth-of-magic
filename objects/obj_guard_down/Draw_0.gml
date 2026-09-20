if (!falling_to_death) {
    if (speed == 0) {
        draw_sprite(spr_guard_idle, floor(direction/90), x,y);
    } else {
        var _sprite = noone;
        switch (direction) {
            case 0:
                _sprite = spr_guard_right;
                break;
            
            case 90:
                _sprite = spr_guard_up;
                break;
            
            case 180:
                _sprite = spr_guard_left;
                break;
            
            case 270:
                _sprite = spr_guard_down;
                break;   
            
            default:
                _sprite = spr_guard_right;
        }    
        
        if (timer % 10 == 0) {
            subimg += 1;
            subimg = subimg % 4;
        }
        draw_sprite(_sprite, subimg, x, y);
    }
} else {
    var _sprite = noone; 
    switch (direction) {
        case 0:
            _sprite = spr_guard_falling_right;
            break;
        
        case 90:
            _sprite = spr_guard_falling_up;
            break;
        
        case 180:
            _sprite = spr_guard_falling_left;
            break;
        
        case 270:
            _sprite = spr_guard_falling_down;
            break;   
        
        default:
            _sprite = spr_guard_falling_down;
    } 
    falling_timer += 1;
    var _frame = falling_timer/10;
    if _frame < 4 {
       draw_sprite(_sprite, floor(falling_timer/10), x, y);    
    } else {
        instance_destroy();
    }
    
}
