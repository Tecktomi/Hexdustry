function escape_calcular(_agua){
	with control{
		var g = ds_grid_create(xsize, ysize), _terrenos_validos = _agua ? tag_agua : terreno_caminable, _cola = array_create(0, 0), _pos = 0, a = 0, b = 0, j = 0, _aa = 0, _bb = 0
		ds_grid_clear(g, -2)
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++)
				if _terrenos_validos[terreno[# a, b]]
					g[# a, b] = -1
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++)
				if g[# a, b] = -1
					for(j = 0; j < 6; j++){
						_aa = a + DESFACE_A[b & 1, j]
						_bb = b + DESFACE_B[b & 1, j]
						if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and g[# _aa, _bb] = -2{
							array_push(_cola, a, b)
							break
						}
					}
		while _pos < array_length(_cola){
			a = _cola[_pos++]
			b = _cola[_pos++]
			for(j = 0; j < 6; j++){
				_aa = a + DESFACE_A[b & 1, j]
				_bb = b + DESFACE_B[b & 1, j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or g[# _aa, _bb] != -2
					continue
				g[# _aa, _bb] = (j + 3) mod 6
				array_push(_cola, _aa, _bb)
			}
		}
		return g
	}
}