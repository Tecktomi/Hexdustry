function perder_territorio(territorio){
	with control{
		world_visible[territorio] = 1
		world_enemigo[territorio] = true
		world_mejora[territorio] = 0
		file_delete($"Tutorial/territorio{territorio}.save")
		if territorio = campanna_defensa{
			campanna_defensa = -1
			campanna_defensa_iniciada = false
		}
		if territorio = array_get_index(world_tutorial, 1)
			campanna_mensaje = CAMPANNA_MENSAJE_DERROTA
		guardar_campanna()
	}
}
