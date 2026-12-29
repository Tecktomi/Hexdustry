function celda_escape(a, b, _agua){
	with control{
		var _terrenos_validos = _agua ? tag_agua : terreno_caminable, _cola = [a, b, -1], _pos = 0, _x = 0, _y = 0, _dir = 0, j = 0, _aa = 0, _bb = 0, _escape = -1
		campo_stamp++
		campo_marca[# a, b] = campo_stamp
		while _pos < array_length(_cola) and _pos < ESCAPE_MAX * ESCAPE_SIZE{
			_x = _cola[_pos]
			_y = _cola[_pos + 1]
			_dir = _cola[_pos + 2]
			_pos += ESCAPE_SIZE
			if _dir >= 0 and celda_libre(_x, _y, _terrenos_validos)
				return _dir
			for(j = 0; j < 6; j++){
				_aa = _x + DESFACE_A[_y & 1, j]
				_bb = _y + DESFACE_B[_y & 1, j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp
					continue
				campo_marca[# _aa, _bb] = campo_stamp
				array_push(_cola, _aa, _bb, _dir < 0 ? j : _dir)
			}
		}
		_escape = escape_terreno(_agua)
		return _escape[# a, b]
	}
}