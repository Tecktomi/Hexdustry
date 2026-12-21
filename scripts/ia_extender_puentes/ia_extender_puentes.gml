function ia_extender_puentes(){
	with control{
		var _cubetas = [], _lista, _pasos, _agua = usable_grid_real, i, j, a, b, o, aa, bb, _dis
		ia_borrar_pasos()
		ia_marcar_agua(_agua)
		ia_indexar_pasos(_agua)
		for(i = 0; i < array_length(ia_pasos_celdas); i += 2){
			a = ia_pasos_celdas[i]
			b = ia_pasos_celdas[i + 1]
			if edificio_bool[# a, b]
				continue
			_pasos = ia_pasos[# a, b]
			_dis = infinity
			for(j = 0; j < array_length(_pasos); j++)
				_dis = min(_dis, ia_grid_real[# _pasos[j].a, _pasos[j].b] + _pasos[j].largo)
			if not is_infinity(_dis)
				ia_cubeta_agregar(_cubetas, _dis, a, b)
		}
		if array_length(_cubetas) = 0{
			ia_borrar_pasos()
			exit
		}
		ia_indexar_islas()
		for(_dis = 0; _dis < array_length(_cubetas); _dis++){
			_lista = _cubetas[_dis]
			if not is_array(_lista)
				continue
			for(i = 0; i < array_length(_lista); i += 2){
				a = _lista[i]
				b = _lista[i + 1]
				if not is_infinity(ia_grid_real[# a, b])
					continue
				ia_grid_real[# a, b] = _dis + IA_PUENTE_DISTANCIA
				o = ore[# a, b]
				if o >= 0
					array_push(ia_ores[o], [a, b])
				for(j = 0; j < 6; j++){
					aa = a + DESFACE_A[b & 1, j]
					bb = b + DESFACE_B[b & 1, j]
					if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and not _agua[# aa, bb] and is_infinity(ia_grid_real[# aa, bb]) and not edificio_bool[# aa, bb]
						ia_cubeta_agregar(_cubetas, _dis + 1, aa, bb)
				}
				_pasos = ia_pasos[# a, b]
				if not is_array(_pasos)
					continue
				for(j = 0; j < array_length(_pasos); j++)
					if is_infinity(ia_grid_real[# _pasos[j].a, _pasos[j].b]) and not edificio_bool[# _pasos[j].a, _pasos[j].b]
						ia_cubeta_agregar(_cubetas, _dis + _pasos[j].largo, _pasos[j].a, _pasos[j].b)
			}
			_cubetas[_dis] = 0
		}
	}
}
