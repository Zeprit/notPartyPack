if (time > 0){ time--; }
else{
	
	time = room_speed*2;
}

if (use){
	if (image_index < 38){
		image_index++;
		
		if (image_index >= 10) && (image_index < 11) && (canWater <= 0){
			instance_create_depth(x-65, y-136, depth+1, oWaterball);
			canWater = 5;
		}
		
	}else{
		use = false;
		image_index = 0;
	}
	
}

if (canWater > 0){ canWater--; }