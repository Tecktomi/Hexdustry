function ia_marcar_mezclables(){
	with control{
		var _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), i, _nombres, _conversion
		ds_grid_clear(ia_mezclable, 0)
		ia_conversiones = {}
		for(i = array_length(_cintas) - 1; i >= 0; i--)
			ia_medir_linea(_cintas[i].a, _cintas[i].b)
		_nombres = variable_struct_get_names(ia_conversiones)
		for(i = array_length(_nombres) - 1; i >= 0; i--){
			_conversion = ia_conversiones[$ _nombres[i]]
			if _conversion.previo
				ia_mezclable[# _conversion.a, _conversion.b] = IA_LINEA_FIJA
		}
	}
}
