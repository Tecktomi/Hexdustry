function campo_quitar_fuente(_campo, _nucleo){
	with control{
		var _g = _campo.dis, _l = _campo.lab, _clave = _nucleo.a + _nucleo.b * xsize, _fuentes = campo_fuentes_nucleo(_campo, _nucleo, []), _s = [], _i, _k, _a, _b, _j, _aa, _bb
		campo_stamp++
		for(_i = 0; _i < array_length(_fuentes); _i += FUENTE_SIZE){
			_a = _fuentes[_i]
			_b = _fuentes[_i + 1]
			if _l[# _a, _b] != _clave or is_infinity(_g[# _a, _b]) or campo_marca[# _a, _b] = campo_stamp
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
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp or _l[# _aa, _bb] != _clave or is_infinity(_g[# _aa, _bb])
					continue
				campo_marca[# _aa, _bb] = campo_stamp
				array_push(_s, _aa, _bb)
			}
		}
		if array_length(_s) > 0
			campo_rellenar(_campo, _s)
	}
}