function campo_quitar_fuente(_campo, _nucleo){
	with control{
		var g = _campo.dis, l = _campo.lab, _clave = _nucleo.a + _nucleo.b * xsize, _fuentes = campo_fuentes_nucleo(_campo, _nucleo, array_create(0, 0)), s = array_create(0, 0), i, k, a, b, j, _aa, _bb
		campo_stamp++
		var len_fuentes = array_length(_fuentes)
		for(i = 0; i < len_fuentes; i += FUENTE_SIZE){
			a = _fuentes[i]
			b = _fuentes[i + 1]
			if l[# a, b] != _clave or is_infinity(g[# a, b]) or campo_marca[# a, b] = campo_stamp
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
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize or campo_marca[# _aa, _bb] = campo_stamp or l[# _aa, _bb] != _clave or is_infinity(g[# _aa, _bb])
					continue
				campo_marca[# _aa, _bb] = campo_stamp
				array_push(s, _aa, _bb)
			}
		}
		if array_length(s) > 0
			campo_rellenar(_campo, s)
	}
}