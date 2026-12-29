function edificio_curar(edificio = control.null_edificio, vida){
	with control{
		var b = 0, i = 0, temp_edificio = null_edificio
		jugador_conteo[# edificio.jugador, CONTEO_CURADO] += min(vida, edificio_vida[edificio.index] - edificio.vida)
		edificio.vida += vida
		if edificio.vida >= edificio_vida[edificio.index]{
			edificio.vida = edificio_vida[edificio.index]
			for(b = array_length(edificio.reparadores_cercanos) - 1; b >= 0; b--){
				temp_edificio = edificio.reparadores_cercanos[b]
				i = array_get_index(temp_edificio.edificios_cercanos_heridos, edificio)
				if i >= 0
					swap_pop(temp_edificio.edificios_cercanos_heridos, i)
				if temp_edificio.link = edificio{
					temp_edificio.link = null_edificio
					change_energia(0, temp_edificio)
				}
			}
			return true
		}
		return false
	}
}