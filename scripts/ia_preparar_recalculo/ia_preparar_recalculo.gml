function ia_preparar_recalculo(_tiles_usados){
	with control{
		var i, q
		ds_grid_clear(_tiles_usados, false)
		ia_marcar_reparaciones(_tiles_usados)
		ia_reservar_lineas(_tiles_usados)
		var len_ia_build_queue = array_length(ia_build_queue)
		for(i = ia_build_pos; i < len_ia_build_queue; i++){
			q = ia_build_queue[i]
			if q[0] >= 0
				ia_marcar_celdas(get_size(q[2], q[3], q[1], edificio_size[q[0]]), _tiles_usados, true)
		}
		ia_medir_bloqueo()
	}
}
