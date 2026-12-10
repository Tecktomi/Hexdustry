function doblar_grid(origen){
	var w = ds_grid_width(origen), h = ds_grid_height(origen), temp = ds_grid_create(2 * w, h), salida = ds_grid_create(2 * w, 2 * h), i
	for(i = 0; i < w; i++){
		ds_grid_set_grid_region(temp, origen, i, 0, i, h - 1, 2 * i, 0)
		ds_grid_set_grid_region(temp, origen, i, 0, i, h - 1, 2 * i + 1, 0)
	}
	for(i = 0; i < h; i++){
		ds_grid_set_grid_region(salida, temp, 0, i, 2 * w - 1, i, 0, 2 * i)
		ds_grid_set_grid_region(salida, temp, 0, i, 2 * w - 1, i, 0, 2 * i + 1)
	}
	ds_grid_destroy(temp)
	return salida
}