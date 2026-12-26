function celda_libre(a, b, _terrenos_validos){
	with control{
		return a >= 0 and b >= 0 and a < xsize and b < ysize and _terrenos_validos[terreno[# a, b]] and not (edificio_bool[# a, b] and tag_edificio_solido[edificio_id[# a, b].index])
	}
}