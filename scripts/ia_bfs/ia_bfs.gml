function ia_bfs(origen, destino, _tiles_usados, _terrenos_validos = control.terreno_cinta, _max_expandidos = infinity, _rss = -1, _costes = undefined, _puentes = false){
	with control{
		var _cola = camino_cola, distancia = ds_grid_create(xsize, ysize), _cerrado = ds_grid_create(xsize, ysize), _len = array_length(origen) div 2, _celdas = xsize * ysize, _expandidos = 0
		var _cc = 0, _cf = 0, _radio = 0, _dc, _df, i, k, a, b, aa, bb, g, j, bmod, _idx, _cruces, _ca, _cb, _rmin = infinity, _rmax = -infinity, _r, _h, _puente, _pasos
		ds_grid_clear(distancia, infinity)
		ds_priority_clear(_cola)
		ia_red_cruzables()
		for(i = 0; i < _len; i++){
			_cc += 2 * origen[2 * i] + (origen[2 * i + 1] & 1)
			_cf += origen[2 * i + 1]
			_r = ia_grid_real[# origen[2 * i], origen[2 * i + 1]]
			if _puentes and _r >= IA_PUENTE_DISTANCIA
				_r -= IA_PUENTE_DISTANCIA
			_rmin = min(_rmin, _r)
			_rmax = max(_rmax, _r)
		}
		for(i = 0; i < _len; i++){
			_dc = abs(_len * (2 * origen[2 * i] + (origen[2 * i + 1] & 1)) - _cc)
			_df = abs(_len * origen[2 * i + 1] - _cf)
			_radio = max(_radio, 2 * _dc, _dc + _df)
		}
		for(i = 0; i < array_length(destino); i += 2){
			aa = destino[i]
			bb = destino[i + 1]
			g = is_undefined(_costes) ? 0 : _costes[i div 2]
			if g >= distancia[# aa, bb]
				continue
			distancia[# aa, bb] = g
			_dc = abs(_len * (2 * aa + (bb & 1)) - _cc)
			_df = abs(_len * bb - _cf)
			_h = max(0, max(2 * _dc, _dc + _df) - _radio)
			_r = ia_grid_real[# aa, bb]
			if _puentes and _r >= IA_PUENTE_DISTANCIA
				_r -= IA_PUENTE_DISTANCIA
			if not is_infinity(_r) and not is_infinity(_rmax)
				_h = max(_h, 2 * _len * (max(_rmin - _r, _r - _rmax) - IA_REFERENCIA_MARGEN))
			ds_priority_add(_cola, aa + bb * xsize, ((2 * _len * g + _h) * 4096 - g) * _celdas + aa + bb * xsize)
		}
		while not ds_priority_empty(_cola){
			_idx = ds_priority_delete_min(_cola)
			a = _idx mod xsize
			b = _idx div xsize
			if _cerrado[# a, b]
				continue
			if ++_expandidos > _max_expandidos
				break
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
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _cerrado[# aa, bb] or g >= distancia[# aa, bb] or _tiles_usados[# aa, bb] or edificio_bool[# aa, bb] or (ia_junto_emisor[# aa, bb] != 0 and ia_junto_emisor[# aa, bb] != _rss + 1) or not _terrenos_validos[terreno[# aa, bb]]
					continue
				distancia[# aa, bb] = g
				_dc = abs(_len * (2 * aa + (bb & 1)) - _cc)
				_df = abs(_len * bb - _cf)
				_h = max(0, max(2 * _dc, _dc + _df) - _radio)
				_r = ia_grid_real[# aa, bb]
				if _puentes and _r >= IA_PUENTE_DISTANCIA
					_r -= IA_PUENTE_DISTANCIA
				if not is_infinity(_r) and not is_infinity(_rmax)
					_h = max(_h, 2 * _len * (max(_rmin - _r, _r - _rmax) - IA_REFERENCIA_MARGEN))
				ds_priority_add(_cola, aa + bb * xsize, ((2 * _len * g + _h) * 4096 - g) * _celdas + aa + bb * xsize)
			}
			_pasos = _puentes ? ia_pasos[# a, b] : 0
			for(i = is_array(_pasos) ? array_length(_pasos) - 1 : -1; i >= 0; i--){
				_puente = _pasos[i]
				if distancia[# _puente.ea, _puente.eb] < g - 1
					continue
				aa = _puente.a
				bb = _puente.b
				k = g + _puente.largo + IA_PUENTE_COSTE
				if _cerrado[# aa, bb] or k >= distancia[# aa, bb] or _tiles_usados[# aa, bb] or edificio_bool[# aa, bb] or (ia_junto_emisor[# aa, bb] != 0 and ia_junto_emisor[# aa, bb] != _rss + 1) or not ia_puente_libre(_puente, _tiles_usados, _rss, true)
					continue
				distancia[# aa, bb] = k
				_dc = abs(_len * (2 * aa + (bb & 1)) - _cc)
				_df = abs(_len * bb - _cf)
				_h = max(0, max(2 * _dc, _dc + _df) - _radio)
				_r = ia_grid_real[# aa, bb]
				if _puentes and _r >= IA_PUENTE_DISTANCIA
					_r -= IA_PUENTE_DISTANCIA
				if not is_infinity(_r) and not is_infinity(_rmax)
					_h = max(_h, 2 * _len * (max(_rmin - _r, _r - _rmax) - IA_REFERENCIA_MARGEN))
				ds_priority_add(_cola, aa + bb * xsize, ((2 * _len * k + _h) * 4096 - k) * _celdas + aa + bb * xsize)
			}
			for(j = 0; j < 6; j++){
				aa = a
				bb = b
				_cruces = 0
				repeat(IA_CRUCE_MAX){
					_ca = aa + DESFACE_A[bb & 1, j]
					_cb = bb + DESFACE_B[bb & 1, j]
					if _ca < 0 or _cb < 0 or _ca >= xsize or _cb >= ysize or ia_eje_cruce[# _ca, _cb] < 0 or ia_eje_cruce[# _ca, _cb] = j mod 3 or _tiles_usados[# _ca, _cb]
						break
					aa = _ca
					bb = _cb
					_cruces++
				}
				if _cruces = 0
					continue
				_ca = aa + DESFACE_A[bb & 1, j]
				_cb = bb + DESFACE_B[bb & 1, j]
				if _ca < 0 or _cb < 0 or _ca >= xsize or _cb >= ysize or _cerrado[# _ca, _cb] or g + _cruces >= distancia[# _ca, _cb] or _tiles_usados[# _ca, _cb] or edificio_bool[# _ca, _cb] or (ia_junto_emisor[# _ca, _cb] != 0 and ia_junto_emisor[# _ca, _cb] != _rss + 1) or not _terrenos_validos[terreno[# _ca, _cb]]
					continue
				distancia[# _ca, _cb] = g + _cruces
				_dc = abs(_len * (2 * _ca + (_cb & 1)) - _cc)
				_df = abs(_len * _cb - _cf)
				_h = max(0, max(2 * _dc, _dc + _df) - _radio)
				_r = ia_grid_real[# _ca, _cb]
				if _puentes and _r >= IA_PUENTE_DISTANCIA
					_r -= IA_PUENTE_DISTANCIA
				if not is_infinity(_r) and not is_infinity(_rmax)
					_h = max(_h, 2 * _len * (max(_rmin - _r, _r - _rmax) - IA_REFERENCIA_MARGEN))
				ds_priority_add(_cola, _ca + _cb * xsize, ((2 * _len * (g + _cruces) + _h) * 4096 - g - _cruces) * _celdas + _ca + _cb * xsize)
			}
		}
		ds_grid_destroy(_cerrado)
		return {done : false, bfs : distancia, a : 0, b : 0}
	}
}
