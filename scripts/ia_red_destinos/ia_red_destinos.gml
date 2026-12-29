function ia_red_destinos(){
	with control{
		var i = 0, a = 0, b = 0, _cintas = array_create(0, null_edificio), _nombres = array_create(0, ""), e = null_edificio
		var _conversion = {cola : array_create(0, 0), sigue_a : 0, sigue_b : 0}
		if ia_version_destinos = ia_red_version
			exit
		ia_version_destinos = ia_red_version
		_cintas = ia_cintas()
		#region Marcar líneas mezclables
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
		ia_red_salidas = array_create(0, 0)
		for(i = array_length(_cintas) - 1; i >= 0; i--){
			e = _cintas[i]
			a = e.a + DESFACE_A[e.b & 1, e.dir]
			b = e.b + DESFACE_B[e.b & 1, e.dir]
			if a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b]
				array_push(ia_red_salidas, e.a, e.b)
		}
	}
}