function ia_indexar_islas(){
	with control{
		var i = 0, j = 0, k = 0, a = 0, b = 0, aa = 0, bb = 0, _lista = array_create(0, null_paso), _paso = null_paso, _cola = array_create(0, 0), _len = array_length(ia_pasos_celdas)
		var _dir = 0, len = 0
		ia_isla_pasos = [array_create(0, null_paso)]
		for(i = 0; i < _len; i += 2){
			if ia_isla[# ia_pasos_celdas[i], ia_pasos_celdas[i + 1]] != 0
				continue
			k = array_length(ia_isla_pasos)
			array_push(ia_isla_pasos, array_create(0, null_paso))
			ia_isla[# ia_pasos_celdas[i], ia_pasos_celdas[i + 1]] = k
			_cola = [ia_pasos_celdas[i], ia_pasos_celdas[i + 1]]
			for(j = 0; j < array_length(_cola); j += 2){
				a = _cola[j]
				b = _cola[j + 1]
				for(_dir = 0; _dir < 6; _dir++){
					aa = a + DESFACE_A[b & 1, _dir]
					bb = b + DESFACE_B[b & 1, _dir]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ia_isla[# aa, bb] != 0 or ia_grid_real[# aa, bb] < IA_PUENTE_DISTANCIA or not terreno_cinta[terreno[# aa, bb]]
						continue
					ia_isla[# aa, bb] = k
					array_push(_cola, aa, bb)
				}
			}
		}
		for(i = 0; i < _len; i += 2){
			a = ia_pasos_celdas[i]
			b = ia_pasos_celdas[i + 1]
			k = ia_isla[# a, b]
			_lista = ia_pasos[# a, b]
			len = array_length(_lista)
			for(j = 0; j < len; j++){
				_paso = _lista[j]
				if ia_isla[# _paso.a, _paso.b] = k
					continue
				array_push(ia_isla_pasos[k], _paso)
				if ia_isla[# _paso.a, _paso.b] != 0
					continue
				if not is_array(ia_pasos[# _paso.a, _paso.b])
					ia_pasos[# _paso.a, _paso.b] = array_create(0, null_paso)
				_paso = {dir : (_paso.dir + 3) mod 6, ea : _paso.sa, eb : _paso.sb, sa : _paso.ea, sb : _paso.eb, a : a, b : b, largo : _paso.largo}
				array_push(ia_pasos[# _lista[j].a, _lista[j].b], _paso)
				array_push(ia_isla_pasos[0], _paso)
			}
		}
	}
}
