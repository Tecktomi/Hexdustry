function dron_seguir_campo(dron, _a, _b, _campo, _tx, _ty, _vel){
	with control{
		var _g = _campo.dis, _bmod = _b & 1, _i, _aa, _bb, _min, _min_eu, _eu, _c, _dir = -1, _nx, _ny
		_aa = _a + DESFACE_A[_bmod, dron.move_dir]
		_bb = _b + DESFACE_B[_bmod, dron.move_dir]
		if dron.change_pos or _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or _g[# _aa, _bb] >= _g[# _a, _b]{
			_min = _g[# _a, _b]
			_min_eu = infinity
			for(_i = 0; _i < 6; _i++){
				_aa = _a + DESFACE_A[_bmod, _i]
				_bb = _b + DESFACE_B[_bmod, _i]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize
					continue
				_c = _g[# _aa, _bb]
				if _c < _min or (_c = _min and _dir >= 0){
					_eu = point_distance(pre_abtox[# _aa + 1, _bb + 1], pre_abtoy[# _aa + 1, _bb + 1], _tx, _ty)
					if _c < _min or _eu < _min_eu{
						_min = _c
						_min_eu = _eu
						_dir = _i
					}
				}
			}
			if _dir = -1
				return 1
			dron.move_dir = _dir
			_aa = _a + DESFACE_A[_bmod, _dir]
			_bb = _b + DESFACE_B[_bmod, _dir]
		}
		if edificio_bool[# _aa, _bb] and tag_edificio_solido[edificio_id[# _aa, _bb].index]
			return aliados[# dron.jugador, edificio_id[# _aa, _bb].jugador] ? 3 : 0
		dron.dir += 0.05 * angle_difference(60 * dron.move_dir + 30, dron.dir)
		_nx = pre_abtox[# _aa + 1, _bb + 1] - dron.x
		_ny = pre_abtoy[# _aa + 1, _bb + 1] - dron.y
		_c = _vel / max(_vel, point_distance(0, 0, _nx, _ny))
		dron.x += _c * _nx
		dron.y += _c * _ny
		return 0
	}
}