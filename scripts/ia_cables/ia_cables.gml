function ia_cables(_fuentes, _index, _dir, c, q, _tiles_usados){
	with control{
		var _centro = edificio_centro(_index, _dir, c, q), _cx = _centro[0], _cy = _centro[1], n = xsize * ysize, _cola = camino_cola, _padre = ds_grid_create(xsize, ysize), _coste = ds_grid_create(xsize, ysize), _ruta = array_create(0, 0), _fin = -1, _expandidos = 0, a, b, aa, bb, g, h, i, k, p, v, _x, _y
		ds_grid_clear(_coste, infinity)
		ds_priority_clear(_cola)
		var len_fuentes = array_length(_fuentes)
		for(k = 0; k < len_fuentes; k += 5){
			h = point_distance(_fuentes[k + 2], _fuentes[k + 3], _cx, _cy)
			ds_priority_add(_cola, n + k, IA_CABLE_PESO * ceil(max(0, h - CABLE_RANGE) / ia_cable_largo) * 100000 + h + k / IA_DESEMPATE)
		}
		while not ds_priority_empty(_cola) and _expandidos++ < IA_CABLE_BUSQUEDA{
			p = ds_priority_delete_min(_cola)
			k = p - n
			if k >= 0{
				a = _fuentes[k]
				b = _fuentes[k + 1]
				g = 1
			}
			else{
				a = p mod xsize
				b = p div xsize
				if point_distance(pre_abtox[# a + 1, b + 1], pre_abtoy[# a + 1, b + 1], _cx, _cy) <= CABLE_RANGE{
					_fin = p
					break
				}
				g = _coste[# a, b] + 1
			}
			v = ia_cable_saltos[b & 1]
			for(i = array_length(v) - 2; i >= 0; i -= 2){
				aa = a + v[i]
				bb = b + v[i + 1]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _coste[# aa, bb] <= g or ia_bloqueo[# aa, bb] >= IA_SUELO_LIQUIDO or _tiles_usados[# aa, bb]
					continue
				_x = pre_abtox[# aa + 1, bb + 1]
				_y = pre_abtoy[# aa + 1, bb + 1]
				if k >= 0 and point_distance(_x, _y, _fuentes[k + 2], _fuentes[k + 3]) > CABLE_RANGE
					continue
				_coste[# aa, bb] = g
				_padre[# aa, bb] = (k >= 0) ? -1 : p
				h = point_distance(_x, _y, _cx, _cy)
				ds_priority_add(_cola, aa + bb * xsize, (g + IA_CABLE_PESO * ceil(max(0, h - CABLE_RANGE) / ia_cable_largo)) * 100000 + h + (aa + bb * xsize) / IA_DESEMPATE)
			}
		}
		for(p = _fin; p >= 0; p = _padre[# p mod xsize, p div xsize])
			array_push(_ruta, p mod xsize, p div xsize)
		ds_grid_destroy(_coste)
		ds_grid_destroy(_padre)
		for(i = array_length(_ruta) - 2; i >= 0; i -= 2){
			array_push(ia_build_queue, [id_cable, 0, _ruta[i], _ruta[i + 1]])
			_tiles_usados[# _ruta[i], _ruta[i + 1]] = true
		}
		return _fin >= 0
	}
}
