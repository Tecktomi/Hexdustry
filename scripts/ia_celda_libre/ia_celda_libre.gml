function ia_celda_libre(a, b, _tiles_usados){
	with control
		return a >= 0 and b >= 0 and a < xsize and b < ysize and not _tiles_usados[# a, b] and not edificio_bool[# a, b] and terreno_cinta[terreno[# a, b]]
}
