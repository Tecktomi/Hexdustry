function ia_bfs(origen, destino, _tiles_usados, _terrenos_validos = control.terreno_caminable){
	with control{
		var _cola = camino_cola, distancia = ds_grid_create(xsize, ysize), _cerrado = ds_grid_create(xsize, ysize), _len = array_length(origen) div 2, _celdas = xsize * ysize
		var _cc = 0, _cf = 0, _radio = 0, _dc, _df, i, k, a, b, aa, bb, g, j, bmod, _idx
		ds_grid_clear(distancia, infinity)
		ds_priority_clear(_cola)
		for(i = 0; i < _len; i++){
			_cc += 2 * origen[2 * i] + (origen[2 * i + 1] & 1)
			_cf += origen[2 * i + 1]
		}
		for(i = 0; i < _len; i++){
			_dc = abs(_len * (2 * origen[2 * i] + (origen[2 * i + 1] & 1)) - _cc)
			_df = abs(_len * origen[2 * i + 1] - _cf)
			_radio = max(_radio, 2 * _dc, _dc + _df)
		}
		for(i = 0; i < array_length(destino); i += 2){
			aa = destino[i]
			bb = destino[i + 1]
			distancia[# aa, bb] = 0
			if _tiles_usados[# aa, bb] or edificio_bool[# aa, bb]
				continue
			_dc = abs(_len * (2 * aa + (bb & 1)) - _cc)
			_df = abs(_len * bb - _cf)
			ds_priority_add(_cola, aa + bb * xsize, max(0, max(2 * _dc, _dc + _df) - _radio) * 4096 * _celdas + aa + bb * xsize)
		}
		while not ds_priority_empty(_cola){
			_idx = ds_priority_delete_min(_cola)
			a = _idx mod xsize
			b = _idx div xsize
			if _cerrado[# a, b]
				continue
			_cerrado[# a, b] = true
			for(k = 0; k < array_length(origen); k += 2)
				if a = origen[k] and b = origen[k + 1]{
					ds_grid_destroy(_cerrado)
					return {done : true, bfs : distancia, a : a, b : b}
				}
			g = distancia[# a, b] + 1
			bmod = b & 1
			for(j = 0; j < 6; j++){
				aa = a + DESFACE_A[bmod, j]
				bb = b + DESFACE_B[bmod, j]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _cerrado[# aa, bb] or g >= distancia[# aa, bb] or _tiles_usados[# aa, bb] or edificio_bool[# aa, bb] or not _terrenos_validos[terreno[# aa, bb]]
					continue
				distancia[# aa, bb] = g
				_dc = abs(_len * (2 * aa + (bb & 1)) - _cc)
				_df = abs(_len * bb - _cf)
				ds_priority_add(_cola, aa + bb * xsize, ((2 * _len * g + max(0, max(2 * _dc, _dc + _df) - _radio)) * 4096 - g) * _celdas + aa + bb * xsize)
			}
		}
		ds_grid_destroy(_cerrado)
		return {done : false, bfs : distancia, a : 0, b : 0}
	}
}
