function descubrir_zona(territorio, _mision = -1){
	with control{
		ini_open("settings.ini")
		world_visible[territorio] = 2
		ini_write_real("World visible", string(territorio), 2)
		var c, d, buffer
		for(c = array_length(icosaedro_vecino[territorio]) - 1; c >= 0; c--){
			d = icosaedro_vecino[territorio][c]
			world_visible[d] = max(world_visible[d], 1)
			ini_write_real("World visible", string(d), world_visible[d])
		}
		if _mision != -1{
			ini_write_real("World mision", string(_mision), 1)
			buffer = buffer_create(1024, buffer_grow, 1)
			save_game_buffer(buffer)
			buffer_save(buffer, $"Tutorial/mision{_mision}.save")
			buffer_delete(buffer)
		}
		ini_close()
	}
}