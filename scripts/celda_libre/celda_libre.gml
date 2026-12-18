function celda_libre(_a, _b, _terrenos_validos){
	with control{
		return _a >= 0 and _b >= 0 and _a < xsize and _b < ysize and _terrenos_validos[terreno[# _a, _b]] and not (edificio_bool[# _a, _b] and tag_edificio_solido[edificio_id[# _a, _b].index])
	}
}