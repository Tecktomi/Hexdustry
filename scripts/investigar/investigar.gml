function investigar(index, manual = false, _cheat = control.cheat, _jugador = jugador){
	with control{
		var a = 0, _next = 0, flag = false, c = 0, d = 0
		var len = 0, len_2 = 0
		if not edificio_tecnologia_desbloqueable[_jugador, index]
			exit
		if (GRABANDO or online) and manual{
			server_investigar(index, _cheat, _jugador)
			if online and not servidor
				exit
		}
		if not _cheat{
			len = array_length(tecnologia_precio_id[index])
			for(a = 0; a < len; a++)
				jugador_recursos[_jugador, tecnologia_precio_id[index, a]] -= round(tecnologia_precio_num[index, a] * tecnologia_precio_multiplicador * equipo_tecnologia_precio[_jugador])
		}
		array_set(edificio_tecnologia_desbloqueable[_jugador], index, false)
		array_set(edificio_tecnologia[_jugador], index, true)
		jugador_conteo[# _jugador, CONTEO_TECNOLOGIAS]++
		//Tecnologías que desbloquea
		len = array_length(tecnologia_next[index])
		for(a = 0; a < len; a++){
			_next = tecnologia_next[index, a]
			if not edificio_tecnologia[_jugador, _next]{
				flag = true
				len_2 = array_length(tecnologia_prev[_next])
				for(c = 0; c < len_2; c++){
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