function ia_industria(_obra, _ma, _mb, _tiles_usados){
	with control{
		var _anclas = array_create(0, array_create(4, 0)), _chunks = array_create(0, array_create(3, 0)), p = _obra.plantillas[0], nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0], _fin = is_undefined(_obra.destino) ? [nucleo.a, nucleo.b] : _obra.destino, _agua = (p.liquido >= 0) ? ia_grid_liquido(p.liquido, not p.evaporar) : -1, _tope = ia_distancia_puntos(_ma, _mb, _obra.puntos) + ia_distancia_celdas(_ma, _mb, _fin[0], _fin[1]) + IA_INDUSTRIA_DESVIO, ka = 0, kb = 0, a = 0, b = 0, e = 0, i = 0, k = 0, v = 0
		var len = 0
		for(ka = 0; ka < chunk_xsize; ka++)
			for(kb = 0; kb < chunk_ysize; kb++){
				e = ia_chunk_extrae[# ka, kb]
				if ia_puntos_industria[# ka, kb] = -infinity or (e > 0 and e != IA_CHUNK_INDUSTRIA)
					continue
				a = ka * CHUNK_WIDTH + CHUNK_WIDTH div 2
				b = kb * CHUNK_HEIGHT + CHUNK_HEIGHT div 2
				v = ia_distancia_puntos(a, b, _obra.puntos)
				if v + ia_distancia_celdas(a, b, _fin[0], _fin[1]) > _tope
					continue
				v = ia_puntos_industria[# ka, kb] - v - IA_INDUSTRIA_VECINO * ia_chunk_vecinos[# ka, kb]
				if p.liquido >= 0{
					if is_infinity(_agua[# a, b])
						continue
					v -= IA_AGUA_PESO * _agua[# a, b]
				}
				if e = IA_CHUNK_INDUSTRIA
					v += IA_INDUSTRIA_BONO
				array_push(_chunks, [-v, ka, kb])
			}
		array_sort(_chunks, ia_comparar)
		len = min(array_length(_chunks), IA_INDUSTRIA_CHUNKS)
		for(i = 0; i < len; i++)
			for(k = 0; k < CHUNK_WIDTH * CHUNK_HEIGHT; k++)
				ia_agregar_anclas(_anclas, _chunks[i][1] * CHUNK_WIDTH + k mod CHUNK_WIDTH, _chunks[i][2] * CHUNK_HEIGHT + k div CHUNK_WIDTH, _obra, _tiles_usados)
		return ia_evaluar_anclas(_anclas, _obra, _tiles_usados)
	}
}
