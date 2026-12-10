function descubrir_zona(territorio){
	with control{
		ini_open("settings.ini")
		world_visible[territorio] = 2
		ini_write_real("World estado", string(territorio), 2)
		var c, d, buffer
		for(c = array_length(icosaedro_vecino[territorio]) - 1; c >= 0; c--){
			d = icosaedro_vecino[territorio][c]
			world_visible[d] = max(world_visible[d], 1)
			ini_write_real("World estado", string(d), world_visible[d])
		}
		if world_tutorial[territorio] > 0{
			world_nivel = max(world_nivel, world_tutorial[territorio] + 1)
			d = array_get_index(world_tutorial, world_tutorial[territorio] + 1)
			if d != -1{
				world_visible[d] = max(world_visible[d], 1)
				ini_write_real("World estado", string(d), world_visible[d])
			}
		}
		buffer = buffer_create(1024, buffer_grow, 1)
		save_game_buffer(buffer)
		buffer_save(buffer, $"Tutorial/territorio{territorio}.save")
		buffer_delete(buffer)
		ini_close()
	}
}