if (image_index < 204){
	if (image_index < progress*20){ image_index += 0.5; shake = 0.5; }
}else{
	image_index = 204;
	if (progressCheck == 0){ progressCheck = progress; }
	else{
		var _scale = 1 + ((progress - progressCheck)*0.1);
		if (image_xscale != _scale){ shake = 0.75; }
		image_xscale = _scale;
		image_yscale = _scale;
	}
}

if (shake > 0){ shake -= 0.025; }else{ shake = 0; }
progress = oControl.pumpkinProgress;
image_angle = random_range(-shake, shake);