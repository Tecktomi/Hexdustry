function investigar(index, manual = false, _cheat = control.cheat, _jugador = jugador){
	with control{
		var a, _next, flag, c, d
		if not edificio_tecnologia_desbloqueable[_jugador, index]
			exit
		if (GRABANDO or online) and manual{
			server_investigar(index, _cheat, _jugador)
			if online and not servidor
				exit
		}
		if not _cheat{
			var len_tecnologia_precio_id = array_length(tecnologia_precio_id[index])
			for(a = 0; a < len_tecnologia_precio_id; a++)
				jugador_recursos[_jugador, tecnologia_precio_id[index, a]] -= round(tecnologia_precio_num[index, a] * tecnologia_precio_multiplicador)
		}
		array_set(edificio_tecnologia_desbloqueable[_jugador], index, false)
		array_set(edificio_tecnologia[_jugador], index, true)
		if _jugador != JUGADOR_IA
			tecnologias_estudiadas++
		//Tecnologías que desbloquea
		var len_tecnologia_next = array_length(tecnologia_next[index])
		for(a = 0; a < len_tecnologia_next; a++){
			_next = tecnologia_next[index, a]
			if not edificio_tecnologia[_jugador, _next]{
				flag = true
				var len_tecnologia_prev = array_length(tecnologia_prev[_next])
				for(c = 0; c < len_tecnologia_prev; c++){
					d = tecnologia_prev[_next, c]
					if not edificio_tecnologia[_jugador, d]{
						flag = false
						break
					}
				}
				if flag
					array_set(edificio_tecnologia_desbloqueable[_jugador], _next,  true)
			}
		}
	}
}