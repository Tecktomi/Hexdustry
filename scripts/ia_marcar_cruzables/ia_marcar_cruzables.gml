function ia_marcar_cruzables(){
	with control{
		var _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), _i, _e
		ds_grid_clear(ia_eje_cruce, -1)
		for(_i = array_length(_cintas) - 1; _i >= 0; _i--){
			_e = _cintas[_i]
			if ia_cruzable(_e.a, _e.b, (_e.dir + 1) mod 6)
				ia_eje_cruce[# _e.a, _e.b] = _e.dir mod 3
		}
	}
}