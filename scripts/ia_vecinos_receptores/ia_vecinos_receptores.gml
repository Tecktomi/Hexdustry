function ia_vecinos_receptores(_celdas, _rss, _tiles_usados = undefined){
	with control{
		var _res = 0, i = 0, j = 0, a = 0, b = 0, _aa = 0, _bb = 0, _pos = array_create(0, 0), e = null_edificio
		var len = array_length(_celdas)
		for(i = 0; i < len; i += 2){
			a = _celdas[i]
			b = _celdas[i + 1]
			for(j = 0; j < 6; j++){
				if check_tile_usado(a + DESFACE_A[b & 1, j], b + DESFACE_B[b & 1, j], _celdas)
					continue
				_pos = ia_saltar_cruces(a, b, j)
				_aa = _pos[0]
				_bb = _pos[1]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize
					continue
				if not edificio_bool[# _aa, _bb]{
					if not is_undefined(_tiles_usados) and _tiles_usados[# _aa, _bb] = true
						return -1
					continue
				}
				e = edificio_id[# _aa, _bb]
				if e.jugador != JUGADOR_IA
					continue
				if e.index = id_nucleo{
					_res = 1
					continue
				}
				if tag_edificio_cinta[e.index] or e.index = id_enrutador{
					if (tag_edificio_cinta[e.index] and e.dir = (j + 3) mod 6) or not ia_acepta(e, j)
						continue
					if _rss < 0 or (ia_grid_camino[# e.a, e.b] & (1 << _rss)) = 0
						return -1
					if _res != 1
						_res = ia_linea_llena(e) ? 2 : 1
					continue
				}
				if ia_es_industria[e.index] or tag_edificio_desvio[e.index] or e.index = id_tunel
					return -1
			}
		}
		return _res
	}
}
