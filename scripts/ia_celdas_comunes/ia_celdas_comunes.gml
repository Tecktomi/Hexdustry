function ia_celdas_comunes(_celdas, _otras){
	var len_celdas = array_length(_celdas)
	for(var i = 0; i < len_celdas; i += 2)
		if check_tile_usado(_celdas[i], _celdas[i + 1], _otras)
			return true
	return false
}
