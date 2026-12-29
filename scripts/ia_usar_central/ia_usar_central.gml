function ia_usar_central(_index, _dir, a, b, _tiles_usados){
	with control{
		var _centro = edificio_centro(_index, _dir, a, b), _pide = ia_consumo[_index], _mejor = undefined, _min = IA_CENTRAL_ALCANCE + ((array_contains(ia_tacticas, id_torre_de_alta_tension) and ia_desbloqueado(id_torre_de_alta_tension)) ? TORRE_TENSION_RANGE : 0), _inicio = array_length(ia_build_queue), i = 0, j = 0, c = null_central, d = 0, f = false, q = array_create(0, 0), _xy = array_create(0, 0)
		var len = array_length(ia_centrales)
		var len_2 = 0
		for(i = 0; i < len; i++){
			c = ia_centrales[i]
			if c.sobra < _pide
				continue
			len_2 = array_length(c.fuentes)
			for(j = 0; j < len_2; j += 5){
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
		if not (f and _min <= CABLE_RANGE) and not ia_cables(_mejor.fuentes, _index, _dir, a, b, _tiles_usados, _min > IA_CENTRAL_ALCANCE ? IA_ALTA_SOLO : IA_ALTA_SI)
			return false
		_mejor.sobra -= _pide
		len = array_length(ia_build_queue)
		for(i = _inicio; i < len; i++){
			q = ia_build_queue[i]
			_mejor.sobra -= ia_consumo[q[0]]
			_xy = edificio_centro(q[0], q[1], q[2], q[3])
			array_push(_mejor.fuentes, q[2], q[3], _xy[0], _xy[1], q[0] = id_cable)
		}
		return true
	}
}
