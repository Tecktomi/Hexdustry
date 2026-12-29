function hex_perlin(_xsize, _ysize, _octava = 3, borde = false){
	var mask = perlin(2 * _xsize + 2, _ysize + 1, _octava), med = 0, i = 0, output = -1, b = 0, ancho = 2 * _xsize + 1, suma = -1, corrida = -1
	if borde{
		med = min(_xsize + 1, _ysize / 2)
		for(i = 0; i < 10; i++)
			ds_grid_add_disk(mask, _xsize + 1, _ysize / 2, med * i / 10, 1)
	}
	output = ds_grid_create(_xsize, _ysize)
	suma = ds_grid_create(ancho, _ysize)
	corrida = ds_grid_create(ancho, _ysize)
	ds_grid_set_grid_region(suma, mask, 0, 0, ancho - 1, _ysize - 1, 0, 0)
	ds_grid_add_grid_region(suma, mask, 1, 0, ancho, _ysize - 1, 0, 0)
	ds_grid_add_grid_region(suma, mask, 0, 1, ancho - 1, _ysize, 0, 0)
	ds_grid_add_grid_region(suma, mask, 1, 1, ancho, _ysize, 0, 0)
	ds_grid_destroy(mask)
	ds_grid_copy(corrida, suma)
	for(b = 1; b < _ysize; b += 2)
		ds_grid_set_grid_region(corrida, suma, 1, b, ancho - 1, b, 0, b)
	for(i = 0; i < _xsize; i++)
		ds_grid_set_grid_region(output, corrida, 2 * i, 0, 2 * i, _ysize - 1, i, 0)
	ds_grid_multiply_region(output, 0, 0, _xsize - 1, _ysize - 1, 0.25)
	ds_grid_destroy(suma)
	ds_grid_destroy(corrida)
	return output
}