function campo_subir(_campo, _celdas){
	with control{
		var g = _campo.dis, l = _campo.lab, s = array_create(0, 0), k = 0, a = 0, b = 0, j = 0, _aa = 0, _bb = 0, _jj = 0, _x = 0, _y = 0, w = 0, _soporte = false
		var len = 0
		campo_stamp++
		len = array_length(_celdas)
		for(k = 0; k < len; k += 2){
			a = _celdas[k]
			b = _celdas[k + 1]
			if g[# a, b] = 0 or is_infinity(g[# a, b]) or campo_marca[# a, b] = campo_stamp
				continue
			campo_marca[# a, b] = campo_stamp
			array_push(s, a, b)
		}
		for(k = 0; k < array_length(s); k += 2){
			if array_length(s) > 2 * CAMPO_REPARAR_MAX * xsize * ysize{
				campo_calcular(_campo)
				exit
			}
			a = s[k]
			b = s[k + 1]
			for(j = 0; j < 6; j++){
				_aa = a + DESFACE_A[b & 1, j]
				_bb = b + DESFACE_B[b & 1, j]
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp or g[# _aa, _bb] = 0 or is_infinity(g[# _aa, _bb])
					continue
				w = campo_costo(_campo, _aa, _bb)
				if g[# _aa, _bb] - w != g[# a, b] or l[# _aa, _bb] != l[# a, b]
					continue
				_soporte = false
				for(_jj = 0; _jj < 6; _jj++){
					_x = _aa + DESFACE_A[_bb & 1, _jj]
					_y = _bb + DESFACE_B[_bb & 1, _jj]
					if _x < 0 or _y < 0 or _x >= xsize or _y >= ysize or campo_marca[# _x, _y] = campo_stamp
						continue
					if g[# _x, _y] + w = g[# _aa, _bb] and l[# _x, _y] = l[# _aa, _bb]{
						_soporte = true
						break
					}
				}
				if not _soporte{
					campo_marca[# _aa, _bb] = campo_stamp
					array_push(s, _aa, _bb)
				}
			}
		}
		if array_length(s) > 0
			campo_rellenar(_campo, s)
	}
}