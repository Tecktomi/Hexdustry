function ia_orilla(_agua, a, b){
	return ds_grid_get_sum(_agua, max(a - 2, 0), max(b - 4, 0), min(a + 2, control.xsize - 1), min(b + 4, control.ysize - 1)) > 0
}
