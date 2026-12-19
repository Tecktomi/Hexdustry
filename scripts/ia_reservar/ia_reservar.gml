function ia_reservar(){
	with control{
		var _campo = campo_de_equipo(JUGADOR_IA, false), _camino = usable_grid_bool, _area = get_size(spawn_x, spawn_y, 0, 7), _i, _j, _k, _n, _a, _b, _aa, _bb, _dis, _sig, _franja
		ds_grid_clear(ia_reservado, false)
		ds_grid_clear(_camino, false)
		for(_i = 0; _i < array_length(_area); _i += 2)
			if _area[_i] >= 0 and _area[_i + 1] >= 0 and _area[_i] < xsize and _area[_i + 1] < ysize
				ia_reservado[# _area[_i], _area[_i + 1]] = true
		for(_n = 0; _n < array_length(_area); _n += 2){
			_a = _area[_n]
			_b = _area[_n + 1]
			if _a < 0 or _b < 0 or _a >= xsize or _b >= ysize
				continue
			_dis = _campo.dis[# _a, _b]
			if is_infinity(_dis)
				continue
			for(_k = xsize * ysize; _dis > 0 and _k > 0 and not _camino[# _a, _b]; _k--){
				_camino[# _a, _b] = true
				_franja = get_size(_a, _b, 0, IA_RESERVA_ANCHO)
				for(_i = 0; _i < array_length(_franja); _i += 2)
					if _franja[_i] >= 0 and _franja[_i + 1] >= 0 and _franja[_i] < xsize and _franja[_i + 1] < ysize
						ia_reservado[# _franja[_i], _franja[_i + 1]] = true
				_sig = -1
				for(_j = 0; _j < 6; _j++){
					_aa = _a + DESFACE_A[_b & 1, _j]
					_bb = _b + DESFACE_B[_b & 1, _j]
					if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and _campo.dis[# _aa, _bb] < _dis{
						_dis = _campo.dis[# _aa, _bb]
						_sig = _j
					}
				}
				if _sig < 0
					break
				_aa = _a + DESFACE_A[_b & 1, _sig]
				_b = _b + DESFACE_B[_b & 1, _sig]
				_a = _aa
			}
		}
	}
}