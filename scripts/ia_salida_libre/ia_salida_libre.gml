function ia_salida_libre(a, b, dir, _index, _rss, _al_nucleo, _tiles_usados){
	with control{
		var v = (edificio_size[_index] = 2.5) ? GET_ARROUND_2_5[b & 1, dir] : GET_ARROUND[b & 1, dir & 1][edificio_size[_index] - 1], _res = {a : -1, b : -1, dis : infinity, vecinos : false}, i = 0, t = 0, aa = 0, bb = 0
		var len = array_length(v)
		for(i = 0; i < len; i += 2){
			aa = a + v[i]
			bb = b + v[i + 1]
			if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
				continue
			t = ia_bloqueo[# aa, bb]
			if t >= IA_SUELO_OCUPADO or _tiles_usados[# aa, bb] = true
				_res.vecinos = true
			if ia_grid_real[# aa, bb] >= _res.dis or _tiles_usados[# aa, bb] or (not (_al_nucleo and check_tile_usado(aa, bb, ia_tiles_nucleo)) and (t >= IA_SUELO_AISLADO or ia_contacto_ajeno(aa, bb, _rss, _tiles_usados)))
				continue
			_res.a = aa
			_res.b = bb
			_res.dis = ia_grid_real[# aa, bb]
		}
		return _res
	}
}
