function ia_red_destinos(){
	with control{
		if ia_version_destinos = ia_red_version
			exit
		ia_version_destinos = ia_red_version
		var _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), i, e, a, b
		if IA_CINTAS_MIXTAS{
			#region Marcar líneas mezclables
				var _nombres, _conversion
				ds_grid_clear(ia_mezclable, 0)
				ia_conversiones = {}
				for(i = array_length(_cintas) - 1; i >= 0; i--)
					if ia_mezclable[# _cintas[i].a, _cintas[i].b] = 0
						ia_medir_linea(_cintas[i].a, _cintas[i].b)
				_nombres = variable_struct_get_names(ia_conversiones)
				for(i = array_length(_nombres) - 1; i >= 0; i--){
					_conversion = ia_conversiones[$ _nombres[i]]
					if _conversion.previo
						ia_mezclable[# _conversion.a, _conversion.b] = IA_LINEA_FIJA
				}
			#endregion
		}
		ia_red_salidas = []
		for(i = array_length(_cintas) - 1; i >= 0; i--){
			e = _cintas[i]
			a = e.a + DESFACE_A[e.b & 1, e.dir]
			b = e.b + DESFACE_B[e.b & 1, e.dir]
			if a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b]
				array_push(ia_red_salidas, e.a, e.b)
		}
	}
}