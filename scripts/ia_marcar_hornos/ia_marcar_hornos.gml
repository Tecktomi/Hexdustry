function ia_marcar_hornos(){
	with control{
		var _hornos = edificios_jugador_index[JUGADOR_IA, id_horno], _i, _k, _e, _vecinos
		ds_grid_clear(ia_junto_horno, false)
		for(_i = array_length(_hornos) - 1; _i >= 0; _i--){
			_e = _hornos[_i]
			_vecinos = get_arround(_e.a, _e.b, _e.dir, edificio_size[id_horno])
			for(_k = 0; _k < array_length(_vecinos); _k += 2)
				if _vecinos[_k] >= 0 and _vecinos[_k + 1] >= 0 and _vecinos[_k] < xsize and _vecinos[_k + 1] < ysize
					ia_junto_horno[# _vecinos[_k], _vecinos[_k + 1]] = true
		}
	}
}