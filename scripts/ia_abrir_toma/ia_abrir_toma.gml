function ia_abrir_toma(_toma, _rss, _celdas, _tiles_usados){
	with control{
		var _largo = array_length(ia_build_queue), r, e, i, j, k, _pos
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
