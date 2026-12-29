function ia_buscar_sitio(_obra, _ma, _mb, _tiles_usados){
	with control{
		var _anclas = array_create(0, array_create(4, 0)), _distances = usable_grid_real, _cola = [_ma, _mb], i = 0, j = 0, a = 0, b = 0, aa = 0, bb = 0
		ds_grid_clear(_distances, 0)
		_distances[# _ma, _mb] = 1
		for(i = 0; i < array_length(_cola) and i < 2 * IA_HORNO_BUSQUEDA; i += 2){
			a = _cola[i]
			b = _cola[i + 1]
			ia_agregar_anclas(_anclas, a, b, _obra, _tiles_usados)
			for(j = 0; j < 6; j++){
				aa = a + DESFACE_A[b & 1, j]
				bb = b + DESFACE_B[b & 1, j]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _distances[# aa, bb] != 0 or edificio_bool[# aa, bb] or not terreno_caminable[terreno[# aa, bb]]
					continue
				_distances[# aa, bb] = 1
				array_push(_cola, aa, bb)
			}
		}
		return ia_evaluar_anclas(_anclas, _obra, _tiles_usados)
	}
}
