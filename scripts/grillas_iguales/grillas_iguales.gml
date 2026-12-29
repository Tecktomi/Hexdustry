function grillas_iguales(a, b){
	var w = ds_grid_width(a), h = ds_grid_height(a), d = -1, r = false
	if w != ds_grid_width(b) or h != ds_grid_height(b)
		return false
	d = ds_grid_create(w, h)
	ds_grid_copy(d, b)
	ds_grid_multiply_region(d, 0, 0, w - 1, h - 1, -1)
	ds_grid_add_grid_region(d, a, 0, 0, w - 1, h - 1, 0, 0)
	r = ds_grid_get_min(d, 0, 0, w - 1, h - 1) = 0 and ds_grid_get_max(d, 0, 0, w - 1, h - 1) = 0
	ds_grid_destroy(d)
	return r
}