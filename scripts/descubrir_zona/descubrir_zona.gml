function descubrir_zona(territorio){
	with control{
		var c = 0, d = 0
		if world_tutorial[territorio] >= world_nivel
			campanna_sumar(world_botin_id[territorio], world_botin_num[territorio])
		world_visible[territorio] = 2
		for(c = array_length(icosaedro_vecino[territorio]) - 1; c >= 0; c--){
			d = icosaedro_vecino[territorio][c]
			world_visible[d] = max(world_visible[d], 1)
		}
		if world_tutorial[territorio] > 0{
			world_nivel = max(world_nivel, world_tutorial[territorio] + 1)
			d = array_get_index(world_tutorial, world_tutorial[territorio] + 1)
			if d != -1
				world_visible[d] = max(world_visible[d], 1)
		}
		if world_enemigo[territorio]{
			world_enemigo[territorio] = false
			if territorio = CAMPANNA_CAPITAL_ENEMIGA{
				world_enemigo = array_create(array_length(world_enemigo), false)
				campanna_mensaje = CAMPANNA_MENSAJE_VICTORIA
			}
		}
		if campanna_en_curso = territorio
			terminar_ataque()
		else
			guardar_campanna()
		save()
	}
}