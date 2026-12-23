function ia_medir_bloqueo(){
	with control{
		var i, v
		ds_grid_copy(ia_bloqueo, edificio_bool)
		ds_grid_multiply_region(ia_bloqueo, 0, 0, xsize - 1, ysize - 1, IA_SUELO_OCUPADO / IA_SUELO_JUNTO)
		ds_grid_add_grid_region(ia_bloqueo, ia_junto_emisor, 0, 0, xsize - 1, ysize - 1, 0, 0)
		ds_grid_multiply_region(ia_bloqueo, 0, 0, xsize - 1, ysize - 1, IA_SUELO_JUNTO)
		ds_grid_add_grid_region(ia_bloqueo, ia_suelo, 0, 0, xsize - 1, ysize - 1, 0, 0)
		if ia_zonas = 0
			exit
		for(i = array_length(ia_chunks_zona) - 1; i >= 0; i--){
			v = ia_chunks_zona[i]
			if (v[0] & ia_zonas) = 0
				ds_grid_add_region(ia_bloqueo, v[1], v[2], v[3], v[4], IA_SUELO_ZONA)
		}
	}
}
