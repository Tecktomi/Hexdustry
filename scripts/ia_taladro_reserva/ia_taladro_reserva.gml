function ia_taladro_reserva(a, b, dir, _ore){
	with control{
		var _celdas = get_size(a, b, dir, edificio_size[id_taladro]), i, o, _total = 0
		var len_celdas = array_length(_celdas)
		for(i = 0; i < len_celdas; i += 2){
			if _celdas[i] < 0 or _celdas[i + 1] < 0 or _celdas[i] >= xsize or _celdas[i + 1] >= ysize
				return 0
			o = ore[# _celdas[i], _celdas[i + 1]]
			if o = _ore
				_total += ore_amount[# _celdas[i], _celdas[i + 1]]
			else if array_contains(nucleo_ores, o)
				return 0
		}
		return min(_total, IA_TALADRO_RESERVA)
	}
}
