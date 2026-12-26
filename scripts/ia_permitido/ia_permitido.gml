function ia_permitido(index, dir, a, b){
	with control{
		if not tag_edificio_solido[index]
			return true
		var _celdas = get_size(a, b, dir, edificio_size[index]), i, m, ka, kb, ca = -2, cb = -2, nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo]
		if ia_zonas != 0 and array_length(nucleo) > 0{
			ca = floor(nucleo[0].a / CHUNK_WIDTH)
			cb = floor(nucleo[0].b / CHUNK_HEIGHT)
		}
		var len_celdas = array_length(_celdas)
		for(i = 0; i < len_celdas; i += 2)
			if _celdas[i] >= 0 and _celdas[i + 1] >= 0 and _celdas[i] < xsize and _celdas[i + 1] < ysize{
				if ia_reservado[# _celdas[i], _celdas[i + 1]] or ia_calle[# _celdas[i], _celdas[i + 1]]
					return false
				if ia_zonas != 0{
					ka = floor(_celdas[i] / CHUNK_WIDTH)
					kb = floor(_celdas[i + 1] / CHUNK_HEIGHT)
					m = ia_chunk_rss[# ka, kb]
					if (m & ~IA_ZONA_ARENA) > 0 and (m & ia_zonas) = 0 and (abs(ka - ca) > 1 or abs(kb - cb) > 1)
						return false
				}
			}
		return true
	}
}
