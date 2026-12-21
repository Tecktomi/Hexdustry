function ia_borrar_pasos(){
	with control{
		ds_grid_clear(ia_pasos, 0)
		ds_grid_clear(ia_isla, 0)
		ia_pasos_celdas = []
		ia_isla_pasos = []
	}
}
