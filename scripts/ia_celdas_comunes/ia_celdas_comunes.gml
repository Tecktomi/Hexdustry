function ia_celdas_comunes(_celdas, _otras){
	for(var i = 0; i < array_length(_celdas); i += 2)
		if check_tile_usado(_celdas[i], _celdas[i + 1], _otras)
			return true
	return false
}
