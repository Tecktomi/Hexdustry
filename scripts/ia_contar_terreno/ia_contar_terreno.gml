function ia_contar_terreno(a, b, _rss, _tiles_usados){
	with control{
		var v = GET_SIZE[b & 1, 0][edificio_size[id_taladro_electrico] - 1], j = 0, aa = 0, bb = 0, o = 0, t = 0, _cuenta = 0
		for(j = array_length(v) - 2; j >= 0; j -= 2){
			aa = a + v[j]
			bb = b + v[j + 1]
			if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or (ia_bloqueo[# aa, bb] & IA_SUELO_OBRA) != 0 or _tiles_usados[# aa, bb]
				return 0
			t = terreno[# aa, bb]
			o = ore[# aa, bb]
			if o >= 0 and array_contains(nucleo_ores, o){
				if ore_recurso[o] != _rss
					return 0
			}
			else if terreno_recurso_bool[t] and terreno_recurso_id[t] != _rss
				return 0
			_cuenta += terreno_recurso_bool[t]
		}
		return _cuenta
	}
}
