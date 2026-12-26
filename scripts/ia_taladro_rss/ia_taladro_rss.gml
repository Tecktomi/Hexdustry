function ia_taladro_rss(a, b, dir, _index = control.id_taladro){
	with control{
		var _celdas = get_size(a, b, dir, edificio_size[_index]), i, o, r, _rss = -1
		var len_celdas = array_length(_celdas)
		for(i = 0; i < len_celdas; i += 2){
			if _celdas[i] < 0 or _celdas[i + 1] < 0 or _celdas[i] >= xsize or _celdas[i + 1] >= ysize
				continue
			o = ore[# _celdas[i], _celdas[i + 1]]
			if o >= 0 and tag_ore_taladro[o]
				r = ore_recurso[o]
			else if _index = id_taladro_electrico and terreno_recurso_bool[terreno[# _celdas[i], _celdas[i + 1]]]
				r = terreno_recurso_id[terreno[# _celdas[i], _celdas[i + 1]]]
			else
				continue
			if _rss >= 0 and _rss != r
				return -2
			_rss = r
		}
		return _rss
	}
}
