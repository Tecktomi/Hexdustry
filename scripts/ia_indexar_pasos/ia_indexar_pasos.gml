function ia_indexar_pasos(_agua){
	with control{
		var a, b, j, _paso, _lista
		for(b = 0; b < ysize; b++)
			for(a = 0; a < xsize; a++){
				if _agua[# a, b] or ia_grid_real[# a, b] < IA_PUENTE_DISTANCIA or ds_grid_get_sum(_agua, max(a - 2, 0), max(b - 4, 0), min(a + 2, xsize - 1), min(b + 4, ysize - 1)) <= 0
					continue
				_lista = 0
				for(j = 0; j < 6; j++){
					_paso = ia_puente(a, b, j)
					if is_undefined(_paso)
						continue
					if not is_array(_lista)
						_lista = array_create(0, null_paso)
					array_push(_lista, _paso)
				}
				if is_array(_lista){
					ia_pasos[# a, b] = _lista
					array_push(ia_pasos_celdas, a, b)
				}
			}
	}
}
