function ia_usar_central(_index, _dir, a, b, _tiles_usados){
	with control{
		var _centro = edificio_centro(_index, _dir, a, b), _pide = edificio_energia_consumo[_index], _mejor = undefined, _min = IA_CENTRAL_ALCANCE, _inicio = array_length(ia_build_queue), i, j, c, d, f, q, _xy
		var len_ia_centrales = array_length(ia_centrales)
		for(i = 0; i < len_ia_centrales; i++){
			c = ia_centrales[i]
			if c.sobra < _pide
				continue
			var len_fuentes = array_length(c.fuentes)
			for(j = 0; j < len_fuentes; j += 5){
				d = point_distance(c.fuentes[j + 2], c.fuentes[j + 3], _centro[0], _centro[1])
				if d < _min{
					_min = d
					_mejor = c
					f = c.fuentes[j + 4]
				}
			}
		}
		if is_undefined(_mejor)
			return false
		if not (f and _min <= CABLE_RANGE) and not ia_cables(_mejor.fuentes, _index, _dir, a, b, _tiles_usados)
			return false
		_mejor.sobra -= _pide
		var len_ia_build_queue = array_length(ia_build_queue)
		for(i = _inicio; i < len_ia_build_queue; i++){
			q = ia_build_queue[i]
			_xy = abtoxy(q[2], q[3])
			array_push(_mejor.fuentes, q[2], q[3], _xy[0], _xy[1], true)
		}
		return true
	}
}
