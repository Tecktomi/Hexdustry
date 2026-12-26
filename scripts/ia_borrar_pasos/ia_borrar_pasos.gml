function ia_borrar_pasos(){
	with control{
		ds_grid_clear(ia_pasos, 0)
		ds_grid_clear(ia_isla, 0)
		ia_pasos_celdas = array_create(0, 0)
		ia_isla_pasos = array_create(0, array_create(0, null_paso))
	}
}
