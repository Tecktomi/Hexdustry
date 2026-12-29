function ia_sitio_alta(_x, _y, _mx, _my, _tiles_usados){
	with control{
		var _res = undefined, _min = infinity, _ca = clamp(xytoa(_x, _y), 0, xsize - 1), _cb = clamp(xytob(_x, _y), 0, ysize - 1), a = 0, b = 0, m = 0, d = 0, _centro = array_create(0, 0)
		var _min_a = max(0, _ca - IA_ALTA_RADIO), _min_b = max(0, _cb - 2 * IA_ALTA_RADIO)
		for(a = min(xsize - 1, _ca + IA_ALTA_RADIO); a >= _min_a; a--)
			for(b = min(ysize - 1, _cb + 2 * IA_ALTA_RADIO); b >= _min_b; b--)
				for(m = 0; m < 2; m++){
					_centro = edificio_centro(id_torre_de_alta_tension, m, a, b)
					d = point_distance(_centro[0], _centro[1], _x, _y)
					if d < _min and point_distance(_centro[0], _centro[1], _mx, _my) < TORRE_TENSION_RANGE and ia_solido_libre(a, b, m, edificio_size[id_torre_de_alta_tension], _tiles_usados) and ia_permitido(id_torre_de_alta_tension, m, a, b){
						_min = d
						_res = [a, b, _centro[0], _centro[1], false, m]
					}
				}
		return _res
	}
}
