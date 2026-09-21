if (!instance_exists(current_sword) || current_sword == noone) {
    //instance_create_depth(
        //x + 1.5*cos(direction*pi/180)*GRID_SIZE,
        //y - 1.5*sin(direction*pi/180)*GRID_SIZE, 
        //depth, 
        //obj_sword,
        //{init_direction: direction}
    //);
    
    var _sword = instance_create_layer(
        x + 1.5*cos(direction*pi/180)*GRID_SIZE,
        y - 1.5*sin(direction*pi/180)*GRID_SIZE,
        "Instances",
        obj_sword,
        {
            direction: direction,
            image_angle: direction
        }
    );
    _sword.direction = direction;
    _sword.image_angle = _sword.direction;
    _sword.owner_id = id
    
    current_sword = _sword
}