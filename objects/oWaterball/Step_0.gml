if (y < 576){
	grav += 0.35;
	
	y += grav;
	x += spd;
	
	audio_emitter_position(myEmitter, x, y, 0);
}else{
	
	if (x >= 1428) && (x <= 1577){
		var _me = photon_realtime_get_local_player_number();
		var _master = photon_realtime_get_master_client_number();
		if (_me == _master){
			photon_realtime_room_properties_set_i32("pumpkin", oControl.pumpkinProgress+1);
			oControl.pumpkinProgress++;
		}
	}
	
	instance_create_depth(x, y, 99, oWaterSplash);
	audio_play_sound_at(sfxWaterSplash, x, y, 0, 250, 1000, 1, false, 1, random_range(0.9, 1),, random_range(1.2, 1.3));
	
	instance_destroy();
}