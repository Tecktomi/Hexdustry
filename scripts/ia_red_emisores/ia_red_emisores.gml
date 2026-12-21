function ia_red_emisores(){
	with control{
		if ia_version_emisores = ia_red_version
			exit
		ia_version_emisores = ia_red_version
		ia_marcar_emisores()
		ia_red_destinos()
		var _nombres = variable_struct_get_names(ia_conversiones), i, _libre
		for(i = array_length(_nombres) - 1; i >= 0; i--){
			_libre = ia_conversiones[$ _nombres[i]].libre
			if _libre[0] >= 0 and _libre[1] >= 0 and _libre[0] < xsize and _libre[1] < ysize
				ia_junto_emisor[# _libre[0], _libre[1]] = IA_JUNTO_TODO
		}
	}
}
