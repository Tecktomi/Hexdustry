function ia_marcar_celdas(_celdas, _grid, _valor){
	with control{
		if _valor >= IA_USADO_EMISOR
			ia_version_cruzables = -1
		var len_celdas = array_length(_celdas)
		for(var i = 0; i < len_celdas; i += 2)
			if _celdas[i] >= 0 and _celdas[i + 1] >= 0 and _celdas[i] < xsize and _celdas[i + 1] < ysize
				_grid[# _celdas[i], _celdas[i + 1]] = _valor
	}
}
