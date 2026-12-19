function ordenar_edificios(){
	with control{
		var a, b, c, _lista
		for(a = 0; a < edificio_max; a++){
			ordenar_lista(edificios_index[a], ptre_index)
			_lista = edificios_activos[a]
			for(b = array_length(_lista) - 1; b >= 0; b--)
				if _lista[b].punteros[ptre_activo] < 0
					array_delete(_lista, b, 1)
			ordenar_lista(_lista, ptre_activo)
		}
		for(c = 0; c < EQUIPOS; c++){
			ordenar_lista(edificios_jugador[c], ptre_jugador)
			for(a = 0; a < edificio_max; a++)
				ordenar_lista(edificios_jugador_index[c, a], ptre_jugador_index)
		}
		for(a = 0; a < chunk_xsize; a++)
			for(b = 0; b < chunk_ysize; b++){
				ordenar_lista(chunk_edificios[# a, b], ptre_chunk)
				for(c = 0; c < EQUIPOS; c++)
					ordenar_lista(chunk_edificios_jugador[c][# a, b], ptre_chunk_jugador)
			}
	}
}
