function ia_cargar_pasos(){
	with control{
		var _agua = usable_grid_real, a, b, _lejos = false
		ia_borrar_pasos()
		for(b = 0; b < ysize and not _lejos; b++)
			for(a = 0; a < xsize and not _lejos; a++)
				_lejos = (ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA and not is_infinity(ia_grid_real[# a, b]))
		if not _lejos
			exit
		ia_marcar_agua(_agua)
		ia_indexar_pasos(_agua)
		ia_indexar_islas()
	}
}
