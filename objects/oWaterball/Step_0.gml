if (y < 576){
	grav += 0.35;
	
	y += grav;
	x += spd;
	
	audio_emitter_position(myEmitter, x, y, 0);
}else{
	
	if (x >= 1460) && (x <= 1545){
		var _me = photon_realtime_get_local_player_number();
		var _master = photon_realtime_get_master_client_number();
		if (_me == _master){
			photon_realtime_room_properties_set_i32("pumpkin", oControl.pumpkinProgress+1);
			oControl.pumpkinProgress++;
		}
	}
	
	instance_create_depth(x, y, depth, oWaterSplash);
	audio_play_sound_on(myEmitter, sfxLowThumb, false, 1,,, random_range(1.2, 1.3));
	
	instance_destroy();
}