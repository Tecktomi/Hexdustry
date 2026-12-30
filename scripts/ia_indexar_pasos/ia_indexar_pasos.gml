function ia_indexar_pasos(_agua){
	with control{
		var a = 0, b = 0, j = 0, _paso = null_paso, _lista = array_create(0, null_paso), _alguno = false
		#region Marcar las celdas sin suelo para cintas
			ds_grid_clear(_agua, 0)
			for(b = 0; b < ysize; b++)
				for(a = 0; a < xsize; a++)
					if not terreno_cinta[terreno[# a, b]]
						_agua[# a, b] = 1
		#endregion
		for(b = 0; b < ysize; b++)
			for(a = 0; a < xsize; a++){
				if _agua[# a, b] or ia_grid_real[# a, b] < IA_PUENTE_DISTANCIA or ds_grid_get_sum(_agua, max(a - 2, 0), max(b - 4, 0), min(a + 2, xsize - 1), min(b + 4, ysize - 1)) <= 0
					continue
				_alguno = false
				for(j = 0; j < 6; j++){
					_paso = ia_puente(a, b, j)
					if is_undefined(_paso)
						continue
					if not _alguno{
						_lista = array_create(0, null_paso)
						_alguno = true
					}
					array_push(_lista, _paso)
				}
				if _alguno{
					ia_pasos[# a, b] = _lista
					array_push(ia_pasos_celdas, a, b)
				}
			}
	}
}
