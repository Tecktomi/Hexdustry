function ia_celdas_comunes(_celdas, _otras){
	var len = array_length(_celdas)
	var i = 0
	for(i = 0; i < len; i += 2)
		if check_tile_usado(_celdas[i], _celdas[i + 1], _otras)
			return true
	return false
}
