function campo_subir(_campo, _celdas){
	with control{
		var _g = _campo.dis, _l = _campo.lab, _s = [], _k, _a, _b, _j, _aa, _bb, _jj, _x, _y, _w, _soporte
		campo_stamp++
		for(_k = 0; _k < array_length(_celdas); _k += 2){
			_a = _celdas[_k]
			_b = _celdas[_k + 1]
			if _g[# _a, _b] = 0 or is_infinity(_g[# _a, _b]) or campo_marca[# _a, _b] = campo_stamp
				continue
			campo_marca[# _a, _b] = campo_stamp
			array_push(_s, _a, _b)
		}
		for(_k = 0; _k < array_length(_s); _k += 2){
			if array_length(_s) > 2 * CAMPO_REPARAR_MAX * xsize * ysize{
				campo_calcular(_campo)
				exit
			}
			_a = _s[_k]
			_b = _s[_k + 1]
			for(_j = 0; _j < 6; _j++){
				_aa = _a + DESFACE_A[_b & 1, _j]
				_bb = _b + DESFACE_B[_b & 1, _j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp or _g[# _aa, _bb] = 0 or is_infinity(_g[# _aa, _bb])
					continue
				_w = campo_costo(_campo, _aa, _bb)
				if _g[# _aa, _bb] - _w != _g[# _a, _b] or _l[# _aa, _bb] != _l[# _a, _b]
					continue
				_soporte = false
				for(_jj = 0; _jj < 6; _jj++){
					_x = _aa + DESFACE_A[_bb & 1, _jj]
					_y = _bb + DESFACE_B[_bb & 1, _jj]
					if _x < 0 or _y < 0 or _x >= xsize or _y >= ysize or campo_marca[# _x, _y] = campo_stamp
						continue
					if _g[# _x, _y] + _w = _g[# _aa, _bb] and _l[# _x, _y] = _l[# _aa, _bb]{
						_soporte = true
						break
					}
				}
				if not _soporte{
					campo_marca[# _aa, _bb] = campo_stamp
					array_push(_s, _aa, _bb)
				}
			}
		}
		if array_length(_s) > 0
			campo_rellenar(_campo, _s)
	}
}