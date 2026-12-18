function campo_destruir(_campo){
	with control{
		ds_grid_destroy(_campo.dis)
		ds_grid_destroy(_campo.lab)
		array_remove(campos, _campo)
	}
}