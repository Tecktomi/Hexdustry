function ia_medir_defensa(){
	with control{
		var i = 0, j = 0, k = 0, a = 0, b = 0, e = null_edificio, nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _lista = array_create(0, null_edificio), _cubre = 0
		ds_grid_clear(ia_chunk_defensa, -IA_DEFENSA_MINIMA * ia_personalidad.torres - ia_ataques)
		for(i = edificio_max - 1; i >= 0; i--){
			if edificio_defensa[i] = 0
				continue
			k = (edificio_defensa[i] > 0) ? max(1, round(edificio_alcance[i] / (CHUNK_WIDTH * 48))) : 0
			_lista = edificios_jugador_index[JUGADOR_IA, i]
			for(j = array_length(_lista) - 1; j >= 0; j--){
				e = _lista[j]
				a = e.a div CHUNK_WIDTH
				b = e.b div CHUNK_HEIGHT
				ds_grid_add_region(ia_chunk_defensa, max(a - k, 0), max(b - k, 0), min(a + k, chunk_xsize - 1), min(b + k, chunk_ysize - 1), edificio_defensa[i])
				if k > 0 and point_distance(e.center_x, e.center_y, nucleo.center_x, nucleo.center_y) <= edificio_alcance[i]
					_cubre += edificio_defensa[i]
			}
		}
		ia_chunk_defensa[# nucleo.a div CHUNK_WIDTH, nucleo.b div CHUNK_HEIGHT] = edificio_defensa[id_nucleo] * ia_personalidad.torres - ia_ataques + _cubre
	}
}
