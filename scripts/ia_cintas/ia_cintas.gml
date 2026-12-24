function ia_cintas(){
	with control
		return array_concat(edificios_jugador_index[JUGADOR_IA, id_cinta_transportadora], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida], edificios_jugador_index[JUGADOR_IA, id_cinta_reforzada], edificios_jugador_index[JUGADOR_IA, id_cinta_rapida_reforzada])
}
