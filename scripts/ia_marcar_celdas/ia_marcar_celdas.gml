function ia_marcar_celdas(_celdas, _grid, _valor){
	with control{
		var len = 0, i = 0
		if _valor >= IA_USADO_EMISOR
			ia_version_cruzables = -1
		len = array_length(_celdas)
		for(i = 0; i < len; i += 2)
			if _celdas[i] >= 0 and _celdas[i + 1] >= 0 and _celdas[i] < xsize and _celdas[i + 1] < ysize
				_grid[# _celdas[i], _celdas[i + 1]] = _valor
	}
}
