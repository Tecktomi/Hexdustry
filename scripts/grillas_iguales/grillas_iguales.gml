function grillas_iguales(_a, _b){
	var _w = ds_grid_width(_a), _h = ds_grid_height(_a), _d, _r
	if _w != ds_grid_width(_b) or _h != ds_grid_height(_b)
		return false
	_d = ds_grid_create(_w, _h)
	ds_grid_copy(_d, _b)
	ds_grid_multiply_region(_d, 0, 0, _w - 1, _h - 1, -1)
	ds_grid_add_grid_region(_d, _a, 0, 0, _w - 1, _h - 1, 0, 0)
	_r = ds_grid_get_min(_d, 0, 0, _w - 1, _h - 1) = 0 and ds_grid_get_max(_d, 0, 0, _w - 1, _h - 1) = 0
	ds_grid_destroy(_d)
	return _r
}