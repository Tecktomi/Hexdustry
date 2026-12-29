function expandir_enemigo(){
	with control{
		var a = 0, b = 0, c = 0, _jugador = array_create(0, 0), _libres = array_create(0, 0)
		if not world_enemigo[CAMPANNA_CAPITAL_ENEMIGA] or world_nivel < 2 or campanna_defensa != -1 or campanna_mensaje != CAMPANNA_MENSAJE_NINGUNO
			exit
		for(a = array_length(world_enemigo) - 1; a >= 0; a--)
			if world_enemigo[a]
				for(b = array_length(icosaedro_vecino[a]) - 1; b >= 0; b--){
					c = icosaedro_vecino[a][b]
					if world_enemigo[c] or c = campanna_en_curso or array_contains(_jugador, c) or array_contains(_libres, c)
						continue
					array_push(world_visible[c] = 2 ? _jugador : _libres, c)
				}
		if array_length(_jugador) > 0{
			campanna_defensa = array_choose(_jugador)
			campanna_defensa_iniciada = false
		}
		else if array_length(_libres) > 0
			world_enemigo[array_choose(_libres)] = true
	}
}
