function ia_red_destinos(){
	with control{
		if ia_version_destinos = ia_red_version
			exit
		ia_version_destinos = ia_red_version
		if IA_CINTAS_MIXTAS
			ia_marcar_mezclables()
		var _cintas = array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida]), _i, _e, _a, _b
		ia_red_salidas = []
		for(_i = array_length(_cintas) - 1; _i >= 0; _i--){
			_e = _cintas[_i]
			_a = _e.a + DESFACE_A[_e.b & 1, _e.dir]
			_b = _e.b + DESFACE_B[_e.b & 1, _e.dir]
			if _a >= 0 and _b >= 0 and _a < xsize and _b < ysize and edificio_bool[# _a, _b]
				array_push(ia_red_salidas, _e.a, _e.b)
		}
	}
}
