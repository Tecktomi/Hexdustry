function ia_permitido(index, dir, a, b){
	with control{
		if not tag_edificio_solido[index]
			return true
		var _celdas = get_size(a, b, dir, edificio_size[index]), _i
		for(_i = 0; _i < array_length(_celdas); _i += 2)
			if _celdas[_i] >= 0 and _celdas[_i + 1] >= 0 and _celdas[_i] < xsize and _celdas[_i + 1] < ysize and ia_reservado[# _celdas[_i], _celdas[_i + 1]]
				return false
		return true
	}
}