function ia_abrir_toma(_toma, _rss, _celdas, _tiles_usados){
	with control{
		var _largo = array_length(ia_build_queue), r = null_camino, e = array_create(0, 0), i = 0, j = 0, k = 0, _pos = array_create(0, 0)
		if _toma.oa < 0{
			e = _toma.pieza
			if array_length(e) > 4 and e[0] < 0{
				if not edificio_bool[# e[2], e[3]] or edificio_id[# e[2], e[3]].index != e[4]
					return false
				ia_marcar_celdas(get_size(e[2], e[3], e[1], edificio_size[e[4]]), _tiles_usados, IA_USADO_EMISOR + _rss)
				return true
			}
			if array_length(e) > 0{
				if not ia_solido_libre(e[2], e[3], e[1], edificio_size[e[0]], _tiles_usados, IA_SUELO_OBRA)
					return false
				array_push(ia_build_queue, e)
				ia_marcar_celdas(get_size(e[2], e[3], e[1], edificio_size[e[0]]), _tiles_usados, IA_USADO_EMISOR + _rss)
			}
			return true
		}
		ds_grid_clear(usable_grid_real, infinity)
		r = ia_camino_recurso(_toma.oa, _toma.ob, [_rss], usable_grid_real, 3, _tiles_usados)
		if not r.done or r.a != _toma.a or r.b != _toma.b
			return false
		#region Evitar que la toma alimente otra cinta del plan
			for(k = array_length(ia_build_queue) - 1; k >= _largo; k--){
				e = ia_build_queue[k]
				for(i = 5; i < 8; i++){
					_pos = next_to(e[2], e[3], e[1] + i)
					if (_pos[0] = _toma.a and _pos[1] = _toma.b) or check_tile_usado(_pos[0], _pos[1], _celdas)
						continue
					for(j = 0; j < _largo; j++)
						if ia_build_queue[j][0] >= 0 and ia_build_queue[j][2] = _pos[0] and ia_build_queue[j][3] = _pos[1]
							return false
				}
			}
		#endregion
		return true
	}
}
