function dron_seguir_campo(dron, a, b, _campo, _tx, _ty, _vel){
	with control{
		var g = _campo.dis, _bmod = b & 1, i = 0, _aa = 0, _bb = 0, _min = 0, _min_eu = 0, _eu = 0, c = 0, _dir = -1, _nx = 0, _ny = 0
		_aa = a + DESFACE_A[_bmod, dron.move_dir]
		_bb = b + DESFACE_B[_bmod, dron.move_dir]
		if dron.change_pos or _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or g[# _aa, _bb] >= g[# a, b]{
			_min = g[# a, b]
			_min_eu = infinity
			for(i = 0; i < 6; i++){
				_aa = a + DESFACE_A[_bmod, i]
				_bb = b + DESFACE_B[_bmod, i]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize
					continue
				c = g[# _aa, _bb]
				if c < _min or (c = _min and _dir >= 0){
					_eu = point_distance(pre_abtox[# _aa + 1, _bb + 1], pre_abtoy[# _aa + 1, _bb + 1], _tx, _ty)
					if c < _min or _eu < _min_eu{
						_min = c
						_min_eu = _eu
						_dir = i
					}
				}
			}
			if _dir = -1
				return 1
			dron.move_dir = _dir
			_aa = a + DESFACE_A[_bmod, _dir]
			_bb = b + DESFACE_B[_bmod, _dir]
		}
		if edificio_bool[# _aa, _bb] and tag_edificio_solido[edificio_id[# _aa, _bb].index]
			return aliados[# dron.jugador, edificio_id[# _aa, _bb].jugador] ? 3 : 0
		dron.dir += 0.05 * angle_difference(60 * dron.move_dir + 30, dron.dir)
		_nx = pre_abtox[# _aa + 1, _bb + 1] - dron.x
		_ny = pre_abtoy[# _aa + 1, _bb + 1] - dron.y
		c = _vel / max(_vel, point_distance(0, 0, _nx, _ny))
		dron.x += c * _nx
		dron.y += c * _ny
		return 0
	}
}