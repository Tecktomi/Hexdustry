function escape_calcular(_agua){
	with control{
		var _g = ds_grid_create(xsize, ysize), _terrenos_validos = _agua ? tag_agua : terreno_caminable, _cola = [], _pos = 0, _a, _b, _j, _aa, _bb
		ds_grid_clear(_g, -2)
		for(_a = 0; _a < xsize; _a++)
			for(_b = 0; _b < ysize; _b++)
				if _terrenos_validos[terreno[# _a, _b]]
					_g[# _a, _b] = -1
		for(_a = 0; _a < xsize; _a++)
			for(_b = 0; _b < ysize; _b++)
				if _g[# _a, _b] = -1
					for(_j = 0; _j < 6; _j++){
						_aa = _a + DESFACE_A[_b & 1, _j]
						_bb = _b + DESFACE_B[_b & 1, _j]
						if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and _g[# _aa, _bb] = -2{
							array_push(_cola, _a, _b)
							break
						}
					}
		while _pos < array_length(_cola){
			_a = _cola[_pos++]
			_b = _cola[_pos++]
			for(_j = 0; _j < 6; _j++){
				_aa = _a + DESFACE_A[_b & 1, _j]
				_bb = _b + DESFACE_B[_b & 1, _j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or _g[# _aa, _bb] != -2
					continue
				_g[# _aa, _bb] = (_j + 3) mod 6
				array_push(_cola, _aa, _bb)
			}
		}
		return _g
	}
}