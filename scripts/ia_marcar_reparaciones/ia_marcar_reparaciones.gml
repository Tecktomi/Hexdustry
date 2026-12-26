function ia_marcar_reparaciones(_tiles_usados){
	with control{
		var v = repair_array[JUGADOR_IA]
		var len_v = array_length(v)
		for(var i = 0; i < len_v; i += REPAIR_SIZE)
			ia_marcar_celdas(get_size(v[i], v[i + 1], v[i + 3], edificio_size[v[i + 2]]), _tiles_usados, true)
	}
}
